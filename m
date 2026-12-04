Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA288606A681
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=oe8Zlx9i;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=oUJnxqRt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=vKRpqFnmaNxrWzEQk4LkbiA4FiKDNs04lsCIEjwp79w=; b=oe8Zlx9iUr63NCOlVKvt
	r2M5nULgdOtxQoDAP5nfbBzJbxz3wKcSvWMqHA5eLp/ZTEbRDO7f5wQ9RkNH/slPKi1fCmyyY8zxL
	rCDmQ4mSqC0WYBGj3oCZLRkGUv9a9alZfcolbf3fT7tAee16denUszB28QclcD8BUqn2qE4M5ow2e
	Z/QxlwOLiDuaP22hut48TPXZktVUm0+uC4WesM9FQmCYDkwyXpUOOUxYMICEl+IaIV/dUbACWW+lj
	hFRShGl/nxhL4lpyz0rEmrOm7HKls/qrZGsoz7Zgb+bIWB/Y+aK16s6BMkGA41BQUjx7xAWAyqm16
	dA9EFVPtbKE+Jg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwg-0004wf-CE; Fri, 04 Dec 2026 05:55:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104503b4594844df000207b0-V7g0Sv@rts-flowmailer.siemens.com>)
 id 1xZQwd-0004vk-PQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:15 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104503b4594844df000207b0-V7g0Sv@rts-flowmailer.siemens.com>)
 id 1xZQwa-0005Lc-ST
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:15 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 20261204104503b4594844df000207b0 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=vKRpqFnmaNxrWzEQk4LkbiA4FiKDNs04lsCIEjwp79w=;
 b=oUJnxqRteP377K1sHigKNSVBdFodMxkCXMxw4Sf47eu5w+QdZYuTWHxF+frneEykhqEGM7
 Z8nWb+CpoJxkNT8pIFDP3aikS7R7Jcz7/J+j8zv2pipEHiAB7LJwNegiZG8bvDzga3eQ41HU
 pfanfDULl/MzRncIDDrBUm8WFzKhm7CO/rqu5whwz/o5m6+OBH0Iu8YYefDrS8TLJaGqTaGI
 vrYfR+85VWvz+Je+NZ8Py3yi0fjjrwXGNZzFDE2TERoeUJUpodWlfAHPsjJo+9yMwFhXPrOh
 LH587c4jhVHzghUhMiWPjuRQwk9Oqpaqcpts9Lpq09YljFmJsXFEwK1Q==;
Date: Fri, 04 Dec 2026 11:44:58 +0100
Subject: [PATCH 06/16] net/slirp: parse host forwarding rules into a
 NetdevUserHostFwd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-6-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.228;
 envelope-from=fm-1329275-20261204104503b4594844df000207b0-V7g0Sv@rts-flowmailer.siemens.com;
 helo=mta-64-228.siemens.flowmailer.net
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

slirp_hostfwd() parses a host forwarding rule in the string syntax of
"-netdev user,hostfwd=..." and "hostfwd_add", converts it into socket
addresses and sets it up with libslirp in one go. The rule never exists
in a structured form, so upcoming QMP commands could neither set up a
rule from structured input nor report one back.

Split it in two:

- slirp_parse_hostfwd() converts the string into a NetdevUserHostFwd.
  It only checks the syntax.
- slirp_add_hostfwd_rule() sets up a NetdevUserHostFwd. It validates
  the rule itself, as it will also get rules from QMP.

slirp_hostfwd() calls both. Helpers convert a NetdevUserHostFwd into
the socket address of its host endpoint and back into the string syntax.

No functional change intended, except that errors from setting up a
rule quote it in canonical form, e.g. "tcp::2222-:22" for ":2222-:22".

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 244 +++++++++++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 174 insertions(+), 70 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index afa2407ff5..54c2c94f06 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -702,32 +702,105 @@ error:
     return -1;
 }
 
