Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB17606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YK+gwFyY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSwy-0002UJ-Eg; Fri, 04 Dec 2026 08:03:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xZSwE-0002J0-NY; Fri, 04 Dec 2026 08:03:01 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xZSw9-0002U1-4N; Fri, 04 Dec 2026 08:02:56 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F68E6339A;
 Fri,  4 Dec 2026 13:02:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796389369;
 b=DHVGVbezmOJTyvZlwfUJInbrFV+mCGC5nxE1KQgBeIF8HWzI7x5o+8it87W1+iSexxmM
 xNjtGZKG1q3Yuv/X4sYjO5M8N+kJHui+BhMed/uPHZmmKJEylf5/Nypu2O1V76n5yKcd8
 WrsXt7DReYn2H2syFz3DOtQ9I0p1aSP7/hZJeMP/FMwLFsBUDdj7VWLo+WJ6gaMl8gRZU
 mM/oh5jMnunsrm+7JDH1+AK9dDMRFYcqSYvjxcIWF29mvt6jW93g23TPgkSL1fK+YVjx3
 nqrTwytm8tU6KFpO+qi8/V55s1c9LZCMGGdBhMXgA/R/Xeiotw9s0u9SgUtKC73kxpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796389369;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
 bh=J1dBJUqcIFe1HYSOfbkF9wLFn+h8PVsUBmZP6wDjeY8=;
 b=hO44eJjnpIjEWOmxntgrjKqso3S9rl7CSGRGcyMQuSkDUMtTAknlTM7to5cP4FuTe4O7
 iSvJPHzCKdnCgeYjrRYiUgv6Y6RR6xnGpfhMC1BaQMJGkFOQKqrWQ4Y+nim/j2G4se5VA
 W9DzmF4dGvIfCZi6lshey/BqPUC5YaMQhBt+8BI15pgp6o3VgNO5QgMR6cJ/rwR3JAaoU
 DCFmhJe69Mu0wAn4EcVmEoSjDYTvluF0QrJtAC6BE0xqYkgry5I0ypiDA3Gga+DLerBXL
 oNZwaA3G74KyJ25KxizUibDZ/84OqpjM9k2MjGU8XpEyffZ/9M3cbusjSgkr9tDxTFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 50C3B1F0093B;
 Fri,  4 Dec 2026 13:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796389369;
 bh=J1dBJUqcIFe1HYSOfbkF9wLFn+h8PVsUBmZP6wDjeY8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=YK+gwFyY9nb2im8+fMw/igKQctqS171TLS1EUx1Zd48/05XhNGMHVndat3SeGeJSf
 i6g08FBwuhYOddEImp+LiRhrojAkOeklL/2SERMyITVWa7jmScK0zMw8Cyri7f2BhI
 j6WSBpxLzEym2bof4Q7wLyETk7jjt9Xm1F6kL8WRIjZYs5Gyjj4v23Ux0sdpHt2ipu
 UJSBoAzvAmg1IqyRfygrobEComcIkmT+Qum24WJWWmENHBDwS9BtD3fEQNevuUcXXU
 ZOOzHKC7Of65vVH2KgAQFDiuJ70+I8d5YAsRbvkdeZIVhSb4NRc2uqv1QX8SHHhqYK
 1oOjIqMg1qFGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D1BDC4DAF2;
 Fri,  4 Dec 2026 13:02:28 +0000 (UTC)
