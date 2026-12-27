.class public Lcom/dsemu/drastic/AutoHd;
.super Ljava/lang/Object;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Landroid/view/View$OnClickListener;

.field private b:Landroid/widget/TextView;
.field private act:Landroid/app/Activity;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->act:Landroid/app/Activity;
    check-cast v0, Lcom/dsemu/drastic/DraSticEmuActivity;
    invoke-static {v0}, Lcom/dsemu/drastic/DraSticEmuActivity;->a(Lcom/dsemu/drastic/DraSticEmuActivity;)Lcom/dsemu/drastic/DraSticGlView;
    move-result-object v0
    invoke-virtual {v0}, Lcom/dsemu/drastic/DraSticGlView;->onPause()V
    sget-boolean v1, Lf0/h;->V0:Z
    xor-int/lit8 v1, v1, 0x1
    sput-boolean v1, Lf0/h;->V0:Z
    invoke-static {}, Lf0/h;->n()J
    move-result-wide v2
    invoke-static {v2, v3}, Lcom/dsemu/drastic/DraSticJNI;->applyConfig(J)V
    invoke-virtual {v0}, Lcom/dsemu/drastic/DraSticGlView;->onResume()V
    check-cast p1, Landroid/widget/TextView;
    invoke-direct {p0, p1}, Lcom/dsemu/drastic/AutoHd;->paint(Landroid/widget/TextView;)V
    return-void
.end method

.method private paint(Landroid/widget/TextView;)V
    .locals 4
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/high16 v1, 0x41f00000
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/4 v1, 0x3
    const v2, -0x66000001
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    const v2, 0x55808080
    const v3, -0x55000001
    sget-boolean v1, Lf0/h;->V0:Z
    if-eqz v1, :off
    const v2, -0x66333334
    const v3, -0xbbbbbc
    :off
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 5
    invoke-static {p1}, Lcom/dsemu/drastic/AutoSave;->resume(Landroid/app/Activity;)V
    invoke-static {p1}, Lcom/dsemu/drastic/Analog;->editor(Landroid/app/Activity;)V
    instance-of v0, p1, Lcom/dsemu/drastic/DraSticEmuActivity;
    if-eqz v0, :end
    iput-object p1, p0, Lcom/dsemu/drastic/AutoHd;->act:Landroid/app/Activity;
    invoke-static {p1}, Lcom/dsemu/drastic/Analog;->attach(Landroid/app/Activity;)V
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v1, "HD"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    invoke-direct {p0, v0}, Lcom/dsemu/drastic/AutoHd;->paint(Landroid/widget/TextView;)V
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v3, 0x96
    const/16 v1, 0x3c
    const/16 v4, 0x31
    invoke-direct {v2, v3, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/16 v3, 0x8
    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {p1, v0, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iput-object v0, p0, Lcom/dsemu/drastic/AutoHd;->b:Landroid/widget/TextView;
    invoke-static {p1, v0}, Lcom/dsemu/drastic/HdIcone;->start(Landroid/app/Activity;Landroid/view/View;)V
    :end
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3
    invoke-static {p1}, Lcom/dsemu/drastic/AutoSave;->pause(Landroid/app/Activity;)V
    instance-of v0, p1, Lcom/dsemu/drastic/DraSticEmuActivity;
    if-eqz v0, :end
    iget-object v1, p0, Lcom/dsemu/drastic/AutoHd;->b:Landroid/widget/TextView;
    if-eqz v1, :end
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/view/ViewGroup;
    if-eqz v2, :end
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :end
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0
    return-void
.end method
