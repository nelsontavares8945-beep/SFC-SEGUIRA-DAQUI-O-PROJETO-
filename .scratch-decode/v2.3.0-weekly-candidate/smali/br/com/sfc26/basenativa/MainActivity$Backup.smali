.class final Lbr/com/sfc26/basenativa/MainActivity$Backup;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/sfc26/basenativa/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Backup"
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/sfc26/basenativa/MainActivity;


# direct methods
.method private constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;Lbr/com/sfc26/basenativa/MainActivity$1;)V
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$Backup;-><init>(Lbr/com/sfc26/basenativa/MainActivity;)V

    return-void
.end method


# virtual methods
.method public exportCode(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 104
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x989680

    if-gt v0, v1, :cond_1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    int-to-long v0, v0

    const-wide/32 v2, 0x2625a00

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_0

    .line 105
    :cond_0
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    new-instance v1, Lbr/com/sfc26/basenativa/MainActivity$Backup$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$Backup$$ExternalSyntheticLambda1;-><init>(Lbr/com/sfc26/basenativa/MainActivity$Backup;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lbr/com/sfc26/basenativa/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 111
    return-void

    .line 104
    :cond_1
    :goto_0
    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    const-string v0, "Backup inv\u00e1lido ou grande demais."

    invoke-static {p1, v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$900(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public importCode()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 113
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    new-instance v1, Lbr/com/sfc26/basenativa/MainActivity$Backup$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lbr/com/sfc26/basenativa/MainActivity$Backup$$ExternalSyntheticLambda0;-><init>(Lbr/com/sfc26/basenativa/MainActivity$Backup;)V

    invoke-virtual {v0, v1}, Lbr/com/sfc26/basenativa/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 117
    return-void
.end method

.method synthetic lambda$exportCode$0$br-com-sfc26-basenativa-MainActivity$Backup(Ljava/lang/String;)V
    .locals 2

    .line 106
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$1000(Lbr/com/sfc26/basenativa/MainActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    const-string v0, "Conclua o backup anterior."

    invoke-static {p1, v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$900(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)V

    return-void

    .line 107
    :cond_0
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->access$1002(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 108
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "application/json"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.extra.TITLE"

    const-string v1, "SFC26-backup.json"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    const/16 v1, 0xca

    invoke-virtual {v0, p1, v1}, Lbr/com/sfc26/basenativa/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$1002(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    const-string v0, "N\u00e3o foi poss\u00edvel abrir o seletor de arquivos."

    invoke-static {p1, v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$900(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)V

    .line 110
    :goto_0
    return-void
.end method

.method synthetic lambda$importCode$1$br-com-sfc26-basenativa-MainActivity$Backup()V
    .locals 3

    .line 114
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    const/16 v2, 0xc9

    invoke-virtual {v1, v0, v2}, Lbr/com/sfc26/basenativa/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Backup;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    const-string v1, "N\u00e3o foi poss\u00edvel abrir o seletor de arquivos."

    invoke-static {v0, v1}, Lbr/com/sfc26/basenativa/MainActivity;->access$900(Lbr/com/sfc26/basenativa/MainActivity;Ljava/lang/String;)V

    .line 116
    :goto_0
    return-void
.end method
