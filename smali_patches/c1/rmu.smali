.class public final Lrmu;
.super Ldud;
.source "PG"


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ldud;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrmu;->a:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method

.method public static A(Landroid/content/Context;)Lrmu;
    .registers 3

    .line 1
    invoke-static {p0}, Lrmu;->I(Landroid/content/Context;)Lrmu;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_7
    sget-boolean v0, Lrmm;->b:Z

    .line 9
    .line 10
    if-eqz v0, :cond_18

    .line 11
    .line 12
    new-instance v0, Lrmu;

    .line 13
    .line 14
    const v1, 0x7f1408e0

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_18
    new-instance v0, Lrmu;

    .line 26
    .line 27
    const v1, 0x7f1408dc

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-object v0
.end method

.method private static D(Landroid/content/Context;Z)Lrmu;
    .registers 4

    invoke-static {p0}, Lcom/bramsgboard/mod/BramsHook;->isLiquidMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_check_gboard_stock

    invoke-static {p0}, Lcom/bramsgboard/mod/BramsHook;->isBramsDark(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p0, v0}, Lrmu;->F(Landroid/content/Context;Z)Lrmu;

    move-result-object v0

    return-object v0

    :cond_check_gboard_stock
    invoke-static {p0}, Lcom/bramsgboard/mod/BramsHook;->resolveStockGboardThemeRes(Landroid/content/Context;)I

    move-result v1

    if-eqz v1, :cond_brams_mode

    goto :goto_brams_ret

    :cond_brams_mode
    invoke-static {p0}, Lcom/bramsgboard/mod/BramsHook;->isBramsDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_brams_light

    const v1, 0x7f1408db

    goto :goto_brams_ret

    :cond_brams_light
    const v1, 0x7f1408dc

    :goto_brams_ret
    new-instance v0, Lrmu;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lrmu;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static E(Landroid/content/Context;)Lrmu;
    .registers 3

    .line 1
    invoke-static {p0}, Lrmg;->a(Landroid/content/Context;)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_38

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq v0, v1, :cond_2b

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_1e

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_11

    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    return-object p0

    .line 18
    :cond_11
    new-instance v0, Lrmu;

    .line 19
    .line 20
    const v1, 0x7f1408e1

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-object v0

    .line 31
    :cond_1e
    new-instance v0, Lrmu;

    .line 32
    .line 33
    const v1, 0x7f1408e2

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    return-object v0

    .line 44
    :cond_2b
    new-instance v0, Lrmu;

    .line 45
    .line 46
    const v1, 0x7f1408de

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-object v0

    .line 57
    :cond_38
    new-instance v0, Lrmu;

    .line 58
    .line 59
    const v1, 0x7f1408dd

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    return-object v0
.end method

.method private static F(Landroid/content/Context;Z)Lrmu;
    .registers 3

    .line 1
    if-eqz p1, :cond_7

    .line 2
    .line 3
    invoke-static {p0}, Lrmu;->H(Landroid/content/Context;)Lrmu;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    goto :goto_b

    .line 8
    :cond_7
    invoke-static {p0}, Lrmu;->I(Landroid/content/Context;)Lrmu;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :goto_b
    if-eqz v0, :cond_e

    .line 13
    .line 14
    return-object v0

    .line 15
    :cond_e
    sget-boolean v0, Lrmm;->b:Z

    .line 16
    .line 17
    if-eqz v0, :cond_17

    .line 18
    .line 19
    invoke-static {p0, p1}, Lrmu;->x(Landroid/content/Context;Z)Lrmu;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_17
    invoke-static {p0, p1}, Lrmu;->G(Landroid/content/Context;Z)Lrmu;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method private static G(Landroid/content/Context;Z)Lrmu;
    .registers 2

    .line 1
    if-eqz p1, :cond_7

    .line 2
    .line 3
    invoke-static {p0}, Lrmu;->z(Landroid/content/Context;)Lrmu;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0

    .line 8
    :cond_7
    invoke-static {p0}, Lrmu;->A(Landroid/content/Context;)Lrmu;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method

