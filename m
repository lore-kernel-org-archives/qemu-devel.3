Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F555606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=nVwz1gYR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=LRb37i9l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=5uMLWtIVsUC0eKuCuFsrYEA0neP/QUD1tIE2dl7X7/w=; b=nVwz1gYRFdFDzHrg7/ej
	xPe7fQGVHvMkLTPDNXIitgEOqIbdJX3JWtxNinsxirbKoqV1+AIErkABLCgHh2ZOqN4xM+NcVzS8p
	dyEv6uWpbPG9drroCE5ZKnHw4h0rbKXQrA8voIOJdkYWloypnMe1PpvskCJ5k/IZQ300np+idy5Xp
	qt1LcICev2ChX7bmYKuC1YH9iJ+Sub7j60r0yYvfkH84FPNpNjA5NNApxSpMLkXs+3P+RzOSghJG8
	vrTtSAVIghxeB3/lOplhgfVlSs2zQAjqhxF8EFmuotK6uVL0jl94hYq5cx1hng0ZJckggqdb6HvY2
	96Odw7RwXOnMBw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD18-0005Ws-3b; Thu, 17 Dec 2026 10:03:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451437522bcb3ce000207bc-wUJBTf@rts-flowmailer.siemens.com>)
 id 1xeCzg-0005K3-AA
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:15 -0500
Received: from mta-65-226.siemens.flowmailer.net ([185.136.65.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451437522bcb3ce000207bc-wUJBTf@rts-flowmailer.siemens.com>)
 id 1xeCzZ-0002kI-NZ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:05 -0500
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 202612171451437522bcb3ce000207bc for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=5uMLWtIVsUC0eKuCuFsrYEA0neP/QUD1tIE2dl7X7/w=;
 b=LRb37i9lD1+VqpABFSV4KRpMDKqo0jk0wcSg7JUjBLspTP2YKk3DpVJYVs1xUWdN0z5a0X
 ELK42ZPZI3qUR5FanV4WjJ1GBoL51GGJsakPBc42vwhnDsQDxxGeRCOpdiJ6tgODbi7lmJAu
 r8AwMnGC4Qtkwe/sbCPOcL60tY4SaYUTRWw6RmA9WKpuqQhoeWaqNsmpFVQ/FDnAv2Lri1wz
 4Xbitlx+c+byEb8s4ehQgF39qTPj2JCmiRBpMiXdvrWJRzsS5MkmBFj1GMEoH55qiksH5YEF
 fLZHSGGZ+jz8TO2kmTBfOLZDq+i8D8ChMGC/vNkYiVDsiDOmtzzbdrnA==;
Date: Thu, 17 Dec 2026 15:51:39 +0100
Subject: [PATCH v2 10/16] net/slirp: accept relative Unix domain socket
 paths for host forwarding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-10-6351528cfae7@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.226;
 envelope-from=fm-1329275-202612171451437522bcb3ce000207bc-wUJBTf@rts-flowmailer.siemens.com;
 helo=mta-65-226.siemens.flowmailer.net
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

A Unix domain socket host forwarding rule has to use an absolute path
so far. Relative paths would mostly work, as libslirp binds the socket
relative to QEMU's working directory, but the path of a recorded rule
would then depend on the working directory, which changes with
-daemonize after the command line rules have been set up. Removing a
rule would not work either, as libslirp compares the path to the one
the socket was bound to.

Accept relative paths and make them absolute against the current
working directory when the rule is added or removed, and record the
absolute path for the rule. Absolute paths are used unchanged.

AI-used-for: code
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 24 +++++++++++++++++-------
 qapi/net.json |  3 +++
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 2dfa222c38..71e00381c7 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -809,8 +809,9 @@ static int slirp_hostfwd_host_to_sockaddr(NetdevUserHostFwdProtocol protocol,
 #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
         {
             UnixSocketAddress *un = &host->u.q_unix;
+            g_autofree char *abs_path = NULL;
             const char *path = un->path;
-            size_t path_len = strlen(path);
+            size_t path_len;
 
 #ifdef CONFIG_LINUX
             if (un->has_abstract || un->has_tight) {
@@ -819,10 +820,17 @@ static int slirp_hostfwd_host_to_sockaddr(NetdevUserHostFwdProtocol protocol,
             }
 #endif
 
-            if (path[0] != '/') {
-                error_setg(errp, "unix socket path must be absolute");
+            if (!path[0]) {
+                error_setg(errp, "Missing unix socket path");
                 return -1;
             }
+            if (!g_path_is_absolute(path)) {
+                g_autofree char *cwd = g_get_current_dir();
+
+                abs_path = g_build_filename(cwd, path, NULL);
+                path = abs_path;
+            }
+            path_len = strlen(path);
             if (path_len > sizeof(addr->un.sun_path) - 1) {
                 error_setg(errp, "Unix socket path is too long");
                 return -1;
@@ -895,10 +903,6 @@ static NetdevUserHostFwd *slirp_parse_hostfwd(const char *redir_str,
             fail_reason = "Missing unix socket path";
             goto fail_syntax;
         }
-        if (buf[0] != '/') {
-            fail_reason = "unix socket path must be absolute";
-            goto fail_syntax;
-        }
         host->u.q_unix.path = g_strdup(buf);
     } else {
         if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
@@ -1074,6 +1078,12 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
         g_free(inet->host);
         inet->host = g_strdup(inet_ntoa(host_addr.in.sin_addr));
     }
+#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
+    if (host_addr.sa.sa_family == AF_UNIX) {
+        g_free(fwd->host->u.q_unix.path);
+        fwd->host->u.q_unix.path = g_strdup(host_addr.un.sun_path);
+    }
+#endif
     s->hostfwds = g_slist_append(s->hostfwds, fwd);
     return 0;
 }
diff --git a/qapi/net.json b/qapi/net.json
index 9a3626a931..2476920e52 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1461,6 +1461,9 @@
 #     The optional members of InetSocketAddress and UnixSocketAddress
 #     are not supported, except for numeric.
 #
+#     A relative path of type unix is made absolute against the
+#     working directory of QEMU when the rule is added or removed.
+#
 # @guest: the guest address and port to forward to.  The host must
 #     be a numeric IPv4 address, or empty for the first address
 #     handed out by the built-in DHCP server.  The port must be

-- 
2.56.1


