.class public Lcom/dsemu/drastic/AutoSave;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private static atual:Lcom/dsemu/drastic/AutoSave;
.field private static handler:Landroid/os/Handler;

.field private act:Lcom/dsemu/drastic/DraSticEmuActivity;

.method private constructor <init>(Lcom/dsemu/drastic/DraSticEmuActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/dsemu/drastic/AutoSave;->act:Lcom/dsemu/drastic/DraSticEmuActivity;
    return-void
.end method

.method public static resume(Landroid/app/Activity;)V
    .locals 4
    instance-of v0, p0, Lcom/dsemu/drastic/DraSticEmuActivity;
    if-eqz v0, :fim
    invoke-static {p0}, Lcom/dsemu/drastic/AutoSave;->pause(Landroid/app/Activity;)V
    check-cast p0, Lcom/dsemu/drastic/DraSticEmuActivity;
    new-instance v0, Lcom/dsemu/drastic/AutoSave;
    invoke-direct {v0, p0}, Lcom/dsemu/drastic/AutoSave;-><init>(Lcom/dsemu/drastic/DraSticEmuActivity;)V
    sput-object v0, Lcom/dsemu/drastic/AutoSave;->atual:Lcom/dsemu/drastic/AutoSave;
    new-instance v1, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v1, Lcom/dsemu/drastic/AutoSave;->handler:Landroid/os/Handler;
    const-wide/16 v2, 0x1388
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :fim
    return-void
.end method

.method public static pause(Landroid/app/Activity;)V
    .locals 3
    instance-of v0, p0, Lcom/dsemu/drastic/DraSticEmuActivity;
    if-eqz v0, :fim
    sget-object v0, Lcom/dsemu/drastic/AutoSave;->atual:Lcom/dsemu/drastic/AutoSave;
    if-eqz v0, :fim
    sget-object v1, Lcom/dsemu/drastic/AutoSave;->handler:Landroid/os/Handler;
    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    const/4 v2, 0x0
    sput-object v2, Lcom/dsemu/drastic/AutoSave;->atual:Lcom/dsemu/drastic/AutoSave;
    :fim
    return-void
.end method

# a cada 5 s: so salva com "Autosave" ligado, jogo em foco e menu circular fechado
.method public run()V
    .locals 4
    sget-object v0, Lcom/dsemu/drastic/AutoSave;->atual:Lcom/dsemu/drastic/AutoSave;
    if-ne v0, p0, :fim

    sget v0, Lf0/h;->x:I
    const/4 v1, 0x1
    if-ne v0, v1, :depois
    iget-object v0, p0, Lcom/dsemu/drastic/AutoSave;->act:Lcom/dsemu/drastic/DraSticEmuActivity;
    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z
    move-result v1
    if-eqz v1, :depois
    invoke-static {v0}, Lcom/dsemu/drastic/DraSticEmuActivity;->a(Lcom/dsemu/drastic/DraSticEmuActivity;)Lcom/dsemu/drastic/DraSticGlView;
    move-result-object v0
    if-eqz v0, :depois
    invoke-static {v0}, Lcom/dsemu/drastic/DraSticGlView;->D(Lcom/dsemu/drastic/DraSticGlView;)Z
    move-result v0
    if-nez v0, :depois
    invoke-static {}, Lcom/dsemu/drastic/DraSticJNI;->isSaving()Z
    move-result v0
    if-nez v0, :depois
    const/16 v0, 0x9
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lcom/dsemu/drastic/DraSticJNI;->saveState(IZ)Z

    :depois
    sget-object v0, Lcom/dsemu/drastic/AutoSave;->handler:Landroid/os/Handler;
    const-wide/16 v1, 0x1388
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :fim
    return-void
.end method
