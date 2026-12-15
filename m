Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC843606A332
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VA+IgLdl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRh-0001bG-1e; Tue, 15 Dec 2026 08:19:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRf-0001ar-Jr
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRd-00008d-JB
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340792;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OPje+qENLOdZRmYRnjKTZYyF4PtVCqv0L4Pv2UGbiOQ=;
 b=VA+IgLdleUP5cTvGvUeQtlgG3aY4vrVwhmjNWIdH4kmOgU74oKwtI8LFEIfmPbvyeVN5eV
 x+Y/12NBjPz9WmKr9SP9fX7yt3dCYSZ6dsoKQKzrXlcAOjHq+5mzexeVgvZDUxxR/limc/
 WdOLZBwSnJY09UbPv/mVAxYgPB+rmpc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-70-tF0McpvLOSSvw1iq7CZ72g-1; Tue,
 15 Dec 2026 13:19:50 +0000
X-MC-Unique: tF0McpvLOSSvw1iq7CZ72g-1
X-Mimecast-MFC-AGG-ID: tF0McpvLOSSvw1iq7CZ72g_1797340789
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9061918004BB; Tue, 15 Dec 2026 13:19:49 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 06E781956086; Tue, 15 Dec 2026 13:19:47 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>, Jason Wang <jasowangio@gmail.com>
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Subject: [PATCH 08/13] hw/net/imx_fec: Disallow DMA transfers to IO memory
Date: Tue, 15 Dec 2026 14:19:18 +0100
Message-ID: <20261215131924.618737-9-thuth@redhat.com>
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no compelling reason that a NIC like the imx_fec can do DMA
transfers into the IO memory of itself or other devices, so limit
its transfers to plain memory now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/net/imx_fec.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/hw/net/imx_fec.c b/hw/net/imx_fec.c
index fb8bcd52d20..c0becadcf1d 100644
--- a/hw/net/imx_fec.c
+++ b/hw/net/imx_fec.c
@@ -283,7 +283,7 @@ static void imx_phy_write(IMXFECState *s, int reg, uint32_t val)
 static void imx_fec_read_bd(IMXFECBufDesc *bd, dma_addr_t addr)
 {
     dma_memory_read(&address_space_memory, addr, bd, sizeof(*bd),
-                    MEMTXATTRS_UNSPECIFIED);
+                    MEMTXATTRS_RAM_ONLY);
 
     trace_imx_fec_read_bd(addr, bd->flags, bd->length, bd->data);
 }
@@ -291,13 +291,13 @@ static void imx_fec_read_bd(IMXFECBufDesc *bd, dma_addr_t addr)
 static void imx_fec_write_bd(IMXFECBufDesc *bd, dma_addr_t addr)
 {
     dma_memory_write(&address_space_memory, addr, bd, sizeof(*bd),
-                     MEMTXATTRS_UNSPECIFIED);
+                     MEMTXATTRS_RAM_ONLY);
 }
 
 static void imx_enet_read_bd(IMXENETBufDesc *bd, dma_addr_t addr)
 {
     dma_memory_read(&address_space_memory, addr, bd, sizeof(*bd),
-                    MEMTXATTRS_UNSPECIFIED);
+                    MEMTXATTRS_RAM_ONLY);
 
     trace_imx_enet_read_bd(addr, bd->flags, bd->length, bd->data,
                    bd->option, bd->status);
@@ -306,7 +306,7 @@ static void imx_enet_read_bd(IMXENETBufDesc *bd, dma_addr_t addr)
 static void imx_enet_write_bd(IMXENETBufDesc *bd, dma_addr_t addr)
 {
     dma_memory_write(&address_space_memory, addr, bd, sizeof(*bd),
-                     MEMTXATTRS_UNSPECIFIED);
+                     MEMTXATTRS_RAM_ONLY);
 }
 
 static void imx_eth_update(IMXFECState *s)
@@ -374,7 +374,7 @@ static void imx_fec_do_tx(IMXFECState *s)
             s->regs[ENET_EIR] |= ENET_INT_BABT;
         }
         dma_memory_read(&address_space_memory, bd.data, ptr, len,
-                        MEMTXATTRS_UNSPECIFIED);
+                        MEMTXATTRS_RAM_ONLY);
         ptr += len;
         frame_size += len;
         if (bd.flags & ENET_BD_L) {
@@ -456,7 +456,7 @@ static void imx_enet_do_tx(IMXFECState *s, uint32_t index)
             s->regs[ENET_EIR] |= ENET_INT_BABT;
         }
         dma_memory_read(&address_space_memory, bd.data, ptr, len,
-                        MEMTXATTRS_UNSPECIFIED);
+                        MEMTXATTRS_RAM_ONLY);
         ptr += len;
         frame_size += len;
         if (bd.flags & ENET_BD_L) {
@@ -1003,11 +1003,11 @@ static ssize_t imx_fec_receive(NetClientState *nc, const uint8_t *buf,
         }
         buf_addr = bd.data;
         dma_memory_write(&address_space_memory, buf_addr, buf, buf_len,
-                         MEMTXATTRS_UNSPECIFIED);
+                         MEMTXATTRS_RAM_ONLY);
         buf += buf_len;
         if (size < 4) {
             dma_memory_write(&address_space_memory, buf_addr + buf_len,
-                             crc_ptr, 4 - size, MEMTXATTRS_UNSPECIFIED);
+                             crc_ptr, 4 - size, MEMTXATTRS_RAM_ONLY);
             crc_ptr += 4 - size;
         }
         bd.flags &= ~ENET_BD_E;
@@ -1111,7 +1111,7 @@ static ssize_t imx_enet_receive(NetClientState *nc, const uint8_t *buf,
             const uint8_t zeros[2] = { 0 };
 
             dma_memory_write(&address_space_memory, buf_addr, zeros,
-                             sizeof(zeros), MEMTXATTRS_UNSPECIFIED);
+                             sizeof(zeros), MEMTXATTRS_RAM_ONLY);
 
             buf_addr += sizeof(zeros);
             buf_len  -= sizeof(zeros);
@@ -1121,11 +1121,11 @@ static ssize_t imx_enet_receive(NetClientState *nc, const uint8_t *buf,
         }
 
         dma_memory_write(&address_space_memory, buf_addr, buf, buf_len,
-                         MEMTXATTRS_UNSPECIFIED);
+                         MEMTXATTRS_RAM_ONLY);
         buf += buf_len;
         if (size < 4) {
             dma_memory_write(&address_space_memory, buf_addr + buf_len,
-                             crc_ptr, 4 - size, MEMTXATTRS_UNSPECIFIED);
+                             crc_ptr, 4 - size, MEMTXATTRS_RAM_ONLY);
             crc_ptr += 4 - size;
         }
         bd.flags &= ~ENET_BD_E;
-- 
2.56.1


