Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EB1606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=MH3Vlsw8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQlp-00082U-OK; Fri, 04 Dec 2026 05:44:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+0a89b9a8181a157a8684+8503+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 1xZQlk-000813-Dx; Fri, 04 Dec 2026 05:44:00 -0500
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+0a89b9a8181a157a8684+8503+infradead.org+dwmw2@desiato.srs.infradead.org>)
 id 1xZQlh-0008LU-4f; Fri, 04 Dec 2026 05:44:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=desiato.20200630; h=Sender:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Reply-To:Content-Type:Content-ID:Content-Description;
 bh=Uncy+o7o7Y6OxSWkxwDrn3sDlNDuRaUEd+Ib8pUoDYY=; b=MH3Vlsw8TKs1+qyOLezYhkh8KO
 Vju3BLsrl9MvQRYIDOA/vxacEeEUp6B1jKB6aWxjC9rH8LNXLihe2zvFz9emVT1USudiygcxPPQts
 D328L/Xf7y/4ZbEQGbov7Jr5KdeWl9EYqJBvYsRYMREdf2eKljUkO1ESss8R/HbSja9wkUYDa0c0i
 n6ZxI7BxKM1+bQ5c+S9lHfDPh7/zZxxdtjpO+ifxwQZUKkDyN8FuCc0H7CqBYt+QygPqBoC34z6Es
 sbedB1nwp7e0UVkLEn7hN2Td87AEMQydnffDpSY7sUEfGUBU0h9fmxHPEXd9EHKNPNLVVA+KZWa5q
 jQsB28HQ==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xZQlY-0000000EHNI-24ZY; Fri, 04 Dec 2026 10:43:48 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xZQlV-0000000EMze-1neC;
 Fri, 04 Dec 2026 10:43:45 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>, qemu-stable@nongnu.org,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [PATCH 3/5] net: Make l2tpv3 cleanup idempotent
Date: Fri,  4 Dec 2026 10:43:43 +0000
Message-ID: <20261204104345.3422972-4-dwmw2@infradead.org>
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

As for vde: no check_peer_type, so reachable the same way. Reset s->fd
after closing it, and clear the buffer pointers after freeing them.

Fixes: e7891c575fb2 ("net: move backend cleanup to NIC cleanup")
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 net/l2tpv3.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/l2tpv3.c b/net/l2tpv3.c
index 68c9555268..1b5866a385 100644
--- a/net/l2tpv3.c
+++ b/net/l2tpv3.c
@@ -502,11 +502,19 @@ static void net_l2tpv3_cleanup(NetClientState *nc)
     l2tpv3_write_poll(s, false);
     if (s->fd >= 0) {
         close(s->fd);
+        s->fd = -1;
+    }
+    /* Cleanup may be invoked more than once; see NetCleanup. */
+    if (s->msgvec) {
+        destroy_vector(s->msgvec, MAX_L2TPV3_MSGCNT, IOVSIZE);
+        s->msgvec = NULL;
     }
-    destroy_vector(s->msgvec, MAX_L2TPV3_MSGCNT, IOVSIZE);
     g_free(s->vec);
+    s->vec = NULL;
     g_free(s->header_buf);
+    s->header_buf = NULL;
     g_free(s->dgram_dst);
+    s->dgram_dst = NULL;
 }
 
 static NetClientInfo net_l2tpv3_info = {
-- 
2.43.0


