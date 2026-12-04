Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60009606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=njxtxnPy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=EYHxv9y6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=Wlb6IV0eiFodTFsX5o7HNod0nkACWm2nnecVqsxraQg=; b=njxtxnPy3iXW3i9HeOFk
	AOuV2yLauQ60BgkSpaXaOjvFk0sVh6O0qU+2F4RL4NQr6+CfObC+yOf2o7xH6b45asZtDk8kMzTdr
	EtgteqUs91SMxldDkCZpaNzdLsaSS84SD2rTusTCI1v3hvvv9HU1T3qitL/1eNBDbpg56vFBPnZ4e
	R4PZM0dL36OKqMYgCwbsp7/DADU+mxc8hXaZxHnxfyw+Mk12IZQEa2v1SfUtsmXvO4E3/gOE8HLPp
	BLWFUSF6sQsQnT1IM5Ex2gRqCmCc0NymBEFFo2P+GeGkxBq9UYOdBcCjv37xWF7IEEe9gg9hnfvds
	s89OUoXjzvqzFA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwr-000529-Bj; Fri, 04 Dec 2026 05:55:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104503b919f745e9000207f0-_CnCEl@rts-flowmailer.siemens.com>)
 id 1xZQwo-000510-Vr
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:27 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104503b919f745e9000207f0-_CnCEl@rts-flowmailer.siemens.com>)
 id 1xZQwm-0005NJ-FE
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:26 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 20261204104503b919f745e9000207f0 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Wlb6IV0eiFodTFsX5o7HNod0nkACWm2nnecVqsxraQg=;
 b=EYHxv9y6vaR2BOrV1JJfX6KVa98+34JQ8HrSYGH/aC6qI56+k2eGBUv490jCqeiCO+RnGg
 gQ6AG3+bpd0nRmmgMhnOSc5nhOYpEYo4FPI0Z2FQSGBhykCGoUe57BdTYhozbhmF6ulHSh3x
 AMVgY7d8mTJFwthMD8BtcwhgZTZFLwTGiDWszERmPy/YrOzwy+ubbnLpYZSy7tz96s7kxfs7
 gNqHiCELb4UHaVSEij1z9PMkDPMcQi7WGJCxEGzWKWBmY2+jcriDKyj7J/SYH2Sacb6yLDsn
 MIXzkW6FbtavCrhSbbdR+Sosc75BQsDUhPF8dnlbi27eZPacHdKNN74Q==;
Date: Fri, 04 Dec 2026 11:45:00 +0100
Subject: [PATCH 08/16] net/slirp: keep track of active host forwarding
 rules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-8-4b4c3b50290f@siemens.com>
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
 envelope-from=fm-1329275-20261204104503b919f745e9000207f0-_CnCEl@rts-flowmailer.siemens.com;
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
 net/slirp.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 74 insertions(+), 1 deletion(-)

diff --git a/net/slirp.c b/net/slirp.c
index f8d52acaae..452b5f2fc0 100644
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
@@ -99,6 +101,8 @@ typedef struct SlirpState {
     gchar *smb_dir;
 #endif
     GSList *fwd;
+    /* active host forwarding rules, as NetdevUserHostFwd */
+    GSList *hostfwds;
 } SlirpState;
 
 static struct slirp_config_str *slirp_configs;
@@ -152,6 +156,8 @@ static void net_slirp_cleanup(NetClientState *nc)
     SlirpState *s = DO_UPCAST(SlirpState, nc, nc);
 
     g_slist_free_full(s->fwd, slirp_free_fwd);
+    g_slist_free_full(s->hostfwds,
+                      (GDestroyNotify)qapi_free_NetdevUserHostFwd);
     main_loop_poll_remove_notifier(&s->poll_notifier);
     unregister_savevm(NULL, "slirp", s->slirp);
     slirp_cleanup(s->slirp);
@@ -889,6 +895,32 @@ static NetdevUserHostFwd *slirp_parse_hostfwd(const char *redir_str,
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
+            if (rule->host->protocol != NETDEV_USER_HOST_FWD_PROTOCOL_UNIX) {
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
@@ -923,8 +955,15 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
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
@@ -959,15 +998,39 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
                          "Could not set up host forwarding rule '%s'", rule);
         return -1;
     }
+
+    fwd = QAPI_CLONE(NetdevUserHostFwd, fwd);
+    if (host_addr.sa.sa_family == AF_INET) {
+        NetdevUserHostFwdInet *inet = slirp_hostfwd_inet(fwd->host);
+
+        g_free(inet->addr);
+        inet->addr = g_strdup(inet_ntoa(host_addr.in.sin_addr));
+    }
+    s->hostfwds = g_slist_append(s->hostfwds, fwd);
     return 0;
 }
 
+static bool slirp_hostfwd_host_equal(NetdevUserHostFwdHost *a,
+                                     NetdevUserHostFwdHost *b)
+{
+    SlirpHostFwdAddr addr_a, addr_b;
+    socklen_t len_a, len_b;
+
+    if (a->protocol != b->protocol ||
+        slirp_hostfwd_host_to_sockaddr(a, &addr_a, &len_a, NULL) < 0 ||
+        slirp_hostfwd_host_to_sockaddr(b, &addr_b, &len_b, NULL) < 0) {
+        return false;
+    }
+    return len_a == len_b && !memcmp(&addr_a, &addr_b, len_a);
+}
+
 static int slirp_remove_hostfwd_rule(SlirpState *s,
                                      NetdevUserHostFwdHost *host,
                                      Error **errp)
 {
     SlirpHostFwdAddr host_addr;
     socklen_t host_addr_size;
+    GSList *entry;
     int err;
 
     if (slirp_hostfwd_host_to_sockaddr(host, &host_addr, &host_addr_size,
@@ -988,6 +1051,16 @@ static int slirp_remove_hostfwd_rule(SlirpState *s,
         error_setg(errp, "host forwarding rule not found");
         return -1;
     }
+
+    for (entry = s->hostfwds; entry; entry = entry->next) {
+        NetdevUserHostFwd *fwd = entry->data;
+
+        if (slirp_hostfwd_host_equal(fwd->host, host)) {
+            s->hostfwds = g_slist_delete_link(s->hostfwds, entry);
+            qapi_free_NetdevUserHostFwd(fwd);
+            break;
+        }
+    }
     return 0;
 }
 

-- 
2.56.1


