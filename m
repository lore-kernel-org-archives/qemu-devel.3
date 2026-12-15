Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2FB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=WKFz5fAV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNK-0006Gw-7W; Tue, 15 Dec 2026 14:39:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNE-0006Ar-E9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:44 -0500
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNA-0007pT-VV
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:44 -0500
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-57297329b3eso688226b6e.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363580; x=1797968380; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0uQO7MdsRMPizMb9oOtGUve+USEIm+Gu5AbDWaXvI6c=;
 b=WKFz5fAVfEQQSYJJCclGdhlltW4CDAB17azg4MKCNg6OrCyk0RWTlhKO8lOZi3beQo
 hXF0wwPpZ4ng3eZ+ZHNMV6dBJ0z/Zae2UWcDZZbJfkv9JYGgZUFMRZis/Mu0PNXFH1y/
 jksCMMYJeS6FvHwY/4pWlxE7g5NdzVvtfAK5Cu9MYbs6sP2hDMpPxD7jLBC5RnEXrkLN
 3gRxQLS5Voe9K7zCjdS9HGxZO851limHt9f8hzmCC+g4HJcw8cQEylEjIRFIPN0qObnf
 E6ojHk5fUCp3oQgDin8iQJGCS9XBRgQ30JMDGnDcJ8Y9f/tVNvuTtdUkIwj0UZKzSgYL
 kweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363580; x=1797968380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0uQO7MdsRMPizMb9oOtGUve+USEIm+Gu5AbDWaXvI6c=;
 b=xf3YHx2JrGi+VPeCiu1pxcjaSfleijduq4gKd3TqqyY4jWzRX4NjN11L/CH/Nmu0ir
 7VIH1refpYH4ekiVEMJfEgjRBP2w0vwge+zklCrxeUC492B38vsH8Vyg5Pu4SZrMVz7N
 r3oDVzApYhp8aKLDmDnMcz4zOViU9me2VJE7pbVY4kYsuEAsm0aOnrxiyfufZ9ncIoUD
 A+Pgoh3+8Xub//X1fhVL5EAOF5/3iswfvc/V3wcAotMPXm54mYTJw8XC8e8LnivY+kEO
 +Z4ig4vz1GuaQMj9lLY5CXUmAahITX7p6EO7tcSw21ljQO5Opde4ccm4xzYjgqzA/ync
 r3Hw==
X-Gm-Message-State: AB4q+uFIQvcg3XBBcYOGzOZZ3CkXTuje5T8tiGoXdGeyeSULY0eBZfz8
 +OfPqp3fu3sobiQPWDzjyvweGN1i54Ew5X9jy+T8ypVrfXvcrv23OmZhc/PkS7IbjuP0Mpl/ZCF
 Jr3jHLIs=
X-Gm-Gg: AZFdTZf+DoM+xPicRwn8EUH99vzL7YC9q57jsZ1RQLXzVaIDT5a1IuWdK4D/fmb7NTy
 ITLAbg7StlYARKGCHd4AM4QlhcNqqpcG6uTmOe1NDmLe9XxoYZmks4WAxAKdNLDt8IuUzGcbM2W
 r6BGMwBLLmnQyugrbQyNh+BOIObamKU0hASPJGZ4nOA99ah0tXvz1DIQXXjtteWXoZzCIh7S1vo
 kZkyTn5QxoJ6NZg8JTJt2xXiEj3KYfdu0HajrGO+tqo8AuN/VcuRx8dVFYt5TM4G0mXOYY1wgGP
 PmGId1M1rkhCrDN7Blg3Urvx5uj3ye7B/y1NXjQIGCCvWi5HFKubAIqoQY6B0Q48uzKf6VzW9ws
 AlvK1q/VtcxaKPzOTmx2+tT4WDMQrwz6mANFvYpTnFc1VGfjY1pMdZuiUBTQseaf/SDIPRnl88i
 AXv1cgr4utvsPCxXkwpc71KFaKTBjFO18527HnE66XIAhmIip8KB0X4wEkQptU5VvSq89idrOrv
 sc/ZUXbjRTwIOHxmjyjDZfaEBX2ydKzUE8jYxDoOK7M0d82sm+jMbYOQNzzNFNs2Xydkho3D3q4
 YCcGRyTr7ou5rNA4ODnHCSulrCeAgSncrOFBJ4VqLmC4dM9Tc/FkqmroTChK/fwZUdxnryZNtRc
 raI4=
X-Received: by 2002:a05:6808:4f07:b0:579:f58e:bf8d with SMTP id
 5614622812f47-581e57f0557mr719758b6e.20.1797363579761; 
 Tue, 15 Dec 2026 11:39:39 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:39 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:27 -0600
