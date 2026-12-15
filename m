Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1AB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XnFuY/xV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRR-0001RR-NQ; Tue, 15 Dec 2026 08:19:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRP-0001PL-5W
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRN-0006Tx-BF
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340776;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ccV01kwUW2mBxq6ERggbX/6Kt6nuHzVcfsv1ukVpHkc=;
 b=XnFuY/xVepshwdWQZTImbWozbUi1zIm2p8ApFI4TxAsS7Y/F1kwBzQRJS2JBVjmD5a59+u
 RW8knEUfYreMQR2eFqJcDKtRsvTUwDhzR4mejwYwAe9UU0bt7W4yzJ+TkBODgVggRmX0Ko
 f12RVpt7/nhKQGwlODtVgFXXn5NC5ds=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-412-BA2KNpXEMaKRcNlP2GmtSg-1; Tue,
 15 Dec 2026 13:19:34 +0000
X-MC-Unique: BA2KNpXEMaKRcNlP2GmtSg-1
X-Mimecast-MFC-AGG-ID: BA2KNpXEMaKRcNlP2GmtSg_1797340773
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4F17219560B8; Tue, 15 Dec 2026 13:19:33 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A17D01956088; Tue, 15 Dec 2026 13:19:31 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>, Jason Wang <jasowangio@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: [PATCH 02/13] hw/net/dp8393x: Disallow DMA transfers to IO memory
Date: Tue, 15 Dec 2026 14:19:12 +0100
Message-ID: <20261215131924.618737-3-thuth@redhat.com>
In-Reply-To: <20261215131924.618737-1-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no compelling reason that a NIC like the dp8393 can do DMA
transfers into the IO memory of itself or other devices, so limit
its transfers to plain memory now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/net/dp8393x.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/hw/net/dp8393x.c b/hw/net/dp8393x.c
index 5b611fcbbe7..be52e2ddae1 100644
--- a/hw/net/dp8393x.c
+++ b/hw/net/dp8393x.c
@@ -191,7 +191,7 @@ static uint32_t dp8393x_wt(dp8393xState *s)
 
 static uint16_t dp8393x_get(dp8393xState *s, hwaddr addr, int offset)
 {
-    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
+    const MemTxAttrs attrs = MEMTXATTRS_RAM_ONLY;
     uint16_t val;
 
     if (s->regs[SONIC_DCR] & SONIC_DCR_DW) {
@@ -216,7 +216,7 @@ static uint16_t dp8393x_get(dp8393xState *s, hwaddr addr, int offset)
 static void dp8393x_put(dp8393xState *s,
                         hwaddr addr, int offset, uint16_t val)
 {
-    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
+    const MemTxAttrs attrs = MEMTXATTRS_RAM_ONLY;
 
     if (s->regs[SONIC_DCR] & SONIC_DCR_DW) {
         addr += offset << 2;
@@ -422,7 +422,7 @@ static void dp8393x_do_transmit_packets(dp8393xState *s)
             if (tx_len + len > sizeof(s->tx_buffer)) {
                 len = sizeof(s->tx_buffer) - tx_len;
             }
-            address_space_read(&s->as, dp8393x_tsa(s), MEMTXATTRS_UNSPECIFIED,
+            address_space_read(&s->as, dp8393x_tsa(s), MEMTXATTRS_RAM_ONLY,
                                &s->tx_buffer[tx_len], len);
             tx_len += len;
 
@@ -784,19 +784,19 @@ static ssize_t dp8393x_receive(NetClientState *nc, const uint8_t * buf,
     /* Put packet into RBA */
     trace_dp8393x_receive_packet(dp8393x_crba(s));
     address = dp8393x_crba(s);
-    address_space_write(&s->as, address, MEMTXATTRS_UNSPECIFIED,
+    address_space_write(&s->as, address, MEMTXATTRS_RAM_ONLY,
                         buf, pkt_size);
     address += pkt_size;
 
     /* Put frame checksum into RBA */
-    address_space_write(&s->as, address, MEMTXATTRS_UNSPECIFIED,
+    address_space_write(&s->as, address, MEMTXATTRS_RAM_ONLY,
                         &checksum, sizeof(checksum));
     address += sizeof(checksum);
 
     /* Pad short packets to keep pointers aligned */
     if (rx_len < padded_len) {
         size = padded_len - rx_len;
-        address_space_write(&s->as, address, MEMTXATTRS_UNSPECIFIED,
+        address_space_write(&s->as, address, MEMTXATTRS_RAM_ONLY,
                             "\xFF\xFF\xFF", size);
         address += size;
     }
-- 
2.56.1


