Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942EE606AB39
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GiYhw8Nx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfiey-0004dS-Vt; Mon, 21 Dec 2026 14:03:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xfieq-0004bA-3F
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:02:53 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xfiec-0003aS-Rs
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:02:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797879753;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=C1+x99bNCgxDn6d+9dK4FK9oVED3ubVvX4tyOI49AW8=;
 b=GiYhw8NxmdpaVOwTFbtcX8b3S1vEZbPZ5G3n9oeQep8RbL3LI6nr4aVjx7FKF6ydHbMJNi
 0XGZidl8vfTUhftuRUWkVlUBp11qtOTHpA/HUWyMmJusaXS+hShkuyq4GP7SeyC1su8Bb0
 HTIDYZU8cwGk5E3iscPQKjb6erBfySE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-215-SsxgC1pyMLevSWyWpQ5GeQ-1; Mon,
 21 Dec 2026 19:02:30 +0000
X-MC-Unique: SsxgC1pyMLevSWyWpQ5GeQ-1
X-Mimecast-MFC-AGG-ID: SsxgC1pyMLevSWyWpQ5GeQ_1797879749
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E570A19560BA; Mon, 21 Dec 2026 19:02:28 +0000 (UTC)
Received: from eblake.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EF4EF420; Mon, 21 Dec 2026 19:02:26 +0000 (UTC)
From: Eric Blake <eblake@redhat.com>
To: qemu-devel@nongnu.org
Cc: Guillaume Vincke <guillaume.vincke@ovhcloud.com>,
 Markus Armbruster <armbru@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org (open list:Network Block Dev...)
Subject: [PULL 1/5] nbd: Add an unstable query for the client state
Date: Mon, 21 Dec 2026 13:01:55 -0600
Message-ID: <20261221190223.3230085-8-eblake@redhat.com>
In-Reply-To: <20261221190223.3230085-7-eblake@redhat.com>
References: <20261221190223.3230085-7-eblake@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>

At the moment, NBD client internals cannot be accessed. Therefore,
tests have to infer the client state from I/O results and wait with
sleeps, which is racy.

Add the x-debug-query-nbd-client QMP command that reports the state of
the client's connection and of its connector. Other fields will be
added when needed.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
Message-ID: <20261203122055.134148-2-guillaume.vincke@ovhcloud.com>
Reviewed-by: Eric Blake <eblake@redhat.com>
Signed-off-by: Eric Blake <eblake@redhat.com>
---
 qapi/block-core.json    | 87 +++++++++++++++++++++++++++++++++++++++++
 include/block/nbd.h     |  4 ++
 block/nbd.c             | 84 +++++++++++++++++++++++++--------------
 nbd/client-connection.c | 22 +++++++++++
 4 files changed, 168 insertions(+), 29 deletions(-)

diff --git a/qapi/block-core.json b/qapi/block-core.json
index 7aa4fa2df93..be5d1200718 100644
--- a/qapi/block-core.json
+++ b/qapi/block-core.json
@@ -2217,6 +2217,93 @@
   'features': [ 'unstable' ],
   'allow-preconfig': true }

+##
+# @NbdClientState:
+#     An enumeration of NBD client states.
+#
+# @connecting-wait: No active connection.  Reached when the client
+#     hits an I/O error.  A request waits for the connection attempt
+#     to finish, while reconnect-delay has not expired.
+#
+# @connecting-nowait: No active connection.  Reached when
+#     reconnect-delay expires.  A request fails at once if no channel
+#     is ready.
+#
+# @connected: Client has a valid connection.  Reached when a request
+#     gets a channel from the connector.
+#
+# @quit: Client stopped and will never reconnect.  New requests
+#     fail.  A running attempt or a parked channel stays until the
+#     node is closed.  Reached on fatal error, teardown or yank.
+#
+# Since: 12.0
+##
+{ 'enum': 'NbdClientState',
+  'data': [ 'connecting-wait', 'connecting-nowait', 'connected', 'quit' ] }
+
+##
+# @NbdClientConnectorState:
+#     An enumeration of NBD client connector states.
+#
+# @idle: No connection attempt running and no parked channel.  In
+#     'connecting-wait' or 'connecting-nowait', the next request
+#     starts an attempt.
+#
+# @running: Connection attempt is in progress.  A request waits or
+#     fails, as described in 'connecting-wait' and
+#     'connecting-nowait'.
+#
+# @parked: Connection was successful and channel is kept.  The next
+#     request takes the channel and the client goes to 'connected'.
+#
+# Since: 12.0
+##
+{ 'enum': 'NbdClientConnectorState',
+  'data': [ 'idle', 'running', 'parked' ] }
+
+##
+# @XDbgNbdClientConnector:
+#     The NBD connector information.
+#
+# @state: State of the connector.
+#
+# Since: 12.0
+##
+{ 'struct': 'XDbgNbdClientConnector',
+  'data': { 'state': 'NbdClientConnectorState' } }
+
+##
+# @XDbgNbdClient:
+#     The NBD connection state of the client and its connector.
+#
+# @state: The client state.
+#
+# @connector: The connector details.
+#
+# Since: 12.0
+##
+{ 'struct': 'XDbgNbdClient',
+  'data': { 'state': 'NbdClientState',
+            'connector': 'XDbgNbdClientConnector' } }
+
+##
+# @x-debug-query-nbd-client:
+#     Get the NBD client state.
+#
+# @node-name: node name of a block node using the nbd driver.
+#     Use `query-named-block-nodes` to list block nodes.
+#
+# Features:
+#
+# @unstable: This command is meant for debugging and testing.
+#
+# Since: 12.0
+##
+{ 'command': 'x-debug-query-nbd-client',
+  'data': { 'node-name': 'str' },
+  'returns': 'XDbgNbdClient',
+  'features': [ 'unstable' ] }
+
 ##
 # @drive-mirror:
 #     Start mirroring a block device's writes to a new destination.
