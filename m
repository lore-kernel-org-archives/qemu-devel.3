Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E439606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=XGrl/jRN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=Te+DMLfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=4HFVf+phvKU9Jy8yKOh+yl3/GVFwu97vbQZKiHFPqDw=; b=XGrl/jRNddQ2GVNg9tjG
	Y4bAEfVfuJQBx3863bAQIs20mn7JqHrskNNVjmvXaEzuGYTB0R0Edh2zJfOWI+fOinWECiW0X+Joe
	534lXjues2KQ63c9Z9TJshOhX4WnOYmImQ/Yko7/VCnfsUOADoaJNy1eHPd1uuHxgdAMAfx6GfEy2
	BSZk5GFNpMJ6+Bmg+E4PCbCDrnrfpcfHOc3wnQNAve5XFCvyJDiuzIFdX8jCyA3fm1iRr8lROr8zY
	c338tesSheeMJa90OYIG4+y7U3B5qYUIpo4uWVXX3p2UE8MVAX2B5GXtDUuiCfALl1z6iGSVH/E+F
	qVvspOOxxg9emw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwn-00050N-Tu; Fri, 04 Dec 2026 05:55:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450596c4210aa9000207d8-v4mHbG@rts-flowmailer.siemens.com>)
 id 1xZQwi-0004xj-8k
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:20 -0500
Received: from mta-65-226.siemens.flowmailer.net ([185.136.65.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450596c4210aa9000207d8-v4mHbG@rts-flowmailer.siemens.com>)
 id 1xZQwg-0005Lh-Fx
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:19 -0500
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 2026120410450596c4210aa9000207d8 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=4HFVf+phvKU9Jy8yKOh+yl3/GVFwu97vbQZKiHFPqDw=;
 b=Te+DMLfbhe6dF/c6k9JDqPF23horBVoPQMDRVXMGFnU38pKItDjHA7NRunFB19GvqFMicX
 +gCkoGLkeH3vXeOLzI5hd+Srb6YYwcr2X1bh1nfVoJ6Otc0HuNTcPE76yjwd7vQawxlwmk95
 1SjogUBYVCC8tkAxAIPaVqO1mgFITKakUcWjVc6chwDVgSGTaS3vMmN8qJqk2pjcv/8vw4kM
 LBVq6j2YEbhXjH3vwSBcxhrfw3SVZlway1OqnF1f7W0QgBawBppEzesypptjPvH+i7iGuFg1
 kjm7wFVKpm94+ORotjZ0bj7NjJvCZnXCJC30FnFNQS9F2tWKRnkedLuQ==;
Date: Fri, 04 Dec 2026 11:45:05 +0100
Subject: [PATCH 13/16] net/slirp: add netdev-user-hostfwd-add QMP command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-13-4b4c3b50290f@siemens.com>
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
 envelope-from=fm-1329275-2026120410450596c4210aa9000207d8-v4mHbG@rts-flowmailer.siemens.com;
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

Host forwarding rules of a user mode network backend can only be added
at run time with the "hostfwd_add" HMP command. It takes the rule as
a string, implicitly picks the first backend when no netdev id is given
and reports errors as free form text that does not even distinguish
success from failure.

Add netdev-user-hostfwd-add as a stable, structured QMP equivalent. It
requires the netdev id, takes the rule as NetdevUserHostFwd, as also
returned by query-netdev-user-hostfwd, and reports failures as QMP
errors.

This enables management applications to let QEMU bind the host ports
itself and fall back to another port if the preferred one is in use,
instead of probing for free ports before starting QEMU, which is racy.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 10 ++++++++++
 qapi/net.json | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/net/slirp.c b/net/slirp.c
index 53300aa5ee..348c3176bb 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1160,6 +1160,16 @@ NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
     return head;
 }
 
+void qmp_netdev_user_hostfwd_add(const char *id, NetdevUserHostFwd *hostfwd,
+                                 Error **errp)
+{
+    SlirpState *s = slirp_find(id, errp);
+
+    if (s) {
+        slirp_add_hostfwd_rule(s, hostfwd, errp);
+    }
+}
+
 #ifdef CONFIG_HMP
 static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 {
diff --git a/qapi/net.json b/qapi/net.json
index ce6de166ff..151fe86312 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1566,3 +1566,36 @@
   'data': { '*id': 'str' },
   'returns': ['NetdevUserHostFwdInfo'],
   'if': 'CONFIG_SLIRP' }
+
+##
+# @netdev-user-hostfwd-add:
+#
+# Add a host forwarding rule to a user mode network backend.  This is
+# the structured equivalent of the "hostfwd_add" HMP command.
+#
+# @id: the netdev id of the backend
+#
+# @hostfwd: the rule to add
+#
+# Errors:
+#     - If @id is not the netdev id of a user mode network backend
+#     - If the rule is invalid
+#     - If the host endpoint cannot be set up, e.g. because the host
+#       port is already in use
+#
+# Since: 12.0
+#
+# .. qmp-example::
+#
+#     -> { "execute": "netdev-user-hostfwd-add",
+#          "arguments": { "id": "net0",
+#                         "hostfwd": {
+#                           "host": { "protocol": "tcp",
+#                                     "addr": "127.0.0.1",
+#                                     "port": 2222 },
+#                           "guest-port": 22 } } }
+#     <- { "return": {} }
+##
+{ 'command': 'netdev-user-hostfwd-add',
+  'data': { 'id': 'str', 'hostfwd': 'NetdevUserHostFwd' },
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


