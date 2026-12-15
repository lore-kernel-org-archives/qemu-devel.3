Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34EE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=GjB/C5VM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNO-0006Jq-1M; Tue, 15 Dec 2026 14:39:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNJ-0006Fz-I8
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:49 -0500
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNG-0007rs-5G
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:49 -0500
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-57297329b3eso688287b6e.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363585; x=1797968385; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GZI4MIgTUSwE3ZcnMDf/KtuasOy7E3o3Yc6j2JSwwwM=;
 b=GjB/C5VMRvX6hRReOqdt1EmEa0NUkAUpnoibAOBqdwaY2TxNY/uY5tVqGUv88Si6q4
 Tm/oI3pV88aD4ouhrkqo9cN/QeS+OEVJWxRttOCnzSWeS5eUpznSYaKxsuFtEWnPGgxa
 BmyunLyOkBaYZ5csIukzahnRIUDuA3RSDAR8NH3a1dKLPLfG7bEpDVk1pbjxDI6/d9Su
 qT3sL2Y84ari0GEaCylf+lLJRdEz0HzqJQvibaNJ8MDTcj/SoNa5ybk0EmIRQqb6OHDx
 UjimIyLcJqWa3h/L3ESBE8b14kcrRrwIfH7gCGW3piDrn+CMFhP9jCoN/X5d1U1xg+hh
 BPTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363585; x=1797968385;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GZI4MIgTUSwE3ZcnMDf/KtuasOy7E3o3Yc6j2JSwwwM=;
 b=g0RKjOFrNk+cW6I7HLEQrbjZ40EyRjpu5pnug+q6vpu3FFZvZCcJgxv19SGiqPrV1z
 wSKBHrtPvun0i5ANNXkRguvH9SR1Hl2m2Nx0ZMIJ7BwAYXB/YALq0SFu5Ff3Mi3wgizZ
 uhimatBTzpsgwa3IEEkH8+shnQe7AwO5UmXnQZ/V0iwtCY2m6DzvqU+Ys2Eum1EkeBuG
 WRUDawyRY/o8U2Hapvh3eyaibIjLHtdu6xAtX2Ld58BNUG8jJoXFgNobfg+Bw69pcdvH
 FBxHy12VCDzUT/5u30Nk+qt+L6OhjxVYahcD5yN1H5F9eflCJEcmBBa4x+SYnRg0sLJA
 x81g==
X-Gm-Message-State: AB4q+uEgM1rEiP7Ql9XLnEdcmtYoZlk+XcI8My/Q21h3phGMNFgZBUqT
 htt7nk3ql5HTjTmhQmuKXX5vBiKwEcn1KJzBKigF8FzDTUIVniayfYIJo7kpaXmqgR0=
X-Gm-Gg: AZFdTZdnKrj73L7zDVGTMr4mlDzT0coCnkzIqJLrhywbsVKewnbp/8cPaeQp5jdM8R5
 LrXeKs4RAI3Kf1HC/g8jR/vU3EgCf5dgeCR3odbxhs3s6dpfc3gJNAR5Oh4HG5UMykenxUVQPF2
 IOw/B5TKrI3oM5Qt7aEVPU8pUav+73/jfSl5ul6mdd72oiedhQ5AFvoOLQI/lx0YMW4C3Zmj6AW
 wRJycWSVwS4nMiU1nnEQG0oDJbT7XhggmWohdDG42j8hwv25ZidL9LIOizRAmZKPkBvXiS2CJ25
 OQVZVknUuQFcIHVMqNKAn7H6u7giN+5NZcIVb2X3nPGew77efXTGUc8C82bRWz+xLDuKZFe2+Ki
 fA4yZobtXrG2SdwbPxhp4aLyWbp9JoPUwFx5IN982OUzbJYvY1tWFuG7rxNfosF4UNKsXCzRacZ
 1BUOSIYmeY2tgGI4tlC8h3g0qKAzASS3dvFyYg8LsARsVEi7UcgX3IB61xHww2O94Uxgx1RQTEe
 B01dIOHKJ/Pq9NJcxzvpj9bCb3GHR2yVAL4o0Z0R4PbRl4fkt7+WZ6QJt020VtnvvVUyoBuzG/R
 MJSpBw1aWtia00gae8vLHmYw+5SKqAElLl593fxoJAv2OKi8Z+I1y+z6ziKRCgiWCiyIz9NncqV
 Ifg0=
X-Received: by 2002:a05:6808:150f:b0:580:3236:6772 with SMTP id
 5614622812f47-581f1dbfb06mr671680b6e.48.1797363584989; 
 Tue, 15 Dec 2026 11:39:44 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:44 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:34 -0600
