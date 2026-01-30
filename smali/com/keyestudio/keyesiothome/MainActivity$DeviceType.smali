.class final enum Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;
.super Ljava/lang/Enum;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/keyestudio/keyesiothome/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "DeviceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum BLACK:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum BLUE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum BUZZER:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum CYAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum DOOR:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum FAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum GREEN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum LED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum MUSIC:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum ORINGE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum PURPLE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum RED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum WHILTE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum WINDOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

.field public static final enum YELLOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;


# direct methods
.method private static synthetic $values()[Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;
    .locals 15

    .line 48
    sget-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->LED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v1, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->FAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->MUSIC:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v3, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->WINDOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v4, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BUZZER:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v5, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->DOOR:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v6, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->RED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v7, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->ORINGE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v8, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->YELLOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v9, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->GREEN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v10, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BLACK:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v11, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->CYAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v12, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BLUE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v13, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->PURPLE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget-object v14, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->WHILTE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    filled-new-array/range {v0 .. v14}, [Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 49
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "LED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->LED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "FAN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->FAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "MUSIC"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->MUSIC:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "WINDOW"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->WINDOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "BUZZER"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BUZZER:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "DOOR"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->DOOR:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "RED"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->RED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "ORINGE"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->ORINGE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "YELLOW"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->YELLOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "GREEN"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->GREEN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "BLACK"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BLACK:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "CYAN"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->CYAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "BLUE"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BLUE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "PURPLE"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->PURPLE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    const-string v1, "WHILTE"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->WHILTE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    .line 48
    invoke-static {}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->$values()[Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    move-result-object v0

    sput-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->$VALUES:[Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 48
    const-class v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    return-object p0
.end method

.method public static values()[Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;
    .locals 1

    .line 48
    sget-object v0, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->$VALUES:[Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    invoke-virtual {v0}, [Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    return-object v0
.end method