.method private static H(Landroid/content/Context;)Lrmu;
    .registers 4

    .line 1
    invoke-static {}, Lrqn;->b()Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lrmm;->f:Lokc;

    .line 6
    .line 7
    invoke-interface {v1}, Lokc;->g()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v0, v1}, Lrqn;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const/4 v1, 0x0

    .line 18
    if-nez v0, :cond_15

    .line 19
    .line 20
    move-object v0, v1

    .line 21
    goto :goto_1d

    .line 22
    :cond_15
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-static {v0}, Lrnr;->b(Ljava/lang/String;)Lrmu;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    :goto_1d
    if-eqz v0, :cond_20

    .line 31
    .line 32
    return-object v0

    .line 33
    :cond_20
    invoke-static {p0}, Lrmg;->a(Landroid/content/Context;)I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_4a

    .line 38
    .line 39
    const/4 v2, 0x2

    .line 40
    if-eq v0, v2, :cond_3d

    .line 41
    .line 42
    const/4 v2, 0x3

    .line 43
    if-eq v0, v2, :cond_30

    .line 44
    .line 45
    const/4 v2, 0x4

    .line 46
    if-eq v0, v2, :cond_30

    .line 47
    .line 48
    return-object v1

    .line 49
    :cond_30
    new-instance v0, Lrmu;

    .line 50
    .line 51
    const v1, 0x7f1408e1

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    return-object v0

    .line 62
    :cond_3d
    new-instance v0, Lrmu;

    .line 63
    .line 64
    const v1, 0x7f1408de

    .line 65
    .line 66
    .line 67
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    return-object v0

    .line 75
    :cond_4a
    new-instance v0, Lrmu;

    .line 76
    .line 77
    const v1, 0x7f1408dd

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    return-object v0
.end method

