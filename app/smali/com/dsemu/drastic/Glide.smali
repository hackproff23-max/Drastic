.class public Lcom/dsemu/drastic/Glide;
.super Landroid/widget/LinearLayout;

.field private a:Landroid/view/View;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private find(Landroid/view/View;II)Landroid/view/View;
    .locals 6
    const/4 v0, 0x2
    new-array v0, v0, [I
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 v1, 0x0
    aget v2, v0, v1
    if-lt p2, v2, :no
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I
    move-result v3
    add-int/2addr v2, v3
    if-ge p2, v2, :no
    const/4 v2, 0x1
    aget v2, v0, v2
    if-lt p3, v2, :no
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I
    move-result v3
    add-int/2addr v2, v3
    if-ge p3, v2, :no
    const-string v2, "card"
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :kids
    return-object p1
    :kids
    instance-of v2, p1, Landroid/view/ViewGroup;
    if-eqz v2, :no
    check-cast p1, Landroid/view/ViewGroup;
    :loop
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    if-ge v1, v2, :no
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-direct {p0, v3, p2, p3}, Lcom/dsemu/drastic/Glide;->find(Landroid/view/View;II)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :next
    return-object v4
    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :no
    const/4 v0, 0x0
    return-object v0
.end method

.method private click(Landroid/view/View;)Z
    .locals 4
    instance-of v0, p1, Landroid/widget/CompoundButton;
    if-eqz v0, :plain
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z
    const/4 v0, 0x1
    return v0
    :plain
    invoke-virtual {p1}, Landroid/view/View;->callOnClick()Z
    move-result v0
    if-nez v0, :end
    instance-of v1, p1, Landroid/view/ViewGroup;
    if-eqz v1, :end
    check-cast p1, Landroid/view/ViewGroup;
    const/4 v1, 0x0
    :loop
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    if-ge v1, v2, :end
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-direct {p0, v3}, Lcom/dsemu/drastic/Glide;->click(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :end
    add-int/lit8 v1, v1, 0x1
    goto :loop
    :end
    return v0
.end method

.method private hit(Landroid/view/MotionEvent;)Landroid/view/View;
    .locals 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    float-to-int v1, v1
    invoke-direct {p0, p0, v0, v1}, Lcom/dsemu/drastic/Glide;->find(Landroid/view/View;II)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :no
    invoke-direct {p0, p1}, Lcom/dsemu/drastic/Glide;->hit(Landroid/view/MotionEvent;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :no
    const/4 v0, 0x1
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    invoke-direct {p0, p1}, Lcom/dsemu/drastic/Glide;->hit(Landroid/view/MotionEvent;)Landroid/view/View;
    move-result-object v1
    iget-object v2, p0, Lcom/dsemu/drastic/Glide;->a:Landroid/view/View;
    if-eqz v2, :fresh
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setPressed(Z)V
    :fresh
    const/4 v2, 0x0
    iput-object v2, p0, Lcom/dsemu/drastic/Glide;->a:Landroid/view/View;
    const/4 v2, 0x1
    const/4 v3, 0x3
    if-eq v0, v3, :end
    if-eqz v1, :end
    if-ne v0, v2, :press
    invoke-direct {p0, v1}, Lcom/dsemu/drastic/Glide;->click(Landroid/view/View;)Z
    goto :end
    :press
    invoke-virtual {v1, v2}, Landroid/view/View;->setPressed(Z)V
    iput-object v1, p0, Lcom/dsemu/drastic/Glide;->a:Landroid/view/View;
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J
    move-result-wide v3
    sub-long/2addr v0, v3
    const-wide/16 v3, 0x96
    cmp-long v0, v0, v3
    if-lez v0, :end
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    :end
    return v2
.end method
