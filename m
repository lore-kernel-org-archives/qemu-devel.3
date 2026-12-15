Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F04606A32C
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g2fbAHZS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSS3-0001yk-MX; Tue, 15 Dec 2026 08:20:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRj-0001cn-He
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRh-0000W0-M9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340795;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Km+XhcDK8N1K6LoshldVD+P5ImkTKPTLNrG+3MFcE8U=;
 b=g2fbAHZSJtXizZuUebs7A3oF3k/hhVdgn3crjTOjuL3xJmvTuUZcvWM3UCWNA297O0ctmS
 ZwmXqVUsmX4mmYz46tkx3xEez0xv/s9n9zkGl97nQYYlgSnPcj1FU5uhZ7fI9hNcKr/A2i
 lzf+s4D71AR6JdRkaPeg9cVxgVepPP0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-496-oSZX0_XHNWOXrJomYb8cuw-1; Tue,
 15 Dec 2026 13:19:45 +0000
X-MC-Unique: oSZX0_XHNWOXrJomYb8cuw-1
X-Mimecast-MFC-AGG-ID: oSZX0_XHNWOXrJomYb8cuw_1797340782
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C9D951800370; Tue, 15 Dec 2026 13:19:41 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7749E1956086; Tue, 15 Dec 2026 13:19:39 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>,
 Jason Wang <jasowangio@gmail.com>, Tyrone Ting <kfting@nuvoton.com>,
 Hao Wu <wuhaotsh@google.com>
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Subject: [PATCH 05/13] hw/net/npcm_gmac: Disallow DMA transfers to IO memory
Date: Tue, 15 Dec 2026 14:19:15 +0100
Message-ID: <20261215131924.618737-6-thuth@redhat.com>
In-Reply-To: <20261215131924.618737-1-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

There is no compelling reason that a NIC like the npcm_gmac can do DMA
transfers into the IO memory of itself or other devices, so limit
its transfers to plain memory now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/net/npcm_gmac.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/hw/net/npcm_gmac.c b/hw/net/npcm_gmac.c
index d9902d9ab5d..3af5c3f237b 100644
--- a/hw/net/npcm_gmac.c
+++ b/hw/net/npcm_gmac.c
@@ -210,7 +210,7 @@ static void gmac_update_irq(NPCMGMACState *gmac)
 static int gmac_read_rx_desc(dma_addr_t addr, struct NPCMGMACRxDesc *desc)
 {
     if (dma_memory_read(&address_space_memory, addr, desc,
-                        sizeof(*desc), MEMTXATTRS_UNSPECIFIED)) {
+                        sizeof(*desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to read descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -230,7 +230,7 @@ static int gmac_write_rx_desc(dma_addr_t addr, struct NPCMGMACRxDesc *desc)
     le_desc.rdes2 = cpu_to_le32(desc->rdes2);
     le_desc.rdes3 = cpu_to_le32(desc->rdes3);
     if (dma_memory_write(&address_space_memory, addr, &le_desc,
-                        sizeof(le_desc), MEMTXATTRS_UNSPECIFIED)) {
+                        sizeof(le_desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to write descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -241,7 +241,7 @@ static int gmac_write_rx_desc(dma_addr_t addr, struct NPCMGMACRxDesc *desc)
 static int gmac_read_tx_desc(dma_addr_t addr, struct NPCMGMACTxDesc *desc)
 {
     if (dma_memory_read(&address_space_memory, addr, desc,
-                        sizeof(*desc), MEMTXATTRS_UNSPECIFIED)) {
+                        sizeof(*desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to read descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -261,7 +261,7 @@ static int gmac_write_tx_desc(dma_addr_t addr, struct NPCMGMACTxDesc *desc)
     le_desc.tdes2 = cpu_to_le32(desc->tdes2);
     le_desc.tdes3 = cpu_to_le32(desc->tdes3);
     if (dma_memory_write(&address_space_memory, addr, &le_desc,
-                        sizeof(le_desc), MEMTXATTRS_UNSPECIFIED)) {
+                        sizeof(le_desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to write descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -291,7 +291,7 @@ static int gmac_rx_transfer_frame_to_buffer(uint32_t rx_buf_len,
 
     /* write frame part to memory */
     if (dma_memory_write(&address_space_memory, (uint64_t) rx_buf_addr,
-                         *frame_ptr, to_transfer, MEMTXATTRS_UNSPECIFIED)) {
+                         *frame_ptr, to_transfer, MEMTXATTRS_RAM_ONLY)) {
         return -1;
     }
 
@@ -575,7 +575,7 @@ static void gmac_try_send_next_packet(NPCMGMACState *gmac)
         /* step 5 */
         if (dma_memory_read(&address_space_memory, tx_buf_addr,
                             tx_send_buffer + prev_buf_size,
-                            tx_buf_len, MEMTXATTRS_UNSPECIFIED)) {
+                            tx_buf_len, MEMTXATTRS_RAM_ONLY)) {
             qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to read packet @ 0x%x\n",
                         __func__, tx_buf_addr);
             return;
@@ -595,7 +595,7 @@ static void gmac_try_send_next_packet(NPCMGMACState *gmac)
 
             if (dma_memory_read(&address_space_memory, tx_buf_addr,
                                 tx_send_buffer + prev_buf_size,
-                                tx_buf_len, MEMTXATTRS_UNSPECIFIED)) {
+                                tx_buf_len, MEMTXATTRS_RAM_ONLY)) {
                 qemu_log_mask(LOG_GUEST_ERROR,
                               "%s: Failed to read packet @ 0x%x\n",
                               __func__, tx_buf_addr);
-- 
2.56.1


