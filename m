Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334D1606A327
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=LF4X8Wx3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNF-0006BO-6L; Tue, 15 Dec 2026 14:39:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNC-00069Z-Vy
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:43 -0500
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNA-0007ou-1g
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:42 -0500
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-57f16997391so638518b6e.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363578; x=1797968378; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=grkeJZyWSgw43VGTl/27zAqYgejnkwNWx6miAv4qFFM=;
 b=LF4X8Wx3oMuAGJ04xcZ7Ymqe08LqZBdajQFxZ8tyvxmvxSQKs74j+ZKC1Qrx8Etlph
 NJ063+gECm+y/D+/Git06u5lp6RLC/PIrPus4s+pehAB40cpvrkpHQyeNtt8ZIdpO97m
 b5+zvs4zOZQETuFw1+fU7cyL3F2EeoS43SuEFrhu8R6rS1S2vqr+6oeBX4CY9Q+jYiWR
 9JDiYwZc+STvJUABK8Cg5yFxQ/a1lqt2v121k0i7UoJajJ37k4S27YB7kUDz6sOkzLtH
 u1T2HZ/lJv0zGZRpr0KZsnqMf6PJCWOMN0c6YK+tzwIzSMkoENBfsS+tdQw6xJdnZdAf
 pC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363578; x=1797968378;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=grkeJZyWSgw43VGTl/27zAqYgejnkwNWx6miAv4qFFM=;
 b=JwfDljkLhzhIEDJJF5iQLrUPpyXgKoO49y+2H38261Q8hiqznVknmZlWPxON6nFpVO
 HdFLB9nrRyo6sNGwGBwRA88xPGbCDXeAGllhoN0vBsjTQFXhtxOad6yg8O3EJ2RsdpuX
 CVKfpV8oy2inQk+bVfRPJqQ/V3ksEj7CMwgZ/rsjwN0ED62H8Aj5XFkwZg2+ZDNBGcqj
 4U9PZeCcoYj8I0b4FeUlWvLHFK4MHuzNJpFdKqPS6YY3pqd5A5rrdMS/q2uYm0NauG9G
 GULVrjthys3A02pbXAiH01yJP3T5oOHQCwU38h1qvjfg9H7Aa+GrmQTai+L71Y36byUS
 mPmw==
X-Gm-Message-State: AB4q+uGHzFhgN5zVriNGfFqXpFFuKBR4JNwZVLZ36SNd5vYEX6Zo137p
 /vROQceZZ5JqtuDHA2AOI5L2YtlGDGRlT5SD3ybme9dGvSxhvaXPSGgxYh9SxatI6uw=
X-Gm-Gg: AZFdTZdFR9h3HAdN6K89ieMhQN+drlYI5NtC5x6eLzDYiQkyYSr2zGTOOfzEK+MJmlj
 VVTiWQFHd1ZESTVUeVNpuJmVvXseDvDzrJ31gB0rhYaN6h5JwazLw8f5Dvg2sW2HvI6W697odgY
 vVf5e2mrczRXAWJATx9U3tflToWsoCquLSrRTLRwmQBalWOWyEE0RhqjvJ/0P3NU5uBA0Ju882H
 ZnLsDKJ8rPNeraALtKoFw82LZjTgDvaeAWRZIWc9Ij5VqV/5zPoPVa0n91KnboGBiX4CLpFJqf+
 bwyuJBCqeq6KaWahr8OxWHmps2FVPnYDTMMEnGGKBtYM+gqdQt5D1F43Dt2BHYkvg97Rb8vJAuC
 mIa10lKRVs7CzGmQRr1Br9pFHh+agsH+mGAVAvmO0gkwoNPt4VviWc80Z+OaggHu+FreVT71sVU
 3p7oZ1ySB186Nx+dK7WyBjZ2vU4I2ASNO5OXGZu7uzz8lX+jjDy3ZMualqVyaBkQrzxeMTDuEI4
 Mefb8XTCLL7yj/7F2LEV74k/N+JDSGs5IyLQvFNY/iop5V4ZzMkJT8s9bFlmE56LJf9NfQplryw
 dHX1zttP3qonGE2do0/AOKjlzLXgNQAjKaGuvb5i+kZiLDe2Xrw5c3xpEOFKk+ZjxnyWjTRReVD
 EhOY=
X-Received: by 2002:a05:6808:4f0d:b0:574:f857:6554 with SMTP id
 5614622812f47-581e574ec05mr684896b6e.12.1797363578619; 
 Tue, 15 Dec 2026 11:39:38 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:38 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:25 -0600
Subject: [PATCH 04/17] hw/pci-host/designware: Implement I/O space
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-4-835d3802030d@oss.tenstorrent.com>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernhard Beschow <shentey@gmail.com>

