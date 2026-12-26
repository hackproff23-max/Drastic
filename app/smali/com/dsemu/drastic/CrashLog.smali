.class public Lcom/dsemu/drastic/CrashLog;
.super Ljava/lang/Object;
.implements Ljava/lang/Thread$UncaughtExceptionHandler;

.field private final dir:Ljava/io/File;
.field private final old:Ljava/lang/Thread$UncaughtExceptionHandler;

.method private constructor <init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/dsemu/drastic/CrashLog;->dir:Ljava/io/File;
    iput-object p2, p0, Lcom/dsemu/drastic/CrashLog;->old:Ljava/lang/Thread$UncaughtExceptionHandler;
    return-void
.end method

.method public static install(Landroid/content/Context;)V
    .locals 3
    const/4 v0, 0x0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    move-result-object v1
    new-instance v2, Lcom/dsemu/drastic/CrashLog;
    invoke-direct {v2, v0, v1}, Lcom/dsemu/drastic/CrashLog;-><init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    invoke-static {v2}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4
    :try_start
    new-instance v0, Ljava/io/File;
    iget-object v1, p0, Lcom/dsemu/drastic/CrashLog;->dir:Ljava/io/File;
    const-string v2, "crash.txt"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/io/PrintWriter;
    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/File;)V
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :done
    :done
    iget-object v3, p0, Lcom/dsemu/drastic/CrashLog;->old:Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v3, :end
    invoke-interface {v3, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :end
    return-void
.end method
