.class public Lcom/keyestudio/keyesiothome/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;
    }
.end annotation


# instance fields
.field private blackBtn:Landroid/widget/Button;

.field private blackFlag:I

.field private blueBtn:Landroid/widget/Button;

.field private blueFlag:I

.field private buzzerFlag:I

.field private connectBtn:Landroid/widget/Button;

.field private connectionStatusIv:Landroid/widget/ImageView;

.field private cyanBtn:Landroid/widget/Button;

.field private cyanFlag:I

.field private doorBtn:Landroid/widget/Button;

.field private doorFlag:I

.field private fanBtn:Landroid/widget/Button;

.field private fanFlag:I

.field private gasTv:Landroid/widget/TextView;

.field private greenBtn:Landroid/widget/Button;

.field private greenFlag:I

.field private humidityTv:Landroid/widget/TextView;

.field private ipEditText:Landroid/widget/EditText;

.field private ledBtn:Landroid/widget/Button;

.field private ledFlag:I

.field private musicBtn:Landroid/widget/Button;

.field private musicFlag:I

.field private oringeBtn:Landroid/widget/Button;

.field private oringeFlag:I

.field private pirTv:Landroid/widget/TextView;

.field private purpleBtn:Landroid/widget/Button;

.field private purpleFlag:I

.field private rainwaterTv:Landroid/widget/TextView;

.field private redBtn:Landroid/widget/Button;

.field private redFlag:I

.field private socket:Ljava/net/Socket;

.field private temperatureTv:Landroid/widget/TextView;

.field private whilteBtn:Landroid/widget/Button;

.field private whilteFlag:I

.field private whistleBtn:Landroid/widget/Button;

.field private windowBtn:Landroid/widget/Button;

.field private windowFlag:I

.field private yellowBtn:Landroid/widget/Button;

.field private yellowFlag:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ledFlag:I

    .line 40
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->fanFlag:I

    .line 41
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->musicFlag:I

    .line 42
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->windowFlag:I

    .line 43
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->buzzerFlag:I

    .line 44
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->doorFlag:I

    .line 45
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->redFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->oringeFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->yellowFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->greenFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->blackFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->cyanFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->blueFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->purpleFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whilteFlag:I

    return-void
.end method

.method private ble_return1()V
    .locals 2

    .line 95
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->ble_return:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/MainActivity$2;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private ble_s1()V
    .locals 2

    .line 71
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->ble_select:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/MainActivity$1;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private connectToServer(Ljava/lang/String;I)V
    .locals 2

    .line 368
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private disconnect()V
    .locals 1

    .line 447
    :try_start_0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    .line 448
    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    const/4 v0, 0x0

    .line 449
    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    :cond_0
    const/4 v0, 0x0

    .line 451
    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->updateConnectionUI(Z)V

    .line 452
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->resetAllStates()V

    .line 453
    const-string v0, "Disconnected"

    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 455
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method private getDeviceState(Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;)I
    .locals 0

    .line 309
    invoke-virtual {p1}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->ordinal()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 p1, 0x1

    return p1

    .line 324
    :pswitch_1
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whilteFlag:I

    return p1

    .line 323
    :pswitch_2
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->purpleFlag:I

    return p1

    .line 322
    :pswitch_3
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->blueFlag:I

    return p1

    .line 321
    :pswitch_4
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->cyanFlag:I

    return p1

    .line 319
    :pswitch_5
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->greenFlag:I

    return p1

    .line 318
    :pswitch_6
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->yellowFlag:I

    return p1

    .line 317
    :pswitch_7
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->oringeFlag:I

    return p1

    .line 316
    :pswitch_8
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->redFlag:I

    return p1

    .line 315
    :pswitch_9
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->doorFlag:I

    return p1

    .line 314
    :pswitch_a
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->buzzerFlag:I

    return p1

    .line 313
    :pswitch_b
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->windowFlag:I

    return p1

    .line 312
    :pswitch_c
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->musicFlag:I

    return p1

    .line 311
    :pswitch_d
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->fanFlag:I

    return p1

    .line 310
    :pswitch_e
    iget p1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ledFlag:I

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private handleDisconnection()V
    .locals 1

    .line 472
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private handleNetworkError(Ljava/io/IOException;)V
    .locals 1

    .line 496
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Ljava/io/IOException;)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initViews()V
    .locals 1

    .line 234
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->editTextTextIP:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ipEditText:Landroid/widget/EditText;

    .line 235
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->wifi_connect:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->connectBtn:Landroid/widget/Button;

    .line 236
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->led_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ledBtn:Landroid/widget/Button;

    .line 237
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->fan_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->fanBtn:Landroid/widget/Button;

    .line 238
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->music_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->musicBtn:Landroid/widget/Button;

    .line 239
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->window_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->windowBtn:Landroid/widget/Button;

    .line 240
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->whistle_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whistleBtn:Landroid/widget/Button;

    .line 241
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->door_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->doorBtn:Landroid/widget/Button;

    .line 243
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->red_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->redBtn:Landroid/widget/Button;

    .line 244
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->oringe_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->oringeBtn:Landroid/widget/Button;

    .line 245
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->yellow_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->yellowBtn:Landroid/widget/Button;

    .line 246
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->green_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->greenBtn:Landroid/widget/Button;

    .line 248
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->cyan_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->cyanBtn:Landroid/widget/Button;

    .line 249
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->purple_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->purpleBtn:Landroid/widget/Button;

    .line 250
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->blue_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->blueBtn:Landroid/widget/Button;

    .line 251
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->whilte_w:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whilteBtn:Landroid/widget/Button;

    .line 254
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->temperaturetemTextview:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->temperatureTv:Landroid/widget/TextView;

    .line 255
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->humidityTextview:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->humidityTv:Landroid/widget/TextView;

    .line 256
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->raindropTextview:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->rainwaterTv:Landroid/widget/TextView;

    .line 257
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->harmfulTextview:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->gasTv:Landroid/widget/TextView;

    .line 258
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->pirTextview:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->pirTv:Landroid/widget/TextView;

    return-void
