.class public final synthetic Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/keyestudio/keyesiothome/MainActivity;

.field public final synthetic f$1:Ljava/io/IOException;

.field public final synthetic f$2:Landroid/widget/CompoundButton;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/keyestudio/keyesiothome/MainActivity;Ljava/io/IOException;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/keyestudio/keyesiothome/MainActivity;

    iput-object p2, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$1:Ljava/io/IOException;

    iput-object p3, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$2:Landroid/widget/CompoundButton;

    iput-boolean p4, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/keyestudio/keyesiothome/MainActivity;

    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$1:Ljava/io/IOException;

    iget-object v2, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$2:Landroid/widget/CompoundButton;

    iget-boolean v3, p0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/keyestudio/keyesiothome/MainActivity;->lambda$wifi_sfx1$2$com-keyestudio-keyesiothome-MainActivity(Ljava/io/IOException;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
