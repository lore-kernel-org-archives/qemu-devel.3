Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA670606A335
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=Kjs5/ABm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaaxr-0002mm-CD; Mon, 07 Dec 2026 10:49:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xaaxM-000281-Qu
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:48:53 -0500
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xaaxK-000484-On
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:48:48 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.58.168])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jjmjH0jSkz3wpY;
 Mon,  7 Dec 2026 15:48:34 +0000 (UTC)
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
Subject: [PATCH v5 1/3] nbd/client-connection: Factor out channel hand-over
Date: Mon, 7 Dec 2026 16:47:47 +0100
Message-ID: <20261207154749.2403703-2-guillaume.vincke@ovhcloud.com>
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
x-ovh-tracer-id: 15371629957285953980
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFW4IVb3g0z4FcClPmxb4TJIYh/VQLv/hsmwN33uxR/onZxp1VdSVfsk8I2to1puZMAxLfhkdX3trO+CYJVwQylXM4o3HOakQII3F6nt7i+7MozThwR5SKw7Yngg3Ot+7reDtOh7xlUiUkhsNcjl03qXFhaFAO7BOhkfrLfMD8BLDQr6+PTxqwnBn5YQdgR+fdfo2DEh9kJwq7gxZNidUfC3fW1y41+t2Go0w8NcTFE+t/tPvMU3+NlvRPzlGivb8GBu+VhfEmJYPRmcW2y61Oqea9pdhNtz4ftGJQTFjV36bi1NzJY6aqYuMprxPzHQREPjgTh0Sr//KtTvjhbZGjDFtIwxyzd7nF5PQIqnUEpRwr8RBp5dK+7mxz6idx+7DMHaMXgW/+h5MyT0fXc8m5vVuPxYOiT2KQBFGxYKYK1DNqxWMNTsxMEKfkX9+swyPBHMusgkKruWNQaLUgMbacjlOMIT0ImP666fQc1gtluWRutj02sCbwWQ97ZFDDavnn5WleNJh6aP0yvKyp9gL0PirccOh2pBVXRcIxrgy6AElwEt1Ziz62k8z+/eGFg9pJJecI3EQntgKOLQLOCDYKAmf//bVvclrICpli7z7fbfUzLzSjEW6BPaY+DCI4WVsBDjLvf+35pgKWaYSfyEv2rp+Y3u7JOjwqdqIFCGqYCKg
DKIM-Signature: a=rsa-sha256; bh=/vRJ4S+P0biMkJbXMef1zrqO0dkx8nyvUjdl0+7t9uE=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796658515; v=1; 
 b=Kjs5/ABmM4aNWcDYM1W4cTkNHDT9WOlKpsR6bqnaKbYjoKoEq1Fi3xWUEpHLGCOG7LTAuIS+
 a+mQdfrqLbwLqsiwhEXjJxlVozvRCwM9b+MgatSkpK6BMFNyXeyokroB75LY8iRAzDe6NaleNfK
 9txY4W2q1+nDGFhfNCpe85/Y=
Received-SPF: pass client-ip=5.135.90.178;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo15.mail-out.ovh.net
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

Move the duplicated channel hand-over code of
nbd_co_establish_connection() to nbd_client_connection_take_channel().
This will ease readability in a later patch of the series.

No functional change.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 nbd/client-connection.c | 51 +++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index 231164766e..af92f607b8 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -296,6 +296,27 @@ void nbd_client_connection_release(NBDClientConnection *conn)
     }
 }
 
+/* Called with conn->mutex held. */
+static QIOChannel *
+nbd_client_connection_take_channel(NBDClientConnection *conn,
+                                   NBDExportInfo *info)
+{
+    if (conn->do_negotiation) {
+        memcpy(info, &conn->updated_info, sizeof(*info));
+        if (conn->ioc) {
+            /* TLS channel now has own reference to parent */
+            object_unref(OBJECT(conn->sioc));
+            conn->sioc = NULL;
+
+            return g_steal_pointer(&conn->ioc);
+        }
+    }
+
+    assert(!conn->ioc);
+
+    return QIO_CHANNEL(g_steal_pointer(&conn->sioc));
+}
+
 /*
  * Get a new connection in context of @conn:
  *   if the thread is running, wait for completion
@@ -332,20 +353,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
         if (!conn->running) {
             if (conn->sioc) {
                 /* Previous attempt finally succeeded in background */
-                if (conn->do_negotiation) {
-                    memcpy(info, &conn->updated_info, sizeof(*info));
-                    if (conn->ioc) {
-                        /* TLS channel now has own reference to parent */
-                        object_unref(OBJECT(conn->sioc));
-                        conn->sioc = NULL;
-
-                        return g_steal_pointer(&conn->ioc);
-                    }
-                }
-
-                assert(!conn->ioc);
-
-                return QIO_CHANNEL(g_steal_pointer(&conn->sioc));
+                return nbd_client_connection_take_channel(conn, info);
             }
 
             conn->running = true;
@@ -404,20 +412,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
                 return NULL;
             }
 
-            if (conn->do_negotiation) {
-                memcpy(info, &conn->updated_info, sizeof(*info));
-                if (conn->ioc) {
-                    /* TLS channel now has own reference to parent */
-                    object_unref(OBJECT(conn->sioc));
-                    conn->sioc = NULL;
-
-                    return g_steal_pointer(&conn->ioc);
-                }
-            }
-
-            assert(!conn->ioc);
-
-            return QIO_CHANNEL(g_steal_pointer(&conn->sioc));
+            return nbd_client_connection_take_channel(conn, info);
         }
     }
 
-- 
2.43.0


