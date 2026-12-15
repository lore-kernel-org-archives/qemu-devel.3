Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0C6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JyhJQ+v5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRS-0001Sc-IQ; Tue, 15 Dec 2026 08:19:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRQ-0001PW-Om
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRN-0006Wk-Nl
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340776;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vBuGIRc9GKTS1wN6c8O221qhf6UamYqjQ5kWr0edjMM=;
 b=JyhJQ+v5hv5B7y4N6v7JhPun2ajWHH/meZWlW0l6fN+kk3eIXAyTtvX5wTGwsyHvKn8elA
 iAYYpgTsYp7cYCLka866osyGIFYG7StqKs/bRPKNyD+QndYmj2cY8Volty/bycmKdg9NHL
 897/1MA7zVDYDNDcumoomJxDkLjqjik=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-515-rTJ2L-oSPWGPP6A6gzTkdQ-1; Tue,
 15 Dec 2026 13:19:32 +0000
X-MC-Unique: rTJ2L-oSPWGPP6A6gzTkdQ-1
X-Mimecast-MFC-AGG-ID: rTJ2L-oSPWGPP6A6gzTkdQ_1797340771
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 23F5019560B8; Tue, 15 Dec 2026 13:19:31 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EB3D91956086; Tue, 15 Dec 2026 13:19:27 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>,
 Jason Wang <jasowangio@gmail.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Sven Schnelle <svens@stackframe.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>
Cc: qemu-devel@nongnu.org,
	qemu-block@nongnu.org
Subject: [PATCH 01/13] Introduce a MEMTXATTRS_RAM_ONLY macro for accessing
 non-IO memory only
Date: Tue, 15 Dec 2026 14:19:11 +0100
Message-ID: <20261215131924.618737-2-thuth@redhat.com>
In-Reply-To: <20261215131924.618737-1-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

We've seen a lot of security-related issues in the past months where
a guest abuses a device to use its DMA transfers to write to its IO
memory or the IO memory of other devices. A lot of these issues could
have been avoided by not allowing DMA transfers to the IO memory space,
and we already fixed a fistful of our devices this way.

Reflecting why we ended in this situation, it is very likely that a
lot of people who are implementing a device simply use the macro
MEMTXATTRS_UNSPECIFIED out of convenience, so that they don't have
to set up a local MemTxAttrs variable for their functions that need
a corresponding parameter. Thus let's provide an easy alternative
to that macro that does not allow to access IO memory space, in the
hope that this will be adopted by future device code instead (wherever
it is applicable). Start using the macro in the places where we
already set up a MemTxAttrs variable with ".memory = true".

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 include/exec/memattrs.h |  6 ++++++
 hw/audio/intel-hda.c    | 13 +++++--------
 hw/net/rtl8139.c        |  6 ++----
 hw/net/tulip.c          |  4 ++--
 hw/sd/sdhci.c           |  2 +-
 5 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