.method private static I(Landroid/content/Context;)Lrmu;
    .registers 4

    .line 1
    invoke-static {}, Lrqn;->b()Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lrmm;->e:Lokc;

    .line 6
    .line 7
    invoke-interface {v1}, Lokc;->g()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Ljava/lang/String;

    .line 12
    .line 13
    invoke-static {v0, v1}, Lrqn;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const/4 v1, 0x0

    .line 18
    if-nez v0, :cond_15

    .line 19
    .line 20
    move-object v0, v1

    .line 21
    goto :goto_1d

    .line 22
    :cond_15
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-static {v0}, Lrnr;->b(Ljava/lang/String;)Lrmu;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    :goto_1d
    if-nez v0, :cond_b1

    .line 31
    .line 32
    invoke-static {p0}, Lrxn;->m(Landroid/content/Context;)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_ac

    .line 37
    .line 38
    const v2, -0xe58c18

    .line 39
    .line 40
    .line 41
    if-eq v0, v2, :cond_ac

    .line 42
    .line 43
    const v2, -0xa1680a

    .line 44
    .line 45
    .line 46
    if-eq v0, v2, :cond_ac

    .line 47
    .line 48
    invoke-static {p0}, Lrxn;->m(Landroid/content/Context;)I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    sparse-switch v0, :sswitch_data_b2

    .line 53
    .line 54
    .line 55
    return-object v1

    .line 56
    :sswitch_37
    new-instance v0, Lrmu;

    .line 57
    .line 58
    const v1, 0x7f1408d4

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :sswitch_44
    new-instance v0, Lrmu;

    .line 70
    .line 71
    const v1, 0x7f1408cf

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    return-object v0

    .line 82
    :sswitch_51
    new-instance v0, Lrmu;

    .line 83
    .line 84
    const v1, 0x7f1408d6

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    return-object v0

    .line 95
    :sswitch_5e
    new-instance v0, Lrmu;

    .line 96
    .line 97
    const v1, 0x7f1408d1

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    return-object v0

    .line 108
    :sswitch_6b
    new-instance v0, Lrmu;

    .line 109
    .line 110
    const v1, 0x7f1408ce

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    return-object v0

    .line 121
    :sswitch_78
    new-instance v0, Lrmu;

    .line 122
    .line 123
    const v1, 0x7f1408cc

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    return-object v0

    .line 134
    :sswitch_85
    new-instance v0, Lrmu;

    .line 135
    .line 136
    const v1, 0x7f1408d2

    .line 137
    .line 138
    .line 139
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    return-object v0

    .line 147
    :sswitch_92
    new-instance v0, Lrmu;

    .line 148
    .line 149
    const v1, 0x7f1408d7

    .line 150
    .line 151
    .line 152
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    return-object v0

    .line 160
    :sswitch_9f
    new-instance v0, Lrmu;

    .line 161
    .line 162
    const v1, 0x7f1408cd

    .line 163
    .line 164
    .line 165
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object p0

    .line 169
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    return-object v0

    .line 173
    :cond_ac
    invoke-static {p0}, Lrmu;->E(Landroid/content/Context;)Lrmu;

    .line 174
    .line 175
    .line 176
    move-result-object p0

    .line 177
    return-object p0

    .line 178
    :cond_b1
    return-object v0

    .line 179
    :sswitch_data_b2
    .sparse-switch
        -0xf37f59 -> :sswitch_9f
        -0xe50035 -> :sswitch_92
        -0xe478c5 -> :sswitch_85
        -0xdfdfe0 -> :sswitch_78
        -0xdc7b83 -> :sswitch_92
        -0xd74229 -> :sswitch_9f
        -0xc22301 -> :sswitch_6b
        -0xbcb1a8 -> :sswitch_6b
        -0xb89e76 -> :sswitch_6b
        -0x8da501 -> :sswitch_5e
        -0x86aab8 -> :sswitch_51
        -0x7b3e78 -> :sswitch_85
        -0x665334 -> :sswitch_6b
        -0x5fc101 -> :sswitch_5e
        -0x509fb0 -> :sswitch_44
        -0x4a5604 -> :sswitch_5e
        -0x428701 -> :sswitch_5e
        -0x3fe998 -> :sswitch_37
        -0x3c595e -> :sswitch_44
        -0x3bd337 -> :sswitch_37
        -0x37aedb -> :sswitch_51
        -0x37536c -> :sswitch_51
        -0x28211a -> :sswitch_78
        -0x197513 -> :sswitch_37
        -0xe6283 -> :sswitch_51
        -0x4927 -> :sswitch_37
    .end sparse-switch
.end method

