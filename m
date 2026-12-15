Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2797606A322
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gRdGW6Dg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRW-0001VO-Vl; Tue, 15 Dec 2026 08:19:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRV-0001UY-At
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRT-0007Dy-JF
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340782;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lnd2alQYAfPOI28wIwpCfbPYmRg/2GogRy54Fc6XjVI=;
 b=gRdGW6DgwJM+QbUaHT83NvJiS0/BL/kPgREzXX254h227chb4Mdv2PubX5b376f7zTFlzZ
 DEh2pvIJG7vJftOgscxgNpXoD3OJNIAfkleoXSJjuCHZcj3fl6DuxBIvBTPjU5ViGEdSWZ
 fPM6UgzCdF2W784TJiIAqoEBcFNgmYQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-489-rCsCbsZLPYWXOnNKX1QQiQ-1; Tue,
 15 Dec 2026 13:19:40 +0000
X-MC-Unique: rCsCbsZLPYWXOnNKX1QQiQ-1
X-Mimecast-MFC-AGG-ID: rCsCbsZLPYWXOnNKX1QQiQ_1797340779
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0052418004E2; Tue, 15 Dec 2026 13:19:39 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3BA201956086; Tue, 15 Dec 2026 13:19:36 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>,
 Jason Wang <jasowangio@gmail.com>, Tyrone Ting <kfting@nuvoton.com>,
 Hao Wu <wuhaotsh@google.com>
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Subject: [PATCH 04/13] hw/net/npcm7xx_emc: Disallow DMA transfers to IO memory
Date: Tue, 15 Dec 2026 14:19:14 +0100
Message-ID: <20261215131924.618737-5-thuth@redhat.com>
In-Reply-To: <20261215131924.618737-1-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no compelling reason that a NIC like the npcm7xx can do DMA
transfers into the IO memory of itself or other devices, so limit
its transfers to plain memory now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/net/npcm7xx_emc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/hw/net/npcm7xx_emc.c b/hw/net/npcm7xx_emc.c
index 4105e894297..d100b6324f4 100644
--- a/hw/net/npcm7xx_emc.c
+++ b/hw/net/npcm7xx_emc.c
@@ -211,7 +211,7 @@ static void emc_update_irq_from_reg_change(NPCM7xxEMCState *emc)
 static int emc_read_tx_desc(dma_addr_t addr, NPCM7xxEMCTxDesc *desc)
 {
     if (dma_memory_read(&address_space_memory, addr, desc,
-                        sizeof(*desc), MEMTXATTRS_UNSPECIFIED)) {
+                        sizeof(*desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to read descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -232,7 +232,7 @@ static int emc_write_tx_desc(const NPCM7xxEMCTxDesc *desc, dma_addr_t addr)
     le_desc.status_and_length = cpu_to_le32(desc->status_and_length);
     le_desc.ntxdsa = cpu_to_le32(desc->ntxdsa);
     if (dma_memory_write(&address_space_memory, addr, &le_desc,
-                         sizeof(le_desc), MEMTXATTRS_UNSPECIFIED)) {
+                         sizeof(le_desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to write descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -243,7 +243,7 @@ static int emc_write_tx_desc(const NPCM7xxEMCTxDesc *desc, dma_addr_t addr)
 static int emc_read_rx_desc(dma_addr_t addr, NPCM7xxEMCRxDesc *desc)
 {
     if (dma_memory_read(&address_space_memory, addr, desc,
-                        sizeof(*desc), MEMTXATTRS_UNSPECIFIED)) {
+                        sizeof(*desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to read descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -264,7 +264,7 @@ static int emc_write_rx_desc(const NPCM7xxEMCRxDesc *desc, dma_addr_t addr)
     le_desc.reserved = cpu_to_le32(desc->reserved);
     le_desc.nrxdsa = cpu_to_le32(desc->nrxdsa);
     if (dma_memory_write(&address_space_memory, addr, &le_desc,
-                         sizeof(le_desc), MEMTXATTRS_UNSPECIFIED)) {
+                         sizeof(le_desc), MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to write descriptor @ 0x%"
                       HWADDR_PRIx "\n", __func__, addr);
         return -1;
@@ -379,7 +379,7 @@ static void emc_try_send_next_packet(NPCM7xxEMCState *emc)
     }
 
     if (dma_memory_read(&address_space_memory, next_buf_addr, buf,
-                        length, MEMTXATTRS_UNSPECIFIED)) {
+                        length, MEMTXATTRS_RAM_ONLY)) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Failed to read packet @ 0x%x\n",
                       __func__, next_buf_addr);
         emc_set_mista(emc, REG_MISTA_TXBERR);
@@ -577,10 +577,10 @@ static ssize_t emc_receive(NetClientState *nc, const uint8_t *buf, size_t len1)
     buf_addr = rx_desc.rxbsa;
     emc->regs[REG_CRXBSA] = buf_addr;
     if (dma_memory_write(&address_space_memory, buf_addr, buf,
-                         len, MEMTXATTRS_UNSPECIFIED) ||
+                         len, MEMTXATTRS_RAM_ONLY) ||
         (!(emc->regs[REG_MCMDR] & REG_MCMDR_SPCRC) &&
          dma_memory_write(&address_space_memory, buf_addr + len,
-                          crc_ptr, 4, MEMTXATTRS_UNSPECIFIED))) {
+                          crc_ptr, 4, MEMTXATTRS_RAM_ONLY))) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: Bus error writing packet\n",
                       __func__);
         emc_set_mista(emc, REG_MISTA_RXBERR);
-- 
2.56.1


