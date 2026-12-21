Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2140A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=U2Rv6fNp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=T9F7+AET
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=O9aiEX9Mr66MAOl1W/OFVO35TxG/GDJqNIS2EwVHRpg=; b=U2Rv6fNprU9hf9tMEhu/
	HVyHIRBaYsA+C+tBYMkyl4IpBiiKa3e5LDOwLpfkR3c2acliEUXF1Ms0rS8KatXOkwTJuplfuwDqL
	0mO6tl8pdCtsHU7TO+ZljeJ1wHMaboLhkQIWirv3HSVxXKyjarODbT5H/g0dtwd9KpiSOUV4IjW0X
	BaJ5KbaNoWG1NepFAilfY3611xKWrUYhNKrmcCx3Hxkdbv15QCVsr7gC68uuWg9wO/AktyhXbOF/M
	3kwBUa6tkxQIW3ytWStTugR3RnURxPXg90jVntdUeLujhh83evsbBqI5ZphdRZu4+Hrn8BcZhG08o
	7DWMRFvvWfd2Zw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffeo-0002L8-FH; Mon, 21 Dec 2026 10:50:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261221153934a36625e86d00020707-6r37CZ@rts-flowmailer.siemens.com>)
 id 1xffeB-00025E-5j
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:50:04 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261221153934a36625e86d00020707-6r37CZ@rts-flowmailer.siemens.com>)
 id 1xffe1-00046P-Sg
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:52 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 20261221153934a36625e86d00020707 for <qemu-devel@nongnu.org>;
 Mon, 21 Dec 2026 16:39:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=O9aiEX9Mr66MAOl1W/OFVO35TxG/GDJqNIS2EwVHRpg=;
 b=T9F7+AETaaLWYczV6nsLenn0JyIoc8FZg5bwlfsLA18aPwTBF+OTQl0BnIwfXkQ3n2Yv4d
 K6b/ekiKpzL6TLNfoVKgeY7kxxbdGOY7pgBSPF+ENr6stJFEGVvxq0BgVAgQmwiuHC/hQ+sG
 mAgpxX+3vWe4lDYFi7vLKwXyV3RxDSfUzrTbrkycYVUeryeFH9boW49T9OwCpJo+WlHcATX3
 uU967C8Byee41vM2uiRWheocGz6vSQPV2i6dr5LgmAOYEWeETu5wLHrtJHFpyyuJP1d2XpGu
 IecUhvwX7xurcxtrBROpgrntH/4FqETLZpIBEwpCIbpDUdVLKVDLmjsw==;
Date: Mon, 21 Dec 2026 16:39:03 +0100
Subject: [PATCH v3 09/16] net/slirp: keep track of active host forwarding rules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-adrianf-netdev-user-hostfwd-v3-9-4a1c4364d9ac@siemens.com>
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
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.228;
 envelope-from=fm-1329275-20261221153934a36625e86d00020707-6r37CZ@rts-flowmailer.siemens.com;
 helo=mta-64-228.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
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

libslirp does not provide a way to enumerate the host forwarding rules
of a stack other than the human readable output of
slirp_connection_info(). Management applications that need to know
which rules are active, e.g. because they let QEMU fall back to another
host port when the preferred one is in use, have to parse that text.

Record every successfully added rule, from "-netdev user,hostfwd=..."
as well as from "hostfwd_add", per stack, with the host address
normalized. Remove the record again when the rule is removed.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 96 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 95 insertions(+), 1 deletion(-)

diff --git a/net/slirp.c b/net/slirp.c
index 5bfe378b0f..eddcf5f9d6 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -44,7 +44,9 @@
 #include "system/system.h"
 #include "qemu/cutils.h"
 #include "qapi/error.h"
+#include "qapi/clone-visitor.h"
 #include "qapi/qapi-commands-net.h"
+#include "qapi/qapi-visit-net.h"
 #include "qobject/qdict.h"
 #include "util.h"
 #include "migration/register.h"
@@ -99,6 +101,10 @@ typedef struct SlirpState {
     gchar *smb_dir;
 #endif
     GSList *fwd;
+    /* active host forwarding rules, as NetdevUserHostFwd */
+    GSList *hostfwds;
+    /* guest address of host forwarding rules without one */
+    struct in_addr vdhcp_start;
 } SlirpState;
 
 static struct slirp_config_str *slirp_configs;
@@ -152,6 +158,8 @@ static void net_slirp_cleanup(NetClientState *nc)
     SlirpState *s = DO_UPCAST(SlirpState, nc, nc);
 
     g_slist_free_full(s->fwd, slirp_free_fwd);
+    g_slist_free_full(s->hostfwds,
+                      (GDestroyNotify)qapi_free_NetdevUserHostFwd);
     main_loop_poll_remove_notifier(&s->poll_notifier);
     unregister_savevm(NULL, "slirp", s->slirp);
     slirp_cleanup(s->slirp);
