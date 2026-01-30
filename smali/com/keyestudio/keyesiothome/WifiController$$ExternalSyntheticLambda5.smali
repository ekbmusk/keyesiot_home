.class public final synthetic Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/keyestudio/keyesiothome/WifiController;

.field public final synthetic f$1:[I


# direct methods
.method public synthetic constructor <init>(Lcom/keyestudio/keyesiothome/WifiController;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda5;->f$0:Lcom/keyestudio/keyesiothome/WifiController;

    iput-object p2, p0, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda5;->f$1:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda5;->f$0:Lcom/keyestudio/keyesiothome/WifiController;

    iget-object v1, p0, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda5;->f$1:[I

    invoke-virtual {v0, v1}, Lcom/keyestudio/keyesiothome/WifiController;->lambda$updateUI$5$com-keyestudio-keyesiothome-WifiController([I)V

    return-void
.end method