Subject: [PATCH 13/17] hw/pci-host/designware: Support unrolled iATU region
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-13-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::233;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x233.google.com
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

DWC PCIe IP can be configured to have a separate register region with
the ATU registers laid out in an unrolled form, with no need to write to
ATU_VIEWPORT register to pick the ATU window to configure.

Add a qdev property to the designware pci controller model to enable
this, and make use of the atu read/write helper functions to handle
ATU register reads and writes.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 114 ++++++++++++++++++++++++++++++++++++---
 include/hw/pci-host/designware.h |   3 ++
 2 files changed, 111 insertions(+), 6 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index e613c1afa0..4f3fd688d5 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -63,6 +63,10 @@
 #define DESIGNWARE_PCIE_ATU_DEVFN(x)               (((x) >> 16) & 0xff)
 #define DESIGNWARE_PCIE_ATU_UPPER_TARGET           0x91C
 
+#define DESIGNWARE_PCIE_UNROLLED_ATU_BITS   8
+#define DESIGNWARE_PCIE_UNROLLED_ATU_SIZE   \
+        BIT(DESIGNWARE_PCIE_UNROLLED_ATU_BITS)
+
 static void designware_pcie_root_bus_class_init(ObjectClass *klass,
                                                 const void *data)
 {
@@ -235,7 +239,7 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
         break;
 
     case DESIGNWARE_PCIE_ATU_VIEWPORT:
-        val = root->atu_viewport;
+        val = host->unrolled_iatu ? 0xffffffff : root->atu_viewport;
         break;
 
     case DESIGNWARE_PCIE_ATU_LOWER_BASE:
@@ -246,7 +250,15 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
     case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
     case DESIGNWARE_PCIE_ATU_CR1:
     case DESIGNWARE_PCIE_ATU_CR2:
-        val = designware_pcie_atu_read_helper(viewport, address);
+        if (host->unrolled_iatu) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "%s Reading from legacy iATU registers when unrolled "
+                          "iATU is enabled\n",
+                          __func__);
+            val = 0;
+        } else {
+            val = designware_pcie_atu_read_helper(viewport, address);
+        }
         break;
 
     default:
@@ -453,9 +465,16 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
         break;
 
     case DESIGNWARE_PCIE_ATU_VIEWPORT:
-        val &= DESIGNWARE_PCIE_ATU_REGION_INBOUND |
-                (DESIGNWARE_PCIE_NUM_VIEWPORTS - 1);
-        root->atu_viewport = val;
+        if (host->unrolled_iatu) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                        "%s Writing to atu viewport register when unrolled "
+                        "iATU is enabled\n",
+                        __func__);
+        } else {
+          val &= DESIGNWARE_PCIE_ATU_REGION_INBOUND |
+                 (DESIGNWARE_PCIE_NUM_VIEWPORTS - 1);
+          root->atu_viewport = val;
+        }
         break;
 
     case DESIGNWARE_PCIE_ATU_LOWER_BASE:
@@ -466,7 +485,14 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
     case DESIGNWARE_PCIE_ATU_UPPER_LIMIT:
     case DESIGNWARE_PCIE_ATU_CR1:
     case DESIGNWARE_PCIE_ATU_CR2:
-        designware_pcie_atu_write_helper(root, viewport, address, val);
+        if (host->unrolled_iatu) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                        "%s Writing to legacy iATU registers when unrolled "
+                        "iATU is enabled\n",
+                        __func__);
+        } else {
+            designware_pcie_atu_write_helper(root, viewport, address, val);
+        }
         break;
 
     default:
@@ -757,6 +783,59 @@ static void designware_pcie_host_mmio_write(void *opaque, hwaddr addr,
                                         val, size);
 }
 
