Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF898606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H42EjNWf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelCg-0000WM-0m; Fri, 18 Dec 2026 22:33:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xelCe-0000Vh-5b
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:33:48 -0500
Received: from mail-dy2-x08.google.com ([2607:f8b0:4864:36::8])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xelCc-0001vY-Bh
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:33:47 -0500
Received: by mail-dy2-x08.google.com with SMTP id
 5a478bee46e88-38741546de9so685718eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651225; x=1798256025; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jUuuGJl3Xf5KgZwN+3+6EfajezXuJuA0aDxz08qk9qA=;
 b=H42EjNWfCor8Vv8PenmjvqizgpmKPKfZ4Z+TYJCG1pOi3pVy1eSjJLWYfmrlBvkaKL
 cdm1mbWLxT+jtTQjBjty3LK80H2g8WxodyaFCOiMKuoCT4z5Qqoc61hMpcFY/XMxg+Hs
 POFsnx7vS07gdpcmhOcDNVMs0eKRqbrXY+9fuRyOWcIQSFlSZYKbuArSIMZF7UcO/9ep
 fiqSijWxU161hsBDqrCbmQCh2rrx+7RJoJmsNvIzubwQuDoktJmPAdph+2OG/avNC/Qh
 DpaIoVpRKVLxMSYoDGG9MkYX/1QvGCjQSazICi7Pgx8zlnp3NZoET3z+4XY5mmtTTNB1
 MR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651225; x=1798256025;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jUuuGJl3Xf5KgZwN+3+6EfajezXuJuA0aDxz08qk9qA=;
 b=hOp/cpTmN1kuJjoaYH5djoPww2TQuaA9S0ASenN52w21W0Y2TJhB+Y171L1BoXKzdK
 GLne6mKM781K/MRtQTYyDexSU+np4ADO5+JsIka3hT3hRMNymBk6dquZAGhLtCbnabVo
 ESdNijo+6pe4EWpmHzjpDL+S8IwBZVGaUiH8bpK+MbcGT+2Jx7DeR849nYZpFQ7GP5FG
 fmGwaCG5/zCYEWBqLUm9smJHcXPs+0Dmbrem9QV+M92dShjeaTd9zaTZiDIQwNpoC/pd
 n8uk0WLVBnk10/IfyMQ1H82OnkWpVvFF+B0I0YZTlMciDrUq38cKppv9iX5DGvrYvW4s
 r2/Q==
X-Gm-Message-State: AB4q+uGMDDtbrpvnWBcivtaACnWPff1X9s4T8wkQ09qnqNvT619Te1P8
 I6OdqeXLmwhAKd25qZwyytdtdnr4j2qNylYA/Bgh+uF+fOt7fhX0wg0qGPRb7EcKPdBJnwb3Lig
 =
X-Gm-Gg: AZFdTZfIEUQ3dnFQl8PAUlEn7UoR7ZOP/URx6hqAfmzIHZXqfKf1czQdEeqnptvh2X7
 mtkB2bGiGvMETHwoNa7NYE0gKe9c1CYCoxzj7kF5eHZAJMyieYgXPcyFxqTDJc5B/4Z64hICh7Q
 h7S0/WFMT2WQJvvytbxQxX650WmLzR1sKYeORhoFIP6eeGZU0U6b3lCy2z0A8qWnJxxSgRul0RC
 4RJWfbB+2lMGexcV3uafY0KeacGJRwpvClDzbaOheVJlxli+82oNIJW1Gu8rwTFTJIGQWEgfIx/
 MhYe+YE7gFuLRSbyoK+DuJQOzmxHUks/zh6KsP0jOLRBzpU7TF+hbctbsXCmTOAsDWnI9d84GcZ
 HWWghTPz9DHYfesmXh8WSVy/ziy+hpVH3T8Sf0gj5lzUWg1IAs9bqRCvP+Qb6kGEL8HHQpGHhrl
 wLhJwO04Xl76Fo9pOowi70f4VT+T0RRYo62JXTV90s19iRqjcqnoZ4fizKSELAf85WgpUXo2aSM
 IBhj46AfaIHQwvJtPbv/dhL4/n07W6Yr7/oYIDxcA30vxQhzW1fKHH2GoaleTPby42ezdoSew7r
 6oHzTLhojDrcxbFIY6rsd1vZA3HXC6BiP/Cf3ZHLetI4EWrbZlctFnF3hd0ay8LCyimDJmVPx64
 OWQ==
X-Received: by 2002:a05:7022:41:b0:1b2:366a:e7d1 with SMTP id
 a92af1059eb24-1c15152aa5emr1325652c88.32.1797651224464; 
 Fri, 18 Dec 2026 19:33:44 -0800 (PST)
