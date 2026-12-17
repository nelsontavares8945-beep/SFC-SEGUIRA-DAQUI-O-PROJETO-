.class Lbr/com/sfc26/basenativa/MainActivity$1;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/sfc26/basenativa/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/sfc26/basenativa/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$1;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 8

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GET"

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v2, "https://app.sfc26.local/index.html"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v3, "index.html"

    const-string v4, "text/html"

    goto :goto_0

    :cond_0
    const-string v2, "https://app.sfc26.local/audio/sfc26-menu-anthem.mp3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v3, "audio/sfc26-menu-anthem.mp3"

    const-string v4, "audio/mpeg"

    goto :goto_0

    :cond_1
    const-string v2, "https://app.sfc26.local/audio/sfc26-whistle-kickoff.mp3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v3, "audio/sfc26-whistle-kickoff.mp3"

    const-string v4, "audio/mpeg"

    goto :goto_0

    :cond_2
    const-string v2, "https://app.sfc26.local/audio/sfc26-whistle-play.mp3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v3, "audio/sfc26-whistle-play.mp3"

    const-string v4, "audio/mpeg"

    goto :goto_0

    :cond_3
    const-string v2, "https://app.sfc26.local/audio/sfc26-goal-shout.wav"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v3, "audio/sfc26-goal-shout.wav"

    const-string v4, "audio/wav"

    goto :goto_0

    :cond_4
    const-string v2, "https://app.sfc26.local/audio/sfc26-goal-shout.mp3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v3, "audio/sfc26-goal-shout.mp3"

    const-string v4, "audio/mpeg"

    goto :goto_0

    :cond_5
    const-string v2, "https://app.sfc26.local/audio/sfc26-goal-shout-2.mp3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v3, "audio/sfc26-goal-shout-2.mp3"

    const-string v4, "audio/mpeg"

    :goto_0
    :try_start_0
    iget-object v5, p0, Lbr/com/sfc26/basenativa/MainActivity$1;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-virtual {v5}, Lbr/com/sfc26/basenativa/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    new-instance v5, Landroid/webkit/WebResourceResponse;

    const-string v6, "text/html"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const-string v6, "UTF-8"

    goto :goto_1

    :cond_6
    const/4 v6, 0x0

    :goto_1
    invoke-direct {v5, v4, v6, v7}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    :catch_0
    move-exception v0

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$1;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$000(Lbr/com/sfc26/basenativa/MainActivity;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0

    :cond_7
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$1;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0, p2}, Lbr/com/sfc26/basenativa/MainActivity;->access$100(Lbr/com/sfc26/basenativa/MainActivity;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 44
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "https://app.sfc26.local/index.html"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