From: Manivannan Sadhasivam <mani@kernel.org>
Date: Fri, 04 Dec 2026 18:32:19 +0530
Subject: [PATCH v2 4/5] hw/arm/virt: Add PCIe Endpoint Controller support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-pcie-ep-emulation-v2-4-ce3b3a393e7f@kernel.org>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
In-Reply-To: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6114; i=mani@kernel.org;
 h=from:subject:message-id;
 bh=uywQkSQ1cQN15eUMkoSKg8Eo2nKWA6eRWdurjSuo9j4=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrErnh9RzN3if2n5V+nSDVYbWZX6Ofkpp7Cr6uj
 Z9YTxhyjROJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxK54QAKCRBVnxHm/pHO
 9QyLCACUdEUd6qV+HZuiEKUK/kjgKO4SAMrWP5tF447JRAsUw64H9Xq9Aap7dLwu46G0aKsz+cB
 cEXuOGa5C5yWXVMGu3vZktagmAJzEKzTlyi/MuQZA/l+/R8acoGPndrwG7n/vN2O0ArayWUTcWr
 Mw5nLaoFp2M2yCZK8bKMQ3xP67snBq5ul3Qy+JcpgMLEe2mg3nWP65woAMRaztEdQMj5uZqZfoy
 NjzLEwpvJiHI8xMRd2Ke24djnw9NQPVrL4NsDVMlvk5llbodeyN0NX2RXrWAifCRktYTkdocu1d
 CK4kSL+MPpAoirodS+asFEf9Y/GU/4KPFBs/c6vw6XxyL9v1
X-Developer-Key: i=mani@kernel.org; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for mani@kernel.org/default with auth_id=787
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=mani@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Wire the pcie-ep-ctrl controller into the ARM virt machine as a dynamic
sysbus device on the platform bus.

  -device pcie-ep-ctrl,target-bus=ID

The platform bus assigns the MMIO windows, so the machine emits the
device tree node (compatible "pci-ep-generic") with the resolved
addresses. The node is also marked dma-coherent. This allows the
Endpoint Controller driver to allocate coherent DMA memory from system
RAM for the Endpoint Function BARs.

Allow the device on the platform bus with
machine_class_allow_dynamic_sysbus_dev(). Also register a no_fdt_node
binding in hw/core/sysbus-fdt.c so the generic platform bus code leaves
the node to the machine.

The target-bus property is used to identify the PCIe Root Port onto which
the Endpoint Function is hotplugged when the Link comes up.

A single guest kernel then drives the controller through the
pci-ep-generic EPC driver. In the same kernel, it enumerates the
resulting Function as a PCI host. This allows running Linux EPF drivers
such as pci-epf-test against the matching host driver without a second
QEMU instance.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 hw/arm/Kconfig       |  1 +
 hw/arm/virt.c        | 57 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 hw/core/sysbus-fdt.c |  2 ++
 3 files changed, 60 insertions(+)

diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index e9f796f718..263936117f 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -37,6 +37,7 @@ config ARM_VIRT
     select ACPI_CXL
     select ACPI_HMAT
     select WDT_SBSA
+    select PCIE_EP_CTRL
 
 config CUBIEBOARD
     bool
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328..da283f50d4 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -92,6 +92,7 @@
 #include "hw/core/cpu.h"
 #include "hw/cxl/cxl.h"
 #include "hw/cxl/cxl_host.h"
+#include "hw/misc/pcie-ep-ctrl.h"
 #include "qemu/guest-random.h"
 #include "hw/watchdog/sbsa_gwdt.h"
 
@@ -1585,6 +1586,57 @@ static void create_rtc(const VirtMachineState *vms)
     g_free(nodename);
 }
 
