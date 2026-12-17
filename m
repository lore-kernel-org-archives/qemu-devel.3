Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F62606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=dt1w5E/L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeEpO-0004jP-KF; Thu, 17 Dec 2026 12:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE2U-0000jd-DC; Thu, 17 Dec 2026 11:09:06 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE2R-0001zR-9v; Thu, 17 Dec 2026 11:09:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523016; bh=n4D6Pvu+SD2BPxaE9MgverZCoY5+I8p9OIXt8hbgt1U=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dt1w5E/LVS55yrpCUIP/rjd+dreOZ6IzNsM8Fl6c93x6WLGbLI9vWFKtRVjwmX38l
 dfsaavH8g1BHySD25ShGCTg2de9Xb6FDL0THHP3CleKeeA3GbjGNQS5ZjBZrEFQFrr
 6ROtICdzVll1wue5dTAT9jMf3/cLex8BkfnnaDKoQ6t0SIHl/jWOcV5IFUTSD9+JnK
 mH0bY3S1aXVy1M2jbltZfOHRfNCXAKABMHKy89loBhOCmnYA7IPQu5Kuud650SHPxG
 WMcjvybOPLd0dHtDYOCZuiICNS5EruL1SCZ8Cw9bdBLT4sc2MkCG8j00FmD0qZqBis
 g0cNB75DKL0EA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 6F83A1F0ABD;
 Thu, 17 Dec 2026 18:56:56 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 6D13247BD59;
 Thu, 17 Dec 2026 18:56:56 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 64928F02CC; Thu, 17 Dec 2026 18:56:56 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, David Woodhouse <dwmw@amazon.co.uk>,
 Hui Peng <benquike@gmail.com>, Paul Durrant <paul@xen.org>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 30/56] hw/9pfs/xen-9p-backend: Validate the request
 header size field
Date: Thu, 17 Dec 2026 18:55:24 +0300
Message-ID: <20261217155557.2570656-30-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Woodhouse <dwmw@amazon.co.uk>

A request whose header declares a size smaller than the header itself
was accepted, submitting a zero-length PDU and advancing nothing, to be
re-processed on every ring kick. Reject it instead. Set inprogress only
once a request is accepted, so returning early on a half-arrived or
malformed request no longer wedges the ring until disconnect.

Fixes: 40a2389207fb ("xen/9pfs: implement in/out_iov_from_pdu and vmarshal/vunmarshal")
Fixes: CVE-2026-123072: xen-9p-backend ring buffer OOB
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4523
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
(cherry picked from commit dcc10e504629feba8d7c4c9b00b9122fe343683f)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/9pfs/xen-9p-backend.c b/hw/9pfs/xen-9p-backend.c
index 22b2190b1b6..430de23fadb 100644
--- a/hw/9pfs/xen-9p-backend.c
+++ b/hw/9pfs/xen-9p-backend.c
@@ -314,7 +314,6 @@ static int xen_9pfs_receive(Xen9pfsRing *ring)
     if (queued < sizeof(h)) {
         return 0;
     }
-    ring->inprogress = true;
 
     masked_prod = xen_9pfs_mask(prod, XEN_FLEX_RING_SIZE(ring->ring_order));
     masked_cons = xen_9pfs_mask(cons, XEN_FLEX_RING_SIZE(ring->ring_order));
@@ -322,9 +321,18 @@ static int xen_9pfs_receive(Xen9pfsRing *ring)
     xen_9pfs_read_packet((uint8_t *) &h, ring->ring.out, sizeof(h),
                          masked_prod, &masked_cons,
                          XEN_FLEX_RING_SIZE(ring->ring_order));
-    if (queued < le32_to_cpu(h.size_le)) {
+    /*
+     * A size smaller than the header itself is malformed; returning
+     * with inprogress still clear means it is simply ignored until the
+     * guest fixes up the ring contents. Do not set inprogress before
+     * the request is accepted, or a half-arrived request would wedge
+     * the ring forever.
+     */
+    if (le32_to_cpu(h.size_le) < sizeof(h) ||
+        queued < le32_to_cpu(h.size_le)) {
         return 0;
     }
+    ring->inprogress = true;
 
     /* cannot fail, because we only handle one request per ring at a time */
     pdu = pdu_alloc(&ring->priv->state);
-- 
2.47.3


