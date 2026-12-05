.class public final Lcom/google/android/apps/inputmethod/libs/theme/listing/ThemeListingFragment;
.super Lad;
.source "PG"

# interfaces
.implements Lnbh;


# instance fields
.field public a:Lkhl;

.field private b:Lmpw;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lad;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    invoke-virtual {p0}, Lad;->av()V

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bramsgboard/mod/BramsHook;->createEmbeddedThemesView(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final X(IILandroid/content/Intent;)V
    .registers 4

    return-void
.end method

.method public final synthetic aG()Ljava/lang/CharSequence;
    .registers 2

    const v0, 0x7f140c9b

    invoke-virtual {p0, v0}, Lad;->T(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final aa()V
    .registers 1

    invoke-super {p0}, Lad;->aa()V

    return-void
.end method

.method public final ab()V
    .registers 1

    invoke-super {p0}, Lad;->ab()V

    return-void
.end method

.method public final ac()V
    .registers 1

    invoke-super {p0}, Lad;->ac()V

    return-void
.end method

.method public final f(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lad;->f(Landroid/os/Bundle;)V

    return-void
.end method

.method public final g()V
    .registers 1

    invoke-super {p0}, Lad;->g()V

    return-void
.end method

.method public final i(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method