index 52ee9552491..3395aa8bc4e 100644
--- a/include/exec/memattrs.h
+++ b/include/exec/memattrs.h
@@ -72,6 +72,12 @@ typedef struct MemTxAttrs {
 
 QEMU_BUILD_BUG_ON(sizeof(MemTxAttrs) > 8);
 
+/*
+ * Most devices should be fine with accessing plain memory - and
+ * prohibiting IO memory can help to avoid that bad things can happen!
+ */
+#define MEMTXATTRS_RAM_ONLY ((MemTxAttrs) { .memory = true })
+
 /* Bus masters which don't specify any attributes will get this,
  * which has all attribute bits clear except the topmost one
  * (so that we can distinguish "all attributes deliberately clear"
diff --git a/hw/audio/intel-hda.c b/hw/audio/intel-hda.c
index 514df06885e..07306b0e9e7 100644
--- a/hw/audio/intel-hda.c
+++ b/hw/audio/intel-hda.c
@@ -306,7 +306,6 @@ static int intel_hda_send_command(IntelHDAState *d, uint32_t verb)
 
 static void intel_hda_corb_run(IntelHDAState *d)
 {
-    const MemTxAttrs attrs = { .memory = true };
     hwaddr addr;
     uint32_t rp, verb;
 
@@ -332,7 +331,7 @@ static void intel_hda_corb_run(IntelHDAState *d)
 
         rp = (d->corb_rp + 1) & 0xff;
         addr = intel_hda_addr(d->corb_lbase, d->corb_ubase);
-        ldl_le_pci_dma(&d->pci, addr + 4 * rp, &verb, attrs);
+        ldl_le_pci_dma(&d->pci, addr + 4 * rp, &verb, MEMTXATTRS_RAM_ONLY);
         d->corb_rp = rp;
 
         dprint(d, 2, "%s: [rp 0x%x] verb 0x%08x\n", __func__, rp, verb);
@@ -342,7 +341,7 @@ static void intel_hda_corb_run(IntelHDAState *d)
 
 static void intel_hda_response(HDACodecDevice *dev, bool solicited, uint32_t response)
 {
-    const MemTxAttrs attrs = { .memory = true };
+    const MemTxAttrs attrs = MEMTXATTRS_RAM_ONLY;
     HDACodecBus *bus = HDA_BUS(dev->qdev.parent_bus);
     IntelHDAState *d = container_of(bus, IntelHDAState, codecs);
     hwaddr addr;
@@ -397,7 +396,6 @@ static void intel_hda_response(HDACodecDevice *dev, bool solicited, uint32_t res
 static bool intel_hda_xfer(HDACodecDevice *dev, uint32_t stnr, bool output,
                            uint8_t *buf, uint32_t len)
 {
-    const MemTxAttrs attrs = { .memory = true };
     HDACodecBus *bus = HDA_BUS(dev->qdev.parent_bus);
     IntelHDAState *d = container_of(bus, IntelHDAState, codecs);
     hwaddr addr;
@@ -432,7 +430,7 @@ static bool intel_hda_xfer(HDACodecDevice *dev, uint32_t stnr, bool output,
                st->be, st->bp, st->bpl[st->be].len, copy);
 
         pci_dma_rw(&d->pci, st->bpl[st->be].addr + st->bp, buf, copy, !output,
-                   attrs);
+                   MEMTXATTRS_RAM_ONLY);
         st->lpib += copy;
         st->bp += copy;
         buf += copy;
@@ -455,7 +453,7 @@ static bool intel_hda_xfer(HDACodecDevice *dev, uint32_t stnr, bool output,
     if (d->dp_lbase & 0x01) {
         s = st - d->st;
         addr = intel_hda_addr(d->dp_lbase & ~0x01, d->dp_ubase);
-        stl_le_pci_dma(&d->pci, addr + 8 * s, st->lpib, attrs);
+        stl_le_pci_dma(&d->pci, addr + 8 * s, st->lpib, MEMTXATTRS_RAM_ONLY);
     }
     dprint(d, 3, "dma: --\n");
 
@@ -468,7 +466,6 @@ static bool intel_hda_xfer(HDACodecDevice *dev, uint32_t stnr, bool output,
 
 static void intel_hda_parse_bdl(IntelHDAState *d, IntelHDAStream *st)
 {
-    const MemTxAttrs attrs = { .memory = true };
     hwaddr addr;
     uint8_t buf[16];
     uint32_t i;
@@ -479,7 +476,7 @@ static void intel_hda_parse_bdl(IntelHDAState *d, IntelHDAStream *st)
     st->bpl = g_new(bpl, st->bentries);
     for (i = 0; i < st->bentries; i++, addr += 16) {
         pci_dma_rw(&d->pci, addr, buf, 16,
-                   DMA_DIRECTION_TO_DEVICE, attrs);
+                   DMA_DIRECTION_TO_DEVICE, MEMTXATTRS_RAM_ONLY);
         st->bpl[i].addr  = le64_to_cpu(*(uint64_t *)buf);
         st->bpl[i].len   = le32_to_cpu(*(uint32_t *)(buf + 8));
         st->bpl[i].flags = le32_to_cpu(*(uint32_t *)(buf + 12));
diff --git a/hw/net/rtl8139.c b/hw/net/rtl8139.c
index f3d1718921a..be04400c1cf 100644
--- a/hw/net/rtl8139.c
+++ b/hw/net/rtl8139.c
@@ -522,17 +522,15 @@ struct RTL8139State {
 static MemTxResult rtl8139_dma_write(PCIDevice *dev, dma_addr_t addr,
                                      const void *buf, dma_addr_t len)
 {
-    const MemTxAttrs attrs = { .memory = true };
     return pci_dma_rw(dev, addr, (void *)buf, len,
-                      DMA_DIRECTION_FROM_DEVICE, attrs);
+                      DMA_DIRECTION_FROM_DEVICE, MEMTXATTRS_RAM_ONLY);
 }
 
 static inline MemTxResult rtl8139_dma_read(PCIDevice *dev, dma_addr_t addr,
                                            void *buf, dma_addr_t len)
 {
-    const MemTxAttrs attrs = { .memory = true };
     return pci_dma_rw(dev, addr, buf, len,
-                      DMA_DIRECTION_TO_DEVICE, attrs);
+                      DMA_DIRECTION_TO_DEVICE, MEMTXATTRS_RAM_ONLY);
 }
 
 /* Writes tally counters to memory via DMA */
diff --git a/hw/net/tulip.c b/hw/net/tulip.c
index bc7b18ed36d..ca87771453b 100644
--- a/hw/net/tulip.c
+++ b/hw/net/tulip.c
@@ -70,7 +70,7 @@ static const VMStateDescription vmstate_pci_tulip = {
 static void tulip_desc_read(TULIPState *s, hwaddr p,
         struct tulip_descriptor *desc)
 {
-    const MemTxAttrs attrs = { .memory = true };
+    const MemTxAttrs attrs = MEMTXATTRS_RAM_ONLY;
 
     if (s->csr[0] & CSR0_DBO) {
         ldl_be_pci_dma(&s->dev, p, &desc->status, attrs);
@@ -88,7 +88,7 @@ static void tulip_desc_read(TULIPState *s, hwaddr p,
 static void tulip_desc_write(TULIPState *s, hwaddr p,
         struct tulip_descriptor *desc)
 {
-    const MemTxAttrs attrs = { .memory = true };
+    const MemTxAttrs attrs = MEMTXATTRS_RAM_ONLY;
 
     if (s->csr[0] & CSR0_DBO) {
         stl_be_pci_dma(&s->dev, p, desc->status, attrs);
diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index f33e2cec9b3..b5162472d24 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -865,7 +865,7 @@ static void sdhci_do_adma(SDHCIState *s)
 {
     unsigned int begin, length;
     const uint16_t block_size = s->blksize & BLOCK_SIZE_MASK;
-    const MemTxAttrs attrs = { .memory = true };
+    const MemTxAttrs attrs = MEMTXATTRS_RAM_ONLY;
     ADMADescr dscr = {};
     MemTxResult res = MEMTX_ERROR;
     int i;
-- 
2.56.1


