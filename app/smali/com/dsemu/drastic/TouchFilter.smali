.class public Lcom/dsemu/drastic/TouchFilter;
.super Landroid/widget/LinearLayout;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private items:[Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method protected onFinishInflate()V
    .locals 3
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V
    const/4 v0, 0x0
    :loop
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :done
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    add-int/lit8 v0, v0, 0x1
    goto :loop
    :done
    invoke-direct {p0}, Lcom/dsemu/drastic/TouchFilter;->show()V
    return-void
.end method

.method private forGame()Z
    .locals 2
    const-string v0, "fx_game"
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method private show()V
    .locals 3
    invoke-direct {p0}, Lcom/dsemu/drastic/TouchFilter;->forGame()Z
    move-result v0
    invoke-static {v0}, Lcom/dsemu/drastic/Dual;->current(Z)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :set
    const-string v0, "Igual \u00e0 tela normal"
    :set
    const/4 v1, 0x1
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    invoke-static {v1}, Lf0/h;->i(Landroid/content/Context;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    add-int/lit8 v3, v2, 0x1
    new-array v3, v3, [Ljava/lang/String;
    const/4 v4, 0x0
    const-string v5, "Igual \u00e0 tela normal"
    aput-object v5, v3, v4
    const/4 v5, 0x1
    invoke-static {v1, v4, v3, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iput-object v3, p0, Lcom/dsemu/drastic/TouchFilter;->items:[Ljava/lang/String;
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Filtro da tela de toque"
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1, v3, p0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    const-string v0, ""
    if-eqz p2, :save
    iget-object v0, p0, Lcom/dsemu/drastic/TouchFilter;->items:[Ljava/lang/String;
    aget-object v0, v0, p2
    :save
    invoke-direct {p0}, Lcom/dsemu/drastic/TouchFilter;->forGame()Z
    move-result v1
    invoke-static {v1, v0}, Lcom/dsemu/drastic/Dual;->save(ZLjava/lang/String;)V
    invoke-direct {p0}, Lcom/dsemu/drastic/TouchFilter;->show()V
    return-void
.end method
