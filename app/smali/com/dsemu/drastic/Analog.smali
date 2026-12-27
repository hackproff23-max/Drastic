.class public Lcom/dsemu/drastic/Analog;
.super Landroid/view/View;
.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnClickListener;

.field private gl:Lcom/dsemu/drastic/DraSticGlView;
.field private btn:Landroid/widget/TextView;
.field private pref:Landroid/content/SharedPreferences;
.field private paint:Landroid/graphics/Paint;
.field private mask:I
.field private edit:Z
.field private kx:F
.field private ky:F
.field private ox:F
.field private oy:F

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/dsemu/drastic/Analog;->paint:Landroid/graphics/Paint;
    return-void
.end method

.method private static make(Landroid/app/Activity;)Lcom/dsemu/drastic/Analog;
    .locals 6
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    const-string v1, "analog"
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :novo
    const/4 v2, 0x0
    return-object v2

    :novo
    new-instance v2, Lcom/dsemu/drastic/Analog;
    invoke-direct {v2, p0}, Lcom/dsemu/drastic/Analog;-><init>(Landroid/content/Context;)V
    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    const/4 v3, 0x0
    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v3
    iput-object v3, v2, Lcom/dsemu/drastic/Analog;->pref:Landroid/content/SharedPreferences;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v5, 0xfa
    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-direct {v2}, Lcom/dsemu/drastic/Analog;->place()V
    return-object v2
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 2
    invoke-static {p0}, Lcom/dsemu/drastic/Analog;->make(Landroid/app/Activity;)Lcom/dsemu/drastic/Analog;
    move-result-object v0
    if-eqz v0, :end
    check-cast p0, Lcom/dsemu/drastic/DraSticEmuActivity;
    invoke-static {p0}, Lcom/dsemu/drastic/DraSticEmuActivity;->a(Lcom/dsemu/drastic/DraSticEmuActivity;)Lcom/dsemu/drastic/DraSticGlView;
    move-result-object v1
    iput-object v1, v0, Lcom/dsemu/drastic/Analog;->gl:Lcom/dsemu/drastic/DraSticGlView;
    invoke-virtual {v0}, Lcom/dsemu/drastic/Analog;->run()V
    :end
    return-void
.end method

