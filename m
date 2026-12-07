Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E60606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=Ilgrdrib
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaay8-0003hT-0l; Mon, 07 Dec 2026 10:49:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xaaxO-00029u-JK; Mon, 07 Dec 2026 10:48:57 -0500
Received: from 2.mo15.mail-out.ovh.net ([5.135.90.179])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xaaxM-00049k-51; Mon, 07 Dec 2026 10:48:50 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.58.168])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jjmjH3dDXz3xl9;
 Mon,  7 Dec 2026 15:48:35 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 16:48:34 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>, Guillaume
 Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v5 2/3] nbd/client-connection: Fix client returning a closed
 channel
Date: Mon, 7 Dec 2026 16:47:48 +0100
Message-ID: <20261207154749.2403703-3-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207154749.2403703-1-guillaume.vincke@ovhcloud.com>
References: <20261207154749.2403703-1-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 15371629955216916924
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFW4IVb3g0z4FcClPmxb4TJIYh/VQLv/hsmwN33uxR/onZxp1VdSVfsk8I2to1puZMAxLfhkdX3trO+CYJVwQylXM4o3HOakQII3F6nt7i+7MozThwR5SKw7Yngg3Ot+7reDtOh7xlUiUkhsNcjl03qXFhaFAO7BOhkfrLfMD8BLDQr6+PTxqwnBn5YQdgR+fdfo2DEh9kJwq7gxZNidUfC3fW1y41+t2Go0w8NcTFE+t/tPvMU3+NlvRPzlGivb8GBu+VhfEmJYPRmcW2y61Oqea9pdhNtz4ftGJQTFjV36bi1NzJY6aqYuMprxPzHQREPjgTh0Sr//KtTvjhbZGjDFtIwxyzd7nF5PQIqnUEpRwr8RBp5dK+7mxz6idx+7DMHaMXgW/+h5MyT0fXc8m5vVuPxYOiT2KQBFGxYKYK1DNqxWMNTsxMEKfkX9+swyPBHMusgkKruWNQaLUgMbacjlOMIT0ImP666fQc1gtluWRutj02sCbwWQ97ZFDDavnn5WleNJh6aP0yvKyp9gL0PirccOh2pBVXRcIxrgy6AElwEt1Ziz62k8z+/eGFg9pJJecI3EQntgKOLQLOCDYKAmf//bVvclrICpli7z7fbfUzLzSjEW6BPaY+DCI4WVsBDjLvf+35pgKWaYSfyEv2rp+Y3u7JOjwqdqIFCGqYCKg
DKIM-Signature: a=rsa-sha256; bh=orU4J/mx4m/MEfnTchGJvki2thT6Jde5qmgAEY13Un4=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796658515; v=1; 
 b=IlgrdribjQDLv+8cW30zekTXP6gnpUuO22JPkx7aWuTOKkXR2zFO2GAiR3OSus0p/bSTPEEJ
 0McVllWIa+GGg8SC2kFuiW494SaRNgmJjQ2PZOlU4hjKqxXgKnunOeIv6UyTjrIwJ91EJsejzt2
 7hbDayIC8ftjXNIEma8RLPzo=
Received-SPF: pass client-ip=5.135.90.179;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=2.mo15.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-To: guillaume.vincke@ovhcloud.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a server closes the connection after a successful handshake but
before running any operations, the channel returned by
nbd_co_establish_connection() is the closed one and the connect thread
is not started.

When configured with reconnect-delay=0 (the default), this situation
generates at least two IO errors. The first one happens when trying to
issue an operation to the closed socket. The connect thread will be
started on the next request, which may happen long after, and will
create the second error as nbd_co_establish_connection() returns a NULL
channel.

Use qio_channel_add_watch() to watch the parked channel and drop it
when its peer closes it.

G_IO_HUP is raised when the server disconnects using UNIX sockets but
on TCP it is only raised once both directions are shut down so a peer
FIN does not raise it. To cope with that limitation, G_IO_IN is also
watched. A parked channel is not expected to receive anything, so any
read that does not result in a "would block" means that the channel can
be dropped.

With TLS, G_IO_IN also fires for non-data records. Reading through the
TLS channel consumes them, and the channel is only kept when the read
would block.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 nbd/client-connection.c | 90 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 88 insertions(+), 2 deletions(-)

diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index af92f607b8..25d89b4659 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -65,6 +65,7 @@ struct NBDClientConnection {
     /* All further fields are accessed only under mutex */
     bool running; /* thread is running now */
     bool detached; /* thread is detached and should cleanup the state */
+    guint channel_tag; /* parked channel watched tag, 0 if not watched */
 
     /*
      * wait_co: if non-NULL, which coroutine to wake in
@@ -128,11 +129,42 @@ NBDClientConnection *nbd_client_connection_new(const SocketAddress *saddr,
     return conn;
 }
 
+/* Called with conn->mutex held. */
+static void nbd_client_connection_unwatch_close(NBDClientConnection *conn)
+{
+    if (conn->channel_tag == 0) {
+        return;
+    }
+
+    g_source_remove(conn->channel_tag);
+    conn->channel_tag = 0;
+}
+
+/*
+ * Called with conn->mutex held, or by the connect thread while it owns the
+ * channels.
+ */
+static void nbd_client_connection_drop_channel(NBDClientConnection *conn)
+{
+    QIOChannel *ioc;
+
+    assert(conn->sioc);
+    ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
+
+    nbd_client_connection_unwatch_close(conn);
+
+    qio_channel_close(ioc, NULL);
+    object_unref(OBJECT(conn->ioc));
+    object_unref(OBJECT(conn->sioc));
+
+    conn->ioc = NULL;
+    conn->sioc = NULL;
+}
+
 static void nbd_client_connection_do_free(NBDClientConnection *conn)
 {
     if (conn->sioc) {
-        qio_channel_close(QIO_CHANNEL(conn->sioc), NULL);
-        object_unref(OBJECT(conn->sioc));
+        nbd_client_connection_drop_channel(conn);
     }
     error_free(conn->err);
     qapi_free_SocketAddress(conn->saddr);
@@ -143,6 +175,50 @@ static void nbd_client_connection_do_free(NBDClientConnection *conn)
     g_free(conn);
 }
 
+static gboolean nbd_client_connection_watch_close_cb(QIOChannel *ioc,
+                                                     GIOCondition cond,
+                                                     gpointer opaque)
+{
+    NBDClientConnection *conn = opaque;
+    char c;
+    ssize_t len;
+    QIOChannel *conn_ioc;
+
+    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
+        if (g_source_is_destroyed(g_main_current_source())) {
+            return G_SOURCE_REMOVE;   /* stale: don't touch conn */
+        }
+        assert(!conn->running && conn->sioc);
+
+        if (cond & G_IO_IN) {
+            conn_ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
+            len = qio_channel_read(conn_ioc, &c, 1, NULL);
+            if (len == QIO_CHANNEL_ERR_BLOCK) {
+                return G_SOURCE_CONTINUE;
+            }
+        }
+
+        nbd_client_connection_drop_channel(conn);
+    }
+    return G_SOURCE_REMOVE;
+}
+
+/* Called with conn->mutex held. */
+static void nbd_client_connection_watch_close(NBDClientConnection *conn)
+{
+    QIOChannel *ioc;
+
+    if (!conn->sioc || !conn->do_negotiation) {
+        return;
+    }
+
+    ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
+    assert(!conn->channel_tag);
+    conn->channel_tag = qio_channel_add_watch(
+        ioc, G_IO_HUP | G_IO_IN,
+        nbd_client_connection_watch_close_cb, conn, NULL);
+}
+
 /*
  * Connect to @addr and do NBD negotiation if @info is not null. If @tlscreds
  * are given @outioc is returned. @outioc is provided only on success.  The call
@@ -217,6 +293,13 @@ static void *connect_thread_func(void *opaque)
                           conn->tlscreds, conn->tlshostname,
                           &conn->ioc, &local_err);
 
+        if (ret == 0 &&
+            !qio_channel_set_blocking(
+                conn->ioc ?: QIO_CHANNEL(conn->sioc), false, &local_err)) {
+            nbd_client_connection_drop_channel(conn);
+            ret = -1;
+        }
+
         /*
          * conn->updated_info will finally be returned to the user. Clear the
          * pointers to our internally allocated strings, which are IN parameters
@@ -248,6 +331,7 @@ static void *connect_thread_func(void *opaque)
             }
         }
 
+        nbd_client_connection_watch_close(conn);
         break;
     }
 
@@ -301,6 +385,8 @@ static QIOChannel *
 nbd_client_connection_take_channel(NBDClientConnection *conn,
                                    NBDExportInfo *info)
 {
+    nbd_client_connection_unwatch_close(conn);
+
     if (conn->do_negotiation) {
         memcpy(info, &conn->updated_info, sizeof(*info));
         if (conn->ioc) {
-- 
2.43.0


