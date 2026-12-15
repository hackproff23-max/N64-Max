.class Lcom/androidemu/n64/e;
.super Ljava/lang/Object;


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:[J

.field d:I

.field e:I

.field f:[Ljava/lang/String;

.field g:[I


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/androidemu/n64/e;->d:I

    iput v0, p0, Lcom/androidemu/n64/e;->e:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/androidemu/n64/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/e;-><init>()V

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    if-nez v1, :cond_2

    iput v0, p0, Lcom/androidemu/n64/e;->e:I

    :goto_0
    return-void

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iput v0, p0, Lcom/androidemu/n64/e;->e:I

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    :cond_2
    iget-object v1, p0, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_0

    goto :goto_0
.end method
