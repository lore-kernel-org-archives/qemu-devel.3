Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFF6606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=kVuEO7Oi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=eAfKXHBY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=hgkNHQy91xCf/zOh4kyxxOkyfluwSsFZ3GTQtNvhkmg=; b=kVuEO7OiEbWvImt/hwII
	v8EV75WAgevmjNH8B2ALtEgA/iCcLHq5rrm1y84yuT74Z5uurlO31MNTjRRiaXK00BdikAi24gLRG
	6epXcDrOZxi2bVzM6B6Gr4SjiCZPGBGk9oG1FqQkML0t7ENyjmpgwQ0uE/NqgtoBIbd4Fi4nvLa2k
	lPX+gNHfyTDnesURyqNPSiCNyJ8ZPfwkOEmAOkWK9veLstuTe22UEq3nixTF6Cy+IejBCpdGq5OvA
	TASOZ6Hfrp6mXGAXuo88XgOoKNFDoIER6d7d8784xP5mzD6zhz7F4YSnne/WX2vwHxvT18I9Yq40Q
	+/PgyDKbKJefKA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwo-00050a-Jc; Fri, 04 Dec 2026 05:55:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612041045053b7cc7466b00020769-5AuUny@rts-flowmailer.siemens.com>)
 id 1xZQwn-00050B-1H
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:25 -0500
Received: from mta-65-226.siemens.flowmailer.net ([185.136.65.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612041045053b7cc7466b00020769-5AuUny@rts-flowmailer.siemens.com>)
 id 1xZQwk-0005MI-5y
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:24 -0500
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 202612041045053b7cc7466b00020769 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=hgkNHQy91xCf/zOh4kyxxOkyfluwSsFZ3GTQtNvhkmg=;
 b=eAfKXHBY7J9Y8VZO255F/EVAfJFgUunv/pZUEKD08w95XzPlXoUtsK9z70NW+2PjhWZHV5
 y2qqlUKJWWp8qNlJNfhJQvzAIddsVxlfwu4kkYux4o5HnJ6daZLoVVA3uPoIata79kaOU2Lw
 L4pxD1PpJVGUMS7CEnbJdWLhtvJK/aZczXqipdBKOM4mX9uw05SuCYqRACJ4yY3VU/Y8Okzz
 qhsUQ7buf01VzCWWQS9U84cK6wocwT0S36NNkkPOmuma1ZGZY5r6jS84CO6wC9MazQD+SjLe
 yjaqlccJKE+eBalOGBvNqQehimgqFKo6djyL0mXBqQ9KYjYsJY0u+IBg==;
Date: Fri, 04 Dec 2026 11:45:06 +0100
Subject: [PATCH 14/16] net/slirp: add netdev-user-hostfwd-remove QMP
 command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-14-4b4c3b50290f@siemens.com>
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
 envelope-from=fm-1329275-202612041045053b7cc7466b00020769-5AuUny@rts-flowmailer.siemens.com;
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

Add netdev-user-hostfwd-remove as a stable, structured QMP equivalent
of the "hostfwd_remove" HMP command. It requires the netdev id, takes
the host endpoint of the rule, as also returned by
query-netdev-user-hostfwd, and reports failures as QMP errors.

Unlike "hostfwd_remove", it can also remove rules that listen on a Unix
domain socket.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 11 +++++++++++
 qapi/net.json | 31 +++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/net/slirp.c b/net/slirp.c
index 348c3176bb..4ca262d73d 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1170,6 +1170,17 @@ void qmp_netdev_user_hostfwd_add(const char *id, NetdevUserHostFwd *hostfwd,
     }
 }
 
+void qmp_netdev_user_hostfwd_remove(const char *id,
+                                    NetdevUserHostFwdHost *host,
+                                    Error **errp)
+{
+    SlirpState *s = slirp_find(id, errp);
+
+    if (s) {
+        slirp_remove_hostfwd_rule(s, host, errp);
+    }
+}
+
 #ifdef CONFIG_HMP
 static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 {
diff --git a/qapi/net.json b/qapi/net.json
index 151fe86312..0247859153 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1599,3 +1599,34 @@
 { 'command': 'netdev-user-hostfwd-add',
   'data': { 'id': 'str', 'hostfwd': 'NetdevUserHostFwd' },
   'if': 'CONFIG_SLIRP' }
+
+##
+# @netdev-user-hostfwd-remove:
+#
+# Remove a host forwarding rule from a user mode network backend.
+# This is the structured equivalent of the "hostfwd_remove" HMP
+# command.
+#
+# @id: the netdev id of the backend
+#
+# @host: the host endpoint of the rule to remove.  It has to match
+#     the host endpoint reported by @query-netdev-user-hostfwd.
+#
+# Errors:
+#     - If @id is not the netdev id of a user mode network backend
+#     - If there is no rule with this host endpoint
+#
+# Since: 12.0
+#
+# .. qmp-example::
+#
+#     -> { "execute": "netdev-user-hostfwd-remove",
+#          "arguments": { "id": "net0",
+#                         "host": { "protocol": "tcp",
+#                                   "addr": "127.0.0.1",
+#                                   "port": 2222 } } }
+#     <- { "return": {} }
+##
+{ 'command': 'netdev-user-hostfwd-remove',
+  'data': { 'id': 'str', 'host': 'NetdevUserHostFwdHost' },
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


