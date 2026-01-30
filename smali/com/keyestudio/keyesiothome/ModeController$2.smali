.class Lcom/keyestudio/keyesiothome/ModeController$2;
.super Ljava/lang/Object;
.source "ModeController.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/keyestudio/keyesiothome/ModeController;->wifi_s1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/keyestudio/keyesiothome/ModeController;


# direct methods
.method constructor <init>(Lcom/keyestudio/keyesiothome/ModeController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/keyestudio/keyesiothome/ModeController$2;->this$0:Lcom/keyestudio/keyesiothome/ModeController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 56
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    .line 58
    iget-object p1, p0, Lcom/keyestudio/keyesiothome/ModeController$2;->this$0:Lcom/keyestudio/keyesiothome/ModeController;

    invoke-static {p1}, Lcom/keyestudio/keyesiothome/ModeController;->-$$Nest$fgetmodeView(Lcom/keyestudio/keyesiothome/ModeController;)Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/keyestudio/keyesiothome/R$id;->wifi_select:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 59
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 61
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-ne p1, p2, :cond_1

    .line 63
    iget-object p1, p0, Lcom/keyestudio/keyesiothome/ModeController$2;->this$0:Lcom/keyestudio/keyesiothome/ModeController;

    invoke-static {p1}, Lcom/keyestudio/keyesiothome/ModeController;->-$$Nest$fgetmodeView(Lcom/keyestudio/keyesiothome/ModeController;)Landroid/view/View;

    move-result-object p1

    sget p2, Lcom/keyestudio/keyesiothome/R$id;->wifi_select:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 64
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 65
    iget-object p1, p0, Lcom/keyestudio/keyesiothome/ModeController$2;->this$0:Lcom/keyestudio/keyesiothome/ModeController;

    invoke-static {p1}, Lcom/keyestudio/keyesiothome/ModeController;->-$$Nest$fgetmodeView(Lcom/keyestudio/keyesiothome/ModeController;)Landroid/view/View;

    move-result-object p1

    sget p2, Lcom/keyestudio/keyesiothome/R$id;->mode_layout:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    .line 66
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 67
    iget-object p1, p0, Lcom/keyestudio/keyesiothome/ModeController$2;->this$0:Lcom/keyestudio/keyesiothome/ModeController;

    invoke-static {p1}, Lcom/keyestudio/keyesiothome/ModeController;->-$$Nest$fgetmodeView(Lcom/keyestudio/keyesiothome/ModeController;)Landroid/view/View;

    move-result-object p1

    sget p2, Lcom/keyestudio/keyesiothome/R$id;->wifi_layout:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 68
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return v0
.end method
