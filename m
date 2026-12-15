Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7CE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=bCOI+lax
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNE-0006BD-Vh; Tue, 15 Dec 2026 14:39:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNC-00069Y-Vw
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:43 -0500
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN9-0007oj-4a
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:42 -0500
Received: by mail-oi1-x236.google.com with SMTP id
 5614622812f47-4b28d7c729fso732881b6e.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363578; x=1797968378; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uZpw/UPrewqfx9N9Y8BbKSy+RmLr7wzIUbu2O0Rh1BY=;
 b=bCOI+laxE9egaCg6Eyf03QWTuvXfcWnd3iiH1kbyXprne7fRKCrP/JsrwYr7oD1gDa
 wb6FoBPDc3rg/wOg9sMIvF1PLqmc5GA5aZ78xIS8E40Mm2UxvTeVo5U9rz3L9OmhrB5p
 nbgUsqt4do3JPdRsj4/DoTuwJKNxTaD+EHIC+OD113jo6hNRh4pbW/IxD1ZUaxo+c/wP
 FBcHf5PNOQSi3vfWGQkaU+2eXSHAYrVokKh68HI2zBDBXfCuwtQfHGRXYttENoDUdDO7
 jPRGb3NiM6ZBDjfAAwMmglP+koR/JlHMsAFrdmjvK1R4ujodhM60vmYQmJLcmFC9ktvp
 WxFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363578; x=1797968378;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uZpw/UPrewqfx9N9Y8BbKSy+RmLr7wzIUbu2O0Rh1BY=;
 b=kev/zcocvI4vMUhSyKFPQZH757SudjrDkD9jCAsjzhrtdkmMW7oyxuHb4nlIDcXbno
 iGgABEJ9g2egNQS4DhfYT/LAazHYlC87VGbID4sNUVDfYUiHG9ifbBworwSqW12D6bKu
 TPosuUSQBA0CKX7WUr3sWx7gBThxAyn+Y1H8C9YUUylBqz0xvUiMI5NHfgX1DzITA49S
 4HDjQP9NtfOYU/WjRiwN4fUDJYI5WTZeLGD11mNgSdhSZox+5P/PJ2NlD9vdHm59UI5v
 TRmn7FlntIgje+3MjXWHffMx/cwDm/OJZsxhUIHZ0RM+FGBZZr45r/VOpfTMIWzsLd4I
 Dogw==
X-Gm-Message-State: AB4q+uG/Ek+2jFwdDbP+1EF2O3nnIn33VhExXlnxZlDvK9gPMcviVbyJ
 7uE/cOcWI91A1oBwT+ZQy1G2vVP1KJamkk6PhC3KFpiU4Ffnp0QkSWB6+ntx3PW2KAU=
X-Gm-Gg: AZFdTZdgUbl3xaEc16O/ZpdJTN0UZUwuechyNdI/coy/W3kNCI4osJGtxg++ZM0yr1X
 zybQz+aqYB4zEJ1I814MBklL+hjwWPy6CYSwMbNSj5r/NAMXi33l8z+mEGuzQtzmkWcedez+pYk
 eRm9v72HZWzEmeuuUvyrs7DEYQdZ6t9tXgwtqvL+Pf386doZweNi2w9DqcmEfDS5Q+q8u2GpeYN
 gc9n6yZrQGiGKrouRxAoySTL7rpisR0Ktvk4S6ZReKNdzQeMO/K/dirsVoipTroY9UkWAtfEcz0
 3UQBvdaHej+CZDLggUn1hfcxUlOUF3bNf9yBowvkF5TajyAWWT1hLz589dKP0To7LRQP4tyyhfi
 ehSJ1dwbw+1xS4X36xGq3kIletr7/BJ4fVumO250Rd4j9ByB7tkzYl7oltA8PvC7vAwe0O7VM1B
 tMM1zEpxrLomOfMCdux46PAtqgFrHNmcGrk91CPbN0RabtR0SgHf77wykXjlSpLVCbhLMwUIVfI
 AELUccnS7yHNZTqwCbXXInTIYj0XXf2WPttAX0W4MIG62M3bHK4o/8F4M7sL971PgW64iUt+X4X
 kSzc0ckgkwModS6OLDo4VQ1yBhX1gT8YfnjBglXIFbH5kjljzlvhww6sLmKFoH8nvLeFw7t1cIU
 nqgM=