+static uint64_t designware_pcie_host_atu_read(void *opaque, hwaddr addr,
+                                               unsigned int size)
+{
+    PCIHostState *pci = PCI_HOST_BRIDGE(opaque);
+    PCIDevice *device = pci_find_device(pci->bus, 0, 0);
+    DesignwarePCIERoot *root = DESIGNWARE_PCIE_ROOT(device);
+    DesignwarePCIEViewport *viewport;
+
+    const unsigned int dir = (addr & DESIGNWARE_PCIE_UNROLLED_ATU_SIZE)
+                                 ? DESIGNWARE_PCIE_VIEWPORT_INBOUND
+                                 : DESIGNWARE_PCIE_VIEWPORT_OUTBOUND;
+    const unsigned int idx = addr >> (DESIGNWARE_PCIE_UNROLLED_ATU_BITS + 1);
+    const unsigned int offset = addr & (DESIGNWARE_PCIE_UNROLLED_ATU_SIZE - 1);
+
+    if (idx >= DESIGNWARE_PCIE_NUM_VIEWPORTS) {
+        qemu_log_mask(LOG_UNIMP,
+                      "%s viewport %u not implemented\n", __func__, idx);
+        return 0;
+    }
+
+    viewport = &root->viewports[dir][idx];
+
+    return designware_pcie_atu_read_helper(viewport,
+                                           offset + DESIGNWARE_PCIE_ATU_CR1);
+}
+
+static void designware_pcie_host_atu_write(void *opaque, hwaddr addr,
+                                            uint64_t val, unsigned int size)
+{
+    PCIHostState *pci = PCI_HOST_BRIDGE(opaque);
+    PCIDevice *device = pci_find_device(pci->bus, 0, 0);
+    DesignwarePCIERoot *root = DESIGNWARE_PCIE_ROOT(device);
+    DesignwarePCIEViewport *viewport;
+
+    const unsigned int dir = (addr & DESIGNWARE_PCIE_UNROLLED_ATU_SIZE)
+                                 ? DESIGNWARE_PCIE_VIEWPORT_INBOUND
+                                 : DESIGNWARE_PCIE_VIEWPORT_OUTBOUND;
+    const unsigned int idx = addr >> (DESIGNWARE_PCIE_UNROLLED_ATU_BITS + 1);
+    const unsigned int offset = addr & (DESIGNWARE_PCIE_UNROLLED_ATU_SIZE - 1);
+
+    if (idx >= DESIGNWARE_PCIE_NUM_VIEWPORTS) {
+        qemu_log_mask(LOG_UNIMP,
+                      "%s viewport %u not implemented\n", __func__, idx);
+        return;
+    }
+
+    viewport = &root->viewports[dir][idx];
+
+    return designware_pcie_atu_write_helper(root, viewport,
+                                            offset + DESIGNWARE_PCIE_ATU_CR1,
+                                            val);
+}
+
 static const MemoryRegionOps designware_pci_mmio_ops = {
     .read       = designware_pcie_host_mmio_read,
     .write      = designware_pcie_host_mmio_write,
@@ -774,6 +853,17 @@ static const MemoryRegionOps designware_pci_mmio_ops = {
     },
 };
 
+static const MemoryRegionOps designware_pci_atu_ops = {
+    .read       = designware_pcie_host_atu_read,
+    .write      = designware_pcie_host_atu_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+        .unaligned = false,
+    },
+};
+
 static AddressSpace *designware_pcie_host_set_iommu(PCIBus *bus, void *opaque,
                                                     int devfn)
 {
@@ -813,6 +903,17 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(sbd, &s->mmio);
 
     memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 64 * KiB);
+
+    if (s->unrolled_iatu) {
+        memory_region_init_io(&s->atu,
+                              OBJECT(s),
+                              &designware_pci_atu_ops,
+                              s,
+                              "pcie.atu",
+                              0x200 * (DESIGNWARE_PCIE_NUM_VIEWPORTS + 1));
+        sysbus_init_mmio(sbd, &s->atu);
+    }
+
     memory_region_init(&s->pci.memory, OBJECT(s),
                        "pcie-bus-memory",
                        UINT64_MAX);
@@ -872,6 +973,7 @@ static const Property designware_pcie_host_properties[] = {
     DEFINE_PROP_UINT32("version", DesignwarePCIEHost, version, 0),
     DEFINE_PROP_UINT8("atu-addr-bits", DesignwarePCIEHost, atu_addr_bits, 32),
     DEFINE_PROP_UINT32("domain", DesignwarePCIEHost, domain, 0),
+    DEFINE_PROP_BOOL("unrolled-iatu", DesignwarePCIEHost, unrolled_iatu, false),
 };
 
 static void designware_pcie_host_class_init(ObjectClass *klass,
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 66e22854d0..b461c8fb27 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -99,6 +99,7 @@ struct DesignwarePCIEHost {
     } pci;
 
     MemoryRegion mmio;
+    MemoryRegion atu;
 
     uint32_t version; /* Designware PCIe IP version number */
 
@@ -107,6 +108,8 @@ struct DesignwarePCIEHost {
 
     uint32_t domain; /* PCI domain, for unique bus paths across instances */
     char bus_path[16]; /* root-bus path "%04x:00" derived from domain */
+
+    bool unrolled_iatu;
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


