.class public Lcom/keyestudio/keyesiothome/WifiController;
.super Ljava/lang/Object;
.source "WifiController.java"


# instance fields
.field private connectThread:Ljava/lang/Thread;

.field private connected:Z

.field private final context:Landroid/content/Context;

.field private dataViews:[Landroid/widget/TextView;

.field private final editText:Landroid/widget/EditText;

.field private inputStream:Ljava/io/InputStream;

.field private ipAddr:Ljava/lang/String;

.field private mainHandler:Landroid/os/Handler;

.field private final modeLayout:Landroid/view/View;

.field private outputStream:Ljava/io/OutputStream;

.field private port:I

.field private receiveText:Landroid/widget/TextView;

.field private socket:Ljava/net/Socket;

.field private final units:[Ljava/lang/String;

.field private final wifiLayout:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Landroid/widget/EditText;Landroid/widget/TextView;[Landroid/widget/TextView;)V
    .locals 3

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const-string v0, "192.168.3.2"

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->ipAddr:Ljava/lang/String;

    const/16 v0, 0x50

    .line 30
    iput v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->port:I

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->socket:Ljava/net/Socket;

    .line 32
    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->outputStream:Ljava/io/OutputStream;

    .line 33
    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->inputStream:Ljava/io/InputStream;

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->connected:Z

    .line 36
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/keyestudio/keyesiothome/WifiController;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    .line 40
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "\u2103"

    aput-object v2, v1, v0

    const/4 v0, 0x1

    const-string v2, "%"

    aput-object v2, v1, v0

    iput-object v1, p0, Lcom/keyestudio/keyesiothome/WifiController;->units:[Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/keyestudio/keyesiothome/WifiController;->context:Landroid/content/Context;

    .line 44
    iput-object p2, p0, Lcom/keyestudio/keyesiothome/WifiController;->wifiLayout:Landroid/view/View;

    .line 45
    iput-object p3, p0, Lcom/keyestudio/keyesiothome/WifiController;->modeLayout:Landroid/view/View;

    .line 46
    iput-object p4, p0, Lcom/keyestudio/keyesiothome/WifiController;->editText:Landroid/widget/EditText;

    .line 47
    iput-object p5, p0, Lcom/keyestudio/keyesiothome/WifiController;->receiveText:Landroid/widget/TextView;

    .line 48
    iput-object p6, p0, Lcom/keyestudio/keyesiothome/WifiController;->dataViews:[Landroid/widget/TextView;

    .line 50
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/WifiController;->loadSavedIp()V

    .line 51
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/WifiController;->setupButtons()V

    return-void
.end method

.method private connectToServer()V
    .locals 2

    .line 99
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda6;-><init>(Lcom/keyestudio/keyesiothome/WifiController;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->connectThread:Ljava/lang/Thread;

    .line 114
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private disconnect()V
    .locals 1

    const/4 v0, 0x0

    .line 150
    iput-boolean v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->connected:Z

    .line 152
    :try_start_0
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    .line 153
    :cond_0
    const-string v0, "Disconnected"

    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/WifiController;->showToast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 156
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method private handleSendCommand(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 55
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->socket:Ljava/net/Socket;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 56
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 58
    :try_start_0
    iget-object p2, p0, Lcom/keyestudio/keyesiothome/WifiController;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/OutputStream;->write([B)V

    .line 59
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 p2, 0x64

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 61
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    if-ne p2, v1, :cond_2

    .line 65
    :try_start_1
    iget-object p2, p0, Lcom/keyestudio/keyesiothome/WifiController;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {p4}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/OutputStream;->write([B)V

    .line 66
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 68
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 72
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "\u8bf7\u5148\u8fde\u63a5Wi-Fi"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_0
    return v1
.end method

.method private loadSavedIp()V
    .locals 3

    .line 170
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 171
    const-string v1, "saved_ip"

    const-string v2, "192.168.3.2"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->ipAddr:Ljava/lang/String;

    .line 172
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/WifiController;->editText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private parseData(Ljava/lang/String;)[I
    .locals 5

    const/4 v0, 0x6

    .line 134
    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 135
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    if-ge v2, v3, :cond_0

    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    .line 136
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private readData()V
    .locals 5

    const/16 v0, 0x400

    .line 119
    :try_start_0
    new-array v0, v0, [B

    .line 120
    :cond_0
    :goto_0
    iget-boolean v1, p0, Lcom/keyestudio/keyesiothome/WifiController;->connected:Z

    if-eqz v1, :cond_1

    .line 121
    iget-object v1, p0, Lcom/keyestudio/keyesiothome/WifiController;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    .line 123
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Ljava/lang/String;-><init>([BII)V

    .line 124
    const-string v1, "WifiController"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Received: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 129
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    return-void
.end method

.method private saveIp(Ljava/lang/String;)V
    .locals 2

    .line 165
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 166
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "saved_ip"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private setupButtons()V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->wifiLayout:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->wifi_connect:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda0;-><init>(Lcom/keyestudio/keyesiothome/WifiController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 93
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->wifiLayout:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->led_w:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda1;-><init>(Lcom/keyestudio/keyesiothome/WifiController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 94
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->wifiLayout:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->fan_w:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda2;-><init>(Lcom/keyestudio/keyesiothome/WifiController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 95
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->wifiLayout:Landroid/view/View;

    sget v1, Lcom/keyestudio/keyesiothome/R$id;->music_w:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda3;-><init>(Lcom/keyestudio/keyesiothome/WifiController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda4;-><init>(Lcom/keyestudio/keyesiothome/WifiController;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private updateUI([I)V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/keyestudio/keyesiothome/WifiController$$ExternalSyntheticLambda5;-><init>(Lcom/keyestudio/keyesiothome/WifiController;[I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method synthetic lambda$connectToServer$4$com-keyestudio-keyesiothome-WifiController()V
    .locals 3

    .line 101
    :try_start_0
    new-instance v0, Ljava/net/Socket;

    iget-object v1, p0, Lcom/keyestudio/keyesiothome/WifiController;->ipAddr:Ljava/lang/String;

    iget v2, p0, Lcom/keyestudio/keyesiothome/WifiController;->port:I

    invoke-direct {v0, v1, v2}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->socket:Ljava/net/Socket;

    .line 102
    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->outputStream:Ljava/io/OutputStream;

    .line 103
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->inputStream:Ljava/io/InputStream;

    const/4 v0, 0x1

    .line 104
    iput-boolean v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->connected:Z

    .line 105
    const-string v0, "Connected"

    invoke-direct {p0, v0}, Lcom/keyestudio/keyesiothome/WifiController;->showToast(Ljava/lang/String;)V

    .line 107
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/WifiController;->readData()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 109
    const-string v1, "Connection failed"

    invoke-direct {p0, v1}, Lcom/keyestudio/keyesiothome/WifiController;->showToast(Ljava/lang/String;)V

    .line 111
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method synthetic lambda$setupButtons$0$com-keyestudio-keyesiothome-WifiController(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 82
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 83
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 84
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 85
    iget-object p1, p0, Lcom/keyestudio/keyesiothome/WifiController;->editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/keyestudio/keyesiothome/WifiController;->ipAddr:Ljava/lang/String;

    .line 86
    invoke-direct {p0, p1}, Lcom/keyestudio/keyesiothome/WifiController;->saveIp(Ljava/lang/String;)V

    .line 87
    iget-boolean p1, p0, Lcom/keyestudio/keyesiothome/WifiController;->connected:Z

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/WifiController;->connectToServer()V

    goto :goto_0

    .line 88
    :cond_1
    invoke-direct {p0}, Lcom/keyestudio/keyesiothome/WifiController;->disconnect()V

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$setupButtons$1$com-keyestudio-keyesiothome-WifiController(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 93
    const-string v0, "as"

    const-string v1, "As"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/keyestudio/keyesiothome/WifiController;->handleSendCommand(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$setupButtons$2$com-keyestudio-keyesiothome-WifiController(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 94
    const-string v0, "fs"

    const-string v1, "Fs"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/keyestudio/keyesiothome/WifiController;->handleSendCommand(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$setupButtons$3$com-keyestudio-keyesiothome-WifiController(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 95
    const-string v0, "es"

    const-string v1, "Es"

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/keyestudio/keyesiothome/WifiController;->handleSendCommand(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$showToast$6$com-keyestudio-keyesiothome-WifiController(Ljava/lang/String;)V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/keyestudio/keyesiothome/WifiController;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$updateUI$5$com-keyestudio-keyesiothome-WifiController([I)V
    .locals 6

    .line 0
    const/4 v0, 0x0

    move v1, v0

    .line 143
    :goto_0
    array-length v2, p1

    iget-object v3, p0, Lcom/keyestudio/keyesiothome/WifiController;->dataViews:[Landroid/widget/TextView;

    array-length v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 144
    iget-object v2, p0, Lcom/keyestudio/keyesiothome/WifiController;->dataViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget v4, p1, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/keyestudio/keyesiothome/WifiController;->units:[Ljava/lang/String;

    const/4 v5, 0x1

    if-lt v1, v5, :cond_0

    goto :goto_1

    :cond_0
    move v5, v0

    :goto_1
    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
