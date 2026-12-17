.class public Lbr/com/sfc26/basenativa/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/sfc26/basenativa/MainActivity$Careers;,
        Lbr/com/sfc26/basenativa/MainActivity$Backup;,
        Lbr/com/sfc26/basenativa/MainActivity$Navigation;
    }
.end annotation


# static fields
.field private static final EXPORT:I = 0xca

.field private static final IMPORT:I = 0xc9

.field private static final LIMIT:I = 0x989680

.field private static final ORIGIN:Ljava/lang/String; = "https://app.sfc26.local"

.field private static final PAGE:Ljava/lang/String; = "https://app.sfc26.local/index.html"


# instance fields
.field private careers:Lbr/com/sfc26/basenativa/CareersStore;

.field private volatile editing:Z

.field private volatile locked:Z

.field private pendingExport:Ljava/lang/String;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lbr/com/sfc26/basenativa/MainActivity;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 24
    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lbr/com/sfc26/basenativa/MainActivity;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->safeImage(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Lbr/com/sfc26/basenativa/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lbr/com/sfc26/basenativa/MainActivity;->pendingExport:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1002(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 24
    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->pendingExport:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lbr/com/sfc26/basenativa/MainActivity;)Lbr/com/sfc26/basenativa/CareersStore;
    .locals 0

    .line 24
    iget-object p0, p0, Lbr/com/sfc26/basenativa/MainActivity;->careers:Lbr/com/sfc26/basenativa/CareersStore;

    return-object p0
.end method

.method static synthetic access$600(Lbr/com/sfc26/basenativa/MainActivity;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lbr/com/sfc26/basenativa/MainActivity;->locked:Z

    return p0
.end method

.method static synthetic access$602(Lbr/com/sfc26/basenativa/MainActivity;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->locked:Z

    return p1
.end method

.method static synthetic access$702(Lbr/com/sfc26/basenativa/MainActivity;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->editing:Z

    return p1
.end method

.method static synthetic access$800(Lbr/com/sfc26/basenativa/MainActivity;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->navigation()V

    return-void
.end method

.method static synthetic access$900(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private denied()Landroid/webkit/WebResourceResponse;
    .locals 8

    .line 90
    new-instance v7, Landroid/webkit/WebResourceResponse;

    const-string v1, "text/plain"

    const-string v2, "UTF-8"

    const/16 v3, 0x193

    const-string v4, "Forbidden"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v5

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v7
.end method

.method private navigation()V
    .locals 2

    .line 93
    nop

    .line 94
    iget-boolean v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->locked:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->editing:Z

    if-nez v0, :cond_0

    const/16 v0, 0x1706

    goto :goto_0

    .line 95
    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lbr/com/sfc26/basenativa/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 96
    return-void
.end method

.method private safeImage(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 11

    .line 61
    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v2

    const-string v3, "Accept"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 63
    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v4

    if-nez v4, :cond_13

    const-string v4, "GET"

    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    const-string p1, "https"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    if-eqz v1, :cond_13

    if-eqz v2, :cond_13

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "image/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 64
    :cond_0
    const-string p1, "images.fotmob.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "thumb.wikimedia.org"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "upload.wikimedia.org"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "a.espncdn.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 65
    :cond_1
    nop

    .line 67
    const/4 p1, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 68
    const/16 v1, 0x1770

    :try_start_1
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x1f40

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 69
    const-string v2, "image/avif,image/webp,image/png,image/jpeg,image/gif"

    invoke-virtual {v0, v3, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_3

    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 82
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 70
    :cond_2
    return-object p1

    .line 71
    :cond_3
    :try_start_2
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    .line 72
    if-nez v2, :cond_5

    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 82
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 72
    :cond_4
    return-object p1

    .line 73
    :cond_5
    :try_start_3
    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 74
    const-string v3, "image/jpeg"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "image/png"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "image/webp"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "image/gif"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "image/avif"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 82
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 74
    :cond_6
    return-object p1

    .line 75
    :cond_7
    :try_start_4
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v3

    const v4, 0x4c4b40

    if-le v3, v4, :cond_9

    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 82
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 75
    :cond_8
    return-object p1

    .line 76
    :cond_9
    :try_start_5
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :try_start_6
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 77
    const/16 v6, 0x2000

    :try_start_7
    new-array v6, v6, [B

    move v7, v1

    .line 78
    :goto_0
    invoke-virtual {v3, v6}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_d

    add-int/2addr v7, v8

    if-le v7, v4, :cond_c

    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 80
    :try_start_8
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v3, :cond_a

    :try_start_9
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 82
    :cond_a
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 78
    :cond_b
    return-object p1

    :cond_c
    :try_start_a
    invoke-virtual {v5, v6, v1, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 79
    :cond_d
    new-instance v1, Landroid/webkit/WebResourceResponse;

    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2, p1, v4}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 80
    :try_start_b
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    if-eqz v3, :cond_e

    :try_start_c
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 82
    :cond_e
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 79
    :cond_f
    return-object v1

    .line 76
    :catchall_0
    move-exception p1

    :try_start_d
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_e
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v3, :cond_10

    :try_start_f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v1

    :try_start_10
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10
    :goto_2
    throw p1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    .line 82
    :catchall_4
    move-exception p1

    goto :goto_4

    .line 81
    :catch_0
    move-exception p1

    move-object p1, v0

    goto :goto_3

    .line 82
    :catchall_5
    move-exception v0

    move-object v10, v0

    move-object v0, p1

    move-object p1, v10

    goto :goto_4

    .line 81
    :catch_1
    move-exception v0

    :goto_3
    :try_start_11
    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 82
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 81
    :cond_11
    return-object v0

    .line 82
    :goto_4
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_12
    throw p1

    .line 63
    :cond_13
    :goto_5
    invoke-direct {p0}, Lbr/com/sfc26/basenativa/MainActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 91
    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda3;-><init>(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lbr/com/sfc26/basenativa/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onActivityResult$1$br-com-sfc26-basenativa-MainActivity(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 2

    .line 125
    :try_start_0
    invoke-virtual {p0}, Lbr/com/sfc26/basenativa/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "wt"

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_0
    const-string p1, "Arquivo de backup salvo. Confira e teste a importa\u00e7\u00e3o."

    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_1
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2}, Ljava/io/IOException;-><init>()V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    const-string p1, "Falha ao salvar backup; crie outro arquivo."

    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->toast(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method synthetic lambda$onActivityResult$2$br-com-sfc26-basenativa-MainActivity(Ljava/lang/String;)V
    .locals 3

    .line 134
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "if(typeof window.SfcBackupLoaded===\'function\')window.SfcBackupLoaded("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ");"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$3$br-com-sfc26-basenativa-MainActivity(Landroid/net/Uri;)V
    .locals 7

    .line 128
    :try_start_0
    invoke-virtual {p0}, Lbr/com/sfc26/basenativa/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 129
    if-eqz p1, :cond_3

    const/16 v1, 0x2000

    :try_start_2
    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    .line 130
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v5, -0x1

    const-string v6, "Arquivo grande demais"

    if-eq v4, v5, :cond_1

    add-int/2addr v3, v4

    const v5, 0x2625a00

    if-gt v3, v5, :cond_0

    :try_start_3
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 131
    :cond_1
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const v3, 0x989680

    if-gt v2, v3, :cond_2

    .line 133
    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 134
    new-instance v2, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda0;-><init>(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lbr/com/sfc26/basenativa/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 135
    :try_start_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz p1, :cond_5

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_4

    .line 132
    :cond_2
    :try_start_6
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 128
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 129
    :cond_3
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 128
    :goto_1
    :try_start_7
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_4

    :try_start_9
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    .line 135
    :catch_0
    move-exception p1

    const-string p1, "N\u00e3o foi poss\u00edvel ler o backup."

    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->toast(Ljava/lang/String;)V

    .line 136
    :cond_5
    :goto_4
    return-void
.end method

.method synthetic lambda$toast$0$br-com-sfc26-basenativa-MainActivity(Ljava/lang/String;)V
    .locals 1

    .line 91
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 120
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 121
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v1

    .line 122
    :goto_0
    const/16 p3, 0xca

    if-ne p1, p3, :cond_3

    .line 123
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->pendingExport:Ljava/lang/String;

    iput-object v1, p0, Lbr/com/sfc26/basenativa/MainActivity;->pendingExport:Ljava/lang/String;

    .line 124
    if-eqz p2, :cond_2

    if-nez p1, :cond_1

    goto :goto_1

    .line 125
    :cond_1
    new-instance p3, Ljava/lang/Thread;

    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p1}, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;-><init>(Lbr/com/sfc26/basenativa/MainActivity;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    goto :goto_2

    .line 124
    :cond_2
    :goto_1
    return-void

    .line 126
    :cond_3
    const/16 p3, 0xc9

    if-ne p1, p3, :cond_4

    if-eqz p2, :cond_4

    .line 127
    new-instance p1, Ljava/lang/Thread;

    new-instance p3, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p2}, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda2;-><init>(Lbr/com/sfc26/basenativa/MainActivity;Landroid/net/Uri;)V

    invoke-direct {p1, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 136
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_3

    .line 126
    :cond_4
    :goto_2
    nop

    .line 138
    :goto_3
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 139
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 34
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    new-instance p1, Lbr/com/sfc26/basenativa/CareersStore;

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lbr/com/sfc26/basenativa/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "careers-v1"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Lbr/com/sfc26/basenativa/CareersStore;-><init>(Ljava/io/File;)V

    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->careers:Lbr/com/sfc26/basenativa/CareersStore;

    .line 36
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    .line 37
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    .line 38
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 39
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 40
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 41
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 42
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 43
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$1;

    invoke-direct {v0, p0}, Lbr/com/sfc26/basenativa/MainActivity$1;-><init>(Lbr/com/sfc26/basenativa/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 53
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Landroid/webkit/WebChromeClient;

    invoke-direct {v0}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 54
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$Careers;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lbr/com/sfc26/basenativa/MainActivity$Careers;-><init>(Lbr/com/sfc26/basenativa/MainActivity;Lbr/com/sfc26/basenativa/MainActivity$1;)V

    const-string v2, "SfcCareers"

    invoke-virtual {p1, v0, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$Backup;

    invoke-direct {v0, p0, v1}, Lbr/com/sfc26/basenativa/MainActivity$Backup;-><init>(Lbr/com/sfc26/basenativa/MainActivity;Lbr/com/sfc26/basenativa/MainActivity$1;)V

    const-string v2, "SfcBackup"

    invoke-virtual {p1, v0, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;

    invoke-direct {v0, p0, v1}, Lbr/com/sfc26/basenativa/MainActivity$Navigation;-><init>(Lbr/com/sfc26/basenativa/MainActivity;Lbr/com/sfc26/basenativa/MainActivity$1;)V

    const-string v1, "SfcNavigation"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    const-string v0, "https://app.sfc26.local/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 58
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 140
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    const-string v1, "SfcCareers"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "SfcBackup"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "SfcNavigation"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
