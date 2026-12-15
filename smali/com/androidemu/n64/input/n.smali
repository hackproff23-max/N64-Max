.class Lcom/androidemu/n64/input/n;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/m;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/m;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/n;->a:Lcom/androidemu/n64/input/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 7

    const/16 v6, 0x50

    const/16 v5, -0x50

    const/high16 v4, 0x42a00000    # 80.0f

    const/4 v3, 0x2

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/androidemu/n64/input/n;->a:Lcom/androidemu/n64/input/m;

    invoke-static {v0}, Lcom/androidemu/n64/input/m;->a(Lcom/androidemu/n64/input/m;)Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getOrientation()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v3

    neg-float v1, v0

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v2

    :goto_0
    mul-float/2addr v1, v4

    iget-object v2, p0, Lcom/androidemu/n64/input/n;->a:Lcom/androidemu/n64/input/m;

    invoke-static {v2}, Lcom/androidemu/n64/input/m;->b(Lcom/androidemu/n64/input/m;)F

    move-result v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-static {v1, v5, v6}, Lcom/androidemu/n64/input/m;->a(III)I

    move-result v1

    mul-float/2addr v0, v4

    iget-object v2, p0, Lcom/androidemu/n64/input/n;->a:Lcom/androidemu/n64/input/m;

    invoke-static {v2}, Lcom/androidemu/n64/input/m;->b(Lcom/androidemu/n64/input/m;)F

    move-result v2

    div-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v0, v5, v6}, Lcom/androidemu/n64/input/m;->a(III)I

    move-result v0

    iget-object v2, p0, Lcom/androidemu/n64/input/n;->a:Lcom/androidemu/n64/input/m;

    invoke-static {v1}, Lcom/androidemu/n64/Emulator;->a(I)I

    move-result v1

    invoke-static {v0}, Lcom/androidemu/n64/Emulator;->b(I)I

    move-result v0

    or-int/2addr v0, v1

    invoke-static {v2, v0}, Lcom/androidemu/n64/input/m;->a(Lcom/androidemu/n64/input/m;I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/n;->a:Lcom/androidemu/n64/input/m;

    iget-object v0, v0, Lcom/androidemu/n64/input/m;->b:Lcom/androidemu/n64/input/b;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/androidemu/n64/input/b;->a(I)V

    return-void

    :pswitch_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v2

    neg-float v1, v0

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v3

    neg-float v0, v0

    goto :goto_0

    :pswitch_1
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v0, v2

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v3

    goto :goto_0

    :pswitch_2
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v0, v3

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v2

    neg-float v0, v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
