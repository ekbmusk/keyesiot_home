.class public final synthetic Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/keyestudio/keyesiothome/MainActivity;

.field public final synthetic f$1:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/widget/Button;

.field public final synthetic f$5:I

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lcom/keyestudio/keyesiothome/MainActivity;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/keyestudio/keyesiothome/MainActivity;

    iput-object p2, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$1:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    iput-object p3, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$4:Landroid/widget/Button;

    iput p6, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$5:I

    iput p7, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$6:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/keyestudio/keyesiothome/MainActivity;

    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$1:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    iget-object v2, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$4:Landroid/widget/Button;

    iget v5, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$5:I

    iget v6, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;->f$6:I

    move-object v7, p1

    invoke-virtual/range {v0 .. v7}, Lcom/keyestudio/keyesiothome/MainActivity;->lambda$setupDeviceControl$12$com-keyestudio-keyesiothome-MainActivity(Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;IILandroid/view/View;)V

    return-void
.end method