.method public static a(Landroid/content/Context;)Lrmu;
    .registers 2

    .line 1
    invoke-static {p0}, Llnz;->cy(Landroid/content/Context;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {p0, v0}, Lrmu;->D(Landroid/content/Context;Z)Lrmu;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public static v(Landroid/content/Context;Landroid/view/inputmethod/EditorInfo;)Lrmu;
    .registers 5

    .line 1
    sget-object v0, Lobk;->a:Landroid/view/inputmethod/EditorInfo;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "darkMode"

    .line 8
    .line 9
    invoke-static {v0, v1, p1}, Lobk;->v(Ljava/lang/String;Ljava/lang/String;Landroid/view/inputmethod/EditorInfo;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const-string v2, "lightMode"

    .line 18
    .line 19
    invoke-static {v1, v2, p1}, Lobk;->v(Ljava/lang/String;Ljava/lang/String;Landroid/view/inputmethod/EditorInfo;)Z

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-static {p0}, Llnz;->cy(Landroid/content/Context;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    const/4 v2, 0x0

    .line 28
    if-nez p1, :cond_23

    .line 29
    .line 30
    const/4 p1, 0x1

    .line 31
    if-nez v0, :cond_22

    .line 32
    .line 33
    if-eqz v1, :cond_23

    .line 34
    .line 35
    :cond_22
    move v2, p1

    .line 36
    :cond_23
    invoke-static {p0, v2}, Lrmu;->D(Landroid/content/Context;Z)Lrmu;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0
.end method

.method public static w(Landroid/content/Context;)Lrmu;
    .registers 2

    .line 1
    invoke-static {p0}, Llnz;->cy(Landroid/content/Context;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {p0, v0}, Lrmu;->F(Landroid/content/Context;Z)Lrmu;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public static x(Landroid/content/Context;Z)Lrmu;
    .registers 3

    .line 1
    if-eqz p1, :cond_f

    .line 2
    .line 3
    new-instance p1, Lrmu;

    .line 4
    .line 5
    const v0, 0x7f1408d9

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-direct {p1, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    return-object p1

    .line 16
    :cond_f
    invoke-static {p0}, Lrmu;->y(Landroid/content/Context;)Lrmu;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public static y(Landroid/content/Context;)Lrmu;
    .registers 3

    .line 1
    new-instance v0, Lrmu;

    .line 2
    .line 3
    const v1, 0x7f1408da

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-object v0
.end method

.method public static z(Landroid/content/Context;)Lrmu;
    .registers 3

    .line 1
    invoke-static {p0}, Lrmu;->H(Landroid/content/Context;)Lrmu;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_7
    sget-boolean v0, Lrmm;->b:Z

    .line 9
    .line 10
    if-eqz v0, :cond_18

    .line 11
    .line 12
    new-instance v0, Lrmu;

    .line 13
    .line 14
    const v1, 0x7f1408df

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_18
    new-instance v0, Lrmu;

    .line 26
    .line 27
    const v1, 0x7f1408db

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-direct {v0, p0}, Lrmu;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-object v0
.end method


# virtual methods
.method public final synthetic B(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    instance-of v0, p1, Lrmu;

    .line 2
    .line 3
    if-eqz v0, :cond_12

    .line 4
    .line 5
    check-cast p1, Lrmu;

    .line 6
    .line 7
    iget-object p0, p0, Lrmu;->a:Ljava/lang/String;

    .line 8
    .line 9
    iget-object p1, p1, Lrmu;->a:Ljava/lang/String;

    .line 10
    .line 11
    invoke-static {p0, p1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_12

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :cond_12
    const/4 p0, 0x0

    .line 20
    return p0
.end method

.method public final C(Landroid/content/Context;)Z
    .registers 3

    .line 1
    iget-object p0, p0, Lrmu;->a:Ljava/lang/String;

    .line 2
    .line 3
    const v0, 0x7f1408d8

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_2b

    .line 15
    .line 16
    const v0, 0x7f1408da

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_2b

    .line 28
    .line 29
    const v0, 0x7f1408d9

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    if-nez p0, :cond_2b

    .line 41
    .line 42
    const/4 p0, 0x0

    .line 43
    return p0

    .line 44
    :cond_2b
    const/4 p0, 0x1

    .line 45
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lrmu;->B(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1
    iget-object p0, p0, Lrmu;->a:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p0}, Lj$/util/Objects;->hashCode(Ljava/lang/Object;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    .line 1
    iget-object p0, p0, Lrmu;->a:Ljava/lang/String;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    new-array v0, v0, [Ljava/lang/Object;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    aput-object p0, v0, v1

    .line 8
    .line 9
    const-string p0, "themeName"

    .line 10
    .line 11
    const-string v2, ";"

    .line 12
    .line 13
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    new-instance v2, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v3, "rmu["

    .line 20
    .line 21
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    :goto_17
    array-length v3, p0

    .line 25
    if-ge v1, v3, :cond_35

    .line 26
    .line 27
    aget-object v4, p0, v1

    .line 28
    .line 29
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    const/16 v4, 0x3d

    .line 33
    .line 34
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    aget-object v4, v0, v1

    .line 38
    .line 39
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    add-int/lit8 v3, v3, -0x1

    .line 43
    .line 44
    if-eq v1, v3, :cond_32

    .line 45
    .line 46
    const-string v3, ", "

    .line 47
    .line 48
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    :cond_32
    add-int/lit8 v1, v1, 0x1

    .line 52
    .line 53
    goto :goto_17

    .line 54
    :cond_35
    const/16 p0, 0x5d

    .line 55
    .line 56
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    return-object p0
.end method
