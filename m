Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EED606A32F
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Ea5WjS3j;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=XtGTlPLJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=cF2RS5ebyRlFmdJOk36Iqa8f9ArGhbKRlVQ0c1ztGzs=; b=Ea5WjS3jPscskZuYE2NH
	l/JpZ1NZ57FCWplO9Fz/s6aV2GOV5LWGTtCecYH92edM4uu4qpBmalKh3N0lVVp2keQlzzw80DRKW
	rZwaMMt6Elw5EZE1vCPfsLwI6ExQqLpqF68pRLtbOwAxVpn9SCVdWHzig0svZwB3lSWtZu2X2am9A
	BwP2CVOEGGOc3MJGA20MBz3ArQ8ywT10+x7Z6QTtAcQeNxnCtDmOppBDV9qbCsZdUpY7X17M7q5Wb
	0pG1RHCgqy3DZGucDVO8mtTMNF2/QngxlL20mrrXcuejXjRKxodHIMU//2/noHtBQz5zQdq7n/aSi
	v9q+pXLpZXDNZg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD0Z-0005Od-67; Thu, 17 Dec 2026 10:03:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145142a31d8048d4000207b4-zxg0Mb@rts-flowmailer.siemens.com>)
 id 1xeCzZ-0005Hz-VO
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:09 -0500
Received: from mta-64-225.siemens.flowmailer.net ([185.136.64.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145142a31d8048d4000207b4-zxg0Mb@rts-flowmailer.siemens.com>)
 id 1xeCzS-0002jj-C3
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:01:59 -0500
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id
 20261217145142a31d8048d4000207b4 for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=cF2RS5ebyRlFmdJOk36Iqa8f9ArGhbKRlVQ0c1ztGzs=;
 b=XtGTlPLJl8QEN3Jq6JA6QP6M9BvQLWBNh96wZmNR/h9HtkpJWEoJysrh6IE0+pTpet63XW
 2mHvZP6yPsoI4/1sxIQVbYbrzoK4IVqwqO+vohLNhJOoifSf0kG6Gid53mlVZY1I31H0lhBQ
 +h051e7sWHYCM3eXKWvzY2xvLge5NFAgYR2p77D59MXjyFyEd0UTtR7kxrVIwlLesRISoUtx
 vn/c7KaWAhV9sds1erv4SkzoiKLiG25NTZqeFvheTehRvKV4Oy+CgCZIj6boQa5gDG5OHfsA
 mzG6/8ZKCYl+FHV3DJSqZo1DasZ0Zon50/LnE7WvRHzZ7MSSWe7Kft6g==;
Date: Thu, 17 Dec 2026 15:51:33 +0100
Subject: [PATCH v2 04/16] net/slirp: add slirp_find() and use it in
 slirp_lookup()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-4-6351528cfae7@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.225;
 envelope-from=fm-1329275-20261217145142a31d8048d4000207b4-zxg0Mb@rts-flowmailer.siemens.com;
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

Add slirp_find(), which looks up a user mode network backend by netdev
id and reports errors through the Error API, and use it in the HMP
helper slirp_lookup(). It will also be used by the QMP commands for
host forwarding rules, so that HMP and QMP share the lookup and its
error messages. The HMP output is unchanged.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 3ddd6a0fa2..3adbfb6cc9 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -860,19 +860,33 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 }
 
 #ifdef CONFIG_HMP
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


