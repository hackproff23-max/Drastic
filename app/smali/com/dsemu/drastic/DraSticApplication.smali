.class public Lcom/dsemu/drastic/DraSticApplication;
.super Landroid/app/Application;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    invoke-static {p0}, Lcom/dsemu/drastic/CrashLog;->install(Landroid/content/Context;)V

    new-instance v0, Lcom/dsemu/drastic/AutoHd;
    invoke-direct {v0}, Lcom/dsemu/drastic/AutoHd;-><init>()V
    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/dsemu/drastic/filesystem/DraSticPathCache;->setAppContext(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/dsemu/drastic/Dual;->init(Landroid/content/Context;)V

    new-instance v0, Lcom/dsemu/drastic/FullScreen;
    invoke-direct {v0}, Lcom/dsemu/drastic/FullScreen;-><init>()V
    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method