-static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
-{
-    union {
-        struct sockaddr_in in;
+typedef union SlirpHostFwdAddr {
+    struct sockaddr sa;
+    struct sockaddr_in in;
 #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
-        struct sockaddr_un un;
+    struct sockaddr_un un;
 #endif
-    } host_addr = {0};
+} SlirpHostFwdAddr;
 
-    struct sockaddr_in guest_addr = {
-        .sin_family = AF_INET,
-        .sin_addr = {
-            .s_addr = 0,
-        },
-    };
-    int err;
+static NetdevUserHostFwdInet *slirp_hostfwd_inet(NetdevUserHostFwdHost *host)
+{
+    switch (host->protocol) {
+    case NETDEV_USER_HOST_FWD_PROTOCOL_TCP:
+        return &host->u.tcp;
+    case NETDEV_USER_HOST_FWD_PROTOCOL_UDP:
+        return &host->u.udp;
+    default:
+        return NULL;
+    }
+}
+
+/* Format a host forwarding rule in the syntax of the "hostfwd" option. */
+static char *slirp_hostfwd_str(NetdevUserHostFwd *fwd)
+{
+    NetdevUserHostFwdInet *inet = slirp_hostfwd_inet(fwd->host);
+
+    if (!inet) {
+        return g_strdup_printf("unix:%s-%s:%" PRIu16,
+                               fwd->host->u.q_unix.path,
+                               fwd->guest_addr ?: "", fwd->guest_port);
+    }
+    return g_strdup_printf("%s:%s:%" PRIu16 "-%s:%" PRIu16,
+                           NetdevUserHostFwdProtocol_str(fwd->host->protocol),
+                           inet->addr ?: "", inet->port,
+                           fwd->guest_addr ?: "", fwd->guest_port);
+}
+
+static int slirp_hostfwd_host_to_sockaddr(NetdevUserHostFwdHost *host,
+                                          SlirpHostFwdAddr *addr,
+                                          socklen_t *addr_len, Error **errp)
+{
+    NetdevUserHostFwdInet *inet = slirp_hostfwd_inet(host);
+
+    memset(addr, 0, sizeof(*addr));
+    if (inet) {
+        addr->in.sin_family = AF_INET;
+        addr->in.sin_addr.s_addr = INADDR_ANY;
+        /* TODO: IPv6, which slirp_add_hostxfwd() supports since 4.5 */
+        if (inet->addr && !inet_aton(inet->addr, &addr->in.sin_addr)) {
+            error_setg(errp, "Bad host address '%s'", inet->addr);
+            return -1;
+        }
+        addr->in.sin_port = htons(inet->port);
+        *addr_len = sizeof(addr->in);
+        return 0;
+    }
+
+    assert(host->protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UNIX);
+#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
+    {
+        const char *path = host->u.q_unix.path;
+        size_t path_len = strlen(path);
+
+        if (path[0] != '/') {
+            error_setg(errp, "unix socket path must be absolute");
+            return -1;
+        }
+        if (path_len > sizeof(addr->un.sun_path) - 1) {
+            error_setg(errp, "Unix socket path is too long");
+            return -1;
+        }
+        addr->un.sun_family = AF_UNIX;
+        memcpy(addr->un.sun_path, path, path_len);
+        *addr_len = sizeof(addr->un);
+        return 0;
+    }
+#else
+    error_setg(errp, "Unix domain socket host forwarding is not supported");
+    return -1;
+#endif
+}
+
+/*
+ * Parse a host forwarding rule in the syntax of the "hostfwd" option of
+ * "-netdev user".
+ */
+static NetdevUserHostFwd *slirp_parse_hostfwd(const char *redir_str,
+                                              Error **errp)
+{
+    g_autoptr(NetdevUserHostFwd) fwd = g_new0(NetdevUserHostFwd, 1);
+    NetdevUserHostFwdHost *host = g_new0(NetdevUserHostFwdHost, 1);
+    NetdevUserHostFwdInet *inet;
+    struct in_addr addr;
     int host_port, guest_port;
     const char *p;
     char buf[256];
-    int is_udp = 0;
-#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
-    int is_unix = 0;
-#endif
-    const char *end;
     const char *fail_reason = "Unknown reason";
-    socklen_t host_addr_size;
+    int err;
+
+    fwd->host = host;
 
     p = redir_str;
     if (!p || get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
@@ -735,13 +808,13 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
         goto fail_syntax;
     }
     if (!strcmp(buf, "tcp") || buf[0] == '\0') {
-        is_udp = 0;
+        host->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP;
     } else if (!strcmp(buf, "udp")) {
-        is_udp = 1;
+        host->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_UDP;
     }
 #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
     else if (!strcmp(buf, "unix")) {
-        is_unix = 1;
+        host->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_UNIX;
     }
 #endif
     else {
@@ -749,8 +822,8 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
         goto fail_syntax;
     }
 
-#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
-    if (is_unix) {
+    inet = slirp_hostfwd_inet(host);
+    if (!inet) {
         if (get_str_sep(buf, sizeof(buf), &p, 0 - '-') < 0) {
             fail_reason = "Missing - separator";
             goto fail_syntax;
@@ -763,77 +836,104 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
             fail_reason = "unix socket path must be absolute";
             goto fail_syntax;
         }
-
-        size_t path_len = strlen(buf);
-        if (path_len > sizeof(host_addr.un.sun_path) - 1) {
-            fail_reason = "Unix socket path is too long";
-            goto fail_syntax;
-        }
-
-        host_addr.un.sun_family = AF_UNIX;
-        memcpy(host_addr.un.sun_path, buf, path_len);
-        host_addr_size = sizeof(host_addr.un);
-    } else
-#endif
-    {
-        host_addr.in.sin_family = AF_INET;
-        host_addr.in.sin_addr.s_addr = INADDR_ANY;
-
+        host->u.q_unix.path = g_strdup(buf);
+    } else {
         if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
             fail_reason = "Missing : separator";
             goto fail_syntax;
         }
-
-        if (buf[0] != '\0' && !inet_aton(buf, &host_addr.in.sin_addr)) {
-            fail_reason = "Bad host address";
-            goto fail_syntax;
+        if (buf[0] != '\0') {
+            if (!inet_aton(buf, &addr)) {
+                fail_reason = "Bad host address";
+                goto fail_syntax;
+            }
+            inet->addr = g_strdup(buf);
         }
 
         if (get_str_sep(buf, sizeof(buf), &p, '-') < 0) {
             fail_reason = "Bad host port separator";
             goto fail_syntax;
         }
-
-        err = qemu_strtoi(buf, &end, 0, &host_port);
+        err = qemu_strtoi(buf, NULL, 0, &host_port);
         if (err || host_port < 0 || host_port > 65535) {
             fail_reason = "Bad host port";
             goto fail_syntax;
         }
-
-        host_addr.in.sin_port = htons(host_port);
-        host_addr_size = sizeof(host_addr.in);
+        inet->port = host_port;
     }
 
     if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
         fail_reason = "Missing guest address";
         goto fail_syntax;
     }
-    if (buf[0] != '\0' && !inet_aton(buf, &guest_addr.sin_addr)) {
-        fail_reason = "Bad guest address";
-        goto fail_syntax;
+    if (buf[0] != '\0') {
+        if (!inet_aton(buf, &addr)) {
+            fail_reason = "Bad guest address";
+            goto fail_syntax;
+        }
+        fwd->guest_addr = g_strdup(buf);
     }
 
-    err = qemu_strtoi(p, &end, 0, &guest_port);
+    err = qemu_strtoi(p, NULL, 0, &guest_port);
     if (err || guest_port < 1 || guest_port > 65535) {
         fail_reason = "Bad guest port";
         goto fail_syntax;
     }
-    guest_addr.sin_port = htons(guest_port);
+    fwd->guest_port = guest_port;
+
+    return g_steal_pointer(&fwd);
+
+ fail_syntax:
+    error_setg(errp, "Invalid host forwarding rule '%s' (%s)", redir_str,
+               fail_reason);
+    return NULL;
+}
+
+static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
+                                  Error **errp)
+{
+    g_autofree char *rule = slirp_hostfwd_str(fwd);
+    SlirpHostFwdAddr host_addr;
+    socklen_t host_addr_size;
+    struct sockaddr_in guest_addr = {
+        .sin_family = AF_INET,
+        .sin_addr = {
+            .s_addr = 0,
+        },
+    };
+    int err;
+
+    if (slirp_hostfwd_host_to_sockaddr(fwd->host, &host_addr,
+                                       &host_addr_size, errp) < 0) {
+        error_prepend(errp, "Invalid host forwarding rule '%s': ", rule);
+        return -1;
+    }
+    if (fwd->guest_addr && !inet_aton(fwd->guest_addr, &guest_addr.sin_addr)) {
+        error_setg(errp, "Invalid host forwarding rule '%s': Bad guest address",
+                   rule);
+        return -1;
+    }
+    if (fwd->guest_port < 1) {
+        error_setg(errp, "Invalid host forwarding rule '%s': Bad guest port",
+                   rule);
+        return -1;
+    }
+    guest_addr.sin_port = htons(fwd->guest_port);
 
 #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
-    if (is_unix) {
+    if (host_addr.sa.sa_family == AF_UNIX) {
         struct stat st;
 
         if (stat(host_addr.un.sun_path, &st) == 0) {
             if (!S_ISSOCK(st.st_mode)) {
                 error_setg(errp, "Could not set up host forwarding rule '%s': "
-                           "file exists and it's not unix socket", redir_str);
+                           "file exists and it's not unix socket", rule);
                 return -1;
             }
             if (unlink(host_addr.un.sun_path) < 0) {
                 error_setg_errno(errp, errno,
                                  "Could not set up host forwarding rule '%s': "
-                                 "Failed to unlink '%s'", redir_str,
+                                 "Failed to unlink '%s'", rule,
                                  host_addr.un.sun_path);
                 return -1;
             }
@@ -843,29 +943,33 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 
     errno = 0;
 #if SLIRP_CHECK_VERSION(4, 5, 0)
-    err = slirp_add_hostxfwd(s->slirp,
-            (struct sockaddr *) &host_addr, host_addr_size,
+    err = slirp_add_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
             (struct sockaddr *) &guest_addr, sizeof(guest_addr),
-            is_udp ? SLIRP_HOSTFWD_UDP : 0);
+            fwd->host->protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
+            SLIRP_HOSTFWD_UDP : 0);
 #else
     (void) host_addr_size;
-    err = slirp_add_hostfwd(s->slirp, is_udp,
-            host_addr.in.sin_addr, host_port,
-            guest_addr.sin_addr, guest_port);
+    err = slirp_add_hostfwd(s->slirp,
+            fwd->host->protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP,
+            host_addr.in.sin_addr, ntohs(host_addr.in.sin_port),
+            guest_addr.sin_addr, fwd->guest_port);
 #endif
-
     if (err < 0) {
         error_setg_errno(errp, errno,
-                         "Could not set up host forwarding rule '%s'",
-                         redir_str);
+                         "Could not set up host forwarding rule '%s'", rule);
         return -1;
     }
     return 0;
+}
 
- fail_syntax:
-    error_setg(errp, "Invalid host forwarding rule '%s' (%s)", redir_str,
-               fail_reason);
-    return -1;
+static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
+{
+    g_autoptr(NetdevUserHostFwd) fwd = slirp_parse_hostfwd(redir_str, errp);
+
+    if (!fwd) {
+        return -1;
+    }
+    return slirp_add_hostfwd_rule(s, fwd, errp);
 }
 
 #ifdef CONFIG_HMP

-- 
2.56.1


