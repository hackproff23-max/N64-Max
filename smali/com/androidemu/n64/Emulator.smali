.class public Lcom/androidemu/n64/Emulator;
.super Ljava/lang/Object;


# static fields
.field public static final a:I

.field public static final b:I

.field public static final c:I

.field public static final d:I

.field private static e:Lcom/androidemu/n64/Emulator;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v2, 0x50

    const/16 v1, -0x50

    invoke-static {v1}, Lcom/androidemu/n64/Emulator;->a(I)I

    move-result v0

    sput v0, Lcom/androidemu/n64/Emulator;->a:I

    invoke-static {v2}, Lcom/androidemu/n64/Emulator;->a(I)I

    move-result v0

    sput v0, Lcom/androidemu/n64/Emulator;->b:I

    invoke-static {v2}, Lcom/androidemu/n64/Emulator;->b(I)I

    move-result v0

    sput v0, Lcom/androidemu/n64/Emulator;->c:I

    invoke-static {v1}, Lcom/androidemu/n64/Emulator;->b(I)I

    move-result v0

    sput v0, Lcom/androidemu/n64/Emulator;->d:I

    const-string v0, "n64"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)I
    .locals 1

    and-int/lit16 v0, p0, 0xff

    shl-int/lit8 v0, v0, 0x10

    return v0
.end method

.method public static a()Lcom/androidemu/n64/Emulator;
    .locals 1

    sget-object v0, Lcom/androidemu/n64/Emulator;->e:Lcom/androidemu/n64/Emulator;

    if-nez v0, :cond_0

    new-instance v0, Lcom/androidemu/n64/Emulator;

    invoke-direct {v0}, Lcom/androidemu/n64/Emulator;-><init>()V

    sput-object v0, Lcom/androidemu/n64/Emulator;->e:Lcom/androidemu/n64/Emulator;

    :cond_0
    sget-object v0, Lcom/androidemu/n64/Emulator;->e:Lcom/androidemu/n64/Emulator;

    return-object v0
.end method

.method public static b(I)I
    .locals 1

    and-int/lit16 v0, p0, 0xff

    shl-int/lit8 v0, v0, 0x18

    return v0
.end method


# virtual methods
.method public native addCheat(Ljava/lang/String;[J)V
.end method

.method public native clearGL()V
.end method

.method public native closeRom()V
.end method

.method public native deleteCheat(Ljava/lang/String;)V
.end method

.method public native enableController(IZ)V
.end method

.method public native enableExternalTextures(Z)V
.end method

.method public native enableFog(Z)V
.end method

.method public native enableRumble(IZ)V
.end method

.method public native enableSound(Z)V
.end method

.method public native getRomCountry()I
.end method

.method public native getRomCrc()J
.end method

.method public native getRomGoodName()Ljava/lang/String;
.end method

.method public native loadState(Ljava/lang/String;)V
.end method

.method public native openRom(Ljava/lang/String;)Z
.end method

.method public native pause()V
.end method

.method public native readScreen(Ljava/nio/ByteBuffer;[I)V
.end method

.method public native reset()V
.end method

.method public native resizeGL(II)V
.end method

.method public native resume()V
.end method

.method public native saveState(Ljava/lang/String;)V
.end method

.method public native setFrameSkipping(ZI)V
.end method

.method public native setGLCallback(Lcom/androidemu/n64/Emulator$GLCallback;)V
.end method

.method public native setGSButton(Z)V
.end method

.method public native setKeyStates(II)V
.end method

.method public native setRumbleCallback(Lcom/androidemu/n64/Emulator$RumbleCallback;)V
.end method

.method public native setSoundVolume(I)V
.end method

.method public native setSpeed(I)V
.end method

.method public native setStretchVideo(Z)V
.end method

.method public native shutdown()V
.end method

.method public native startup(Ljava/lang/String;)Z
.end method
