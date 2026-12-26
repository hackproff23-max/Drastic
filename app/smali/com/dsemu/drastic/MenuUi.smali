.class public Lcom/dsemu/drastic/MenuUi;
.super Ljava/lang/Object;

.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;

.field private final a:Lcom/dsemu/drastic/DraSticActivity;
.field private final b:Landroid/widget/RelativeLayout;
.field private final c:[Landroid/widget/Button;

.method private constructor <init>(Lcom/dsemu/drastic/DraSticActivity;Landroid/widget/RelativeLayout;[Landroid/widget/Button;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/dsemu/drastic/MenuUi;->a:Lcom/dsemu/drastic/DraSticActivity;
    iput-object p2, p0, Lcom/dsemu/drastic/MenuUi;->b:Landroid/widget/RelativeLayout;
    iput-object p3, p0, Lcom/dsemu/drastic/MenuUi;->c:[Landroid/widget/Button;
    return-void
.end method

.method public static full(Landroid/app/Activity;)V
    .locals 4
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 0x400
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x1c
    if-lt v1, v2, :old
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
    const/4 v2, 0x1
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :old
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 0x1706
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    return-void
.end method

.method public static attach(Lcom/dsemu/drastic/DraSticActivity;Landroid/widget/RelativeLayout;[Landroid/widget/Button;)V
    .locals 4
    invoke-static {p0}, Lcom/dsemu/drastic/MenuUi;->full(Landroid/app/Activity;)V
    new-instance v0, Lcom/dsemu/drastic/MenuUi;
    invoke-direct {v0, p0, p1, p2}, Lcom/dsemu/drastic/MenuUi;-><init>(Lcom/dsemu/drastic/DraSticActivity;Landroid/widget/RelativeLayout;[Landroid/widget/Button;)V
    const/4 v1, 0x0
    :loop
    array-length v2, p2
    if-ge v1, v2, :done
    aget-object v3, p2, v1
    invoke-virtual {v3, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :done
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    if-nez v1, :end
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-virtual {p1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    :end
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 2
    sub-int v0, p4, p2
    sub-int v1, p8, p6
    if-ne v0, v1, :changed
    sub-int v0, p5, p3
    sub-int v1, p9, p7
    if-eq v0, v1, :end
    :changed
    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :end
    return-void
.end method

.method public run()V
    .locals 4
    iget-object v0, p0, Lcom/dsemu/drastic/MenuUi;->a:Lcom/dsemu/drastic/DraSticActivity;
    iget-object v1, p0, Lcom/dsemu/drastic/MenuUi;->b:Landroid/widget/RelativeLayout;
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I
    move-result v3
    invoke-static {v0, v1, v2, v3}, Lcom/dsemu/drastic/DraSticActivity;->menuPos(Lcom/dsemu/drastic/DraSticActivity;Landroid/widget/RelativeLayout;II)V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 12
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    float-to-int v2, v2
    iget-object v3, p0, Lcom/dsemu/drastic/MenuUi;->c:[Landroid/widget/Button;
    const/4 v4, 0x2
    new-array v4, v4, [I
    const/4 v5, 0x0
    const/4 v6, 0x0
    :loop
    array-length v7, v3
    if-ge v5, v7, :done
    aget-object v7, v3, v5
    invoke-virtual {v7, v4}, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 v8, 0x0
    invoke-virtual {v7}, Landroid/view/View;->isEnabled()Z
    move-result v9
    if-eqz v9, :set
    const/4 v9, 0x3
    if-eq v0, v9, :set
    const/4 v9, 0x0
    aget v9, v4, v9
    if-lt v1, v9, :set
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I
    move-result v10
    add-int/2addr v9, v10
    if-ge v1, v9, :set
    const/4 v9, 0x1
    aget v9, v4, v9
    if-lt v2, v9, :set
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I
    move-result v10
    add-int/2addr v9, v10
    if-ge v2, v9, :set
    const/4 v8, 0x1
    move-object v6, v7
    :set
    const/4 v9, 0x1
    if-ne v0, v9, :press
    const/4 v8, 0x0
    :press
    invoke-virtual {v7, v8}, Landroid/view/View;->setPressed(Z)V
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :done
    const/4 v9, 0x1
    if-ne v0, v9, :end
    if-eqz v6, :end
    invoke-virtual {v6}, Landroid/view/View;->performClick()Z
    :end
    const/4 v0, 0x1
    return v0
.end method
