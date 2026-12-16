Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA90606A327
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dSdz7u1o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpM4-0000a1-Oh; Wed, 16 Dec 2026 08:47:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLd-0000SF-M6
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:14 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLb-0000T8-4Y
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:13 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so16914625e9.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797428829; x=1798033629; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DergJVn4t08gUEJ/4KjEMB+BwXZaPpGskAsq0ofz7Gw=;
 b=dSdz7u1ogErwqyYjF0xzCVqu01YhqQPOZ36+b2ATKxdbmWvwcb83id3PLYnwtPSn0V
 MuNKmupJI6qV54bxM3qPpljgj5aAGbcSYdc71qqSYZEmY70kD6Ap2VHP/GhJBAbtfHRk
 lE5pszUcayykmdgxuQDCIO5+1s0RgBt+Q1lR8vbSWGvQsE10nfZytg40WWFh46nHoMO8
 MDEuksRVC01JJck9vBAlGr7NhG2AxCeULDzxrAXfZb7wT9KHSW4Td00bL2Bbmt6FadJO
 2rQaCuPhPtW4E4UyLMMFhXhUHj5q8iCNMsAnTvyUi5XFK9WyjkPiXDzEznWT1aG3yfBu
 BiSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428829; x=1798033629;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DergJVn4t08gUEJ/4KjEMB+BwXZaPpGskAsq0ofz7Gw=;
 b=DBuswDRQtStPxBOKacWQmNvEuIu1GJ476GRmLjtEASx237hqxYyGx9g84j/0QiBLuK
 RUEZe/O6tKck56dmRseKBju0ZikIkJkEv0079V+6Pt/k1dBWDGt9K66hPA01f4nhxeSE
 xCTa8tJsUHwBivji2HQfd39bN2hPxPH2b3XoMYXPV4PEjc25avePRR40q6auGRdJ9rG2
 sRBpuXMJqp4X0ntQLQCrmG70onCOFIQZEDLZzIY05dnDSHCeuXoWVg7Kt9svsTbIQX2y
 fNX+xB9cOGj75MCE4ludSjflnct7TNXQtglxYUom1sRtyqR1jU2Ea9EIIh7x/u/pa2pA
 LOmg==
X-Gm-Message-State: AB4q+uHgCWMVVCOr6/BRfDhNsM4Ky8zNRnnf0/032rd0EK1OUMPjx30n
 YpHIZi9lYAGMumaxYMg/ae6kTQYFUq9VQgnA4BpipFDQ8htkhrRBxwCEKEFC5YwSOBw=
X-Gm-Gg: AZFdTZfE4zi48gHfgW2bNvsZ6E5j3etmdDnAekcy+PgHDFPkxf1TBjnY6dCh4eIJIzb
 Gr63Xn0L5sHZt12mL4pw4djMZNDwq1vrKgh3NMr5cWU2ym1keXSJsKLVQGq6iJhdm5kypgsSwtz
 P9cpHFQyUr49s4yJ4tPPObNQ3viuCBb2Rk5svnLd0EaMkL9QjQo08jmWGh1fJCXHD/lSfjL6boA
 Mw7KXUomoOTom341ggnkcrr4XjvbXC6PUG/+gYiZFUaLHnX5GEDUifXzMZlrJQ7Wu1wZ+UP+56/
 Tjr5tZ1u1D2AGX283UitkiVdbnqkC8UIH/fkEWsnDa0MrEwwxSNcWswiMUF0zI3JeuGkNpJtbVM
 nsCT6RTOlczLUDky7wDjEwASJrgSfOF40Ejt0l3yqi1ET2HDsS+FM6MWz2r77VqZp8MgizvKKZl
 mYe79wRh6NGt9Si0TQVbhrbOjZaauAsL1PJv2mzL8DcI/4rkaYRnz8PB1uapxrvByHxRot4Lgt7
 HTypwc8I68dPqXtkW05PiAAEvMZKQdG5SOV2lVmNObc8esgw6AXn4wyQ1fhqLy2U8AQy6bDcyo3
 upSPijxTH1QD0NJTHYpd+0E9mbv9iHZXtb9RQnFLba2x4eBE81XcQQ==
X-Received: by 2002:a05:600d:2:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bd936d124emr38669355e9.27.1797428829051; 
 Wed, 16 Dec 2026 05:47:09 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:47:08 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:55 +0000
Subject: [PATCH v2 2/5] hw/pci: add DVSEC RMEDA capability to PCIe Root
 port
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-2-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an Arm-defined DVSEC capability. We set the TDISP bit
to indicate that TDISP is enabled. The feature is gated with
the x-rme-da option for the Root port, to indicate that this
feature is experimental and only applicable to machines with
FEAT_RME.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci-bridge/gen_pcie_root_port.c | 49 ++++++++++++++++++++++++++++++++++++++
 include/hw/pci/pcie_regs.h         |  8 +++++++
 2 files changed, 57 insertions(+)

