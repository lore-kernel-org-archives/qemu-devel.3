Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED8606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=j5OBBZgA;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=Ya7nC0mx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=Kv505FAipbnuw2FNPYdh3OW2VXIRXW3ucF3e+LUPaTw=; b=j5OBBZgAgeedrtWY5rj/
	/4nuG5LhQf/EfrKCAifiFV/gNfTLnmuqodos9aHsvNkQdxik3j/zhW8JaabyCX1gwEtAnCpScqUn8
	ogOxaraIBHsqt0TdE+GFdJuo/4YB2GEszmhRjKPkO3cYg/rUC0NmEfdp8Hf98Y9bwgOexVekabjRW
	VWwoqC7yFWv8biEHGzdqGj6rMwWZMkxNkFh4lStmt72zZ4tSAjzAtzKH//4SxKIDKD9BQdWLODLtx
	YCqAihw8IinneixeiZXHBMaxBzaVTOCeZm6yricYHaLEWPIFhOjW8a4LS14Dq6rFnhCICUeXao/Ip
	0yzALd/DBDQJmQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD1E-0005ej-44; Thu, 17 Dec 2026 10:03:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145144c305a8cefa0002071c-w3KiFG@rts-flowmailer.siemens.com>)
 id 1xeCzg-0005K5-Bk
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:15 -0500
Received: from mta-64-226.siemens.flowmailer.net ([185.136.64.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145144c305a8cefa0002071c-w3KiFG@rts-flowmailer.siemens.com>)
 id 1xeCzb-0002jn-SR
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:06 -0500
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id
 20261217145144c305a8cefa0002071c for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Kv505FAipbnuw2FNPYdh3OW2VXIRXW3ucF3e+LUPaTw=;
 b=Ya7nC0mxEnfg/YcfTUvOipGyfDLSByyD3nEDvPZapQeO4bp5aqFc/dLZ6anwd9Xtzdr1t6
 abVQB4WBiMRzbLy4UFxw2RpnNNrTKdkNpP3lCSlxU/QHu/b22efV7xzkb0DYeNlGdZyRTTEj
 HqEyrLTO+zrxpdGyNN6tHxm3H6s1UoJds8b5j76yT8+jG+0F46rR7+M4BZtDG2TN45VxjaFi
 xXsh3l6IMnggBibWQewME+4x4tf9wuzPbgeaS7+prl+g8Wj1eEn6lGZFNSaPygJtv/EIHN9s
 CNZiRoM6WXQT9EFKD6bUy6jaH83z6m3C0GpOvaXZPMKXkJuOWJFu9zsg==;
Date: Thu, 17 Dec 2026 15:51:44 +0100
Subject: [PATCH v2 15/16] net/slirp: let hostfwd_remove remove Unix domain
 socket rules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-15-6351528cfae7@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.226;
 envelope-from=fm-1329275-20261217145144c305a8cefa0002071c-w3KiFG@rts-flowmailer.siemens.com;
 helo=mta-64-226.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hostfwd_add already accepts "unix:hostpath-[guestaddr]:guestport", and
netdev-user-hostfwd-remove can remove such rules, but hostfwd_remove
only parses TCP and UDP rules, so a Unix domain socket rule set up from
the monitor or the command line can not be removed from HMP.

Accept "unix:hostpath" in hostfwd_remove, under the same conditions as
for adding (not on Windows, libslirp >= 4.7). A relative path is
resolved as when adding; an empty path is reported as an invalid format
rather than as "not found".

Drop the TODO this resolves and mention UNIX in the help text.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 hmp-commands.hx |  6 +++---
 net/slirp.c     | 46 ++++++++++++++++++++++++++++++----------------
 2 files changed, 33 insertions(+), 19 deletions(-)

diff --git a/hmp-commands.hx b/hmp-commands.hx
index f0b8d8914c..a8b43fceee 100644
--- a/hmp-commands.hx
+++ b/hmp-commands.hx
@@ -1392,15 +1392,15 @@ ERST
     {
         .name       = "hostfwd_remove",
         .args_type  = "arg1:s,arg2:s?",
-        .params     = "[netdev_id] [tcp|udp]:[hostaddr]:hostport",
-        .help       = "remove host-to-guest TCP or UDP redirection",
+        .params     = "[netdev_id] [tcp|udp|unix]:[[hostaddr]:hostport|hostpath]",
+        .help       = "remove host-to-guest TCP, UDP or UNIX redirection",
         .cmd        = hmp_hostfwd_remove,
     },
 
 #endif
 SRST
 ``hostfwd_remove``
-  Remove host-to-guest TCP or UDP redirection.
+  Remove host-to-guest TCP, UDP or UNIX redirection.
 ERST
 
     {
diff --git a/net/slirp.c b/net/slirp.c
index 28b2708608..d9ad5aabbe 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1270,7 +1270,6 @@ static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 
 void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
 {
-    /* TODO: support removing unix fwd */
     g_autoptr(SocketAddress) host = g_new0(SocketAddress, 1);
     NetdevUserHostFwdProtocol protocol;
     struct in_addr addr;
@@ -1300,26 +1299,41 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
 
     if (!strcmp(buf, "tcp") || buf[0] == '\0') {
         protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP;
+        host->type = SOCKET_ADDRESS_TYPE_INET;
     } else if (!strcmp(buf, "udp")) {
         protocol = NETDEV_USER_HOST_FWD_PROTOCOL_UDP;
+        host->type = SOCKET_ADDRESS_TYPE_INET;
+    }
+#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
+    else if (!strcmp(buf, "unix")) {
+        protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP;
+        host->type = SOCKET_ADDRESS_TYPE_UNIX;
+    }
+#endif
+    else {
+        goto fail_syntax;
+    }
+
+    if (host->type == SOCKET_ADDRESS_TYPE_UNIX) {
+        if (p[0] == '\0') {
+            goto fail_syntax;
+        }
+        host->u.q_unix.path = g_strdup(p);
     } else {
-        goto fail_syntax;
-    }
-    host->type = SOCKET_ADDRESS_TYPE_INET;
+        if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
+            goto fail_syntax;
+        }
+        if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
+            goto fail_syntax;
+        }
+        host->u.inet.host = g_strdup(buf);
 
-    if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
-        goto fail_syntax;
+        if (qemu_strtoi(p, NULL, 10, &host_port) ||
+            host_port < 0 || host_port > 65535) {
+            goto fail_syntax;
+        }
+        host->u.inet.port = g_strdup_printf("%d", host_port);
     }
-    if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
-        goto fail_syntax;
-    }
-    host->u.inet.host = g_strdup(buf);
-
-    if (qemu_strtoi(p, NULL, 10, &host_port) ||
-        host_port < 0 || host_port > 65535) {
-        goto fail_syntax;
-    }
-    host->u.inet.port = g_strdup_printf("%d", host_port);
 
     err = slirp_remove_hostfwd_rule(s, protocol, host, NULL);
 

-- 
2.56.1


