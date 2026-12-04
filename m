Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F77606A330
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=jinWnPKZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=QyLKBYul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=H4QgCpk41fSyaI0u+fDu98RP2wv3rirkhpsA1nqr118=; b=jinWnPKZ1hVCq5jMJGt5
	SbA1/rJo+fg/mpIiTHnpmncpEPoeE00GwAv+FNSZ/Dcrglrz4cAADhJhiJ17jTHUwqxBNRItdnvr1
	68yzEXc9SradG7N/uO+wB7rl1PXQp2HJ90k1TJsWI3Lg/GRRd70Bcj32TWkABD04GBGwqP6aKo+Bf
	8IY9XjBI26mlHS15FVAlmbHT8bbm7zjlxHswWXGKHRhbPxD2a8J/BbFz8V8y+DRLNkG2ksCgv2rY4
	v8BpEIWTfgqin32xn4ZSNLYbQzuI5IHGLMjYX722p/YJWWvUBS7bKquEzQVEPr18Km5JWoOENvbN2
	Oj73bOxpsbGcZA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwk-0004yT-JG; Fri, 04 Dec 2026 05:55:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104505b649103061000207c5-CN8uZN@rts-flowmailer.siemens.com>)
 id 1xZQwh-0004xT-SS
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:19 -0500
Received: from mta-64-225.siemens.flowmailer.net ([185.136.64.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104505b649103061000207c5-CN8uZN@rts-flowmailer.siemens.com>)
 id 1xZQwf-0005Lj-U3
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:19 -0500
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id
 20261204104505b649103061000207c5 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=H4QgCpk41fSyaI0u+fDu98RP2wv3rirkhpsA1nqr118=;
 b=QyLKBYul0ScPxqkHDO/7NZH9zoNHaG2R9NW5hc26Um806d+JiKDU4Vf5Z9zqCgSTtN9rCN
 bDwAl+K5k3od0YNF7R7sc2zb7LAuz398y+3SGZk3D8oqQF9nqsh+a94v0WgSyQnOy1M78Bdk
 g5N7ds/b7yez4EVjyRGDzmWx7h+PP8ey2t8rETGTSmHZA0lY7D37d+Iw7S3hLJQM89hEqdEx
 y2TLE8aDEgMf/C1WhM0yB9kj+pY5I71AtKxNzirLYIxpj0wXa5A4Lk22y/JJzr2exVOcVXR9
 USRd1tV5Fis2DDFKqA8MdJaEVMjnujk0Y5BNQRqMWLvx7ruJvFdLyXAg==;
Date: Fri, 04 Dec 2026 11:45:07 +0100
Subject: [PATCH 15/16] net/slirp: let hostfwd_remove remove Unix domain
 socket rules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-15-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.225;
 envelope-from=fm-1329275-20261204104505b649103061000207c5-CN8uZN@rts-flowmailer.siemens.com;
 helo=mta-64-225.siemens.flowmailer.net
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
for adding (not on Windows, libslirp >= 4.7). The path has to be
absolute, as when adding; a relative or empty path is reported as an
invalid format rather than as "not found".

Drop the TODO this resolves and mention UNIX in the help text.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 hmp-commands.hx |  6 +++---
 net/slirp.c     | 40 ++++++++++++++++++++++++++--------------
 2 files changed, 29 insertions(+), 17 deletions(-)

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
index 4ca262d73d..782a9a55d7 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1205,7 +1205,6 @@ static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 
 void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
 {
-    /* TODO: support removing unix fwd */
     g_autoptr(NetdevUserHostFwdHost) host = g_new0(NetdevUserHostFwdHost, 1);
     NetdevUserHostFwdInet *inet;
     struct in_addr addr;
@@ -1237,26 +1236,39 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
         host->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP;
     } else if (!strcmp(buf, "udp")) {
         host->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_UDP;
-    } else {
+    }
+#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
+    else if (!strcmp(buf, "unix")) {
+        host->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_UNIX;
+    }
+#endif
+    else {
         goto fail_syntax;
     }
-    inet = slirp_hostfwd_inet(host);
 
-    if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
-        goto fail_syntax;
-    }
-    if (buf[0] != '\0') {
-        if (!inet_aton(buf, &addr)) {
+    inet = slirp_hostfwd_inet(host);
+    if (!inet) {
+        if (p[0] != '/') {
             goto fail_syntax;
         }
-        inet->addr = g_strdup(buf);
-    }
+        host->u.q_unix.path = g_strdup(p);
+    } else {
+        if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
+            goto fail_syntax;
+        }
+        if (buf[0] != '\0') {
+            if (!inet_aton(buf, &addr)) {
+                goto fail_syntax;
+            }
+            inet->addr = g_strdup(buf);
+        }
 
-    if (qemu_strtoi(p, NULL, 10, &host_port) ||
-        host_port < 0 || host_port > 65535) {
-        goto fail_syntax;
+        if (qemu_strtoi(p, NULL, 10, &host_port) ||
+            host_port < 0 || host_port > 65535) {
+            goto fail_syntax;
+        }
+        inet->port = host_port;
     }
-    inet->port = host_port;
 
     err = slirp_remove_hostfwd_rule(s, host, NULL);
 

-- 
2.56.1


