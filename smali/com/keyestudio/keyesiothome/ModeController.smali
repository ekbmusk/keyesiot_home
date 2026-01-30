.class public Lcom/keyestudio/keyesiothome/ModeController;
.super Ljava/lang/Object;
.source "ModeController.java"


# instance fields
.field private btnSwitch:Landroid/widget/Button;

.field private ivIndicator:Landroid/widget/ImageView;

.field private final modeView:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgetmodeView(Lcom/keyestudio/keyesiothome/ModeController;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/keyestudio/keyesiothome/ModeController;->modeView:Landroid/view/View;

    return-object p0
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/keyestudio/keyesiothome/ModeController;->modeView:Landroid/view/View;

    .line 15
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/ModeController;->initViews()V

    .line 16
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/ModeController;->ble_s1()V

    .line 17
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/ModeController;->wifi_s1()V

    return-void
.end method

.method private ble_s1()V
    .locals 2

    .line 29
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/ModeController;->modeView:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->ble_select:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/ModeController$1;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/ModeController$1;-><init>(Lcom/keyestudio/keyesiothome/ModeController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private initViews()V
    .locals 0

    return-void
.end method

.method private wifi_s1()V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/ModeController;->modeView:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->wifi_select:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/ModeController$2;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/ModeController$2;-><init>(Lcom/keyestudio/keyesiothome/ModeController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method public hide()V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/ModeController;->modeView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public show()V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/ModeController;->modeView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
