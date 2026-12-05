#!/usr/bin/env python3
"""
Deterministic GBrams launcher icon builder from input/gbrams_icon.png (1280x1280 RGBA):
  - Strips the 4 1px corner registration dots at (0,0), (1279,0), (0,1279), (1279,1279).
  - Builds 192x192 RGBA legacy icon: out_res/ic_gboardsamsung_app.png
  - Builds 432x432 RGB full-bleed adaptive icon layer: out_res/ic_gboardsamsung_launcher_layer.png
    Mapping the [63..1217] squircle exact 1:4 onto Android's [72..360] (72dp) mask zone while
    seamlessly extending both the interior royal-blue gradient and the top white badge across the
    full 108dp (432x432) bleed zone so zero inner border or clipping occurs on One UI, Pixel, or Square masks.
"""
import os
import shutil
import numpy as np
from PIL import Image, ImageDraw

CLEAN = os.path.dirname(os.path.abspath(__file__))
SRC_PREBUILT = os.path.join(CLEAN, "prebuilt", "gbrams_icon.png")
SRC_INPUT = os.path.join(CLEAN, "input", "gbrams_icon.png")
OUT_RES = os.path.join(CLEAN, "out_res")
PREVIEW_OUT = ""


def generate_icons():
    os.makedirs(os.path.join(CLEAN, "input"), exist_ok=True)
    os.makedirs(OUT_RES, exist_ok=True)
    if os.path.exists(SRC_PREBUILT) and not os.path.exists(SRC_INPUT):
        shutil.copy2(SRC_PREBUILT, SRC_INPUT)

    im = Image.open(SRC_INPUT).convert("RGBA")
    arr = np.array(im, dtype=np.uint8)
    h, w, _ = arr.shape
    assert (w, h) == (1280, 1280), f"Unexpected icon size: {w}x{h}"

    # 1. Clean stray corner registration pixels outside the central squircle
    arr[:40, :40] = 0
    arr[:40, -40:] = 0
    arr[-40:, :40] = 0
    arr[-40:, -40:] = 0

    # 2. Legacy 192x192 RGBA icon (mipmap-xxxhdpi/ic_gboardsamsung_app.png)
    # Crop [48..1232] (1184x1184) -> 192x192 (~6px clean padding around squircle)
    clean_im = Image.fromarray(arr, mode="RGBA")
    legacy_192 = clean_im.crop((48, 48, 1232, 1232)).resize((192, 192), Image.Resampling.LANCZOS)
    legacy_path = f"{OUT_RES}/ic_gboardsamsung_app.png"
    legacy_192.save(legacy_path, format="PNG", optimize=True)

    # 3. Full-bleed 432x432 RGB adaptive icon layer (drawable-nodpi/ic_gboardsamsung_launcher_layer.png)
    # Map [63..1217] (1154px) -> [72..360] (288px = 72dp mask), so full 432px (108dp) corresponds to
    # [-225 .. 1505] (1730x1730) in source coordinates!
    bleed_sz = 1730
    off = (bleed_sz - 1280) // 2  # 225

    canvas = np.zeros((bleed_sz, bleed_sz, 3), dtype=np.uint8)
    alpha = np.zeros((bleed_sz, bleed_sz), dtype=np.uint8)
    canvas[off:off + 1280, off:off + 1280] = arr[:, :, :3]
    alpha[off:off + 1280, off:off + 1280] = arr[:, :, 3]

    # Erode opaque mask by 26px (~6.5px at 432x432) so the squircle's outer specular/anti-aliased bevel
    # is excluded from the interior and replaced by smooth radial/edge clamping!
    opaque = alpha >= 250
    eroded = opaque.copy()
    # Fast separable box erosion of radius 26 using cumulative sum
    r = 26
    k = 2 * r + 1
    pad_h = np.pad(eroded.astype(np.int32), ((0, 0), (r, r)), mode="constant")
    cs_h = np.cumsum(np.pad(pad_h, ((0, 0), (1, 0)), mode="constant"), axis=1)
    eroded_h = (cs_h[:, k:] - cs_h[:, :-k]) == k
    pad_v = np.pad(eroded_h.astype(np.int32), ((r, r), (0, 0)), mode="constant")
    cs_v = np.cumsum(np.pad(pad_v, ((1, 0), (0, 0)), mode="constant"), axis=0)
    interior = (cs_v[k:, :] - cs_v[:-k, :]) == k

    # First: fill background gradient everywhere outside `interior` using smooth 2D bilinear
    # interpolation of the squircle's own interior royal-blue corners sampled well inside the corners
    tl = arr[240, 250, :3].astype(np.float32)   # [51, 110, 210]
    tr = arr[240, 1030, :3].astype(np.float32)  # [42, 95, 184]
    bl = arr[1040, 250, :3].astype(np.float32)  # [46, 96, 184]
    br = arr[1040, 1030, :3].astype(np.float32) # [41, 78, 151]
    t_y = np.clip((np.arange(bleed_sz, dtype=np.float32) - (off + 120)) / (1160 - 120), 0.0, 1.0)[:, None, None]
    t_x = np.clip((np.arange(bleed_sz, dtype=np.float32) - (off + 120)) / (1160 - 120), 0.0, 1.0)[None, :, None]
    top_row = tl * (1.0 - t_x) + tr * t_x
    bot_row = bl * (1.0 - t_x) + br * t_x
    bg_grad = np.clip(top_row * (1.0 - t_y) + bot_row * t_y, 0, 255).astype(np.uint8)

    full = bg_grad.copy()
    full[interior] = canvas[interior]

    # Second: extend the top white pin badge + its subtle side shadow vertically from y_src=132 upward to y=0
    # so the white badge continues cleanly through the top adaptive mask edge without any blue seam or rounded corner!
    ref_y = off + 132
    x0 = off + 300
    x1 = off + 980
    full[:ref_y, x0:x1] = full[ref_y:ref_y + 1, x0:x1]

    layer_432 = Image.fromarray(full, mode="RGB").resize((432, 432), Image.Resampling.LANCZOS)
    layer_path = f"{OUT_RES}/ic_gboardsamsung_launcher_layer.png"
    layer_432.save(layer_path, format="PNG", optimize=True)

    # 4. Render multi-mask verification sheet if PREVIEW_OUT dir exists
    if PREVIEW_OUT and os.path.isdir(os.path.dirname(PREVIEW_OUT)):
        sheet = Image.new("RGBA", (1120, 280), (24, 27, 34, 255))
        # Panel 1: Raw 432x432 scaled to 216x216 with 72dp safe guide
        p1 = layer_432.resize((216, 216), Image.Resampling.LANCZOS).convert("RGBA")
        d1 = ImageDraw.Draw(p1)
        d1.rectangle([36, 36, 180, 180], outline=(255, 255, 255, 110), width=1)
        sheet.paste(p1, (24, 32))

        # Helper to mask the [72..360] (288x288) active zone of layer_432
        crop_288 = layer_432.crop((72, 72, 360, 360)).convert("RGBA")

        # Panel 2: Samsung One UI Squircle (superellipse n=4.5)
        yy, xx = np.mgrid[0:288, 0:288].astype(np.float32)
        nx = np.abs((xx - 143.5) / 143.5)
        ny = np.abs((yy - 143.5) / 143.5)
        dist = (nx ** 4.5 + ny ** 4.5) ** (1.0 / 4.5)
        sq_mask = Image.fromarray(np.clip((1.0 - (dist - 0.992) * 120.0) * 255.0, 0, 255).astype(np.uint8), mode="L")
        p2 = Image.new("RGBA", (288, 288), (0, 0, 0, 0))
        p2.paste(crop_288, (0, 0), sq_mask)
        p2_s = p2.resize((200, 200), Image.Resampling.LANCZOS)
        sheet.alpha_composite(p2_s, (275, 40))

        # Panel 3: Pixel Circle mask
        c_mask_hi = Image.new("L", (576, 576), 0)
        ImageDraw.Draw(c_mask_hi).ellipse([2, 2, 573, 573], fill=255)
        c_mask = c_mask_hi.resize((288, 288), Image.Resampling.LANCZOS)
        p3 = Image.new("RGBA", (288, 288), (0, 0, 0, 0))
        p3.paste(crop_288, (0, 0), c_mask)
        sheet.alpha_composite(p3.resize((200, 200), Image.Resampling.LANCZOS), (510, 40))

        # Panel 4: Rounded Square mask
        r_mask_hi = Image.new("L", (576, 576), 0)
        ImageDraw.Draw(r_mask_hi).rounded_rectangle([2, 2, 573, 573], radius=128, fill=255)
        r_mask = r_mask_hi.resize((288, 288), Image.Resampling.LANCZOS)
        p4 = Image.new("RGBA", (288, 288), (0, 0, 0, 0))
        p4.paste(crop_288, (0, 0), r_mask)
        sheet.alpha_composite(p4.resize((200, 200), Image.Resampling.LANCZOS), (745, 40))

        # Panel 5: Legacy 192x192 RGBA icon
        sheet.alpha_composite(legacy_192, (956 - 40, 44))
        sheet.save(PREVIEW_OUT)

    print(f"Generated {layer_path} ({os.path.getsize(layer_path):,} B) and {legacy_path} ({os.path.getsize(legacy_path):,} B)")


if __name__ == "__main__":
    generate_icons()
