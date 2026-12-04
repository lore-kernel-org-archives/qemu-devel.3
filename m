Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29DF606A33C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ea5ZMKYk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQlw-000863-G7; Fri, 04 Dec 2026 05:44:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQls-000843-4i; Fri, 04 Dec 2026 05:44:08 -0500
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQlo-0000L8-L6; Fri, 04 Dec 2026 05:44:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Reply-To:Content-Type:Content-ID:Content-Description;
 bh=OaLIlkYQMDs2JNjDz9+6QuFM6SruRrLcgh9BbCEfwvk=; b=ea5ZMKYkQrO5Go4Vf8AcPuBvAU
 1rLjJMCce3elbHZSsCM4FsQUOtFoiB7WINwa8qLEqunitRhYmSgoAfkZE9iQ8M8nb63Xgbdp+beCo
 w+CMDLryEsI0vjCJZ+XrUsy3T8+6c87injvpd9KQAKTH3RF/ZH2A0Sv46FxC+cY403Fn6wNwUtFtX
 QZ13FwEKDph/LkKroxCb9ndlLz+4QE0H2nfLGPpRaHqAPCtw1eqlREN9TfzNvnyz0lStKgZjl0mga
 e96ZyVFg5OPRLZ6xYTHTn42Z/ybozfziq0p/1FTyeVozaZkY7PRTVFFaS10PaNbVhMjDIfIyWuCIk
 ouO8uZ3w==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xZQlg-0000000ALsQ-0k1L; Fri, 04 Dec 2026 10:43:56 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xZQlV-0000000EN4M-27vE;
 Fri, 04 Dec 2026 10:43:45 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>, qemu-stable@nongnu.org,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [PATCH 4/5] net: Make passt cleanup idempotent
Date: Fri,  4 Dec 2026 10:43:44 +0000
Message-ID: <20261204104345.3422972-5-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204104345.3422972-1-dwmw2@infradead.org>
References: <20261204104345.3422972-1-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by
 casper.infradead.org. See http://www.infradead.org/rpr.html
Received-SPF: none client-ip=2001:8b0:10b:1236::1;
 envelope-from=BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org;
 helo=casper.infradead.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Woodhouse <dwmw@amazon.co.uk>

Although the passt backend's check_peer_type restricts it to
virtio-net NICs, which are deleted before net_cleanup() runs, the
NetCleanup contract now requires cleanup callbacks to cope with being
invoked more than once. Bring passt into compliance rather than
relying on reachability arguments: don't signal the daemon, remove
and free the pidfile, or free the argument array twice.

Fixes: e7891c575fb2 ("net: move backend cleanup to NIC cleanup")
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 net/passt.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/net/passt.c b/net/passt.c
index e65198960e..ac56d6a64a 100644
--- a/net/passt.c
+++ b/net/passt.c
@@ -101,13 +101,21 @@ static void net_passt_cleanup(NetClientState *nc)
 
     if (s->pid > 0) {
         kill(s->pid, SIGTERM);
+        s->pid = -1;
     }
-    if (g_remove(s->pidfile) != 0) {
-        warn_report("Failed to remove passt pidfile %s: %s",
-                    s->pidfile, strerror(errno));
+    /* Cleanup may be invoked more than once; see NetCleanup. */
+    if (s->pidfile) {
+        if (g_remove(s->pidfile) != 0) {
+            warn_report("Failed to remove passt pidfile %s: %s",
+                        s->pidfile, strerror(errno));
+        }
+        g_free(s->pidfile);
+        s->pidfile = NULL;
+    }
+    if (s->args) {
+        g_ptr_array_free(s->args, TRUE);
+        s->args = NULL;
     }
-    g_free(s->pidfile);
-    g_ptr_array_free(s->args, TRUE);
 }
 
 static ssize_t net_passt_receive(NetClientState *nc, const uint8_t *buf,
-- 
2.43.0