diff --git a/include/block/nbd.h b/include/block/nbd.h
index ab40842da9a..b7a1a8ebbe7 100644
--- a/include/block/nbd.h
+++ b/include/block/nbd.h
@@ -23,6 +23,7 @@
 #include "block/export.h"
 #include "io/channel-socket.h"
 #include "crypto/tlscreds.h"
+#include "qapi/qapi-types-block-core.h"
 #include "qapi/error.h"
 #include "qemu/bswap.h"

@@ -492,6 +493,9 @@ const char *nbd_mode_lookup(NBDMode mode);
 /* nbd/client-connection.c */
 void nbd_client_connection_enable_retry(NBDClientConnection *conn);

+NbdClientConnectorState
+nbd_client_get_connector_state(NBDClientConnection *conn);
+
 NBDClientConnection *nbd_client_connection_new(const SocketAddress *saddr,
                                                bool do_negotiation,
                                                const char *export_name,
diff --git a/block/nbd.c b/block/nbd.c
index fb4295bb235..01f27db7262 100644
--- a/block/nbd.c
+++ b/block/nbd.c
@@ -35,9 +35,11 @@
 #include "qemu/cutils.h"
 #include "qemu/main-loop.h"

+#include "qapi/qapi-commands-block-core.h"
 #include "qapi/qapi-visit-sockets.h"
 #include "qobject/qstring.h"
 #include "qapi/clone-visitor.h"
+#include "qapi/error.h"

 #include "block/qdict.h"
 #include "block/nbd.h"
@@ -58,13 +60,6 @@ typedef struct {
     bool receiving;         /* sleeping in the yield in nbd_receive_replies */
 } NBDClientRequest;

-typedef enum NBDClientState {
-    NBD_CLIENT_CONNECTING_WAIT,
-    NBD_CLIENT_CONNECTING_NOWAIT,
-    NBD_CLIENT_CONNECTED,
-    NBD_CLIENT_QUIT
-} NBDClientState;
-
 typedef struct BDRVNBDState {
     QIOChannel *ioc; /* The current I/O channel */
     NBDExportInfo info;
@@ -74,7 +69,7 @@ typedef struct BDRVNBDState {
      * reconnect_delay_timer.
      */
     QemuMutex requests_lock;
-    NBDClientState state;
+    NbdClientState state;
     CoQueue free_sema;
     unsigned in_flight;
     NBDClientRequest requests[MAX_NBD_REQUESTS];
@@ -176,17 +171,17 @@ static void coroutine_fn nbd_recv_coroutines_wake(BDRVNBDState *s)
 /* Called with s->requests_lock held.  */
 static void coroutine_fn nbd_channel_error_locked(BDRVNBDState *s, int ret)
 {
-    if (s->state == NBD_CLIENT_CONNECTED) {
+    if (s->state == NBD_CLIENT_STATE_CONNECTED) {
         qio_channel_shutdown(s->ioc, QIO_CHANNEL_SHUTDOWN_BOTH, NULL);
     }

     if (ret == -EIO) {
-        if (s->state == NBD_CLIENT_CONNECTED) {
-            s->state = s->reconnect_delay ? NBD_CLIENT_CONNECTING_WAIT :
-                                            NBD_CLIENT_CONNECTING_NOWAIT;
+        if (s->state == NBD_CLIENT_STATE_CONNECTED) {
+            s->state = s->reconnect_delay ? NBD_CLIENT_STATE_CONNECTING_WAIT :
+                                            NBD_CLIENT_STATE_CONNECTING_NOWAIT;
         }
     } else {
-        s->state = NBD_CLIENT_QUIT;
+        s->state = NBD_CLIENT_STATE_QUIT;
     }
 }

@@ -210,10 +205,10 @@ static void reconnect_delay_timer_cb(void *opaque)

     reconnect_delay_timer_del(s);
     WITH_QEMU_LOCK_GUARD(&s->requests_lock) {
-        if (s->state != NBD_CLIENT_CONNECTING_WAIT) {
+        if (s->state != NBD_CLIENT_STATE_CONNECTING_WAIT) {
             return;
         }
-        s->state = NBD_CLIENT_CONNECTING_NOWAIT;
+        s->state = NBD_CLIENT_STATE_CONNECTING_NOWAIT;
     }
     nbd_co_establish_connection_cancel(s->conn);
 }
@@ -243,7 +238,7 @@ static void nbd_teardown_connection(BlockDriverState *bs)
     }

     WITH_QEMU_LOCK_GUARD(&s->requests_lock) {
-        s->state = NBD_CLIENT_QUIT;
+        s->state = NBD_CLIENT_STATE_QUIT;
     }
 }

@@ -279,7 +274,7 @@ static bool nbd_client_will_reconnect(BDRVNBDState *s)
      * Called only after a socket error, so this is not performance sensitive.
      */
     QEMU_LOCK_GUARD(&s->requests_lock);
-    return s->state == NBD_CLIENT_CONNECTING_WAIT;
+    return s->state == NBD_CLIENT_STATE_CONNECTING_WAIT;
 }

 /*
@@ -371,7 +366,7 @@ int coroutine_fn nbd_co_do_establish_connection(BlockDriverState *bs,

     /* successfully connected */
     WITH_QEMU_LOCK_GUARD(&s->requests_lock) {
-        s->state = NBD_CLIENT_CONNECTED;
+        s->state = NBD_CLIENT_STATE_CONNECTED;
     }

     return 0;
@@ -380,15 +375,15 @@ int coroutine_fn nbd_co_do_establish_connection(BlockDriverState *bs,
 /* Called with s->requests_lock held.  */
 static bool nbd_client_connecting(BDRVNBDState *s)
 {
-    return s->state == NBD_CLIENT_CONNECTING_WAIT ||
-        s->state == NBD_CLIENT_CONNECTING_NOWAIT;
+    return s->state == NBD_CLIENT_STATE_CONNECTING_WAIT ||
+        s->state == NBD_CLIENT_STATE_CONNECTING_NOWAIT;
 }

 /* Called with s->requests_lock taken.  */
 static void coroutine_fn GRAPH_RDLOCK nbd_reconnect_attempt(BDRVNBDState *s)
 {
     int ret;
-    bool blocking = s->state == NBD_CLIENT_CONNECTING_WAIT;
+    bool blocking = s->state == NBD_CLIENT_STATE_CONNECTING_WAIT;

     /*
      * Now we are sure that nobody is accessing the channel, and no one will
@@ -402,7 +397,7 @@ static void coroutine_fn GRAPH_RDLOCK nbd_reconnect_attempt(BDRVNBDState *s)
     if (blocking && !s->reconnect_delay_timer) {
         /*
          * It's the first reconnect attempt after switching to
-         * NBD_CLIENT_CONNECTING_WAIT
+         * NBD_CLIENT_STATE_CONNECTING_WAIT
          */
         g_assert(s->reconnect_delay);
         reconnect_delay_timer_init(s,
@@ -517,17 +512,17 @@ nbd_co_send_request(BlockDriverState *bs, NBDRequest *request,

     qemu_mutex_lock(&s->requests_lock);
     while (s->in_flight == MAX_NBD_REQUESTS ||
-           (s->state != NBD_CLIENT_CONNECTED && s->in_flight > 0)) {
+           (s->state != NBD_CLIENT_STATE_CONNECTED && s->in_flight > 0)) {
         qemu_co_queue_wait(&s->free_sema, &s->requests_lock);
     }

     s->in_flight++;
-    if (s->state != NBD_CLIENT_CONNECTED) {
+    if (s->state != NBD_CLIENT_STATE_CONNECTED) {
         if (nbd_client_connecting(s)) {
             nbd_reconnect_attempt(s);
             qemu_co_queue_restart_all(&s->free_sema);
         }
-        if (s->state != NBD_CLIENT_CONNECTED) {
+        if (s->state != NBD_CLIENT_STATE_CONNECTED) {
             rc = -EIO;
             goto err;
         }
@@ -1573,7 +1568,7 @@ static void nbd_yank(void *opaque)

     QEMU_LOCK_GUARD(&s->requests_lock);
     qio_channel_shutdown(s->ioc, QIO_CHANNEL_SHUTDOWN_BOTH, NULL);
-    s->state = NBD_CLIENT_QUIT;
+    s->state = NBD_CLIENT_STATE_QUIT;
 }

 static void nbd_client_close(BlockDriverState *bs)
@@ -2016,7 +2011,7 @@ static int nbd_open(BlockDriverState *bs, QDict *options, int flags,
                         s->open_timeout * NANOSECONDS_PER_SECOND);
     }

-    s->state = NBD_CLIENT_CONNECTING_WAIT;
+    s->state = NBD_CLIENT_STATE_CONNECTING_WAIT;
     ret = nbd_do_establish_connection(bs, true, errp);
     if (ret < 0) {
         goto fail;
@@ -2185,8 +2180,8 @@ static void nbd_cancel_in_flight(BlockDriverState *bs)
     reconnect_delay_timer_del(s);

     qemu_mutex_lock(&s->requests_lock);
-    if (s->state == NBD_CLIENT_CONNECTING_WAIT) {
-        s->state = NBD_CLIENT_CONNECTING_NOWAIT;
+    if (s->state == NBD_CLIENT_STATE_CONNECTING_WAIT) {
+        s->state = NBD_CLIENT_STATE_CONNECTING_NOWAIT;
     }
     qemu_mutex_unlock(&s->requests_lock);

@@ -2305,6 +2300,37 @@ static BlockDriver bdrv_nbd_unix = {
     .bdrv_detach_aio_context    = nbd_detach_aio_context,
 };

+XDbgNbdClient *qmp_x_debug_query_nbd_client(const char *node_name,
+                                            Error **errp)
+{
+    BlockDriverState *bs;
+    BDRVNBDState *s;
+    XDbgNbdClient *info;
+
+    bs = bdrv_find_node(node_name);
+    if (!bs) {
+        error_setg(errp, "Node '%s' not found", node_name);
+        return NULL;
+    }
+
+    if (bs->drv != &bdrv_nbd &&
+        bs->drv != &bdrv_nbd_tcp &&
+        bs->drv != &bdrv_nbd_unix) {
+        error_setg(errp, "Node '%s' is not an NBD client", node_name);
+        return NULL;
+    }
+
+    s = bs->opaque;
+    info = g_new0(XDbgNbdClient, 1);
+    WITH_QEMU_LOCK_GUARD(&s->requests_lock) {
+        info->state = s->state;
+        info->connector = g_new0(XDbgNbdClientConnector, 1);
+        info->connector->state = nbd_client_get_connector_state(s->conn);
+    }
+
+    return info;
+}
+
 static void bdrv_nbd_init(void)
 {
     bdrv_register(&bdrv_nbd);
diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index 6a4f0807170..231164766e5 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -42,6 +42,10 @@ struct NBDClientConnection {
     bool do_negotiation;
     bool do_retry;

+    /*
+     * @mutex is taken under BDRVNBDState.requests_lock. Calling back into the
+     * block driver with it held is unsafe.
+     */
     QemuMutex mutex;

     NBDExportInfo updated_info;
@@ -78,6 +82,24 @@ void nbd_client_connection_enable_retry(NBDClientConnection *conn)
     conn->do_retry = true;
 }

+NbdClientConnectorState
+nbd_client_get_connector_state(NBDClientConnection *conn)
+{
+    NbdClientConnectorState ret;
+
+    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
+        if (conn->running) {
+            ret = NBD_CLIENT_CONNECTOR_STATE_RUNNING;
+        } else if (conn->sioc) {
+            ret = NBD_CLIENT_CONNECTOR_STATE_PARKED;
+        } else {
+            ret = NBD_CLIENT_CONNECTOR_STATE_IDLE;
+        }
+    }
+
+    return ret;
+}
+
 NBDClientConnection *nbd_client_connection_new(const SocketAddress *saddr,
                                                bool do_negotiation,
                                                const char *export_name,
-- 
2.56.1