+/*
+ * Create the device tree node for a pcie-ep-ctrl device instantiated on the
+ * platform bus and hand the device the absolute addresses the bus assigned to
+ * its regions. Called from the plug handler once platform_bus_link_device() has
+ * placed the MMIO regions, mirroring how the SMMUv3 device builds its own
+ * node in create_smmuv3_dev_dtb().
+ */
+static void create_pcie_ep_ctrl_dtb(VirtMachineState *vms, DeviceState *dev)
+{
+    PlatformBusDevice *pbus = PLATFORM_BUS_DEVICE(vms->platform_bus_dev);
+    SysBusDevice *sbdev = SYS_BUS_DEVICE(dev);
+    PCIeEPCtrlState *ec = PCIE_EP_CTRL(dev);
+    MachineState *ms = MACHINE(vms);
+    hwaddr pbus_base = vms->memmap[VIRT_PLATFORM_BUS].base;
+    hwaddr ctrl_base, ob_base;
+    hwaddr ctrl_size, ob_size;
+    char *nodename;
+    static const char compat[] = "pci-ep-generic";
+    static const char reg_names[] = "ctrl\0outbound";
+
+    /* Absolute base of each region as the platform bus mapped it. */
+    ctrl_base = pbus_base + platform_bus_get_mmio_addr(pbus, sbdev, 0);
+    ob_base = pbus_base + platform_bus_get_mmio_addr(pbus, sbdev, 1);
+
+    ctrl_size = memory_region_size(sysbus_mmio_get_region(sbdev, 0));
+    ob_size = memory_region_size(sysbus_mmio_get_region(sbdev, 1));
+
+    /*
+     * The EP guest programs outbound window addresses using these absolute CPU
+     * addresses, so the device must know where the platform bus placed the
+     * region to translate them back into window offsets.
+     */
+    ec->ob_base = ob_base;
+
+    nodename = g_strdup_printf("/pcie-ep@%" PRIx64, ctrl_base);
+    qemu_fdt_add_subnode(ms->fdt, nodename);
+    qemu_fdt_setprop(ms->fdt, nodename, "compatible",
+                     compat, sizeof(compat));
+    qemu_fdt_setprop_sized_cells(ms->fdt, nodename, "reg",
+                                 2, ctrl_base, 2, ctrl_size,
+                                 2, ob_base, 2, ob_size);
+    qemu_fdt_setprop(ms->fdt, nodename, "reg-names",
+                     reg_names, sizeof(reg_names));
+    /*
+     * Mark the controller DMA-coherent so the EPC driver's dma_alloc_coherent
+     * returns cacheable coherent RAM for the Endpoint BAR backing buffers.
+     */
+    qemu_fdt_setprop(ms->fdt, nodename, "dma-coherent", NULL, 0);
+    g_free(nodename);
+}
+
 static DeviceState *gpio_key_dev;
 static void virt_powerdown_req(Notifier *n, void *opaque)
 {
@@ -3930,6 +3982,10 @@ static void virt_machine_device_plug_cb(const HotplugHandler *hotplug_dev,
         if (device_is_dynamic_sysbus(mc, dev)) {
             platform_bus_link_device(PLATFORM_BUS_DEVICE(vms->platform_bus_dev),
                                      SYS_BUS_DEVICE(dev));
+
+            if (object_dynamic_cast(OBJECT(dev), TYPE_PCIE_EP_CTRL)) {
+                create_pcie_ep_ctrl_dtb(vms, dev);
+            }
         }
     }
 
@@ -4183,6 +4239,7 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
 #ifdef CONFIG_TPM
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_TPM_TIS_SYSBUS);
 #endif
+    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_PCIE_EP_CTRL);
     mc->block_default_type = IF_VIRTIO;
     mc->no_cdrom = 1;
     mc->pci_allow_0_address = true;
diff --git a/hw/core/sysbus-fdt.c b/hw/core/sysbus-fdt.c
index 12238570b5..d59defa45e 100644
--- a/hw/core/sysbus-fdt.c
+++ b/hw/core/sysbus-fdt.c
@@ -37,6 +37,7 @@
 #include "hw/uefi/var-service-api.h"
 #include "hw/arm/fdt.h"
 #include "hw/watchdog/sbsa_gwdt.h"
+#include "hw/misc/pcie-ep-ctrl.h"
 
 /*
  * internal struct that contains the information to create dynamic
@@ -142,6 +143,7 @@ static const BindingEntry bindings[] = {
     TYPE_BINDING(TYPE_RAMFB_DEVICE, no_fdt_node),
     TYPE_BINDING(TYPE_UEFI_VARS_SYSBUS, add_uefi_vars_node),
     TYPE_BINDING(TYPE_WDT_SBSA, no_fdt_node),
+    TYPE_BINDING(TYPE_PCIE_EP_CTRL, no_fdt_node),
     TYPE_BINDING("", NULL), /* last element */
 };
 

-- 
2.53.0