@@ -657,6 +665,7 @@ static int net_slirp_init(NetClientState *peer, const char *model,
     cfg.vdnssearch = dnssearch;
     cfg.vdomainname = vdomainname;
     s->slirp = slirp_new(&cfg, &slirp_cb, s);
+    s->vdhcp_start = dhcp;
     QTAILQ_INSERT_TAIL(&slirp_stacks, s, entry);
 
     /*
@@ -939,6 +948,32 @@ static NetdevUserHostFwd *slirp_parse_hostfwd(const char *redir_str,
     return NULL;
 }
 
+#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
+static bool slirp_unix_hostfwd_in_use(const char *path, const struct stat *st)
+{
+    SlirpState *stack;
+
+    QTAILQ_FOREACH(stack, &slirp_stacks, entry) {
+        for (GSList *e = stack->hostfwds; e; e = e->next) {
+            NetdevUserHostFwd *rule = e->data;
+            const char *other;
+            struct stat sb;
+
+            if (rule->host->type != SOCKET_ADDRESS_TYPE_UNIX) {
+                continue;
+            }
+            other = rule->host->u.q_unix.path;
+            if (!strcmp(other, path) ||
+                (st && stat(other, &sb) == 0 &&
+                 sb.st_dev == st->st_dev && sb.st_ino == st->st_ino)) {
+                return true;
+            }
+        }
+    }
+    return false;
+}
+#endif
+
 static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
                                   Error **errp)
 {
@@ -965,6 +1000,13 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
                    rule);
         return -1;
     }
+    if (!guest_addr.sin_addr.s_addr) {
+        /*
+         * An empty guest address means the first DHCP address, as in
+         * libslirp; resolve it here as well to record the effective address.
+         */
+        guest_addr.sin_addr = s->vdhcp_start;
+    }
     if (qemu_strtoui(fwd->guest->port, NULL, 10, &guest_port) ||
         guest_port < 1 || guest_port > 65535) {
         error_setg(errp, "Invalid host forwarding rule '%s': Bad guest port",
@@ -976,8 +1018,15 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
 #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
     if (host_addr.sa.sa_family == AF_UNIX) {
         struct stat st;
+        bool exists = stat(host_addr.un.sun_path, &st) == 0;
 
-        if (stat(host_addr.un.sun_path, &st) == 0) {
+        if (slirp_unix_hostfwd_in_use(host_addr.un.sun_path,
+                                      exists ? &st : NULL)) {
+            error_setg(errp, "Unix forwarding socket '%s' already in use",
+                       host_addr.un.sun_path);
+            return -1;
+        }
+        if (exists) {
             if (!S_ISSOCK(st.st_mode)) {
                 error_setg(errp, "Could not set up host forwarding rule '%s': "
                            "file exists and it's not unix socket", rule);
@@ -1012,6 +1061,20 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
                          "Could not set up host forwarding rule '%s'", rule);
         return -1;
     }
+
+    fwd = QAPI_CLONE(NetdevUserHostFwd, fwd);
+    fwd->has_protocol = true;
+    g_free(fwd->guest->host);
+    fwd->guest->host = g_strdup(inet_ntoa(guest_addr.sin_addr));
+    g_free(fwd->guest->port);
+    fwd->guest->port = g_strdup_printf("%u", guest_port);
+    if (host_addr.sa.sa_family == AF_INET) {
+        InetSocketAddress *inet = &fwd->host->u.inet;
+
+        g_free(inet->host);
+        inet->host = g_strdup(inet_ntoa(host_addr.in.sin_addr));
+    }
+    s->hostfwds = g_slist_append(s->hostfwds, fwd);
     return 0;
 }
 
@@ -1026,12 +1089,31 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 }
 
 #ifdef CONFIG_HMP
+static bool slirp_hostfwd_host_equal(NetdevUserHostFwdProtocol protocol_a,
+                                     SocketAddress *a,
+                                     NetdevUserHostFwdProtocol protocol_b,
+                                     SocketAddress *b)
+{
+    SlirpHostFwdAddr addr_a, addr_b;
+    socklen_t len_a, len_b;
+
+    if (protocol_a != protocol_b ||
+        slirp_hostfwd_host_to_sockaddr(protocol_a, a, &addr_a, &len_a,
+                                       NULL) < 0 ||
+        slirp_hostfwd_host_to_sockaddr(protocol_b, b, &addr_b, &len_b,
+                                       NULL) < 0) {
+        return false;
+    }
+    return len_a == len_b && !memcmp(&addr_a, &addr_b, len_a);
+}
+
 static int slirp_remove_hostfwd_rule(SlirpState *s,
                                      NetdevUserHostFwdProtocol protocol,
                                      SocketAddress *host, Error **errp)
 {
     SlirpHostFwdAddr host_addr;
     socklen_t host_addr_size;
+    GSList *entry;
     int err;
 
     if (slirp_hostfwd_host_to_sockaddr(protocol, host, &host_addr,
@@ -1052,6 +1134,18 @@ static int slirp_remove_hostfwd_rule(SlirpState *s,
         error_setg(errp, "host forwarding rule not found");
         return -1;
     }
+
+    for (entry = s->hostfwds; entry; entry = entry->next) {
+        NetdevUserHostFwd *fwd = entry->data;
+
+        if (slirp_hostfwd_host_equal(fwd->protocol, fwd->host,
+                                     protocol, host)) {
+            s->hostfwds = g_slist_delete_link(s->hostfwds, entry);
+            qapi_free_NetdevUserHostFwd(fwd);
+            return 0;
+        }
+    }
+    warn_report("removed host forwarding rule was not tracked");
     return 0;
 }
 

-- 
2.56.1