diff --git a/hw/pci-bridge/gen_pcie_root_port.c b/hw/pci-bridge/gen_pcie_root_port.c
index 3c0177661c..186a83228d 100644
--- a/hw/pci-bridge/gen_pcie_root_port.c
+++ b/hw/pci-bridge/gen_pcie_root_port.c
@@ -33,6 +33,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(GenPCIERootPort, GEN_PCIE_ROOT_PORT)
 struct GenPCIERootPort {
     /*< private >*/
     PCIESlot parent_obj;
+    bool     rme_da; /* Arm-specific RME Device Assignment support */
+
     /*< public >*/
 
     /* additional resources to reserve */
@@ -64,6 +66,36 @@ static void gen_rp_interrupts_uninit(PCIDevice *d)
     msix_uninit_exclusive_bar(d);
 }
 
+static uint32_t add_rme_dvsec_capability(PCIDevice *device, uint32_t offset)
+{
+    /*
+     * dvsec rme-da
+     * https://developer.arm.com/documentation/den0129/latest/
+     * Arm RME System Architecture
+     * 0x0000 RMEDA_ECH See B3.2.6.2.1 RME-DA Extended Capability Header
+     * 0x0004 RMEDA_HEAD1 See B3.2.6.2.2 RME-DA DVSEC Header 1
+     * 0x0008 RMEDA_HEAD2 See B3.2.6.2.3 RME-DA DVSEC Header 2
+     * 0x000C RMEDA_CTL1 See B3.2.6.2.4 RME-DA Control register 1
+     * 0x0010 RMEDA_CTL2 See B3.2.6.2.5 RME-DA Control register 2
+     */
+    const uint32_t ARM_PCI_VID = 0x13b5;
+    const uint32_t RME_DA_DVSEC_ID = 0xFF01;
+
+    pcie_add_dvsec_capability(device, offset, PCI_RME_DVSEC_SIZE, ARM_PCI_VID,
+                              PCI_RME_DVSEC_VER, RME_DA_DVSEC_ID);
+    pci_set_long(device->config + offset + 0xC, 1); /* TDISP Enabled */
+    pci_set_long(device->config + offset + 0x10, 0); /* Stream unlocked */
+    device->wmask[offset + 0xC] = 0xff;
+    device->wmask[offset + 0xC + 1] = 0xff;
+    device->wmask[offset + 0xC + 2] = 0xff;
+    device->wmask[offset + 0xC + 3] = 0xff;
+    device->wmask[offset + 0x10] = 0xff;
+    device->wmask[offset + 0x10 + 1] = 0xff;
+    device->wmask[offset + 0x10 + 2] = 0xff;
+    device->wmask[offset + 0x10 + 3] = 0xff;
+    return offset + PCI_RME_DVSEC_SIZE;
+}
+
 static void gen_rp_realize(DeviceState *dev, Error **errp)
 {
     PCIDevice *d = PCI_DEVICE(dev);
@@ -71,6 +103,7 @@ static void gen_rp_realize(DeviceState *dev, Error **errp)
     GenPCIERootPort *grp = GEN_PCIE_ROOT_PORT(d);
     PCIERootPortClass *rpc = PCIE_ROOT_PORT_GET_CLASS(d);
     Error *local_err = NULL;
+    uint32_t next_cap_offset;
 
     rpc->parent_realize(dev, &local_err);
     if (local_err) {
@@ -100,6 +133,20 @@ static void gen_rp_realize(DeviceState *dev, Error **errp)
         d->wmask[PCI_IO_BASE] = 0;
         d->wmask[PCI_IO_LIMIT] = 0;
     }
+
+    /*
+     * d->exp.acs_cap was set during parent_realize, so was not available
+     * at the start of the function.
+     */
+    next_cap_offset = d->exp.acs_cap + PCI_ACS_SIZEOF;
+
+    /*
+     * The final value of next_cap_offset is unused here, but will be used
+     * in a future patch for more capabilties.
+     */
+    if (grp->rme_da) {
+        next_cap_offset = add_rme_dvsec_capability(d, next_cap_offset);
+    }
 }
 
 static const VMStateDescription vmstate_rp_dev = {
@@ -133,6 +180,8 @@ static const Property gen_rp_props[] = {
                                 speed, PCIE_LINK_SPEED_64),
     DEFINE_PROP_PCIE_LINK_WIDTH("width", PCIESlot,
                                 width, PCIE_LINK_WIDTH_32),
+    DEFINE_PROP_BOOL("x-rme-da", GenPCIERootPort,
+                     rme_da, false),
 };
 
 static void gen_rp_dev_class_init(ObjectClass *klass, const void *data)
diff --git a/include/hw/pci/pcie_regs.h b/include/hw/pci/pcie_regs.h
index 33a22229fe..0a072f179d 100644
--- a/include/hw/pci/pcie_regs.h
+++ b/include/hw/pci/pcie_regs.h
@@ -182,4 +182,12 @@ typedef enum PCIExpLinkWidth {
 #define PCI_DOE_VER                     0x1
 #define PCI_DOE_SIZEOF                  24
 
+/* IDE */
+#define PCI_IDE_VER                     0x1
+#define PCI_IDE_SIZEOF                  12
+
+/* Arm RME DVSEC capability */
+#define PCI_RME_DVSEC_VER               0x1
+#define PCI_RME_DVSEC_SIZE              20
+
 #endif /* QEMU_PCIE_REGS_H */

-- 
2.43.0