Mapping I/O space works via viewports in this device but isn't
implemented in the model. Fix that.

Signed-off-by: Bernhard Beschow <shentey@gmail.com>
Co-authored-by: Joel Stanley <joel@jms.id.au>
Signed-off-by: Joel Stanley <joel@jms.id.au>
Co-authored-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 59 ++++++++++++++++++++++++++++++++--------
 include/hw/pci-host/designware.h |  1 +
 2 files changed, 48 insertions(+), 12 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index fb1a508f5a..9344e6df53 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -45,6 +45,9 @@
 #define DESIGNWARE_PCIE_ATU_REGION_INBOUND         BIT(31)
 #define DESIGNWARE_PCIE_ATU_CR1                    0x904
 #define DESIGNWARE_PCIE_ATU_TYPE_MEM               0x0
+#define DESIGNWARE_PCIE_ATU_TYPE_IO                0x2
+#define DESIGNWARE_PCIE_ATU_TYPE_CFG0              0x4
+#define DESIGNWARE_PCIE_ATU_TYPE_CFG1              0x5
 #define DESIGNWARE_PCIE_ATU_TYPE_MASK              0x1f
 #define DESIGNWARE_PCIE_ATU_CR2                    0x908
 #define DESIGNWARE_PCIE_ATU_ENABLE                 BIT(31)
@@ -281,24 +284,44 @@ static void designware_pcie_update_viewport(DesignwarePCIERoot *root,
     const uint64_t size   = limit - base + 1;
     const bool enabled    = viewport->cr[1] & DESIGNWARE_PCIE_ATU_ENABLE;
 
-    MemoryRegion *current, *other;
+    MemoryRegion *current, *other[2];
 
-    if ((viewport->cr[0] & DESIGNWARE_PCIE_ATU_TYPE_MASK) ==
-        DESIGNWARE_PCIE_ATU_TYPE_MEM) {
-        current = &viewport->mem;
-        other   = &viewport->cfg;
+    switch (viewport->cr[0] & DESIGNWARE_PCIE_ATU_TYPE_MASK) {
+    case DESIGNWARE_PCIE_ATU_TYPE_IO:
+        if (viewport->inbound) {
+            return;
+        }
+        current  = &viewport->io;
+        other[0] = &viewport->mem;
+        other[1] = &viewport->cfg;
+        memory_region_set_alias_offset(current, target);
+        break;
+    case DESIGNWARE_PCIE_ATU_TYPE_MEM:
+        current  = &viewport->mem;
+        other[0] = &viewport->cfg;
+        other[1] = &viewport->io;
         memory_region_set_alias_offset(current, target);
-    } else {
-        current = &viewport->cfg;
-        other   = &viewport->mem;
+        break;
+    case DESIGNWARE_PCIE_ATU_TYPE_CFG0:
+    case DESIGNWARE_PCIE_ATU_TYPE_CFG1:
+        if (viewport->inbound) {
+            return;
+        }
+        current  = &viewport->cfg;
+        other[0] = &viewport->mem;
+        other[1] = &viewport->io;
+        break;
+    default:
+        return;
     }
 
     /*
-     * An outbound viewport can be reconfigure from being MEM to CFG,
-     * to account for that we disable the "other" memory region that
-     * becomes unused due to that fact.
+     * An outbound viewport can be reconfigured between the MEM, IO and
+     * CFG types, to account for that we disable the memory regions
+     * that become unused due to that fact.
      */
-    memory_region_set_enabled(other, false);
+    memory_region_set_enabled(other[0], false);
+    memory_region_set_enabled(other[1], false);
     if (enabled) {
         memory_region_set_size(current, size);
         memory_region_set_address(current, base);
@@ -475,6 +498,18 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
         memory_region_set_enabled(mem, false);
         g_free(name);
 
+        /*
+         * Configure MemoryRegion implementing CPU -> PCI I/O space
+         * access
+         */
+        mem  = &viewport->io;
+        name = designware_pcie_viewport_name(direction, i, "IO");
+        memory_region_init_alias(mem, OBJECT(root), name, &host->pci.io,
+                                 dummy_offset, dummy_size);
+        memory_region_add_subregion(source, dummy_offset, mem);
+        memory_region_set_enabled(mem, false);
+        g_free(name);
+
         /*
          * Configure MemoryRegion implementing access to configuration
          * space
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 8feadbf9c9..5aa17d5b12 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -43,6 +43,7 @@ typedef struct DesignwarePCIEViewport {
 
     MemoryRegion cfg;
     MemoryRegion mem;
+    MemoryRegion io;
 
     uint64_t base;
     uint64_t target;

-- 
2.43.0


