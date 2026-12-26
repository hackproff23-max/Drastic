.class public Lcom/dsemu/drastic/Dual;
.super Ljava/lang/Object;


.field private static ctx:Landroid/content/Context;
.field private static volatile touch:Ljava/lang/String;
.field private static volatile loaded:Ljava/lang/String;
.field private static game:Ljava/lang/Object;
.field private static key:Ljava/lang/String;
.field private static volatile read:Z
.field private static external:Z
.field private static a:I
.field private static b:I
.field private static normal:Ljava/lang/String;
.field private static volatile hires:Ljava/lang/String;
.field private static split:Z
.field private static dv:I
.field private static why:Ljava/lang/String;
.field private static e1:I
.field private static e2:I
.field private static sw:I
.field private static sh:I
.field private static x:I
.field private static y:I
.field private static w:I
.field private static h:I


.method public static init(Landroid/content/Context;)V
    .locals 0
    sput-object p0, Lcom/dsemu/drastic/Dual;->ctx:Landroid/content/Context;
    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3
    sget-object v0, Lcom/dsemu/drastic/Dual;->ctx:Landroid/content/Context;
    const-string v1, "dual_shader"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method private static refresh()V
    .locals 4
    sget-object v0, Lf0/h;->e:Lcom/dsemu/drastic/filesystem/b;
    sget-boolean v1, Lcom/dsemu/drastic/Dual;->read:Z
    if-eqz v1, :load
    sget-object v1, Lcom/dsemu/drastic/Dual;->game:Ljava/lang/Object;
    if-ne v0, v1, :load
    return-void

    :load
    sput-object v0, Lcom/dsemu/drastic/Dual;->game:Ljava/lang/Object;
    const/4 v1, 0x1
    sput-boolean v1, Lcom/dsemu/drastic/Dual;->read:Z
    const-string v1, "global"
    if-eqz v0, :have
    sget-object v2, Lcom/dsemu/drastic/Dual;->ctx:Landroid/content/Context;
    invoke-interface {v0, v2}, Lcom/dsemu/drastic/filesystem/b;->w(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1

    :have
    sput-object v1, Lcom/dsemu/drastic/Dual;->key:Ljava/lang/String;
    invoke-static {}, Lcom/dsemu/drastic/Dual;->prefs()Landroid/content/SharedPreferences;
    move-result-object v2
    const-string v0, "__global"
    const-string v3, ""
    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v3
    if-nez v3, :named
    const/4 v2, 0x0
    :named
    sput-object v2, Lcom/dsemu/drastic/Dual;->touch:Ljava/lang/String;
    const/4 v3, 0x1
    invoke-static {v3}, Lcom/dsemu/drastic/Dual;->readHires(Z)Ljava/lang/String;
    move-result-object v2
    sput-object v2, Lcom/dsemu/drastic/Dual;->hires:Ljava/lang/String;
    const/4 v3, 0x0
    sput-object v3, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;
    return-void
.end method

.method public static load(Ljava/lang/String;II)I
    .locals 1
    sput-object p0, Lcom/dsemu/drastic/Dual;->normal:Ljava/lang/String;
    sput p1, Lcom/dsemu/drastic/Dual;->a:I
    sput p2, Lcom/dsemu/drastic/Dual;->b:I
    const/4 v0, 0x0
    sput-object v0, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;
    invoke-static {p0, p1, p2}, Lcom/dsemu/drastic/DraSticJNI;->fxLoad(Ljava/lang/String;II)I
    move-result v0
    return v0
.end method

.method public static setup(IIIIII)V
    .locals 1
    sput p0, Lcom/dsemu/drastic/Dual;->sw:I
    sput p1, Lcom/dsemu/drastic/Dual;->sh:I
    sput p2, Lcom/dsemu/drastic/Dual;->x:I
    sput p3, Lcom/dsemu/drastic/Dual;->y:I
    sput p4, Lcom/dsemu/drastic/Dual;->w:I
    sput p5, Lcom/dsemu/drastic/Dual;->h:I
    const/4 v0, 0x0
    sput-object v0, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;
    invoke-static/range {p0 .. p5}, Lcom/dsemu/drastic/DraSticJNI;->fxSetup(IIIIII)V
    return-void
.end method

.method public static extLoad(Ljava/lang/String;II)I
    .locals 1
    const/4 v0, 0x1
    sput-boolean v0, Lcom/dsemu/drastic/Dual;->external:Z
    invoke-static {p0, p1, p2}, Lcom/dsemu/drastic/DraSticJNI;->extfxLoad(Ljava/lang/String;II)I
    move-result v0
    return v0
.end method

.method private static path(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    sget-object v1, Lcom/dsemu/drastic/filesystem/DraSticPathCache;->SYS_PREFIX:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, "shaders/"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, ".dfx"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# (re)carrega as duas shaders quando algo muda; true = desenhar cada tela separada
.method private static apply()Z
    .locals 10
    sget-object v0, Lcom/dsemu/drastic/Dual;->normal:Ljava/lang/String;
    if-nez v0, :start
    const/4 v0, 0x0
    return v0

    :start
    # v1 = tela a reduzir: 0 normal, 1 toque, -1 nenhuma
    const/4 v1, -0x1
    sget v2, Lcom/dsemu/drastic/Dual;->sw:I
    const/16 v3, 0x100
    if-le v2, v3, :key
    sget-object v2, Lcom/dsemu/drastic/Dual;->hires:Ljava/lang/String;
    const-string v3, "normal"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :check_touch
    const/4 v1, 0x1
    goto :key
    :check_touch
    const-string v3, "toque"
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :key
    const/4 v1, 0x0

    :key
    sget-object v2, Lcom/dsemu/drastic/Dual;->touch:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    sget-object v4, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :reload
    sget-boolean v0, Lcom/dsemu/drastic/Dual;->split:Z
    return v0

    :reload
    const/4 v9, -0x1
    sput v9, Lcom/dsemu/drastic/Dual;->dv:I
    const/4 v9, 0x0
    sput v9, Lcom/dsemu/drastic/Dual;->e1:I
    sput v9, Lcom/dsemu/drastic/Dual;->e2:I
    # v4 = arquivo da tela normal, v5 = arquivo da tela de toque
    move-object v4, v0
    move-object v5, v0
    if-eqz v2, :paths
    invoke-static {v2}, Lcom/dsemu/drastic/Dual;->path(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5

    :paths
    move-object v6, v5
    sget v7, Lcom/dsemu/drastic/Dual;->a:I
    sget v8, Lcom/dsemu/drastic/Dual;->b:I
    if-nez v1, :not_normal
    invoke-static {v4}, Lcom/dsemu/drastic/Dual;->variant(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-static {v9}, Lcom/dsemu/drastic/Dual;->note(Ljava/lang/String;)V
    if-eqz v9, :not_normal
    move-object v4, v9
    :not_normal
    const/4 v9, 0x1
    if-ne v1, v9, :load_fx
    invoke-static {v5}, Lcom/dsemu/drastic/Dual;->variant(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    invoke-static {v9}, Lcom/dsemu/drastic/Dual;->note(Ljava/lang/String;)V
    if-eqz v9, :load_fx
    move-object v5, v9

    :load_fx
    invoke-static {v4, v7, v8}, Lcom/dsemu/drastic/DraSticJNI;->fxLoad(Ljava/lang/String;II)I
    move-result v9
    sput v9, Lcom/dsemu/drastic/Dual;->e1:I
    if-eqz v9, :fx_ok
    invoke-static {v0, v7, v8}, Lcom/dsemu/drastic/DraSticJNI;->fxLoad(Ljava/lang/String;II)I
    :fx_ok
    invoke-static {}, Lcom/dsemu/drastic/Dual;->setupFx()V

    const/4 v9, 0x0
    if-nez v2, :yes
    if-ltz v1, :done
    :yes
    const/4 v9, 0x1
    invoke-static {v5, v7, v8}, Lcom/dsemu/drastic/DraSticJNI;->extfxLoad(Ljava/lang/String;II)I
    move-result v4
    sput v4, Lcom/dsemu/drastic/Dual;->e2:I
    if-eqz v4, :ext_ok
    invoke-static {v6, v7, v8}, Lcom/dsemu/drastic/DraSticJNI;->extfxLoad(Ljava/lang/String;II)I
    :ext_ok
    invoke-static {}, Lcom/dsemu/drastic/Dual;->setupExt()V

    :done
    sput-boolean v9, Lcom/dsemu/drastic/Dual;->split:Z
    sput-object v3, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;
    return v9
.end method

.method private static setupFx()V
    .locals 6
    sget v0, Lcom/dsemu/drastic/Dual;->sw:I
    sget v1, Lcom/dsemu/drastic/Dual;->sh:I
    sget v2, Lcom/dsemu/drastic/Dual;->x:I
    sget v3, Lcom/dsemu/drastic/Dual;->y:I
    sget v4, Lcom/dsemu/drastic/Dual;->w:I
    sget v5, Lcom/dsemu/drastic/Dual;->h:I
    invoke-static/range {v0 .. v5}, Lcom/dsemu/drastic/DraSticJNI;->fxSetup(IIIIII)V
    return-void
.end method

.method private static setupExt()V
    .locals 6
    sget v0, Lcom/dsemu/drastic/Dual;->sw:I
    sget v1, Lcom/dsemu/drastic/Dual;->sh:I
    sget v2, Lcom/dsemu/drastic/Dual;->x:I
    sget v3, Lcom/dsemu/drastic/Dual;->y:I
    sget v4, Lcom/dsemu/drastic/Dual;->w:I
    sget v5, Lcom/dsemu/drastic/Dual;->h:I
    invoke-static/range {v0 .. v5}, Lcom/dsemu/drastic/DraSticJNI;->extfxSetup(IIIIII)V
    return-void
.end method

.method private static read(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = { Ljava/io/IOException; }
    .end annotation

    const-string v0, "r"
    invoke-static {p0, v0}, Lcom/dsemu/drastic/filesystem/DraSticPathCache;->open(Ljava/lang/String;Ljava/lang/String;)Lcom/dsemu/drastic/filesystem/NativePathHandle;
    move-result-object v0

    iget v1, v0, Lcom/dsemu/drastic/filesystem/NativePathHandle;->fileFd:I
    if-ltz v1, :por_caminho
    invoke-static {v1}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;
    move-result-object v1
    new-instance v2, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;
    invoke-direct {v2, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    goto :ler

    :por_caminho
    iget-object v1, v0, Lcom/dsemu/drastic/filesystem/NativePathHandle;->filePath:Ljava/lang/String;
    new-instance v2, Ljava/io/FileInputStream;
    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    :ler
    new-instance v3, Ljava/io/ByteArrayOutputStream;
    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v4, 0x1000
    new-array v4, v4, [B

    :mais
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I
    move-result v5
    if-lez v5, :fim
    const/4 v0, 0x0
    invoke-virtual {v3, v4, v0, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :mais

    :fim
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    const-string v0, "ISO-8859-1"
    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = { Ljava/io/IOException; }
    .end annotation

    const-string v0, "w"
    invoke-static {p0, v0}, Lcom/dsemu/drastic/filesystem/DraSticPathCache;->open(Ljava/lang/String;Ljava/lang/String;)Lcom/dsemu/drastic/filesystem/NativePathHandle;
    move-result-object v0

    iget v1, v0, Lcom/dsemu/drastic/filesystem/NativePathHandle;->fileFd:I
    if-ltz v1, :por_caminho
    invoke-static {v1}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;
    move-result-object v1
    new-instance v2, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;
    invoke-direct {v2, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    goto :gravar

    :por_caminho
    iget-object v1, v0, Lcom/dsemu/drastic/filesystem/NativePathHandle;->filePath:Ljava/lang/String;
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    :gravar
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v1
    const-wide/16 v3, 0x0
    invoke-virtual {v1, v3, v4}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;
    const-string v1, "ISO-8859-1"
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v1
    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    return-void
.end method

.method private static find(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z
    move-result v1
    if-eqz v1, :none
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :none
    const/4 v0, 0x0
    return-object v0
.end method

# copia da shader que le a imagem na resolucao original; null se nao der para adaptar
.method private static variant(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    const/4 v0, 0x0
    :try_start
    invoke-static {p0}, Lcom/dsemu/drastic/Dual;->read(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1

    const-string v2, "(?m)^\\s*sampler:\\s*\\w+\\s*=\\s*0\\s*$"
    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v2
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z
    move-result v3
    if-eqz v3, :f_sampler
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z
    move-result v3
    if-nez v3, :f_sampler

    const-string v2, "(?m)^\\s*sampler:\\s*(\\w+)\\s*=\\s*0"
    invoke-static {v1, v2}, Lcom/dsemu/drastic/Dual;->find(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "(?m)^\\s*shader\\s*=\\s*(.*\\S)"
    invoke-static {v1, v3}, Lcom/dsemu/drastic/Dual;->find(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const/16 v4, 0x2f
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I
    move-result v5
    if-gez v5, :f_pasta

    invoke-virtual {p0, v4}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v4
    add-int/lit8 v4, v4, 0x1
    const/4 v5, 0x0
    invoke-virtual {p0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-static {v5}, Lcom/dsemu/drastic/Dual;->read(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "texture2D\\s*\\(\\s*"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "\\s*,"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const-string v7, "dsTex("
    invoke-virtual {v7, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const-string v8, ","
    invoke-virtual {v7, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :f_leitura

    const-string v5, "\\bu_texture_size\\b(?!\\s*;)"
    const-string v7, "(u_texture_size*vec4(2.0,2.0,0.5,0.5))"
    invoke-virtual {v6, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v5, "<fragment>"
    const-string v7, "<fragment>\n#define dsTex(s,c) texture2D(s,(floor((c)*vec2(256.0,192.0))+0.25)/vec2(256.0,192.0))\n"
    invoke-virtual {v6, v5, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6

    const-string v5, "nat_"
    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-static {v7, v6}, Lcom/dsemu/drastic/Dual;->write(Ljava/lang/String;Ljava/lang/String;)V
    const-string v2, "(?m)^(\\s*shader\\s*=\\s*)"
    const-string v3, "$1nat_"
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, ".nat"
    invoke-virtual {p0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2, v1}, Lcom/dsemu/drastic/Dual;->write(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, ""
    sput-object v1, Lcom/dsemu/drastic/Dual;->why:Ljava/lang/String;
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :erro
    return-object v2

    :erro
    move-exception v1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    goto :fail

    :f_sampler
    const-string v1, "sampler"
    goto :fail
    :f_pasta
    const-string v1, "shader em subpasta"
    goto :fail
    :f_leitura
    const-string v1, "sem leitura de textura"

    :fail
    sput-object v1, Lcom/dsemu/drastic/Dual;->why:Ljava/lang/String;
    return-object v0
.end method


.method private static cache()Ljava/lang/String;
    .locals 2
    sget-object v0, Lcom/dsemu/drastic/Dual;->ctx:Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v0
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# "", "normal" ou "toque"
.method private static readHires(Z)Ljava/lang/String;
    .locals 4
    invoke-static {}, Lcom/dsemu/drastic/Dual;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "__hires"
    const-string v2, ""
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz p0, :done
    sget-object v2, Lcom/dsemu/drastic/Dual;->key:Ljava/lang/String;
    const-string v3, "#hires"
    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    :done
    return-object v1
.end method

.method public static currentHires(Z)Ljava/lang/String;
    .locals 1
    const/4 v0, 0x0
    sput-boolean v0, Lcom/dsemu/drastic/Dual;->read:Z
    invoke-static {}, Lcom/dsemu/drastic/Dual;->refresh()V
    invoke-static {p0}, Lcom/dsemu/drastic/Dual;->readHires(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static saveHires(ZLjava/lang/String;)V
    .locals 3
    const-string v0, "__hires"
    if-eqz p0, :go
    sget-object v0, Lcom/dsemu/drastic/Dual;->key:Ljava/lang/String;
    const-string v1, "#hires"
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    :go
    invoke-static {}, Lcom/dsemu/drastic/Dual;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    const/4 v2, 0x0
    sput-boolean v2, Lcom/dsemu/drastic/Dual;->read:Z
    return-void
.end method

# tex1, tex2, first1, first2, offscreen, x1, y1, x2, y2, telasTrocadas
.method public static render(IIIIIIIIIZ)V
    .locals 12
    invoke-static {}, Lcom/dsemu/drastic/Dual;->refresh()V
    sget-boolean v11, Lcom/dsemu/drastic/Dual;->external:Z
    if-nez v11, :orig
    invoke-static {}, Lcom/dsemu/drastic/Dual;->apply()Z
    move-result v11
    if-eqz v11, :orig

    if-nez p9, :swapped

    move/from16 v0, p0
    const/4 v1, 0x0
    move/from16 v2, p2
    move/from16 v3, p3
    move/from16 v4, p4
    move/from16 v5, p5
    move/from16 v6, p6
    const/4 v7, 0x0
    const/4 v8, 0x0
    const/4 v9, 0x0
    invoke-static/range {v0 .. v9}, Lcom/dsemu/drastic/DraSticJNI;->fxRender(IIIIIIIIIZ)V
    move/from16 v0, p1
    if-eqz v0, :end
    const/4 v1, 0x1
    move/from16 v2, p3
    move/from16 v3, p4
    move/from16 v4, p7
    move/from16 v5, p8
    invoke-static/range {v0 .. v5}, Lcom/dsemu/drastic/DraSticJNI;->extfxRender(IIIIII)V
    return-void

    :swapped
    move/from16 v0, p0
    const/4 v1, 0x1
    move/from16 v2, p2
    move/from16 v3, p4
    move/from16 v4, p5
    move/from16 v5, p6
    invoke-static/range {v0 .. v5}, Lcom/dsemu/drastic/DraSticJNI;->extfxRender(IIIIII)V
    move/from16 v0, p1
    if-eqz v0, :end
    const/4 v1, 0x0
    move/from16 v2, p3
    move/from16 v3, p3
    move/from16 v4, p4
    move/from16 v5, p7
    move/from16 v6, p8
    const/4 v7, 0x0
    const/4 v8, 0x0
    const/4 v9, 0x0
    invoke-static/range {v0 .. v9}, Lcom/dsemu/drastic/DraSticJNI;->fxRender(IIIIIIIIIZ)V

    :end
    return-void

    :orig
    invoke-static/range {p0 .. p9}, Lcom/dsemu/drastic/DraSticJNI;->fxRender(IIIIIIIIIZ)V
    return-void
.end method

# valor mostrado nas configuracoes ("" = igual a tela normal)
.method public static current(Z)Ljava/lang/String;
    .locals 4
    const/4 v0, 0x0
    sput-boolean v0, Lcom/dsemu/drastic/Dual;->read:Z
    invoke-static {}, Lcom/dsemu/drastic/Dual;->refresh()V
    invoke-static {}, Lcom/dsemu/drastic/Dual;->prefs()Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "__global"
    const-string v2, ""
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz p0, :done
    sget-object v3, Lcom/dsemu/drastic/Dual;->key:Ljava/lang/String;
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    :done
    return-object v1
.end method

.method public static save(ZLjava/lang/String;)V
    .locals 3
    const-string v0, "__global"
    if-eqz p0, :go
    sget-object v0, Lcom/dsemu/drastic/Dual;->key:Ljava/lang/String;
    :go
    invoke-static {}, Lcom/dsemu/drastic/Dual;->prefs()Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    const/4 v2, 0x0
    sput-boolean v2, Lcom/dsemu/drastic/Dual;->read:Z
    return-void
.end method

.method private static note(Ljava/lang/String;)V
    .locals 1
    const/4 v0, 0x0
    if-eqz p0, :set
    const/4 v0, 0x1
    :set
    sput v0, Lcom/dsemu/drastic/Dual;->dv:I
    return-void
.end method

.method private static add(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    .locals 0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    return-void
.end method

# res: largura usada; adapt: 1 sim, 0 falhou, -1 nao tentou; erro: carga da shader
.method public static info()Ljava/lang/String;
    .locals 3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "res="
    sget v2, Lcom/dsemu/drastic/Dual;->sw:I
    invoke-static {v0, v1, v2}, Lcom/dsemu/drastic/Dual;->add(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    const-string v1, " adapt="
    sget v2, Lcom/dsemu/drastic/Dual;->dv:I
    invoke-static {v0, v1, v2}, Lcom/dsemu/drastic/Dual;->add(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    const-string v1, " erro="
    sget v2, Lcom/dsemu/drastic/Dual;->e1:I
    invoke-static {v0, v1, v2}, Lcom/dsemu/drastic/Dual;->add(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    const-string v1, "/"
    sget v2, Lcom/dsemu/drastic/Dual;->e2:I
    invoke-static {v0, v1, v2}, Lcom/dsemu/drastic/Dual;->add(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    const-string v1, " sep="
    sget-boolean v2, Lcom/dsemu/drastic/Dual;->split:Z
    invoke-static {v0, v1, v2}, Lcom/dsemu/drastic/Dual;->add(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    const-string v1, " ext="
    sget-boolean v2, Lcom/dsemu/drastic/Dual;->external:Z
    invoke-static {v0, v1, v2}, Lcom/dsemu/drastic/Dual;->add(Ljava/lang/StringBuilder;Ljava/lang/String;I)V
    sget-object v1, Lcom/dsemu/drastic/Dual;->why:Ljava/lang/String;
    if-eqz v1, :sem
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :sem
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