X-Received: by 2002:a05:6808:c2de:b0:551:a229:c8a2 with SMTP id
 5614622812f47-581e567a384mr682655b6e.64.1797363578000; 
 Tue, 15 Dec 2026 11:39:38 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:37 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:24 -0600
Subject: [PATCH 03/17] hw/pci-host/designware: Pass unmatched inbound
 accesses through to system memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-3-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::236;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x236.google.com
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

The Designware PCIe IP passes through inbound accesses that don't match
any translation rules straight through to host memory by default. The
qemu model for this controller currently sets up a single inbound
window to allow access to host memory at reset time. This window gets
cleared up when linux boots if linux doesn't see any dma-ranges DT
property in the controller's DT node. No endpoints can do DMA after
linux boots because of this.

Drop this inbound rule, and instead setup a passthrough to
system-memory at priority -10 so that DMA accesses still work. Any
inbound windows programmed by the guest are at a higher priority, so
they get translated as requested.

This also allows MSI writes (in systems that don't use the integrated
MSI controller) to pass on through to the component in the system that
handles them (RISC-V IMSIC, ARM GIC).

Fixes: d64e5eabc4c7 ("pci: Add support for Designware IP block")
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 26 +++++++++++++-------------
 include/hw/pci-host/designware.h |  1 +
 2 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 722a3da61c..fb1a508f5a 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -489,19 +489,6 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
         g_free(name);
     }
 
-    /*
-     * If no inbound iATU windows are configured, HW defaults to
-     * letting inbound TLPs to pass in. We emulate that by explicitly
-     * configuring first inbound window to cover all of target's
-     * address space.
-     *
-     * NOTE: This will not work correctly for the case when first
-     * configured inbound window is window 0
-     */
-    viewport = &root->viewports[DESIGNWARE_PCIE_VIEWPORT_INBOUND][0];
-    viewport->cr[1] = DESIGNWARE_PCIE_ATU_ENABLE;
-    designware_pcie_update_viewport(root, viewport);
-
     memory_region_init_io(&root->msi.iomem, OBJECT(root),
                           &designware_pci_host_msi_ops,
                           root, "pcie-msi", 0x4);
@@ -709,6 +696,19 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
                        UINT64_MAX);
     memory_region_add_subregion(&s->pci.address_space_root,
                                 0x0, &s->pci.memory);
+    /*
+     * HW defaults to letting inbound accesses to system memory
+     * work by default, even when no inbound windows are configured.
+     * Setup a passthrough to system address space at a priority
+     * of -10 so that DMA/MSI accesses work.
+     */
+    memory_region_init_alias(&s->pci.address_space_root_default, OBJECT(s),
+                             "pcie-bus-inbound-default", get_system_memory(),
+                             0x0, UINT64_MAX);
+    memory_region_add_subregion_overlap(&s->pci.address_space_root, 0x0,
+                                        &s->pci.address_space_root_default,
+                                        -10);
+
     address_space_init(&s->pci.address_space,
                        &s->pci.address_space_root,
                        "pcie-bus-address-space");
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index e82fdc5fe7..8feadbf9c9 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -91,6 +91,7 @@ struct DesignwarePCIEHost {
 
         MemoryRegion memory;
         MemoryRegion io;
+        MemoryRegion address_space_root_default;
 
         qemu_irq     irqs[4];
         qemu_irq     msi;

-- 
2.43.0


