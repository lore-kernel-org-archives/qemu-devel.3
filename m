Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A2E606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=ARgu0fd7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=CRs0hiPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=KP8O9yvTjjb+1OPKbWmdHfCvM+Rwq61ihWxtbotK+1Y=; b=ARgu0fd7NqVq/ss7F7ry
	xA1vEIUJSa6KTqtz70zQumNlrHQVA+1M3EbWrMiV5RqjtNHBXPWw2aTdbQdWfVnRK2vjg194nDjrq
	hgB6JQxe2QgcVXdJVP4s5ABBkYw7axHG2KqkZlSUdbZClkqyNWDQkkekDlxA91s8i6aYhyGlYz+rK
	Yp4vvz/STQ/ZiEblnou9/JDUehIJKfPsJvfYexbFP2GXSKl4kSbGai1EwPutFe6FHQhY9C7i0iiJV
	/QGqB5uiIV4f2EkBi46zq+RSRq7h9Qw5tbddT/jsxiLlxc7hok7w2cDP6ZZ/vst5WjSiBJhZVRgYF
	PczzXzaJ0VFA4A==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD0v-0005Rr-Gq; Thu, 17 Dec 2026 10:03:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145142d5776bb7ed000207eb-oYJYki@rts-flowmailer.siemens.com>)
 id 1xeCza-0005I4-1r
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:09 -0500
Received: from mta-65-225.siemens.flowmailer.net ([185.136.65.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145142d5776bb7ed000207eb-oYJYki@rts-flowmailer.siemens.com>)
 id 1xeCzW-0002jp-1y
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:01 -0500
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id
 20261217145142d5776bb7ed000207eb for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=KP8O9yvTjjb+1OPKbWmdHfCvM+Rwq61ihWxtbotK+1Y=;
 b=CRs0hiPd5eCX3tbln/5CTYN35oP/meDipVuwOOi5T6126lIrIKnsbbJ18NqQOC/YcAgqrv
 xlx3Pv92FpXA+EqvEIeHDm1himLO/k2np6syUEg8eeA79F1TCowpkXFgJDuUNRrLoJ4grgtc
 GqyaL54lOx1eKAsYOljrrGg8wMYk+4YQfhH8JuYktGlrXzphL5F9VIFB62Ps6ayfcEEyDx0t
 2bCTMSQxH3dsoJ+q+Rq0xP2tB7hWmaiC4atWrV+a6zc+ASEsq4VCNUk+4Wb5UvYtnB0ABmlE
 TMMlvJrqO+TNKVe3F7g6Id9HjltmdC4XXZOtlC+RQpqAhlhvu6XzFv5Q==;
Date: Thu, 17 Dec 2026 15:51:37 +0100
Subject: [PATCH v2 08/16] net/slirp: remove host forwarding rules by their
 host endpoint
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-8-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.65.225;
 envelope-from=fm-1329275-20261217145142d5776bb7ed000207eb-oYJYki@rts-flowmailer.siemens.com;
 helo=mta-65-225.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add slirp_remove_hostfwd_rule(), which removes a rule given its
protocol and host address, as in a NetdevUserHostFwd, and convert
"hostfwd_remove" to parse its argument into these and to use it. This
also lets "hostfwd_remove" reject host ports outside of 0-65535. Its
output is otherwise unchanged.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 63 +++++++++++++++++++++++++++++++++++++++++--------------------
 1 file changed, 43 insertions(+), 20 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index b02631869c..4c65a9bff0 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1026,6 +1026,35 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 }
 
 #ifdef CONFIG_HMP
+static int slirp_remove_hostfwd_rule(SlirpState *s,
+                                     NetdevUserHostFwdProtocol protocol,
+                                     SocketAddress *host, Error **errp)
+{
+    SlirpHostFwdAddr host_addr;
+    socklen_t host_addr_size;
+    int err;
+
+    if (slirp_hostfwd_host_to_sockaddr(protocol, host, &host_addr,
+                                       &host_addr_size, errp) < 0) {
+        return -1;
+    }
+
+#if SLIRP_CHECK_VERSION(4, 5, 0)
+    err = slirp_remove_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
+            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
+            SLIRP_HOSTFWD_UDP : 0);
+#else
+    err = slirp_remove_hostfwd(s->slirp,
+            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP,
+            host_addr.in.sin_addr, ntohs(host_addr.in.sin_port));
+#endif
+    if (err) {
+        error_setg(errp, "host forwarding rule not found");
+        return -1;
+    }
+    return 0;
+}
+
 static SlirpState *slirp_find(const char *id, Error **errp)
 {
     NetClientState *nc = qemu_find_netdev(id);
@@ -1065,18 +1094,14 @@ static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
 {
     /* TODO: support removing unix fwd */
-    struct sockaddr_in host_addr = {
-        .sin_family = AF_INET,
-        .sin_addr = {
-            .s_addr = INADDR_ANY,
-        },
-    };
+    g_autoptr(SocketAddress) host = g_new0(SocketAddress, 1);
+    NetdevUserHostFwdProtocol protocol;
+    struct in_addr addr;
     int host_port;
+    int err;
     char buf[256];
     const char *src_str, *p;
     SlirpState *s;
-    int is_udp = 0;
-    int err;
     const char *arg1 = qdict_get_str(qdict, "arg1");
     const char *arg2 = qdict_get_try_str(qdict, "arg2");
 
@@ -1097,34 +1122,32 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
     }
 
     if (!strcmp(buf, "tcp") || buf[0] == '\0') {
-        is_udp = 0;
+        protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP;
     } else if (!strcmp(buf, "udp")) {
-        is_udp = 1;
+        protocol = NETDEV_USER_HOST_FWD_PROTOCOL_UDP;
     } else {
         goto fail_syntax;
     }
+    host->type = SOCKET_ADDRESS_TYPE_INET;
 
     if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
         goto fail_syntax;
     }
-    if (buf[0] != '\0' && !inet_aton(buf, &host_addr.sin_addr)) {
+    if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
         goto fail_syntax;
     }
+    host->u.inet.host = g_strdup(buf);
 
-    if (qemu_strtoi(p, NULL, 10, &host_port)) {
+    if (qemu_strtoi(p, NULL, 10, &host_port) ||
+        host_port < 0 || host_port > 65535) {
         goto fail_syntax;
     }
-    host_addr.sin_port = htons(host_port);
+    host->u.inet.port = g_strdup_printf("%d", host_port);
 
-#if SLIRP_CHECK_VERSION(4, 5, 0)
-    err = slirp_remove_hostxfwd(s->slirp, (struct sockaddr *) &host_addr,
-            sizeof(host_addr), is_udp ? SLIRP_HOSTFWD_UDP : 0);
-#else
-    err = slirp_remove_hostfwd(s->slirp, is_udp, host_addr.sin_addr, host_port);
-#endif
+    err = slirp_remove_hostfwd_rule(s, protocol, host, NULL);
 
     monitor_hmp_printf(hmp, "host forwarding rule for %s %s\n", src_str,
-                       err ? "not found" : "removed");
+                       err < 0 ? "not found" : "removed");
     return;
 
  fail_syntax:

-- 
2.56.1


