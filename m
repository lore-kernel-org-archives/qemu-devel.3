Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D507606A33D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=FxK8sRak
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQlt-00084W-SR; Fri, 04 Dec 2026 05:44:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQls-000844-7j; Fri, 04 Dec 2026 05:44:08 -0500
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQlo-0000Kn-LA; Fri, 04 Dec 2026 05:44:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
 Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
 To:From:Reply-To:Content-ID:Content-Description;
 bh=/GjB4gJauCMAm2M3pVis0soOHOia7WgDrMoTdSA0IVY=; b=FxK8sRakD7pu1ujbQRNUE+PgVB
 f5Ox6wJi9kurCj3XH/070abU3XJJ/YuK183AEgTxLnc2xXnpyDeKWPCpA9GeDd1icxbYshwAoSYdX
 kKFmgNI3DQIZkTLqbutP4wLwoSapqpN9z84+6kjXV90QJpde2v15KqoCXNiCenYZtd3g1hLmgzVlU
 2T+0iEZ8jR3m13mkRNOcaRYuG83CyBXRj8IT9iig1KAFB0fLilyuwk6W2CNWGLNuPsytQtCGcyc2h
 HpmBgmNHkNV9kqJAUuVGdrvQ5puJu30LpeAZB7+s46Ex45kg/qalCZFGkxC02WIhwaU/tv730v4oi
 YI+oRkcg==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xZQlZ-0000000ALqM-3VS2; Fri, 04 Dec 2026 10:43:49 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xZQlV-0000000EN8M-2T8W;
 Fri, 04 Dec 2026 10:43:45 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>, qemu-stable@nongnu.org,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [PATCH 5/5] net: Make vhost-vdpa cleanup idempotent
Date: Fri,  4 Dec 2026 10:43:45 +0000
Message-ID: <20261204104345.3422972-6-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204104345.3422972-1-dwmw2@infradead.org>
References: <20261204104345.3422972-1-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

The vhost-vdpa cleanup is not idempotent: a second invocation closes
the device fd again and double-frees the shared state. It cannot
currently be reached twice, because its check_peer_type restricts it to
virtio-net NICs, which are deleted before net_cleanup() runs — but as
with passt in the previous patch, bring it into compliance with the
NetCleanup contract rather than relying on reachability arguments.
Clear the CVQ mappings, and skip the shared-state teardown when it has
already been freed.

Fixes: e7891c575fb2 ("net: move backend cleanup to NIC cleanup")
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 net/vhost-vdpa.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/vhost-vdpa.c b/net/vhost-vdpa.c
index 1052361a4a..3b4ba4811c 100644
--- a/net/vhost-vdpa.c
+++ b/net/vhost-vdpa.c
@@ -231,19 +231,25 @@ static void vhost_vdpa_cleanup(NetClientState *nc)
 {
     VhostVDPAState *s = DO_UPCAST(VhostVDPAState, nc, nc);
 
-    munmap(s->cvq_cmd_out_buffer, vhost_vdpa_net_cvq_cmd_page_len());
-    munmap(s->status, vhost_vdpa_net_cvq_cmd_page_len());
+    if (s->cvq_cmd_out_buffer) {
+        munmap(s->cvq_cmd_out_buffer, vhost_vdpa_net_cvq_cmd_page_len());
+        s->cvq_cmd_out_buffer = NULL;
+    }
+    if (s->status) {
+        munmap(s->status, vhost_vdpa_net_cvq_cmd_page_len());
+        s->status = NULL;
+    }
     if (s->vhost_net) {
         vhost_net_cleanup(s->vhost_net);
         g_free(s->vhost_net);
         s->vhost_net = NULL;
     }
-    if (s->vhost_vdpa.index != 0) {
+    if (s->vhost_vdpa.index != 0 || !s->vhost_vdpa.shared) {
         return;
     }
     qemu_close(s->vhost_vdpa.shared->device_fd);
     g_clear_pointer(&s->vhost_vdpa.shared->iova_tree, vhost_iova_tree_delete);
-    g_free(s->vhost_vdpa.shared);
+    g_clear_pointer(&s->vhost_vdpa.shared, g_free);
 }
 
 static bool vhost_vdpa_has_vnet_hdr(NetClientState *nc)
-- 
2.43.0


