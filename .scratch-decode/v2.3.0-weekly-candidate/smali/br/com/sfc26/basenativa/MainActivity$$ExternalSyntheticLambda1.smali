.class public final synthetic Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/sfc26/basenativa/MainActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;->f$0:Lbr/com/sfc26/basenativa/MainActivity;

    iput-object p2, p0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;->f$0:Lbr/com/sfc26/basenativa/MainActivity;

    iget-object v1, p0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lbr/com/sfc26/basenativa/MainActivity$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lbr/com/sfc26/basenativa/MainActivity;->lambda$onActivityResult$1$br-com-sfc26-basenativa-MainActivity(Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method
