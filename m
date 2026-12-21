Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B60606A334
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=prG8mFqr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=PgiTVfgN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=W5TX01FulvsqP6K0QF5LiNUf1Tyf4+U8DDh78XAJV9s=; b=prG8mFqrxPD8/aHGKd2S
	togY8qcfofgfKM9sEQB69Plj+kcIO1n8ULBw9cB5Yf0HqJvvTl424GWrUpt3Djf2brhHDrikDMuNB
	fj7+hEwxHxo+e074lj1VxbHMBDSSGneHENBhnAfA3sxMqSlFxUCI/mwcwx0LSJaQhWU+obp824zfH
	j4m+PPWEghyIQs7lmogPS7ckIYCiTEk5kWjoh0EVFD97yhQR4Kn5daiajxSemwGxxxOjTfmrUUaU0
	1vfEIG85dACQRuvPcrAhl6BJ+ya3X62pgH0N0yUzrMtdIXs1OzbnO9MDTKAgP1Vjsfl5A+b1zn4IK
	WqJwsTgIVts+Hg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffel-0002KA-7g; Mon, 21 Dec 2026 10:50:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122115393498f64cbde700020782-_yGy3c@rts-flowmailer.siemens.com>)
 id 1xffeB-00025G-7q
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:50:06 -0500
Received: from mta-65-227.siemens.flowmailer.net ([185.136.65.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122115393498f64cbde700020782-_yGy3c@rts-flowmailer.siemens.com>)
 id 1xffe0-00042L-4O
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:52 -0500
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id
 2026122115393498f64cbde700020782 for <qemu-devel@nongnu.org>;
 Mon, 21 Dec 2026 16:39:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=W5TX01FulvsqP6K0QF5LiNUf1Tyf4+U8DDh78XAJV9s=;
 b=PgiTVfgNpKSezbRE1UT0lKjzjCtTLvG5zaIZsT1ZJwohmUe3PenIqS7pMDhnnRQ3PvsmX1
 rE21RWf8+eSsJh1Inoe+aIoePqSTw0J1ZmNdSPz0qjjuYbftIeh5Lgb5LmFdBtIeroNi+HIs
 aYFTvFYymzNcum0ymBL4RR6wgc5P/ElAaRj2oZMqWBtzvMO8sh0EOTx/gQ9R72OwXeZf6/Br
 dEPi0+TvvuxvWhHQGym/3jYLCzdiB8myKvtCXWFQ4uskrKhOeD3mCNqCelKixX4LyNTBGTSk
 zEzPxQ8/JwlJ8UOrFeBmcJLOLF7QH+qMK103E+i+HNkhZee0PXamBusw==;
Date: Mon, 21 Dec 2026 16:39:01 +0100
Subject: [PATCH v3 07/16] net/slirp: parse host forwarding rules into a
 NetdevUserHostFwd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-adrianf-netdev-user-hostfwd-v3-7-4a1c4364d9ac@siemens.com>
References: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
In-Reply-To: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.65.227;
 envelope-from=fm-1329275-2026122115393498f64cbde700020782-_yGy3c@rts-flowmailer.siemens.com;
 helo=mta-65-227.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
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

slirp_hostfwd() parses the string syntax of "-netdev user,hostfwd=..."
and "hostfwd_add" and sets the rule up in one go. The rule never exists
in a structured form, so QMP commands could neither take one nor report
one back.

Split it in two:

- slirp_parse_hostfwd() converts the string into a NetdevUserHostFwd.
  It only checks the syntax.
- slirp_add_hostfwd_rule() sets up a NetdevUserHostFwd. It validates the
  rule itself, as it will also get rules from QMP.

slirp_hostfwd() calls both. Helpers convert a NetdevUserHostFwd into the
socket address of its host endpoint, rejecting unsupported SocketAddress
parts, and back into the string syntax.

No functional change intended, except that errors quote the rule in
canonical form, e.g. "tcp::2222-:22" for ":2222-:22".

AI-used-for: code (refactoring)
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 285 ++++++++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 221 insertions(+), 64 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 41ce8ee001..2f2cbb0bb2 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -702,46 +702,174 @@ error:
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
+/* Check for InetSocketAddress members that host forwarding can't honour */
+static bool slirp_hostfwd_inet_supported(InetSocketAddress *inet)
+{
+    if (inet->has_to || inet->has_ipv4 || inet->has_ipv6 ||
+        inet->has_keep_alive) {
+        return false;
+    }
+#ifdef HAVE_TCP_KEEPCNT
+    if (inet->has_keep_alive_count) {
+        return false;
+    }
+#endif
+#ifdef HAVE_TCP_KEEPIDLE
+    if (inet->has_keep_alive_idle) {
+        return false;
+    }
+#endif
+#ifdef HAVE_TCP_KEEPINTVL
+    if (inet->has_keep_alive_interval) {
+        return false;
+    }
+#endif
+#ifdef HAVE_IPPROTO_MPTCP
+    if (inet->has_mptcp) {
+        return false;
+    }
+#endif
+    return true;
+}
+
+/* Format a host forwarding rule in the syntax of the "hostfwd" option. */
+static char *slirp_hostfwd_str(NetdevUserHostFwd *fwd)
+{
+    SocketAddress *host = fwd->host;
+
+    switch (host->type) {
+    case SOCKET_ADDRESS_TYPE_INET:
+        return g_strdup_printf("%s:%s:%s-%s:%s",
+                               NetdevUserHostFwdProtocol_str(fwd->protocol),
+                               host->u.inet.host, host->u.inet.port,
+                               fwd->guest->host, fwd->guest->port);
+    case SOCKET_ADDRESS_TYPE_UNIX:
+        return g_strdup_printf("unix:%s-%s:%s", host->u.q_unix.path,
+                               fwd->guest->host, fwd->guest->port);
+    default:
+        return g_strdup_printf("%s-%s:%s",
+                               SocketAddressType_str(host->type),
+                               fwd->guest->host, fwd->guest->port);
+    }
+}
+
+static int slirp_hostfwd_host_to_sockaddr(NetdevUserHostFwdProtocol protocol,
+                                          SocketAddress *host,
+                                          SlirpHostFwdAddr *addr,
+                                          socklen_t *addr_len, Error **errp)
+{
+    memset(addr, 0, sizeof(*addr));
+    switch (host->type) {
+    case SOCKET_ADDRESS_TYPE_INET: {
+        InetSocketAddress *inet = &host->u.inet;
+        unsigned int port;
+
+        if (!slirp_hostfwd_inet_supported(inet)) {
+            error_setg(errp, "Unsupported Internet socket address option");
+            return -1;
+        }
+        addr->in.sin_family = AF_INET;
+        addr->in.sin_addr.s_addr = INADDR_ANY;
+        /* TODO: IPv6, which slirp_add_hostxfwd() supports since 4.5 */
+        if (inet->host[0] && !inet_aton(inet->host, &addr->in.sin_addr)) {
+            error_setg(errp, "Bad host address '%s'", inet->host);
+            return -1;
+        }
+        if (qemu_strtoui(inet->port, NULL, 10, &port) || port > 65535) {
+            error_setg(errp, "Bad host port '%s'", inet->port);
+            return -1;
+        }
+        addr->in.sin_port = htons(port);
+        *addr_len = sizeof(addr->in);
+        return 0;
+    }
+    case SOCKET_ADDRESS_TYPE_UNIX:
+        if (protocol != NETDEV_USER_HOST_FWD_PROTOCOL_TCP) {
+            error_setg(errp, "Unix domain socket host forwarding requires "
+                       "protocol tcp");
+            return -1;
+        }
+#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
+        {
+            UnixSocketAddress *un = &host->u.q_unix;
+            const char *path = un->path;
+            size_t path_len = strlen(path);
+
+#ifdef CONFIG_LINUX
+            if (un->has_abstract || un->has_tight) {
+                error_setg(errp, "Unsupported Unix socket address option");
+                return -1;
+            }
+#endif
+
+            if (path[0] != '/') {
+                error_setg(errp, "unix socket path must be absolute");
+                return -1;
+            }
+            if (path_len > sizeof(addr->un.sun_path) - 1) {
+                error_setg(errp, "Unix socket path is too long");
+                return -1;
+            }
+            addr->un.sun_family = AF_UNIX;
+            memcpy(addr->un.sun_path, path, path_len);
+            *addr_len = sizeof(addr->un);
+            return 0;
+        }
+#else
+        error_setg(errp, "Unix domain socket host forwarding is not supported");
+        return -1;
+#endif
+    default:
+        error_setg(errp, "Unsupported host address type '%s'",
+                   SocketAddressType_str(host->type));
+        return -1;
+    }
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
+    SocketAddress *host = g_new0(SocketAddress, 1);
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
+    fwd->guest = g_new0(InetSocketAddressBase, 1);
 
     p = redir_str;
     if (!p || get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
         fail_reason = "No : separators";
         goto fail_syntax;
     }
+    fwd->has_protocol = true;
     if (!strcmp(buf, "tcp") || buf[0] == '\0') {
-        is_udp = 0;
+        fwd->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP;
+        host->type = SOCKET_ADDRESS_TYPE_INET;
     } else if (!strcmp(buf, "udp")) {
-        is_udp = 1;
+        fwd->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_UDP;
+        host->type = SOCKET_ADDRESS_TYPE_INET;
     }
 #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
     else if (!strcmp(buf, "unix")) {
-        is_unix = 1;
+        fwd->protocol = NETDEV_USER_HOST_FWD_PROTOCOL_TCP;
+        host->type = SOCKET_ADDRESS_TYPE_UNIX;
     }
 #endif
     else {
@@ -749,8 +877,7 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
         goto fail_syntax;
     }
 
-#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
-    if (is_unix) {
+    if (host->type == SOCKET_ADDRESS_TYPE_UNIX) {
         if (get_str_sep(buf, sizeof(buf), &p, 0 - '-') < 0) {
             fail_reason = "Missing - separator";
             goto fail_syntax;
@@ -763,77 +890,103 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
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
+        if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
             fail_reason = "Bad host address";
             goto fail_syntax;
         }
+        host->u.inet.host = g_strdup(buf);
 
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
+        host->u.inet.port = g_strdup_printf("%d", host_port);
     }
 
     if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
         fail_reason = "Missing guest address";
         goto fail_syntax;
     }
-    if (buf[0] != '\0' && !inet_aton(buf, &guest_addr.sin_addr)) {
+    if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
         fail_reason = "Bad guest address";
         goto fail_syntax;
     }
+    fwd->guest->host = g_strdup(buf);
 
-    err = qemu_strtoi(p, &end, 0, &guest_port);
+    err = qemu_strtoi(p, NULL, 0, &guest_port);
     if (err || guest_port < 1 || guest_port > 65535) {
         fail_reason = "Bad guest port";
         goto fail_syntax;
     }
+    fwd->guest->port = g_strdup_printf("%d", guest_port);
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
+    unsigned int guest_port;
+    int err;
+
+    if (slirp_hostfwd_host_to_sockaddr(fwd->protocol, fwd->host,
+                                       &host_addr, &host_addr_size, errp) < 0) {
+        error_prepend(errp, "Invalid host forwarding rule '%s': ", rule);
+        return -1;
+    }
+    if (fwd->guest->host[0] &&
+        !inet_aton(fwd->guest->host, &guest_addr.sin_addr)) {
+        error_setg(errp, "Invalid host forwarding rule '%s': Bad guest address",
+                   rule);
+        return -1;
+    }
+    if (qemu_strtoui(fwd->guest->port, NULL, 10, &guest_port) ||
+        guest_port < 1 || guest_port > 65535) {
+        error_setg(errp, "Invalid host forwarding rule '%s': Bad guest port",
+                   rule);
+        return -1;
+    }
     guest_addr.sin_port = htons(guest_port);
 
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
@@ -843,29 +996,33 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 
     errno = 0;
 #if SLIRP_CHECK_VERSION(4, 5, 0)
-    err = slirp_add_hostxfwd(s->slirp,
-            (struct sockaddr *) &host_addr, host_addr_size,
+    err = slirp_add_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
             (struct sockaddr *) &guest_addr, sizeof(guest_addr),
-            is_udp ? SLIRP_HOSTFWD_UDP : 0);
+            fwd->protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
+            SLIRP_HOSTFWD_UDP : 0);
 #else
     (void) host_addr_size;
-    err = slirp_add_hostfwd(s->slirp, is_udp,
-            host_addr.in.sin_addr, host_port,
+    err = slirp_add_hostfwd(s->slirp,
+            fwd->protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP,
+            host_addr.in.sin_addr, ntohs(host_addr.in.sin_port),
             guest_addr.sin_addr, guest_port);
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


