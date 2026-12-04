Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067E4606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=oTLu3YUH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=pjzzXXxR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=JGRb6ohQcuNsF+icsCWp8qFyPkuqM0Jhu5eoM2/ULlk=; b=oTLu3YUHHDVtFliBiSCi
	nmZIyY6jj82hwR2856wgz5y2IwfBn0O2TNQVATUtE/84QBzM8bEPWcZdOtWLUi9BWCi3hj1Oel6A+
	8HqFSPxT/Uu4LVK/lf/GkBex4/f/t4AvhH24ffNlj79WccRtcW614Jlpe1FrLh9tvXtEk3YdFnewl
	KyYP5D1HsVl728dGsisrxxBKSfo6rgFD+VtNzimvClxKkGqFt8HbBq6RPn960UyesxIhyhpGHdIIT
	BYqG/mMkTJcmXiOIrjhS4SPBXxbrQQZmKNaSQNtnl++cbTJDKkOKa2TABFEv3fjxoGMPo0mp97FMH
	BrWetX2DyqZkmw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwl-0004z0-Fd; Fri, 04 Dec 2026 05:55:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450469fa1d0cfe00020707-9xpqed@rts-flowmailer.siemens.com>)
 id 1xZQwf-0004wP-2J
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:17 -0500
Received: from mta-65-226.siemens.flowmailer.net ([185.136.65.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450469fa1d0cfe00020707-9xpqed@rts-flowmailer.siemens.com>)
 id 1xZQwb-0005Lh-4E
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:16 -0500
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 2026120410450469fa1d0cfe00020707 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=JGRb6ohQcuNsF+icsCWp8qFyPkuqM0Jhu5eoM2/ULlk=;
 b=pjzzXXxRq5dj1l++tvuCfVSUMxYAcQNmTe7e2tD311e99xRZEwRn0CB94OLlv7WNPIAE20
 2wlrs3DCL1YP9hJfkyVRdBl4Fbm7TvUKsusLew26tW7tchGk+TbDyTOeSS2SX+7K72S8PC6I
 O0K/RuG9FhKdtC1Qjsh5x8TbF4BWv3E34vxe5LKW64sFmmSAtc08MP+ljkGYMlqzlZlLcObT
 DE0TgWksxts6nRhw3cWtNgr4xwJqv7EhDPx0vV9M6aDoBhVaWZ8R7b/mwwyCqow8c5wNDlGE
 4ttrMmJgrVeS8dsJopTisHaFddIAK1Z6pY9wtzmADpVTIC6QocUqPMCA==;
Date: Fri, 04 Dec 2026 11:45:03 +0100
Subject: [PATCH 11/16] net/slirp: add query-netdev-user-hostfwd QMP command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-11-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.226;
 envelope-from=fm-1329275-2026120410450469fa1d0cfe00020707-9xpqed@rts-flowmailer.siemens.com;
 helo=mta-65-226.siemens.flowmailer.net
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

The only way for a management application to learn which host
forwarding rules a user mode network backend has is to parse the human
readable connection table returned by "info usernet" or
x-query-usernet. The latter is explicitly unstable and meant for
debugging.

Add query-netdev-user-hostfwd, which returns the active host forwarding
rules of all, or of one given, user mode network backend as structured
NetdevUserHostFwd data.

Add slirp_find(), which looks up a user mode network backend by netdev
id and reports errors through the Error API.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 qapi/net.json | 51 +++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 105 insertions(+)

diff --git a/net/slirp.c b/net/slirp.c
index dac0a56428..8c853e9abf 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1106,6 +1106,60 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
     return slirp_add_hostfwd_rule(s, fwd, errp);
 }
 
