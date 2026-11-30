Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F54606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=JTUxNNTf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY0kr-0003m7-US; Mon, 30 Nov 2026 07:45:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xY0kp-0003lH-I6
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:45:11 -0500
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xY0kn-0002Xj-42
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:45:11 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.37.118])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jdNyp45bDz3ww1;
 Mon, 30 Nov 2026 12:45:06 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 13:45:05 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Guillaume Vincke
 <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v4 2/3] nbd/client-connection: Fix client returning a closed
 TLS channel
Date: Mon, 30 Nov 2026 13:44:43 +0100
Message-ID: <20261130124444.256725-3-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 8057502684973515047
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGeTJh/n+PBktL3YV2PRXo6qwQ1P/OodrcHBRNeL8uiYZhVeZTMVmzCPtemsk9rKkiED5Z6g++1Xf+3vslCzawrIRFHWdbpCRg6Smuz2nDZ2C04sZk0M6cokXsIwcRFIlD5RT74faBYArSF2pyTdGNmwgwK8nKJkvkuP4RbkTUTgLohuMYt/DAE6H0ApUret87X8kT+owTP73X5pbHmzBBrUiy+ZElFnK5OcXp629AgAxrHXoFV2ImN7R8fTULkxHvT2KTFf0DkXHP+alazFU4YlUiKrFFMyUXmNGuzinmrfdJxuCZTTv9kSkCFjYRavpTMT6udkujYPx4IQV8IV9VMjOYkgsvCmF8crKjTVKz28R4eYypsTTybjTB6ULGiZt/UrTfEgkgoSmwoaIOYC3g0RDRbH9ljV6wD+9dBCq1NRrCKkeAZewxyXUcprbMQ5MhpKUuWsnf0/5yIp3RSwOvdTYAg3zLWRaQAtoq7P6bMkABH3YhBfVZbjdN3QMGAtZOFXXGhzYcvHg7cSRxMzL7JDgppq1V00R5nvZ1RO5l4Sa1q31TLwOeW+xyMqKseJrBoQs6T4MqNai/JG5YFS1hX5RsBj+t7c7ohoD5YLmXMh+spEYPcdWZEtF9dz/QjPxOW/YXpCTfTXPfYoNtCQ4SzHYb+pJecWQ9uP67QFq43Pw
DKIM-Signature: a=rsa-sha256; bh=ckhqmm20XOwGg1Faugh+uMrf8pnSo9uyh0FIleQTJpg=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796042707; v=1; 
 b=JTUxNNTfvBOP+IZbIGlb1YIigmgBdKb1YD9HakJiLj21a/xMxmbfpZ7ub19HJoPUX0AXb+s/
 +ObIrhEH2c+Lik4cw3JQiyj8qQlfxH1euozM6FKum11dec1ItJw0ZHvGTh5gTX3T2g2DwiC3Ms2
 prdN6VsPHHCvRiKOEWbA8wFE=
Received-SPF: pass client-ip=5.135.90.178;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo15.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The previous patch adds a verification on the client connection parked
channel to reconnect it when closed instead of returning it. That patch
handles plain channels but fails TLS as a server may send a
close_notify, or TLS 1.3 records before closing, leaving bytes in the
socket and reporting the closed channel as alive.

Add the nbd_idle_tls_channel_is_closed() function which is the TLS
counterpart of nbd_channel_is_closed(). As gnutls handles one record
per read, it reads until the socket is empty, to reach a close queued
behind other records. The fact that it needs to process the whole
content makes this function only safe when the channel is idle, which
is our case because the parked channel is negotiated and has not
carried any request yet.

The nbd_parked_channel_is_closed() function is also added to switch
between the two cases.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 nbd/client-connection.c | 54 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index 78caea3c37..0a8a0d836d 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -313,6 +313,58 @@ static bool nbd_channel_is_closed(QIOChannel *ioc)
     return len == 0 || (len < 0 && len != QIO_CHANNEL_ERR_BLOCK);
 }
 
+/*
+ * Only called on a non-blocking channel while the thread isn't running.
+ * Only true when the peer closed the channel. Does not detect if dead.
+ */
+static bool nbd_idle_tls_channel_is_closed(QIOChannelTLS *tioc)
+{
+    char data;
+    struct iovec iov = { .iov_base = &data, .iov_len = 1 };
+    QIOChannel *ioc = QIO_CHANNEL(tioc);
+    ssize_t len;
+
+    for (;;) {
+        if (qio_channel_readv(ioc, &iov, 1, NULL) != QIO_CHANNEL_ERR_BLOCK) {
+            /* Reached EOF, got an error or got unexpected data */
+            return true;
+        }
+
+        len = qio_channel_readv_full(tioc->master,
+                                     &iov,
+                                     1,
+                                     NULL,
+                                     NULL,
+                                     QIO_CHANNEL_READ_FLAG_MSG_PEEK,
+                                     NULL);
+        if (len == QIO_CHANNEL_ERR_BLOCK) {
+            return false;
+        }
+        /* Channel is not empty. Continue with the next record */
+    }
+}
+
+/*
+ * Called with a non-blocking channel, conn->mutex held and the thread not
+ * running.
+ * Only true when the peer closed the channel. Does not detect if dead.
+ */
+static bool nbd_parked_channel_is_closed(NBDClientConnection *conn)
+{
+    if (conn->ioc) {
+        /*
+         * To check if a TLS channel is closed, we need it to be idle.
+         * If do_negotiation is false, the server already sent the greetings
+         * but the client did not handle it.
+         * An assert is safe because at the moment, a TLS channel cannot be
+         * initialized without do_negotiation.
+         */
+        assert(conn->do_negotiation);
+        return nbd_idle_tls_channel_is_closed(QIO_CHANNEL_TLS(conn->ioc));
+    }
+    return nbd_channel_is_closed(QIO_CHANNEL(conn->sioc));
+}
+
 /*
  * Get a new connection in context of @conn:
  *   if the thread is running, wait for completion
@@ -352,7 +404,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
                 /* discard if the socket got closed by its peer */
                 ioc = QIO_CHANNEL(conn->sioc);
                 if (!qio_channel_set_blocking(ioc, false, NULL) ||
-                    nbd_channel_is_closed(ioc)) {
+                    nbd_parked_channel_is_closed(conn)) {
 
                     qio_channel_close(ioc, NULL);
                     object_unref(OBJECT(conn->sioc));
-- 
2.43.0