Received: from world ([108.181.5.105]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c153320c87sm2088437c88.0.2026.12.18.19.33.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:33:43 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: qemu-devel@nongnu.org
Cc: Zixin Wang <w1355457260@gmail.com>, qemu-riscv@nongnu.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH] hw/riscv: riscv-iommu-sys: make wired interrupt count
 configurable
Date: Fri, 18 Dec 2026 19:33:33 -0800
Message-ID: <20261219033333.37350-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:36::8;
 envelope-from=w1355457260@gmail.com; helo=mail-dy2-x08.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V IOMMU system platform device always exposes four wired
interrupts (RISCV_IOMMU_INTR_COUNT) and advertises four available
vectors through ICVEC (0x3333).  A platform IOMMU with a different
number of wired interrupts cannot be modelled with the wrapper: the
SpacemiT K3 T100 IOMMU, for example, has a single wired interrupt, so a
fixed count of four would claim unused APLIC sources and report four
available vectors to software.

Add an "irq-count" property, defaulting to RISCV_IOMMU_INTR_COUNT so
existing users (virt, server_platform_ref) are unchanged.  Validate the
value, derive the ICVEC available-vector mask from it (0x1111 *
(irq-count - 1), which is the previous 0x3333 for four interrupts) and
create/connect only the requested number of wired IRQs.  Propagate
qdev_realize() failure instead of continuing with a partially realized
IOMMU.

Link: https://lore.kernel.org/qemu-devel/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/
Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 hw/riscv/riscv-iommu-sys.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/hw/riscv/riscv-iommu-sys.c b/hw/riscv/riscv-iommu-sys.c
index 258c171efd..13162e1b4f 100644
--- a/hw/riscv/riscv-iommu-sys.c
+++ b/hw/riscv/riscv-iommu-sys.c
@@ -31,8 +31,6 @@
 
 #include "riscv-iommu.h"
 
-#define RISCV_IOMMU_SYSDEV_ICVEC_VECTORS 0x3333
-
 #define RISCV_IOMMU_PCI_MSIX_VECTORS 5
 
 /* RISC-V IOMMU System Platform Device Emulation */
@@ -41,6 +39,7 @@ struct RISCVIOMMUStateSys {
     SysBusDevice     parent;
     uint64_t         addr;
     uint32_t         base_irq;
+    uint32_t         irq_count;
     DeviceState      *irqchip;
     RISCVIOMMUState  iommu;
 
@@ -182,7 +181,16 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
     PCIBus *pci_bus;
     qemu_irq irq;
 
-    qdev_realize(DEVICE(&s->iommu), NULL, errp);
+    if (s->irq_count < 1 || s->irq_count > RISCV_IOMMU_INTR_COUNT) {
+        error_setg(errp, "irq-count must be between 1 and %u",
+                   RISCV_IOMMU_INTR_COUNT);
+        return;
+    }
+
+    s->iommu.icvec_avail_vectors = UINT64_C(0x1111) * (s->irq_count - 1);
+    if (!qdev_realize(DEVICE(&s->iommu), NULL, errp)) {
+        return;
+    }
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iommu.regs_mr);
     if (s->addr) {
         sysbus_mmio_map(SYS_BUS_DEVICE(s), 0, s->addr);
@@ -195,8 +203,8 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
 
     s->iommu.notify = riscv_iommu_sysdev_notify;
 
-    /* 4 IRQs are defined starting from s->base_irq */
-    for (int i = 0; i < RISCV_IOMMU_INTR_COUNT; i++) {
+    /* Wired IRQs are defined starting from s->base_irq */
+    for (unsigned int i = 0; i < s->irq_count; i++) {
         sysbus_init_irq(sysdev, &s->irqs[i]);
         irq = qdev_get_gpio_in(s->irqchip, s->base_irq + i);
         sysbus_connect_irq(sysdev, i, irq);
@@ -213,7 +221,6 @@ static void riscv_iommu_sys_init(Object *obj)
     object_initialize_child(obj, "iommu", iommu, TYPE_RISCV_IOMMU);
     qdev_alias_all_properties(DEVICE(iommu), obj);
 
-    iommu->icvec_avail_vectors = RISCV_IOMMU_SYSDEV_ICVEC_VECTORS;
     riscv_iommu_set_cap_igs(iommu, RISCV_IOMMU_CAP_IGS_BOTH);
 }
 
@@ -245,6 +252,8 @@ DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
 static const Property riscv_iommu_sys_properties[] = {
     DEFINE_PROP_UINT64("addr", RISCVIOMMUStateSys, addr, 0),
     DEFINE_PROP_UINT32("base-irq", RISCVIOMMUStateSys, base_irq, 0),
+    DEFINE_PROP_UINT32("irq-count", RISCVIOMMUStateSys, irq_count,
+                       RISCV_IOMMU_INTR_COUNT),
     DEFINE_PROP_LINK("irqchip", RISCVIOMMUStateSys, irqchip,
                      TYPE_DEVICE, DeviceState *),
 };
-- 
2.56.1