Subject: [PATCH 06/17] hw/pci-host/designware: Implement device reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-6-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::231;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x231.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernhard Beschow <shentey@gmail.com>

Fixes the memory mapping to be cleared during reset, like real hardware would
do.

Signed-off-by: Bernhard Beschow <shentey@gmail.com>
Co-authored-by: Joel Stanley <joel@jms.id.au>
Signed-off-by: Joel Stanley <joel@jms.id.au>
Co-authored-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 44 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 054cb48ce9..06feec2e8e 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -454,10 +454,6 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
 
         viewport = &root->viewports[DESIGNWARE_PCIE_VIEWPORT_INBOUND][i];
         viewport->inbound = true;
-        viewport->base    = 0x0000000000000000ULL;
-        viewport->target  = 0x0000000000000000ULL;
-        viewport->limit   = UINT32_MAX;
-        viewport->cr[0]   = DESIGNWARE_PCIE_ATU_TYPE_MEM;
 
         source      = &host->pci.address_space_root;
         destination = host_mem;
@@ -478,10 +474,6 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
         viewport = &root->viewports[DESIGNWARE_PCIE_VIEWPORT_OUTBOUND][i];
         viewport->root    = root;
         viewport->inbound = false;
-        viewport->base    = 0x0000000000000000ULL;
-        viewport->target  = 0x0000000000000000ULL;
-        viewport->limit   = UINT32_MAX;
-        viewport->cr[0]   = DESIGNWARE_PCIE_ATU_TYPE_MEM;
 
         destination = &host->pci.memory;
         direction   = "Outbound";
@@ -528,14 +520,45 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
     memory_region_init_io(&root->msi.iomem, OBJECT(root),
                           &designware_pci_host_msi_ops,
                           root, "pcie-msi", 0x4);
+    memory_region_add_subregion(address_space, dummy_offset, &root->msi.iomem);
+}
+
+static void designware_pcie_root_reset_hold(Object *obj, ResetType type)
+{
+    DeviceState *dev = DEVICE(obj);
+    DesignwarePCIERoot *root = DESIGNWARE_PCIE_ROOT(dev);
+    DesignwarePCIEHost *host = designware_pcie_root_to_host(root);
+    DesignwarePCIEViewport *viewport;
+
+    pci_bridge_reset(dev);
+
+    for (int i = 0; i < ARRAY_SIZE(root->viewports); i++) {
+        for (int j = 0; j < DESIGNWARE_PCIE_NUM_VIEWPORTS; j++) {
+            viewport = &root->viewports[i][j];
+
+            viewport->base    = 0x0000000000000000ULL;
+            viewport->target  = 0x0000000000000000ULL;
+            viewport->limit   = UINT32_MAX;
+            viewport->cr[0]   = DESIGNWARE_PCIE_ATU_TYPE_MEM;
+            viewport->cr[1]   = 0;
+
+            designware_pcie_update_viewport(root, viewport);
+        }
+    }
+
     /*
      * We initially place MSI interrupt I/O region at address 0 and
      * disable it. It'll be later moved to correct offset and enabled
      * in designware_pcie_root_update_msi_mapping() as a part of
      * initialization done by guest OS
      */
-    memory_region_add_subregion(address_space, dummy_offset, &root->msi.iomem);
+    memory_region_set_address(&root->msi.iomem, 0);
     memory_region_set_enabled(&root->msi.iomem, false);
+    root->msi.base = 0;
+    root->msi.intr[0].enable = 0;
+    root->msi.intr[0].mask = 0;
+    root->msi.intr[0].status = 0;
+    qemu_set_irq(host->pci.msi, 0);
 }
 
 static void designware_pcie_set_irq(void *opaque, int irq_num, int level)
@@ -620,6 +643,7 @@ static void designware_pcie_root_class_init(ObjectClass *klass,
 {
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->vendor_id = PCI_VENDOR_ID_SYNOPSYS;
     k->device_id = 0xABCD;
@@ -629,8 +653,8 @@ static void designware_pcie_root_class_init(ObjectClass *klass,
     k->realize = designware_pcie_root_realize;
     k->config_read = designware_pcie_root_config_read;
     k->config_write = designware_pcie_root_config_write;
+    rc->phases.hold = designware_pcie_root_reset_hold;
 
-    device_class_set_legacy_reset(dc, pci_bridge_reset);
     /*
      * PCI-facing part of the host bridge, not usable without the
      * host-facing part, which can't be device_add'ed, yet.

-- 
2.43.0


