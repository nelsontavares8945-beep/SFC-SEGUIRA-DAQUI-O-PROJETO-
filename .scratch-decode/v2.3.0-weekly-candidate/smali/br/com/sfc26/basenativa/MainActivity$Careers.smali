.class final Lbr/com/sfc26/basenativa/MainActivity$Careers;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/sfc26/basenativa/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Careers"
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/sfc26/basenativa/MainActivity;


# direct methods
.method private constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Careers;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;Lbr/com/sfc26/basenativa/MainActivity$1;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$Careers;-><init>(Lbr/com/sfc26/basenativa/MainActivity;)V

    return-void
.end method

.method private failure(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 4

    .line 85
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "error"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Falha de armazenamento: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string p1, "{\"ok\":false}"

    return-object p1
.end method


# virtual methods
.method public list()Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 86
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "ids"

    new-instance v2, Lorg/json/JSONArray;

    iget-object v3, p0, Lbr/com/sfc26/basenativa/MainActivity$Careers;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v3}, Lbr/com/sfc26/basenativa/MainActivity;->access$500(Lbr/com/sfc26/basenativa/MainActivity;)Lbr/com/sfc26/basenativa/CareersStore;

    move-result-object v3

    invoke-virtual {v3}, Lbr/com/sfc26/basenativa/CareersStore;->list()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lbr/com/sfc26/basenativa/MainActivity$Careers;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public read(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 87
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "data"

    iget-object v2, p0, Lbr/com/sfc26/basenativa/MainActivity$Careers;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v2}, Lbr/com/sfc26/basenativa/MainActivity;->access$500(Lbr/com/sfc26/basenativa/MainActivity;)Lbr/com/sfc26/basenativa/CareersStore;

    move-result-object v2

    invoke-virtual {v2, p1}, Lbr/com/sfc26/basenativa/CareersStore;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$Careers;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Careers;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$500(Lbr/com/sfc26/basenativa/MainActivity;)Lbr/com/sfc26/basenativa/CareersStore;

    move-result-object v0

    invoke-virtual {v0, p1}, Lbr/com/sfc26/basenativa/CareersStore;->delete(Ljava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "ok"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$Careers;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 88
    :try_start_0
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Careers;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$500(Lbr/com/sfc26/basenativa/MainActivity;)Lbr/com/sfc26/basenativa/CareersStore;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lbr/com/sfc26/basenativa/CareersStore;->write(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "ok"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$Careers;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
