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
    const/4 v3, 0x0
    sput-object v3, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;
    return-void
.end method

.method public static load(Ljava/lang/String;II)I
    .locals 1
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

.method private static reload(Ljava/lang/String;)V
    .locals 8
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
    sget v1, Lcom/dsemu/drastic/Dual;->a:I
    sget v2, Lcom/dsemu/drastic/Dual;->b:I
    invoke-static {v0, v1, v2}, Lcom/dsemu/drastic/DraSticJNI;->extfxLoad(Ljava/lang/String;II)I
    sget v0, Lcom/dsemu/drastic/Dual;->sw:I
    sget v1, Lcom/dsemu/drastic/Dual;->sh:I
    sget v2, Lcom/dsemu/drastic/Dual;->x:I
    sget v3, Lcom/dsemu/drastic/Dual;->y:I
    sget v4, Lcom/dsemu/drastic/Dual;->w:I
    sget v5, Lcom/dsemu/drastic/Dual;->h:I
    invoke-static/range {v0 .. v5}, Lcom/dsemu/drastic/DraSticJNI;->extfxSetup(IIIIII)V
    return-void
.end method

# tex1, tex2, first1, first2, offscreen, x1, y1, x2, y2, telasTrocadas
.method public static render(IIIIIIIIIZ)V
    .locals 12
    invoke-static {}, Lcom/dsemu/drastic/Dual;->refresh()V
    sget-object v10, Lcom/dsemu/drastic/Dual;->touch:Ljava/lang/String;
    sget-boolean v11, Lcom/dsemu/drastic/Dual;->external:Z
    if-nez v11, :orig
    if-eqz v10, :orig
    sget-object v11, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-nez v11, :ready
    invoke-static {v10}, Lcom/dsemu/drastic/Dual;->reload(Ljava/lang/String;)V
    sput-object v10, Lcom/dsemu/drastic/Dual;->loaded:Ljava/lang/String;

    :ready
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
