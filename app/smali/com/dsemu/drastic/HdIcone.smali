.class public Lcom/dsemu/drastic/HdIcone;
.super Ljava/lang/Object;

.implements Ljava/lang/Runnable;
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;

.field private a:Landroid/view/SurfaceView;
.field private b:Landroid/view/View;
.field private c:Landroid/graphics/Bitmap;
.field private d:Landroid/os/Handler;
.field private e:I

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static start(Landroid/app/Activity;Landroid/view/View;)V
    .locals 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x18
    if-lt v0, v1, :end
    new-instance v0, Lcom/dsemu/drastic/HdIcone;
    invoke-direct {v0}, Lcom/dsemu/drastic/HdIcone;-><init>()V
    check-cast p0, Lcom/dsemu/drastic/DraSticEmuActivity;
    invoke-static {p0}, Lcom/dsemu/drastic/DraSticEmuActivity;->a(Lcom/dsemu/drastic/DraSticEmuActivity;)Lcom/dsemu/drastic/DraSticGlView;
    move-result-object v1
    iput-object v1, v0, Lcom/dsemu/drastic/HdIcone;->a:Landroid/view/SurfaceView;
    iput-object p1, v0, Lcom/dsemu/drastic/HdIcone;->b:Landroid/view/View;
    const/16 v1, 0x320
    const/16 v2, 0x168
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, v0, Lcom/dsemu/drastic/HdIcone;->c:Landroid/graphics/Bitmap;
    new-instance v1, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v1, v0, Lcom/dsemu/drastic/HdIcone;->d:Landroid/os/Handler;
    const-wide/16 v2, 0x5dc
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :end
    return-void
.end method

.method private again(J)V
    .locals 1
    iget-object v0, p0, Lcom/dsemu/drastic/HdIcone;->d:Landroid/os/Handler;
    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public run()V
    .locals 8
    iget-object v0, p0, Lcom/dsemu/drastic/HdIcone;->b:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :stop
    :try_start
    iget-object v0, p0, Lcom/dsemu/drastic/HdIcone;->a:Landroid/view/SurfaceView;
    iget-object v1, p0, Lcom/dsemu/drastic/HdIcone;->c:Landroid/graphics/Bitmap;
    iget-object v2, p0, Lcom/dsemu/drastic/HdIcone;->d:Landroid/os/Handler;
    invoke-static {v0, v1, p0, v2}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :fail
    return-void
    :fail
    const-wide/16 v0, 0x1f4
    invoke-direct {p0, v0, v1}, Lcom/dsemu/drastic/HdIcone;->again(J)V
    :stop
    return-void
.end method

