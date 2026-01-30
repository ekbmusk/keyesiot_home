.class public final synthetic Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/keyestudio/keyesiothome/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/widget/CompoundButton;


# direct methods
.method public synthetic constructor <init>(Lcom/keyestudio/keyesiothome/MainActivity;ZLandroid/widget/CompoundButton;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/keyestudio/keyesiothome/MainActivity;

    iput-boolean p2, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;->f$1:Z

    iput-object p3, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;->f$2:Landroid/widget/CompoundButton;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/keyestudio/keyesiothome/MainActivity;

    iget-boolean v1, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;->f$1:Z

    iget-object v2, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;->f$2:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity;->lambda$wifi_sfx1$3$com-keyestudio-keyesiothome-MainActivity(ZLandroid/widget/CompoundButton;)V

    return-void
.end method
