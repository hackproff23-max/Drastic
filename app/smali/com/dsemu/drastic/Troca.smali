.class public Lcom/dsemu/drastic/Troca;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;

.field private static one:Z
.field private static b:Landroid/view/View;
.field private final a:Lcom/dsemu/drastic/DraSticEmuActivity;

.method private constructor <init>(Lcom/dsemu/drastic/DraSticEmuActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/dsemu/drastic/Troca;->a:Lcom/dsemu/drastic/DraSticEmuActivity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lcom/dsemu/drastic/Troca;->a:Lcom/dsemu/drastic/DraSticEmuActivity;
    invoke-static {v0}, Lcom/dsemu/drastic/DraSticEmuActivity;->a(Lcom/dsemu/drastic/DraSticEmuActivity;)Lcom/dsemu/drastic/DraSticGlView;
    move-result-object v0
    invoke-virtual {v0}, Lcom/dsemu/drastic/DraSticGlView;->t()V
    return-void
.end method

.method public static add(Landroid/app/Activity;)V
    .locals 5
    check-cast p0, Lcom/dsemu/drastic/DraSticEmuActivity;
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v1, "\u21c5"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/high16 v2, 0x41f00000
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const v2, 0x55808080
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/4 v2, 0x3
    const v3, -0x66000001
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    new-instance v1, Lcom/dsemu/drastic/Troca;
    invoke-direct {v1, p0}, Lcom/dsemu/drastic/Troca;-><init>(Lcom/dsemu/drastic/DraSticEmuActivity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    const/4 v1, 0x0
    sput-boolean v1, Lcom/dsemu/drastic/Troca;->one:Z
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x96
    const/16 v3, 0x3c
    const/16 v4, 0x31
    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/16 v2, 0x8
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    const/16 v2, 0x162
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    sput-object v0, Lcom/dsemu/drastic/Troca;->b:Landroid/view/View;
    return-void
.end method

.method public static remove()V
    .locals 2
    sget-object v0, Lcom/dsemu/drastic/Troca;->b:Landroid/view/View;
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    if-eqz v1, :end
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :end
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 3
    iget-object v0, p0, Lcom/dsemu/drastic/Troca;->a:Lcom/dsemu/drastic/DraSticEmuActivity;
    invoke-static {v0}, Lcom/dsemu/drastic/DraSticEmuActivity;->a(Lcom/dsemu/drastic/DraSticEmuActivity;)Lcom/dsemu/drastic/DraSticGlView;
    move-result-object v1
    sget-boolean v2, Lcom/dsemu/drastic/Troca;->one:Z
    xor-int/lit8 v2, v2, 0x1
    sput-boolean v2, Lcom/dsemu/drastic/Troca;->one:Z
    if-eqz v2, :back
    const/4 v0, 0x3
    goto :set
    :back
    invoke-static {v0}, Lf0/h;->o(Landroid/content/Context;)I
    move-result v0
    :set
    invoke-virtual {v1, v0}, Lcom/dsemu/drastic/DraSticGlView;->setScreenLayout(I)V
    const/4 v0, 0x1
    return v0
.end method
