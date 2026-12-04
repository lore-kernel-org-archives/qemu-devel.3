Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326A4606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=cHbnM6NG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CCR81I0v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=xgTlOHqBtvX9DWKoCkAwkoBkZNJBAxMjzdB/K7owK5A=; b=cHbnM6NGA5OYiyeZPZNf
	l9OxHv1uD4YuUD9parCh91U5LJZK/F8BVOk7QLZUUC0kKELRlY5K9Ami7rir9AjiIbWjlNUzVHUkz
	9q+TpFJSsv3mlDRIAvlT3GpZjQ3ofFXhc1K9pjomnAqHNG4U7RyrroK+BtQBwCYChE8cKVj2lbLls
	h+sXzDxuvA1GH35SMQ2+JsLTBS/FHtQ+j1GIC3wbrdylT8B/IvmBXFD7bnk9Aeaj61jCKcCDpnyvd
	2pi5hebHJgyMbyfCpgHujz/YYjDns+5y+X5HlUA+1U+EkUcTn6HpyUQMXiPVWw6adGvGMBJ/yhT9s
	o8/i/89txGnqaA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwm-0004zs-Ed; Fri, 04 Dec 2026 05:55:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450438fbca403b0002073c-ePqQQp@rts-flowmailer.siemens.com>)
 id 1xZQwj-0004yC-GQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:21 -0500
Received: from mta-64-226.siemens.flowmailer.net ([185.136.64.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450438fbca403b0002073c-ePqQQp@rts-flowmailer.siemens.com>)
 id 1xZQwh-0005MW-6c
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:21 -0500
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id
 2026120410450438fbca403b0002073c for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=xgTlOHqBtvX9DWKoCkAwkoBkZNJBAxMjzdB/K7owK5A=;
 b=CCR81I0vpqR6xEyCZIVF2ZXOBSdBqrbFdJgmKaCbTNWDosfRtuUvAkDX0tno6UFzmcqWd1
 FqpDC4FSkAw2F7+tU4ZkjutZV83XMxl5RrSPtC/W6pisFWJ3SESy4EJZrNRhi6L4vmL1Qlkm
 sEO1lFsYRygqoSWkG0Vwud+ghxcbfruCBv80sa9uUTs4DyPQYkoQ1gKkJbH+OALj1qA+6N05
 XtFb872a25x17PuqcVQys/P100h4mFJeGviXRghhq5j1iEP2fgpWJhobzIhwz/87BwBWKy/g
 bFaAgTK2JBbtzWtHQZQSzh3/NXPtkqTcBNrTVS/hocZDxHO0NE8kN95w==;
Date: Fri, 04 Dec 2026 11:45:04 +0100
Subject: [PATCH 12/16] net/slirp: use slirp_find() in slirp_lookup()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-12-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.226;
 envelope-from=fm-1329275-2026120410450438fbca403b0002073c-ePqQQp@rts-flowmailer.siemens.com;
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

Look up the netdev by id with slirp_find() in the HMP helper
slirp_lookup() as well, so that HMP and QMP share the lookup and its
error messages. The HMP output is unchanged.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 8c853e9abf..53300aa5ee 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1163,17 +1163,16 @@ NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
 #ifdef CONFIG_HMP
 static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 {
+    Error *err = NULL;
+    SlirpState *s;
+
     if (id) {
-        NetClientState *nc = qemu_find_netdev(id);
-        if (!nc) {
-            monitor_hmp_printf(hmp, "unrecognized netdev id '%s'\n", id);
-            return NULL;
+        s = slirp_find(id, &err);
+        if (!s) {
+            monitor_hmp_printf(hmp, "%s\n", error_get_pretty(err));
+            error_free(err);
         }
-        if (strcmp(nc->model, "user")) {
-            monitor_hmp_printf(hmp, "invalid device specified\n");
-            return NULL;
-        }
-        return DO_UPCAST(SlirpState, nc, nc);
+        return s;
     } else {
         if (QTAILQ_EMPTY(&slirp_stacks)) {
             monitor_hmp_printf(hmp, "user mode network stack not in use\n");

-- 
2.56.1