.end method

.method private isConnected()Z
    .locals 1

    .line 425
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$updateButtonUI$13(Landroid/widget/Button;III)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move p2, p3

    .line 351
    :goto_0
    invoke-virtual {p0, p2}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method static synthetic lambda$wifi_sfx1$1()V
    .locals 0

    return-void
.end method

.method static synthetic lambda$wifi_sfx2$6()V
    .locals 0

    return-void
.end method

.method private processSensorData(Ljava/lang/String;)V
    .locals 2

    .line 401
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 402
    array-length v0, p1

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    .line 403
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;[Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private resetAllStates()V
    .locals 1

    const/4 v0, 0x0

    .line 460
    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->doorFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->buzzerFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->windowFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->musicFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->fanFlag:I

    iput v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ledFlag:I

    .line 461
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private sendCommand(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 414
    monitor-enter p0

    .line 415
    :try_start_0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 418
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 419
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 420
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 421
    monitor-exit p0

    return-void

    .line 416
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Not connected"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 421
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private setDeviceState(Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;I)V
    .locals 0

    .line 330
    invoke-virtual {p1}, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->ordinal()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    return-void

    .line 345
    :pswitch_1
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whilteFlag:I

    return-void

    .line 344
    :pswitch_2
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->purpleFlag:I

    return-void

    .line 343
    :pswitch_3
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->blueFlag:I

    return-void

    .line 342
    :pswitch_4
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->cyanFlag:I

    return-void

    .line 340
    :pswitch_5
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->greenFlag:I

    return-void

    .line 339
    :pswitch_6
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->yellowFlag:I

    return-void

    .line 338
    :pswitch_7
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->oringeFlag:I

    return-void

    .line 337
    :pswitch_8
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->redFlag:I

    return-void

    .line 336
    :pswitch_9
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->doorFlag:I

    return-void

    .line 335
    :pswitch_a
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->buzzerFlag:I

    return-void

    .line 334
    :pswitch_b
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->windowFlag:I

    return-void

    .line 333
    :pswitch_c
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->musicFlag:I

    return-void

    .line 332
    :pswitch_d
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->fanFlag:I

    return-void

    .line 331
    :pswitch_e
    iput p2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ledFlag:I

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private setupControls()V
    .locals 7

    .line 262
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->connectBtn:Landroid/widget/Button;

    new-instance v2, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ledBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->LED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->led_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->led_off:I

    const-string v3, "as"

    const-string v4, "As"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 265
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->windowBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->WINDOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->window_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->window_off:I

    const-string v3, "bs"

    const-string v4, "Bs"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 266
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->musicBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->MUSIC:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->music_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->music_off:I

    const-string v3, "cs"

    const-string v4, "Cs"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 267
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whistleBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BUZZER:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->buz_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->buz_off:I

    const-string v3, "ds"

    const-string v4, "Ds"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 268
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->doorBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->DOOR:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->door_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->door_off:I

    const-string v3, "es"

    const-string v4, "Es"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 269
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->fanBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->FAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->fan_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->fan_off:I

    const-string v3, "fs"

    const-string v4, "Fs"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 271
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->redBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->RED:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->r_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->r_off:I

    const-string v3, "gs"

    const-string v4, "Gs"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 272
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->oringeBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->ORINGE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->o_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->o_off:I

    const-string v3, "hs"

    const-string v4, "Hs"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 273
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->yellowBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->YELLOW:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->y_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->y_off:I

    const-string v3, "is"

    const-string v4, "Is"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 274
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->greenBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->GREEN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->g_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->g_off:I

    const-string v3, "js"

    const-string v4, "Js"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 276
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->cyanBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->CYAN:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->c_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->c_off:I

    const-string v3, "ks"

    const-string v4, "Ks"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 278
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->blueBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->BLUE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->be_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->be_off:I

    const-string v3, "ls"

    const-string v4, "Ls"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 279
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->purpleBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->PURPLE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->p_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->p_off:I

    const-string v3, "ms"

    const-string v4, "Ms"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    .line 280
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whilteBtn:Landroid/widget/Button;

    sget-object v2, Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;->WHILTE:Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;

    sget v5, Lcom/keyestudio/keyesiothome/R$drawable;->w_on:I

    sget v6, Lcom/keyestudio/keyesiothome/R$drawable;->w_off:I

    const-string v3, "ns"

    const-string v4, "Ns"

    invoke-direct/range {v0 .. v6}, Lcom/keyestudio/keyesiothome/MainActivity;->setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method private setupDeviceControl(Landroid/widget/Button;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 8

    .line 286
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;

    move-object v1, p0

    move-object v5, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;II)V

    invoke-virtual {v5, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setupFullscreen()V
    .locals 2

    .line 226
    invoke-virtual {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 228
    invoke-virtual {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 229
    invoke-virtual {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBar;->hide()V

    :cond_0
    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 1

    .line 503
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startDataReceiver()V
    .locals 2

    .line 383
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 397
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private startHeartbeat()V
    .locals 8

    const/4 v0, 0x1

    .line 433
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    .line 434
    new-instance v2, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    const-wide/16 v5, 0xa

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method private toggleConnection()V
    .locals 2

    .line 355
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 356
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->disconnect()V

    return-void

    .line 358
    :cond_0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ipEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 359
    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->validateIpAddress(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x50

    .line 360
    invoke-direct {p0, v0, v1}, Lcom/keyestudio/keyesiothome/MainActivity;->connectToServer(Ljava/lang/String;I)V

    return-void

    .line 362
    :cond_1
    const-string v0, "Invalid IP Address"

    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method private updateButtonUI(Landroid/widget/Button;III)V
    .locals 1

    .line 351
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda22;-><init>(Landroid/widget/Button;III)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateConnectionUI(Z)V
    .locals 1

    .line 489
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Z)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private validateIpAddress(Ljava/lang/String;)Z
    .locals 1

    .line 429
    const-string v0, "^(?:[0-9]{1,3}\\.){3}[0-9]{1,3}$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private wifi_return()V
    .locals 2

    .line 143
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->return2:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$4;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/MainActivity$4;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private wifi_s1()V
    .locals 2

    .line 119
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->wifi_select:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$3;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/MainActivity$3;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private wifi_sfx1()V
    .locals 2

    .line 166
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->switch13:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 167
    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private wifi_sfx2()V
    .locals 2

    .line 196
    sget v0, Lcom/keyestudio/keyesiothome/R$id;->switch14:I

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 197
    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$connectToServer$14$com-keyestudio-keyesiothome-MainActivity(Ljava/lang/String;I)V
    .locals 2

    .line 370
    :try_start_0
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 371
    new-instance v1, Ljava/net/InetSocketAddress;

    invoke-direct {v1, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 p1, 0x1388

    invoke-virtual {v0, v1, p1}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 372
    iput-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    .line 373
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->startDataReceiver()V

    const/4 p1, 0x1

    .line 374
    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->updateConnectionUI(Z)V

    .line 375
    const-string p1, "Connected"

    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 377
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "connection failed\uff1a"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$handleDisconnection$19$com-keyestudio-keyesiothome-MainActivity()V
    .locals 4

    .line 474
    const-string v0, "connection dropped"

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    if-eqz v3, :cond_0

    .line 475
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 480
    :cond_0
    iput-object v2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    .line 481
    invoke-direct {p0, v1}, Lcom/keyestudio/keyesiothome/MainActivity;->updateConnectionUI(Z)V

    .line 482
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->resetAllStates()V

    .line 483
    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v3

    goto :goto_0

    :catch_0
    move-exception v3

    .line 478
    :try_start_1
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 480
    iput-object v2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    .line 481
    invoke-direct {p0, v1}, Lcom/keyestudio/keyesiothome/MainActivity;->updateConnectionUI(Z)V

    .line 482
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->resetAllStates()V

    .line 483
    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    return-void

    .line 480
    :goto_0
    iput-object v2, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    .line 481
    invoke-direct {p0, v1}, Lcom/keyestudio/keyesiothome/MainActivity;->updateConnectionUI(Z)V

    .line 482
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->resetAllStates()V

    .line 483
    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    .line 484
    throw v3
.end method

.method synthetic lambda$handleNetworkError$21$com-keyestudio-keyesiothome-MainActivity(Ljava/io/IOException;)V
    .locals 2

    .line 497
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "network error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    .line 498
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->disconnect()V

    return-void
.end method

.method synthetic lambda$processSensorData$16$com-keyestudio-keyesiothome-MainActivity([Ljava/lang/String;)V
    .locals 3

    .line 404
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->rainwaterTv:Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->temperatureTv:Landroid/widget/TextView;

    const/4 v1, 0x3

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->humidityTv:Landroid/widget/TextView;

    const/4 v1, 0x4

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 407
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->gasTv:Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object v1, p1, v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "secure!"

    goto :goto_0

    :cond_0
    const-string v1, "danger!!"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 408
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->pirTv:Landroid/widget/TextView;

    const/4 v1, 0x2

    aget-object p1, p1, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "Someone!!"

    goto :goto_1

    :cond_1
    const-string p1, "No one!"

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$resetAllStates$18$com-keyestudio-keyesiothome-MainActivity()V
    .locals 2

    .line 462
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->ledBtn:Landroid/widget/Button;

    sget v1, Lcom/keyestudio/keyesiothome/R$drawable;->led_off:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 463
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->fanBtn:Landroid/widget/Button;

    sget v1, Lcom/keyestudio/keyesiothome/R$drawable;->fan_off:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 464
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->musicBtn:Landroid/widget/Button;

    sget v1, Lcom/keyestudio/keyesiothome/R$drawable;->music_off:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 465
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->windowBtn:Landroid/widget/Button;

    sget v1, Lcom/keyestudio/keyesiothome/R$drawable;->window_off:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 466
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->whistleBtn:Landroid/widget/Button;

    sget v1, Lcom/keyestudio/keyesiothome/R$drawable;->buz_off:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 467
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->doorBtn:Landroid/widget/Button;

    sget v1, Lcom/keyestudio/keyesiothome/R$drawable;->door_off:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method synthetic lambda$setupControls$10$com-keyestudio-keyesiothome-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 262
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->toggleConnection()V

    return-void
.end method

.method synthetic lambda$setupDeviceControl$11$com-keyestudio-keyesiothome-MainActivity(Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;II)V
    .locals 2

    .line 294
    :try_start_0
    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->getDeviceState(Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;)I

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p3

    .line 298
    :goto_0
    invoke-direct {p0, p2}, Lcom/keyestudio/keyesiothome/MainActivity;->sendCommand(Ljava/lang/String;)V

    .line 299
    invoke-direct {p0, p1, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->setDeviceState(Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;I)V

    .line 300
    invoke-direct {p0, p4, v0, p5, p6}, Lcom/keyestudio/keyesiothome/MainActivity;->updateButtonUI(Landroid/widget/Button;III)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 302
    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->handleNetworkError(Ljava/io/IOException;)V

    return-void
.end method

.method synthetic lambda$setupDeviceControl$12$com-keyestudio-keyesiothome-MainActivity(Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;IILandroid/view/View;)V
    .locals 8

    .line 287
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->isConnected()Z

    move-result p7

    if-nez p7, :cond_0

    .line 288
    const-string p1, "Please establish a connection first"

    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    return-void

    .line 292
    :cond_0
    new-instance p7, Ljava/lang/Thread;

    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda13;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Lcom/keyestudio/keyesiothome/MainActivity$DeviceType;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Button;II)V

    invoke-direct {p7, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 304
    invoke-virtual {p7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$showToast$22$com-keyestudio-keyesiothome-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 503
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$startDataReceiver$15$com-keyestudio-keyesiothome-MainActivity()V
    .locals 5

    .line 385
    :try_start_0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/16 v1, 0x400

    .line 386
    new-array v1, v1, [B

    .line 387
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-nez v2, :cond_1

    .line 388
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 390
    :cond_0
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4, v2}, Ljava/lang/String;-><init>([BII)V

    invoke-direct {p0, v3}, Lcom/keyestudio/keyesiothome/MainActivity;->processSensorData(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 395
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->handleDisconnection()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_2

    .line 393
    :catch_0
    :try_start_1
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->handleDisconnection()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 395
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->handleDisconnection()V

    return-void

    :goto_2
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->handleDisconnection()V

    .line 396
    throw v0
.end method

.method synthetic lambda$startHeartbeat$17$com-keyestudio-keyesiothome-MainActivity()V
    .locals 1

    .line 435
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 437
    :try_start_0
    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->sendCommand(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 439
    :catch_0
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->handleDisconnection()V

    :cond_0
    return-void
.end method

.method synthetic lambda$updateConnectionUI$20$com-keyestudio-keyesiothome-MainActivity(Z)V
    .locals 2

    .line 491
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/MainActivity;->connectBtn:Landroid/widget/Button;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    sget p1, Lcom/keyestudio/keyesiothome/R$drawable;->connect2:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/keyestudio/keyesiothome/R$drawable;->connect1:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method synthetic lambda$wifi_sfx1$0$com-keyestudio-keyesiothome-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 170
    const-string v0, "Please establish a connection first"

    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    xor-int/lit8 p2, p2, 0x1

    .line 171
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void
.end method

.method synthetic lambda$wifi_sfx1$2$com-keyestudio-keyesiothome-MainActivity(Ljava/io/IOException;Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Control failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    xor-int/lit8 p1, p3, 0x1

    .line 188
    invoke-virtual {p2, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void
.end method

.method synthetic lambda$wifi_sfx1$3$com-keyestudio-keyesiothome-MainActivity(ZLandroid/widget/CompoundButton;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 178
    :try_start_0
    const-string v0, "os"

    goto :goto_0

    :cond_0
    const-string v0, "Os"

    .line 179
    :goto_0
    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->sendCommand(Ljava/lang/String;)V

    .line 182
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda20;-><init>()V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 186
    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, v0, p2, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Ljava/io/IOException;Landroid/widget/CompoundButton;Z)V

    invoke-virtual {p0, v1}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$wifi_sfx1$4$com-keyestudio-keyesiothome-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 168
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 169
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1, p2}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Landroid/widget/CompoundButton;Z)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 176
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p2, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;ZLandroid/widget/CompoundButton;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 191
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$wifi_sfx2$5$com-keyestudio-keyesiothome-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 200
    const-string v0, "Please establish a connection first"

    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    xor-int/lit8 p2, p2, 0x1

    .line 201
    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void
.end method

.method synthetic lambda$wifi_sfx2$7$com-keyestudio-keyesiothome-MainActivity(Ljava/io/IOException;Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Control failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->showToast(Ljava/lang/String;)V

    xor-int/lit8 p1, p3, 0x1

    .line 218
    invoke-virtual {p2, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void
.end method

.method synthetic lambda$wifi_sfx2$8$com-keyestudio-keyesiothome-MainActivity(ZLandroid/widget/CompoundButton;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 208
    :try_start_0
    const-string v0, "ps"

    goto :goto_0

    :cond_0
    const-string v0, "Ps"

    .line 209
    :goto_0
    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->sendCommand(Ljava/lang/String;)V

    .line 212
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda15;-><init>()V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 216
    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, v0, p2, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Ljava/io/IOException;Landroid/widget/CompoundButton;Z)V

    invoke-virtual {p0, v1}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$wifi_sfx2$9$com-keyestudio-keyesiothome-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 198
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 199
    new-instance v0, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;Landroid/widget/CompoundButton;Z)V

    invoke-virtual {p0, v0}, Lcom/keyestudio/keyesiothome/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 206
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2, p1}, Lcom/keyestudio/keyesiothome/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/keyestudio/keyesiothome/MainActivity;ZLandroid/widget/CompoundButton;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 221
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 55
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    sget p1, Lcom/keyestudio/keyesiothome/R$layout;->activity_main:I

    invoke-virtual {p0, p1}, Lcom/keyestudio/keyesiothome/MainActivity;->setContentView(I)V

    .line 57
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->setupFullscreen()V

    .line 58
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->initViews()V

    .line 59
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->setupControls()V

    .line 60
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->startHeartbeat()V

    .line 61
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->wifi_return()V

    .line 62
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->ble_s1()V

    .line 63
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->ble_return1()V

    .line 64
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->wifi_s1()V

    .line 65
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->wifi_sfx1()V

    .line 66
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->wifi_sfx2()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 508
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 509
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/MainActivity;->disconnect()V

    return-void
.end method
