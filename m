Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A6B606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YJn0ujjR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQlq-000832-Oa; Fri, 04 Dec 2026 05:44:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+0a89b9a8181a157a8684+8503+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 1xZQlk-000814-Fd; Fri, 04 Dec 2026 05:44:01 -0500
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+0a89b9a8181a157a8684+8503+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 1xZQlg-0008LW-5o; Fri, 04 Dec 2026 05:44:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Reply-To:Content-Type:Content-ID:Content-Description;
 bh=aPBvXnTz4lZMlBOQK/yaeKoni0huJikKia1WGnAzZDY=; b=YJn0ujjRAE6EnZE+MscfVq1cqH
 Dl6hBkeOkxuNXTOMnjDxl0Z4PZPKCecXop6O9IKqxxCvQFPujXunaBvIGEY3vaIymKdn2+JrvLqDa
 X8KjkxKzfzWpyJec85aO0Crc2wRbrtEVnPSZJRNMx+jYJQmgyblYDxdmCSUkpbLuEiyOQ9RrHK2xt
 YSmj3+5u6OrlPPqYSMtcgYdLxYvtBPPQMiQTpb0IgEDGhcGXqofByOCSWeeF1DxU+PBwfmv7P5d+h
 1We8dRjjpQ+OL+v1zpURZi1fnas0TFrFwhaLQEsBK1iLeEpaJBjVUDKq6ruB5BLO4pW4I53u3p7UI
 B0GJOZRQ==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xZQlY-0000000EHNH-24pD; Fri, 04 Dec 2026 10:43:48 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xZQlV-0000000EMuc-1SIE;
 Fri, 04 Dec 2026 10:43:45 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>, qemu-stable@nongnu.org,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [PATCH 2/5] net: Make vde cleanup idempotent
Date: Fri,  4 Dec 2026 10:43:42 +0000
Message-ID: <20261204104345.3422972-3-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204104345.3422972-1-dwmw2@infradead.org>
References: <20261204104345.3422972-1-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by
 desiato.infradead.org. See http://www.infradead.org/rpr.html
Received-SPF: none client-ip=2001:8b0:10b:1:d65d:64ff:fe57:4e05;
 envelope-from=BATV+0a89b9a8181a157a8684+8503+infradead.org+dwmw2@desiato.srs.infradead.org;
 helo=desiato.infradead.org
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

The vde backend has no check_peer_type, so like slirp it can peer the
xen-net-device NIC and have its cleanup invoked twice. Don't close the
VDECONN twice.

Fixes: e7891c575fb2 ("net: move backend cleanup to NIC cleanup")
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 net/vde.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/vde.c b/net/vde.c
index c0a08662cc..f9aca82ef0 100644
--- a/net/vde.c
+++ b/net/vde.c
@@ -63,8 +63,14 @@ static ssize_t vde_receive(NetClientState *nc, const uint8_t *buf, size_t size)
 static void vde_cleanup(NetClientState *nc)
 {
     VDEState *s = DO_UPCAST(VDEState, nc, nc);
+
+    /* Cleanup may be invoked more than once; see NetCleanup. */
+    if (!s->vde) {
+        return;
+    }
     qemu_set_fd_handler(vde_datafd(s->vde), NULL, NULL, NULL);
     vde_close(s->vde);
+    s->vde = NULL;
 }
 
 static NetClientInfo net_vde_info = {
-- 
2.43.0


