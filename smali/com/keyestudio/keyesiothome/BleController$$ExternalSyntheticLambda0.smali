.class public final synthetic Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/keyestudio/keyesiothome/BleController;


# direct methods
.method public synthetic constructor <init>(Lcom/keyestudio/keyesiothome/BleController;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda0;->f$0:Lcom/keyestudio/keyesiothome/BleController;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/BleController$$ExternalSyntheticLambda0;->f$0:Lcom/keyestudio/keyesiothome/BleController;

    invoke-virtual {v0, p1, p2}, Lcom/keyestudio/keyesiothome/BleController;->lambda$setupReturnButton$3$com-keyestudio-keyesiothome-BleController(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