.method private count([II)I
    .locals 7
    iget-object v0, p0, Lcom/dsemu/drastic/HdIcone;->c:Landroid/graphics/Bitmap;
    const/4 v1, 0x0
    const/4 v2, 0x0
    :loop
    array-length v3, p1
    if-ge v2, v3, :done
    aget v3, p1, v2
    rem-int/lit16 v4, v3, 0x320
    div-int/lit16 v5, v3, 0x320
    invoke-virtual {v0, v4, v5}, Landroid/graphics/Bitmap;->getPixel(II)I
    move-result v3
    shr-int/lit8 v4, v3, 0x10
    and-int/lit16 v4, v4, 0xff
    shr-int/lit8 v5, v3, 0x8
    and-int/lit16 v5, v5, 0xff
    and-int/lit16 v3, v3, 0xff
    # v4=vermelho v5=verde v3=azul
    const/4 v6, 0x4
    if-ne p2, v6, :normal
    const/16 v6, 0x10
    if-ge v5, v6, :next
    goto :hit
    :normal
    if-eqz p2, :dark
    const/4 v6, 0x1
    if-eq p2, v6, :white
    const/4 v6, 0x2
    if-eq p2, v6, :cream
    const/16 v6, 0x6e
    if-le v3, v6, :next
    const/16 v6, 0x50
    if-ge v4, v6, :next
    const/16 v6, 0x28
    if-le v5, v6, :next
    const/16 v6, 0x82
    if-ge v5, v6, :next
    goto :hit
    :cream
    const/16 v6, 0xbe
    if-le v4, v6, :next
    if-le v5, v6, :next
    const/16 v6, 0x82
    if-le v3, v6, :next
    goto :hit
    :white
    const/16 v6, 0xc3
    if-le v5, v6, :next
    goto :hit
    :dark
    const/16 v6, 0x78
    if-ge v5, v6, :next
    :hit
    add-int/lit8 v1, v1, 0x1
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return v1
.end method

.method public onPixelCopyFinished(I)V
    .locals 8
    const-wide/16 v0, 0x64
    if-nez p1, :wait
    const/16 v2, 0x28
    new-array v2, v2, [I
    fill-array-data v2, :white
    const/4 v3, 0x1
    invoke-direct {p0, v2, v3}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v2, 0x18
    new-array v2, v2, [I
    fill-array-data v2, :black
    const/4 v5, 0x0
    invoke-direct {p0, v2, v5}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v6
    # quadro todo preto (troca de tela): ignora
    if-nez v4, :judge
    const/16 v7, 0x18
    if-eq v6, v7, :wait
    :judge
    const/4 v2, 0x0
    const/16 v7, 0x20
    if-lt v4, v7, :state
    const/16 v7, 0x12
    if-lt v6, v7, :state
    const/4 v2, 0x1
    :state
    # balao de texto tambem pede HD desligado
    const/16 v4, 0x18
    new-array v4, v4, [I
    fill-array-data v4, :cream_pts
    const/4 v7, 0x2
    invoke-direct {p0, v4, v7}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v7, 0x14
    if-lt v4, v7, :decide
    const/16 v4, 0x20
    new-array v4, v4, [I
    fill-array-data v4, :blue_pts
    const/4 v7, 0x3
    invoke-direct {p0, v4, v7}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v7, 0x18
    if-lt v4, v7, :decide
    const/4 v2, 0x1
    :decide
    const/16 v4, 0x38
    new-array v4, v4, [I
    fill-array-data v4, :pts_PRETA
    const/4 v7, 0x4
    invoke-direct {p0, v4, v7}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v7, 0x36
    if-lt v4, v7, :fim_preta
    const/4 v2, 0x1
    :fim_preta
    const/16 v4, 0x18
    new-array v4, v4, [I
    fill-array-data v4, :pts_BC
    const/4 v7, 0x2
    invoke-direct {p0, v4, v7}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v7, 0x14
    if-lt v4, v7, :fim_B
    const/16 v4, 0x10
    new-array v4, v4, [I
    fill-array-data v4, :pts_BD
    const/4 v7, 0x0
    invoke-direct {p0, v4, v7}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v7, 0xd
    if-lt v4, v7, :fim_B
    const/4 v2, 0x1
    :fim_B
    const/16 v4, 0xc
    new-array v4, v4, [I
    fill-array-data v4, :pts_SC
    const/4 v7, 0x2
    invoke-direct {p0, v4, v7}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v7, 0xa
    if-lt v4, v7, :fim_S
    const/16 v4, 0x8
    new-array v4, v4, [I
    fill-array-data v4, :pts_SD
    const/4 v7, 0x0
    invoke-direct {p0, v4, v7}, Lcom/dsemu/drastic/HdIcone;->count([II)I
    move-result v4
    const/16 v7, 0x7
    if-lt v4, v7, :fim_S
    const/4 v2, 0x1
    :fim_S
    # icone visivel pede HD desligado; sumido pede HD ligado
    sget-boolean v3, Lf0/h;->V0:Z
    if-ne v3, v2, :ok
    iget v3, p0, Lcom/dsemu/drastic/HdIcone;->e:I
    add-int/lit8 v3, v3, 0x1
    iput v3, p0, Lcom/dsemu/drastic/HdIcone;->e:I
    const/4 v4, 0x2
    if-lt v3, v4, :wait
    iput v5, p0, Lcom/dsemu/drastic/HdIcone;->e:I
    iget-object v3, p0, Lcom/dsemu/drastic/HdIcone;->b:Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->performClick()Z
    const-wide/16 v0, 0x12c
    goto :wait
    :ok
    iput v5, p0, Lcom/dsemu/drastic/HdIcone;->e:I
    :wait
    invoke-direct {p0, v0, v1}, Lcom/dsemu/drastic/HdIcone;->again(J)V
    return-void
    :white
    .array-data 4
        0x3e59
        0x3e44
        0x3e49
        0x447d
        0x447d
        0x479d
        0x47cf
        0x4ad6
        0x4ad4
        0x4ddc
        0x4ddc
        0x50fb
        0x5116
        0x541c
        0x5454
        0x573d
        0x5a5c
        0x5d7d
        0x5db4
        0x60d5
        0x63bd
        0x63f4
        0x6715
        0x69fd
        0x6d57
        0x7397
        0x76b7
        0x79d8
        0x7fda
        0x82fa
        0x897a
        0x8c68
        0x8f89
        0x95b4
        0x991a
        0x9bf4
        0x9f13
        0xa278
        0xa8b7
        0xaef2
    .end array-data
    :black
    .array-data 4
        0x3e60
        0x44a8
        0x4e0b
        0x5a91
        0x60d1
        0x63f2
        0x6712
        0x6d52
        0x76b5
        0x79d4
        0x7cf5
        0x8977
        0x8c98
        0x8fb8
        0x92d7
        0x9c35
        0xa274
        0xa8b0
        0xaee9
        0xaee7
        0xb1ec
        0xb51f
        0xb831
        0xb835
    .end array-data
    :cream_pts
    .array-data 4
        0x2d568
        0x2e1dc
        0x2e4e4
        0x2e4f8
        0x2e53e
        0x2e552
        0x2e566
        0x2e57a
        0x2e64c
        0x2e660
        0x2e674
        0x2e688
        0x2e69c
        0x2e6b0
        0x2e6c4
        0x2e6d8
        0x2e6ec
        0x2e700
        0x2e714
        0x2e728
        0x2e73c
        0x2e750
        0x2e781
        0x2e795
    .end array-data
    :blue_pts
    .array-data 4
        0x31426
        0x323c9
        0x3305d
        0x31907
        0x31ea3
        0x321fd
        0x32558
        0x328e7
        0x32e57
        0x331c7
        0x37839
        0x37e63
        0x3848f
        0x38abb
        0x37607
        0x37963
        0x37cbf
        0x3801b
        0x385bb
        0x38917
        0x38c73
        0x3a249
        0x3a889
        0x3aec9
        0x3b50c
        0x3bb53
        0x3c19d
        0x3c7ea
        0x3ce39
        0x3d489
        0x3dadb
        0x3e12d
    .end array-data
    :pts_BC
    .array-data 4
        0x4236
        0x54f8
        0x429a
        0x45a1
        0x45df
        0x48e6
        0x4bed
        0x4c2b
        0x4f32
        0x5239
        0x5277
        0x557e
        0x5885
        0x5b8c
        0x5bca
        0x5ed1
        0x61d8
        0x6216
        0x651d
        0x6824
        0x6b2b
        0x6b69
        0x6e70
        0x7177
    .end array-data
    :pts_BD
    .array-data 4
        0x2c59
        0x2fbb
        0x3013
        0x32e6
        0x3bf9
        0x3c51
        0x581c
        0x617f
        0x67ef
        0x777a
        0x77d2
        0x7aa5
        0x7afd
        0x80f3
        0x814b
        0x841e
    .end array-data
    :pts_SC
    .array-data 4
        0xf0a7
        0xf3c7
        0xf6e7
        0xfa07
        0xf0ce
        0xf3f0
        0xf711
        0xfa32
        0xf0ad
        0xf0b4
        0xf0bb
        0xf0c2
    .end array-data
    :pts_SD
    .array-data 4
        0xdde2
        0xea7b
        0xed87
        0xed9b
        0xedaf
        0x10045
        0x10059
        0x1006d
    .end array-data
    :pts_PRETA
    .array-data 4
        0xed86
        0xed97
        0xeda8
        0xedb9
        0xedca
        0xeddb
        0xedec
        0xedfd
        0x11946
        0x11957
        0x11968
        0x11979
        0x1198a
        0x1199b
        0x119ac
        0x119bd
        0x14506
        0x14517
        0x14528
        0x14539
        0x1454a
        0x1455b
        0x1456c
        0x1457d
        0x170c6
        0x170d7
        0x170e8
        0x170f9
        0x1710a
        0x1711b
        0x1712c
        0x1713d
        0x19c86
        0x19c97
        0x19ca8
        0x19cb9
        0x19cca
        0x19cdb
        0x19cec
        0x19cfd
        0x1c846
        0x1c857
        0x1c868
        0x1c879
        0x1c88a
        0x1c89b
        0x1c8ac
        0x1c8bd
        0x1f406
        0x1f417
        0x1f428
        0x1f439
        0x1f44a
        0x1f45b
        0x1f46c
        0x1f47d
    .end array-data
.end method
