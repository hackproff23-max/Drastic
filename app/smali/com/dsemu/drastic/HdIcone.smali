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
    const/16 v1, 0x94
    const/16 v2, 0x56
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
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I
    move-result v1
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v2
    mul-int/lit16 v3, v1, 0x5a4
    div-int/lit16 v3, v3, 0x640
    mul-int/lit8 v4, v2, 0x24
    div-int/lit16 v4, v4, 0x2d0
    mul-int/lit16 v5, v1, 0x638
    div-int/lit16 v5, v5, 0x640
    mul-int/lit8 v6, v2, 0x7a
    div-int/lit16 v6, v6, 0x2d0
    new-instance v7, Landroid/graphics/Rect;
    invoke-direct {v7, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V
    iget-object v1, p0, Lcom/dsemu/drastic/HdIcone;->c:Landroid/graphics/Bitmap;
    iget-object v2, p0, Lcom/dsemu/drastic/HdIcone;->d:Landroid/os/Handler;
    invoke-static {v0, v7, v1, p0, v2}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Rect;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :fail
    return-void
    :fail
    const-wide/16 v0, 0x1f4
    invoke-direct {p0, v0, v1}, Lcom/dsemu/drastic/HdIcone;->again(J)V
    :stop
    return-void
.end method

.method private count([IZ)I
    .locals 7
    iget-object v0, p0, Lcom/dsemu/drastic/HdIcone;->c:Landroid/graphics/Bitmap;
    const/4 v1, 0x0
    const/4 v2, 0x0
    :loop
    array-length v3, p1
    if-ge v2, v3, :done
    aget v3, p1, v2
    rem-int/lit16 v4, v3, 0x94
    div-int/lit16 v5, v3, 0x94
    invoke-virtual {v0, v4, v5}, Landroid/graphics/Bitmap;->getPixel(II)I
    move-result v3
    shr-int/lit8 v3, v3, 0x8
    and-int/lit16 v3, v3, 0xff
    if-eqz p2, :dark
    const/16 v4, 0xc3
    if-le v3, v4, :next
    goto :hit
    :dark
    const/16 v4, 0x78
    if-ge v3, v4, :next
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
    const-wide/16 v0, 0x190
    if-nez p1, :wait
    const/16 v2, 0x28
    new-array v2, v2, [I
    fill-array-data v2, :white
    const/4 v3, 0x1
    invoke-direct {p0, v2, v3}, Lcom/dsemu/drastic/HdIcone;->count([IZ)I
    move-result v4
    const/16 v2, 0x18
    new-array v2, v2, [I
    fill-array-data v2, :black
    const/4 v5, 0x0
    invoke-direct {p0, v2, v5}, Lcom/dsemu/drastic/HdIcone;->count([IZ)I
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
    const-wide/16 v0, 0x4b0
    goto :wait
    :ok
    iput v5, p0, Lcom/dsemu/drastic/HdIcone;->e:I
    :wait
    invoke-direct {p0, v0, v1}, Lcom/dsemu/drastic/HdIcone;->again(J)V
    return-void
    :white
    .array-data 4
        0x177
        0x1e1
        0x1ea
        0x38e
        0x423
        0x4b6
        0x5ae
        0x610
        0x6a1
        0x705
        0x798
        0x82b
        0x861
        0x954
        0xa58
        0xb13
        0xc39
        0xccf
        0xdd1
        0xe67
        0xf1e
        0x1020
        0x10b6
        0x116e
        0x130a
        0x155a
        0x1683
        0x17ad
        0x1a14
        0x1b3c
        0x1d79
        0x1e3d
        0x1f66
        0x218d
        0x2340
        0x23dc
        0x2503
        0x26b5
        0x2996
        0x2bdd
    .end array-data
    :black
    .array-data 4
        0x219
        0x3e4
        0x763
        0xca2
        0xef3
        0x101c
        0x1145
        0x1301
        0x167e
        0x1838
        0x1963
        0x1d72
        0x1e9c
        0x1fc5
        0x217e
        0x24f2
        0x2740
        0x2988
        0x2b37
        0x2bc6
        0x2cb9
        0x2d72
        0x2f12
        0x2f1b
    .end array-data
.end method
