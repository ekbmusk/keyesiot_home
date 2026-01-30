.class public Lcom/keyestudio/keyesiothome/device;
.super Landroid/widget/BaseAdapter;
.source "device.java"


# instance fields
.field private final activity:Lcom/keyestudio/keyesiothome/MainActivity;

.field private context:Landroid/content/Context;

.field private deviceArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/keyestudio/keyesiothome/device;->deviceArrayList:Ljava/util/ArrayList;

    .line 18
    iput-object p2, p0, Lcom/keyestudio/keyesiothome/device;->context:Landroid/content/Context;

    .line 19
    check-cast p2, Lcom/keyestudio/keyesiothome/MainActivity;

    iput-object p2, p0, Lcom/keyestudio/keyesiothome/device;->activity:Lcom/keyestudio/keyesiothome/MainActivity;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method