+static SlirpState *slirp_find(const char *id, Error **errp)
+{
+    NetClientState *nc = qemu_find_netdev(id);
+
+    if (!nc) {
+        error_setg(errp, "unrecognized netdev id '%s'", id);
+        return NULL;
+    }
+    if (strcmp(nc->model, "user")) {
+        error_setg(errp, "invalid device specified");
+        return NULL;
+    }
+    return DO_UPCAST(SlirpState, nc, nc);
+}
+
+NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
+                                                         Error **errp)
+{
+    NetdevUserHostFwdInfoList *head = NULL, **tail = &head;
+    SlirpState *s;
+
+    QTAILQ_FOREACH(s, &slirp_stacks, entry) {
+        NetdevUserHostFwdInfo *info;
+        NetdevUserHostFwdList **fwd_tail;
+        GSList *entry;
+
+        if (id && strcmp(id, s->nc.name)) {
+            continue;
+        }
+
+        info = g_new0(NetdevUserHostFwdInfo, 1);
+        QAPI_LIST_APPEND(tail, info);
+        info->id = g_strdup(s->nc.name);
+        fwd_tail = &info->hostfwd;
+        for (entry = s->hostfwds; entry; entry = entry->next) {
+            NetdevUserHostFwd *rule = entry->data;
+            NetdevUserHostFwdInet *inet = slirp_hostfwd_inet(rule->host);
+
+            if (inet && !inet->port) {
+                error_setg(errp, "Could not determine the assigned host port "
+                           "for netdev '%s'", s->nc.name);
+                qapi_free_NetdevUserHostFwdInfoList(head);
+                return NULL;
+            }
+            QAPI_LIST_APPEND(fwd_tail, QAPI_CLONE(NetdevUserHostFwd, rule));
+        }
+    }
+
+    if (id && !head && !slirp_find(id, errp)) {
+        return NULL;
+    }
+    return head;
+}
+
 #ifdef CONFIG_HMP
 static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 {
diff --git a/qapi/net.json b/qapi/net.json
index 71d2ae4cf3..ce6de166ff 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1458,6 +1458,7 @@
 #     all host addresses.
 #
 # @port: host port to listen on.  0 lets the host pick a free port.
+#     @query-netdev-user-hostfwd reports the port that was picked.
 #
 # Since: 12.0
 ##
@@ -1515,3 +1516,53 @@
             '*guest-addr': 'str',
             'guest-port': 'uint16' },
   'if': 'CONFIG_SLIRP' }
+
+##
+# @NetdevUserHostFwdInfo:
+#
+# Host forwarding rules of a user mode network backend.
+#
+# @id: the netdev id of the backend
+#
+# @hostfwd: the active host forwarding rules
+#
+# Since: 12.0
+##
+{ 'struct': 'NetdevUserHostFwdInfo',
+  'data': { 'id': 'str', 'hostfwd': ['NetdevUserHostFwd'] },
+  'if': 'CONFIG_SLIRP' }
+
+##
+# @query-netdev-user-hostfwd:
+#
+# Query the active host forwarding rules of user mode network
+# backends.  This includes the rules set up with the "hostfwd" option
+# of "-netdev user" as well as the rules added at run time.  The host
+# address and port of TCP and UDP rules are the ones the rule is
+# effectively listening on.
+#
+# @id: only query the backend with this netdev id.  Default is to
+#     query all user mode network backends.
+#
+# Returns: the host forwarding rules of each user mode network backend
+#
+# Errors:
+#     - If @id is not the netdev id of a user mode network backend
+#     - If the host-assigned port of a requested rule is unavailable
+#
+# Since: 12.0
+#
+# .. qmp-example::
+#
+#     -> { "execute": "query-netdev-user-hostfwd" }
+#     <- { "return": [
+#            { "id": "net0",
+#              "hostfwd": [
+#                { "host": { "protocol": "tcp", "addr": "127.0.0.1",
+#                            "port": 2222 },
+#                  "guest-port": 22 } ] } ] }
+##
+{ 'command': 'query-netdev-user-hostfwd',
+  'data': { '*id': 'str' },
+  'returns': ['NetdevUserHostFwdInfo'],
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


