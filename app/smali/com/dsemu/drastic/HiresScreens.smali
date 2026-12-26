.class public Lcom/dsemu/drastic/HiresScreens;
.super Landroid/widget/LinearLayout;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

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
    invoke-direct {p0}, Lcom/dsemu/drastic/HiresScreens;->show()V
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
    invoke-direct {p0}, Lcom/dsemu/drastic/HiresScreens;->forGame()Z
    move-result v0
    invoke-static {v0}, Lcom/dsemu/drastic/Dual;->currentHires(Z)Ljava/lang/String;
    move-result-object v0
    const-string v1, "Ambas as telas"
    const-string v2, "normal"
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :touch
    const-string v1, "Tela normal"
    :touch
    const-string v2, "toque"
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :set
    const-string v1, "Tela de toque"
    :set
    const-string v0, "\n"
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {}, Lcom/dsemu/drastic/Dual;->info()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const/4 v0, 0x1
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    const/4 v0, 0x3
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0x0
    const-string v2, "Ambas as telas"
    aput-object v2, v0, v1
    const/4 v1, 0x1
    const-string v2, "Tela normal"
    aput-object v2, v0, v1
    const/4 v1, 0x2
    const-string v2, "Tela de toque"
    aput-object v2, v0, v1
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Telas com 3D em alta"
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1, v0, p0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    const-string v0, ""
    const/4 v1, 0x1
    if-ne p2, v1, :two
    const-string v0, "normal"
    :two
    const/4 v1, 0x2
    if-ne p2, v1, :save
    const-string v0, "toque"
    :save
    invoke-direct {p0}, Lcom/dsemu/drastic/HiresScreens;->forGame()Z
    move-result v1
    invoke-static {v1, v0}, Lcom/dsemu/drastic/Dual;->saveHires(ZLjava/lang/String;)V
    invoke-direct {p0}, Lcom/dsemu/drastic/HiresScreens;->show()V
    return-void
.end method
