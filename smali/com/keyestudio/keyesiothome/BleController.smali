.class public Lcom/keyestudio/keyesiothome/BleController;
.super Ljava/lang/Object;
.source "BleController.java"


# instance fields
.field private final bleLayout:Landroid/view/View;

.field private final modeLayout:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/keyestudio/keyesiothome/BleController;->bleLayout:Landroid/view/View;

    .line 12
    iput-object p2, p0, Lcom/keyestudio/keyesiothome/BleController;->modeLayout:Landroid/view/View;

    .line 13
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/BleController;->initViews()V

    return-void
.end method

.method private handleTouchEvent(Landroid/view/View;Landroid/view/MotionEvent;ILjava/lang/Runnable;)V
    .locals 2

    .line 42
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 43
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 45
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 46
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 47
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method private initViews()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/BleController;->setupSelectButton()V

    .line 18
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/BleController;->setupReturnButton()V

    return-void
.end method

.method private setupReturnButton()V
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/BleController;->bleLayout:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->ble_return:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda0;-><init>(Lcom/keyestudio/keyesiothome/BleController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private setupSelectButton()V
    .locals 2

    .line 22
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/BleController;->modeLayout:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->ble_select:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda3;-><init>(Lcom/keyestudio/keyesiothome/BleController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$setupReturnButton$2$com-keyestudio-keyesiothome-BleController()V
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/BleController;->modeLayout:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 35
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/BleController;->bleLayout:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$setupReturnButton$3$com-keyestudio-keyesiothome-BleController(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 33
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->ble_return:I

    new-instance v1, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda1;-><init>(Lcom/keyestudio/keyesiothome/BleController;)V

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/keyestudio/keyesiothome/BleController;->handleTouchEvent(Landroid/view/View;Landroid/view/MotionEvent;ILjava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$setupSelectButton$0$com-keyestudio-keyesiothome-BleController()V
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/BleController;->modeLayout:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 25
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/BleController;->bleLayout:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$setupSelectButton$1$com-keyestudio-keyesiothome-BleController(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 23
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->ble_select:I

    new-instance v1, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda2;-><init>(Lcom/keyestudio/keyesiothome/BleController;)V

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/keyestudio/keyesiothome/BleController;->handleTouchEvent(Landroid/view/View;Landroid/view/MotionEvent;ILjava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method
