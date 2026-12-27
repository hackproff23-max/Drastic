.class public Lcom/dsemu/drastic/AutoHd;
.super Ljava/lang/Object;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Ljava/lang/Runnable;

.field private h:Landroid/os/Handler;
.field private p:Landroid/content/SharedPreferences;
.field private b:Landroid/widget/TextView;
.field private act:Landroid/app/Activity;
.field private a:[I
.field private c:[I
.field private sig:Ljava/lang/String;

.method public constructor <init>()V
    .locals 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    new-instance v0, Landroid/os/Handler;
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/dsemu/drastic/AutoHd;->h:Landroid/os/Handler;
    const v1, 0xc000
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/dsemu/drastic/AutoHd;->a:[I
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/dsemu/drastic/AutoHd;->c:[I
    return-void
.end method

.method private static cells(Ljava/lang/StringBuilder;[I)V
    .locals 9
    const/4 v0, 0x0
    :cell
    const/4 v1, 0x0
    const/4 v2, 0x0
    :s
    rem-int/lit8 v3, v0, 0x8
    mul-int/lit8 v3, v3, 0x20
    rem-int/lit8 v4, v2, 0x4
    mul-int/lit8 v4, v4, 0x8
    add-int/2addr v3, v4
    div-int/lit8 v5, v0, 0x8
    mul-int/lit8 v5, v5, 0x20
    div-int/lit8 v6, v2, 0x4
    mul-int/lit8 v6, v6, 0x8
    add-int/2addr v5, v6
    mul-int/lit16 v5, v5, 0x100
    add-int/2addr v5, v3
    aget v5, p1, v5
    and-int/lit16 v6, v5, 0xff
    add-int/2addr v1, v6
    shr-int/lit8 v6, v5, 0x8
    and-int/lit16 v6, v6, 0xff
    add-int/2addr v1, v6
    shr-int/lit8 v6, v5, 0x10
    and-int/lit16 v6, v6, 0xff
    add-int/2addr v1, v6
    add-int/lit8 v2, v2, 0x1
    const/16 v7, 0x10
    if-lt v2, v7, :s
    div-int/lit16 v1, v1, 0x180
    add-int/lit8 v1, v1, 0x41
    int-to-char v1, v1
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v0, v0, 0x1
    const/16 v7, 0x30
    if-lt v0, v7, :cell
    return-void
.end method

.method private match()Ljava/lang/String;
    .locals 8
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->p:Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    :next
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :none
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const/4 v2, 0x0
    const/4 v3, 0x0
    :i
    iget-object v4, p0, Lcom/dsemu/drastic/AutoHd;->sig:Ljava/lang/String;
    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C
    move-result v4
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C
    move-result v5
    sub-int/2addr v4, v5
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I
    move-result v4
    const/4 v5, 0x2
    if-gt v4, v5, :skip
    add-int/lit8 v3, v3, 0x1
    :skip
    add-int/lit8 v2, v2, 0x1
    const/16 v6, 0x60
    if-lt v2, v6, :i
    const/16 v6, 0x50
    if-lt v3, v6, :next
    return-object v1
    :none
    const/4 v1, 0x0
    return-object v1
.end method

.method private set(Z)V
    .locals 3
    sget-boolean v0, Lf0/h;->V0:Z
    if-eq v0, p1, :same
    sput-boolean p1, Lf0/h;->V0:Z
    invoke-static {}, Lf0/h;->n()J
    move-result-wide v0
    invoke-static {v0, v1}, Lcom/dsemu/drastic/DraSticJNI;->applyConfig(J)V
    :same
    return-void
.end method

.method public run()V
    .locals 4
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->a:[I
    iget-object v1, p0, Lcom/dsemu/drastic/AutoHd;->c:[I
    invoke-static {v0, v1}, Lcom/dsemu/drastic/DraSticJNI;->getScreenBuffers([I[I)V
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {v2, v0}, Lcom/dsemu/drastic/AutoHd;->cells(Ljava/lang/StringBuilder;[I)V
    invoke-static {v2, v1}, Lcom/dsemu/drastic/AutoHd;->cells(Ljava/lang/StringBuilder;[I)V
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/dsemu/drastic/AutoHd;->sig:Ljava/lang/String;
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->p:Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z
    move-result v0
    if-nez v0, :again
    invoke-direct {p0}, Lcom/dsemu/drastic/AutoHd;->match()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    if-eqz v0, :apply
    const/4 v1, 0x1
    :apply
    invoke-direct {p0, v1}, Lcom/dsemu/drastic/AutoHd;->set(Z)V
    :again
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->h:Landroid/os/Handler;
    const-wide/16 v1, 0x2bc
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method private say(Ljava/lang/String;)V
    .locals 2
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->act:Landroid/app/Activity;
    const/4 v1, 0x0
    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->sig:Ljava/lang/String;
    if-eqz v0, :end
    invoke-direct {p0}, Lcom/dsemu/drastic/AutoHd;->match()Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/dsemu/drastic/AutoHd;->p:Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    if-eqz v1, :add
    invoke-interface {v2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x0
    const-string v3, "HD desligado nesta tela"
    goto :save
    :add
    const/4 v1, 0x1
    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x1
    const-string v3, "HD salvo para esta tela"
    :save
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {p0, v0}, Lcom/dsemu/drastic/AutoHd;->set(Z)V
    invoke-direct {p0, v3}, Lcom/dsemu/drastic/AutoHd;->say(Ljava/lang/String;)V
    :end
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->p:Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    const-string v1, "Telas HD apagadas"
    invoke-direct {p0, v1}, Lcom/dsemu/drastic/AutoHd;->say(Ljava/lang/String;)V
    const/4 v1, 0x1
    return v1
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 5
    instance-of v0, p1, Lcom/dsemu/drastic/DraSticEmuActivity;
    if-eqz v0, :end
    iput-object p1, p0, Lcom/dsemu/drastic/AutoHd;->act:Landroid/app/Activity;
    const-string v0, "auto_hd"
    const/4 v1, 0x0
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    iput-object v0, p0, Lcom/dsemu/drastic/AutoHd;->p:Landroid/content/SharedPreferences;
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v1, " HD "
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const v1, -0x55000001
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    const/high16 v1, 0x55000000
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V
    const/16 v1, 0x14
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -0x2
    const/16 v4, 0x31
    invoke-direct {v2, v3, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/16 v3, 0x5a
    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual {p1, v0, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iput-object v0, p0, Lcom/dsemu/drastic/AutoHd;->b:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->h:Landroid/os/Handler;
    const-wide/16 v1, 0x5dc
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :end
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3
    instance-of v0, p1, Lcom/dsemu/drastic/DraSticEmuActivity;
    if-eqz v0, :end
    iget-object v0, p0, Lcom/dsemu/drastic/AutoHd;->h:Landroid/os/Handler;
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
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