# so age na tela "Layout do controle"
.method public static editor(Landroid/app/Activity;)V
    .locals 7
    instance-of v0, p0, Lcom/dsemu/drastic/ui/Customizer;
    if-eqz v0, :end
    invoke-static {p0}, Lcom/dsemu/drastic/Analog;->make(Landroid/app/Activity;)Lcom/dsemu/drastic/Analog;
    move-result-object v0
    if-eqz v0, :end
    const/4 v1, 0x1
    iput-boolean v1, v0, Lcom/dsemu/drastic/Analog;->edit:Z

    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const v2, -0x34000000
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V
    const/4 v2, -0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/16 v2, 0x18
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    iput-object v1, v0, Lcom/dsemu/drastic/Analog;->btn:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -0x2
    const/16 v4, 0x51
    invoke-direct {v2, v3, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/16 v3, 0x6e
    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/view/ViewGroup;
    invoke-virtual {v3, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {v0}, Lcom/dsemu/drastic/Analog;->label()V
    invoke-direct {v0}, Lcom/dsemu/drastic/Analog;->show()V
    :end
    return-void
.end method

.method private place()V
    .locals 4
    iget-object v0, p0, Lcom/dsemu/drastic/Analog;->pref:Landroid/content/SharedPreferences;
    const-string v1, "x"
    const/16 v2, 0x140
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {p0, v1}, Landroid/view/View;->setX(F)V
    const-string v1, "y"
    const/16 v2, 0x190
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {p0, v1}, Landroid/view/View;->setY(F)V
    return-void
.end method

.method private show()V
    .locals 2
    invoke-direct {p0}, Lcom/dsemu/drastic/Analog;->on()Z
    move-result v0
    const/4 v1, 0x4
    if-eqz v0, :set
    const/4 v1, 0x0
    :set
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method private on()Z
    .locals 3
    iget-object v0, p0, Lcom/dsemu/drastic/Analog;->pref:Landroid/content/SharedPreferences;
    const-string v1, "on"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method private label()V
    .locals 2
    invoke-direct {p0}, Lcom/dsemu/drastic/Analog;->on()Z
    move-result v0
    const-string v1, "Analógico: desligado"
    if-eqz v0, :set
    const-string v1, "Analógico: ligado"
    :set
    iget-object v0, p0, Lcom/dsemu/drastic/Analog;->btn:Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    iget-object v0, p0, Lcom/dsemu/drastic/Analog;->pref:Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-direct {p0}, Lcom/dsemu/drastic/Analog;->on()Z
    move-result v1
    xor-int/lit8 v1, v1, 0x1
    const-string v2, "on"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {p0}, Lcom/dsemu/drastic/Analog;->label()V
    invoke-direct {p0}, Lcom/dsemu/drastic/Analog;->show()V
    return-void
.end method

.method public run()V
    .locals 4
    iget-object v0, p0, Lcom/dsemu/drastic/Analog;->gl:Lcom/dsemu/drastic/DraSticGlView;
    invoke-static {v0}, Lcom/dsemu/drastic/DraSticGlView;->D(Lcom/dsemu/drastic/DraSticGlView;)Z
    move-result v0
    if-eqz v0, :jogo
    # menu circular aberto: esconde e solta as direcoes
    :escondido
    const/4 v1, 0x0
    invoke-direct {p0, v1}, Lcom/dsemu/drastic/Analog;->send(I)V
    const/4 v1, 0x4
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V
    goto :depois

    :jogo
    # modos 1 e 3 = botoes virtuais escondidos
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Lf0/h;->q(Landroid/content/Context;)I
    move-result v0
    const/4 v1, 0x1
    if-eq v0, v1, :escondido
    const/4 v1, 0x3
    if-eq v0, v1, :escondido
    invoke-direct {p0}, Lcom/dsemu/drastic/Analog;->place()V
    invoke-direct {p0}, Lcom/dsemu/drastic/Analog;->show()V

    :depois
    const-wide/16 v0, 0x64
    invoke-virtual {p0, p0, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

# bits: 1 cima, 2 direita, 4 baixo, 8 esquerda (botoes 12 a 15 do app)
.method private send(I)V
    .locals 6
    iget v0, p0, Lcom/dsemu/drastic/Analog;->mask:I
    xor-int/2addr v0, p1
    iget-object v1, p0, Lcom/dsemu/drastic/Analog;->gl:Lcom/dsemu/drastic/DraSticGlView;
    const/4 v2, 0x0
    :loop
    const/4 v3, 0x4
    if-ge v2, v3, :done
    const/4 v3, 0x1
    shl-int/2addr v3, v2
    and-int v4, v0, v3
    if-eqz v4, :next
    and-int v4, p1, v3
    const/4 v5, 0x0
    if-eqz v4, :call
    const/4 v5, 0x1
    :call
    add-int/lit8 v4, v2, 0xc
    invoke-virtual {v1, v4, v5}, Lcom/dsemu/drastic/DraSticGlView;->w0(IZ)V
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    iput p1, p0, Lcom/dsemu/drastic/Analog;->mask:I
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    iget-boolean v1, p0, Lcom/dsemu/drastic/Analog;->edit:Z
    if-eqz v1, :play
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    if-nez v0, :drag
    invoke-virtual {p0}, Landroid/view/View;->getX()F
    move-result v4
    sub-float v4, v2, v4
    iput v4, p0, Lcom/dsemu/drastic/Analog;->ox:F
    invoke-virtual {p0}, Landroid/view/View;->getY()F
    move-result v4
    sub-float v4, v3, v4
    iput v4, p0, Lcom/dsemu/drastic/Analog;->oy:F
    goto :yes
    :drag
    iget v4, p0, Lcom/dsemu/drastic/Analog;->ox:F
    sub-float/2addr v2, v4
    invoke-virtual {p0, v2}, Landroid/view/View;->setX(F)V
    iget v4, p0, Lcom/dsemu/drastic/Analog;->oy:F
    sub-float/2addr v3, v4
    invoke-virtual {p0, v3}, Landroid/view/View;->setY(F)V
    const/4 v4, 0x1
    if-ne v0, v4, :yes
    iget-object v4, p0, Lcom/dsemu/drastic/Analog;->pref:Landroid/content/SharedPreferences;
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    float-to-int v2, v2
    float-to-int v3, v3
    const-string v5, "x"
    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const-string v5, "y"
    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    goto :yes
    :play
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x1
    if-eq v0, v4, :apply
    const/4 v4, 0x3
    if-eq v0, v4, :apply
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v4
    int-to-float v4, v4
    const/high16 v5, 0x40000000
    div-float/2addr v4, v5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v2
    sub-float/2addr v2, v4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v3
    sub-float/2addr v3, v4
    mul-float v5, v2, v2
    mul-float v6, v3, v3
    add-float/2addr v5, v6
    float-to-double v5, v5
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v5
    double-to-float v5, v5
    # zona morta: 25% do raio
    const/high16 v6, 0x3e800000
    mul-float/2addr v6, v4
    cmpg-float v6, v5, v6
    if-lez v6, :knob
    # 0.38 = limite das 8 direcoes
    const v6, 0x3ec3ef15
    mul-float/2addr v6, v5
    neg-float v7, v6
    cmpg-float v8, v3, v7
    if-gez v8, :r
    or-int/lit8 v1, v1, 0x1
    :r
    cmpl-float v8, v2, v6
    if-lez v8, :d
    or-int/lit8 v1, v1, 0x2
    :d
    cmpl-float v8, v3, v6
    if-lez v8, :l
    or-int/lit8 v1, v1, 0x4
    :l
    cmpg-float v8, v2, v7
    if-gez v8, :knob
    or-int/lit8 v1, v1, 0x8
    :knob
    # limita a bolinha a metade do raio
    const/high16 v6, 0x3f000000
    mul-float/2addr v4, v6
    cmpg-float v6, v5, v4
    if-lez v6, :apply
    div-float/2addr v4, v5
    mul-float/2addr v2, v4
    mul-float/2addr v3, v4
    :apply
    iput v2, p0, Lcom/dsemu/drastic/Analog;->kx:F
    iput v3, p0, Lcom/dsemu/drastic/Analog;->ky:F
    invoke-direct {p0, v1}, Lcom/dsemu/drastic/Analog;->send(I)V
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :yes
    const/4 v0, 0x1
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5
    iget-object v0, p0, Lcom/dsemu/drastic/Analog;->paint:Landroid/graphics/Paint;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    const v2, 0x55ffffff
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V
    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    const v2, -0x55000001
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V
    iget v2, p0, Lcom/dsemu/drastic/Analog;->kx:F
    add-float/2addr v2, v1
    iget v3, p0, Lcom/dsemu/drastic/Analog;->ky:F
    add-float/2addr v3, v1
    const v4, 0x3ee66666
    mul-float/2addr v4, v1
    invoke-virtual {p1, v2, v3, v4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    return-void
.end method
