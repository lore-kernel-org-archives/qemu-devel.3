Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E28C606A338
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ak/Eu+5g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSws-0002TB-Q3; Fri, 04 Dec 2026 08:03:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xZSw3-0002I9-CY; Fri, 04 Dec 2026 08:03:00 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xZSvy-0000iX-Oa; Fri, 04 Dec 2026 08:02:45 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 16DC7414F2;
 Fri,  4 Dec 2026 13:02:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796389358;
 b=ea5hOBkZ4t0vdGKUWW2oXudYVCh+1z6QtCQ0h7bEZ8kX0e8prZ4YTrvghYVlvT/Bq/SO
 WgLRIxZGGYqFKCuMirDMqTIR7fTbZ6K14P0bcsvSNOL4InxgPEBiftUCL2/FqqJzuisbj
 U4nuGd/NLeqT5KQgjQIvPJ7Y2p+I1/Ouwv8ERxq6z1i1rI1v1INEqa86p/aa+AIQ3KFk/
 3QguvYJo2QpUZaTWZ+o34KappeufhEliniFL84CH3CA5n0xzLn5zLx4Hs+hiq5qvd6jc6
 9Iy9sVhOsWOMo3QYQ8WYVSnwU7jlfZusYZ2xEJpbDxdpt7+O9iR6vqOHzjRTuVT69KQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796389358;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
 bh=ukhH9kOFdX7Vdg2ZnUpH0MjyqQqXbXpj5FMNFVJjcik=;
 b=O4dxJjPRPY+Qj4TZw4gfwrL56/RRKa8i8F4eiVAGaiR17OceXxRF8MefNYnp98my8/+1
 JQlXwQahBe9JTiBRajOySLRPTqxkfHBcBt7phj4gXdj6Xb0adG2Tgxy+0Rca3GinTGzLA
 CjvqtZyXp89+13/rPCWjvwMp4nltAIVc5QprWLr1KCBqUoNSJcU9j+9kQdhIsHfkjZyY2
 K+hp8TIQniCVxGxH1Hs7xrcxKQQMRItUheYrbEaVir2O5sYhr14kI4nnxOiev7Ac53q5l
 I13zjJLuvbl6hbEPEzhhhTA1/yU9wuLDHCxblx9451siHgJPy63lpEiBwNn8DfwZZgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D7D3A1F000CE;
 Fri,  4 Dec 2026 13:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796389358;
 bh=ukhH9kOFdX7Vdg2ZnUpH0MjyqQqXbXpj5FMNFVJjcik=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=Ak/Eu+5gd1hX3aZTveUk4HaLwlGdkRQGQop6fLCKxyQZBgsjInJPimF6oVhB4wpjW
 +8cnOiTDKCo3jqbxPCl/exv/Twch7aZnV7trrGhXFI7ZDCgECfs3vTYFllwoA4uIP1
 H4Zfv+11Md0z1AAoaaf9Uq3itKtqeP0+GD2KD1K4TeRKfZKZrWY79NRv6njRBJ/rwE
 cOl7yxxxQ4MJC8D5ST7cIpzYXYDYylsFk3S5G9H/3eX9gvVB8etAx51DgCxxlC5ct4
 e96A28d7znIZ+HkMnpOZitmCr/W2Qdpqke1tJUAT3yN6LV2tPk7nkQfqgR52IPD3D9
 x0WR1ushJUHyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 620FD4DAEB;
 Fri,  4 Dec 2026 13:02:28 +0000 (UTC)
From: Manivannan Sadhasivam <mani@kernel.org>
Date: Fri, 04 Dec 2026 18:32:16 +0530
Subject: [PATCH v2 1/5] docs/system/devices: Add PCIe Endpoint emulation
 documentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-pcie-ep-emulation-v2-1-ce3b3a393e7f@kernel.org>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
In-Reply-To: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8590; i=mani@kernel.org;
 h=from:subject:message-id;
 bh=hjaAPDdJMm5kJ2tCzOiBb6vbtCNYZimI8LzQr2R2tPw=;
 b=kA0DAAoBVZ8R5v6RzvUByyZiAGsSud+gNH41aR6CxIsq2/EBXYFRzk3WDNzNvDnHPdZJDHfEU
 IkBMwQAAQoAHRYhBGelQyqBSMvYpFgnl1WfEeb+kc71BQJrErnfAAoJEFWfEeb+kc71cfAH/3Te
 A2+eeK6sQDPrvSGMeMlvdnIOnEmIsuyAxphMVJiuOulUelkS26fzdgwjaBw0dmsJmLJxvbQLkAj
 26mMfNxklUzncPiXIh1Dz/6IP6Etnwf1s/U+gL/wLYWPtWyWOzQQj9l7ZYPdX3i7CYFvFyXdx01
 KGxqY4IvmjxFqfs+hQp5jJMisuF6rhD31FswxZj1wzm1YVRPvn3/+b9dz7rZNWn6W01GrwNSRZC
 XKYeuo4eCg3hnql3hI9nU/xnhHcMNa0U069IwWDGOY+3Op7iyNUFcGVy8fZ1ydRQfZePthTSmQW
 kf/fPqhNye3DRChlJHubyP65OCmR+GJ75MbKLGo=
X-Developer-Key: i=mani@kernel.org; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for mani@kernel.org/default with auth_id=787
Received-SPF: pass client-ip=172.234.252.31; envelope-from=mani@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

Document the PCIe Endpoint Controller (pcie-ep-ctrl) and the Endpoint
Function (pcie-ep-generic), including how they share a single guest
address space.

The documentation walks through the QEMU invocation and the configfs
bring-up of an Endpoint Function. It also covers the kernel
configuration needed for a single guest to act as both the Endpoint
Controller and the PCI host that enumerates the Function. The current
limitations are listed at the end.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 MAINTAINERS                      |   5 ++
 docs/system/device-emulation.rst |   1 +
 docs/system/devices/pcie-ep.rst  | 141 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 147 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..87921e7dba 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2315,6 +2315,11 @@ F: docs/pci*
 F: docs/specs/*pci*
 F: docs/system/sriov.rst
 
+PCIe Endpoint Emulation
+M: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
+S: Maintained
+F: docs/system/devices/pcie-ep.rst
+
 ARM PCI Hotplug
 M: Gustavo Romero <gromero@redhat.com>
 L: qemu-arm@nongnu.org
diff --git a/docs/system/device-emulation.rst b/docs/system/device-emulation.rst
index a7d247a270..08053bd2cf 100644
--- a/docs/system/device-emulation.rst
+++ b/docs/system/device-emulation.rst
@@ -95,6 +95,7 @@ Emulated Devices
    devices/keyboard.rst
    devices/net.rst
    devices/nvme.rst
+   devices/pcie-ep.rst
    devices/scsi/index.rst
    devices/ufs.rst
    devices/usb-u2f.rst
diff --git a/docs/system/devices/pcie-ep.rst b/docs/system/devices/pcie-ep.rst
new file mode 100644
index 0000000000..1f1c87e47b
--- /dev/null
+++ b/docs/system/devices/pcie-ep.rst
@@ -0,0 +1,141 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+PCIe Endpoint Emulation
+-----------------------
+
+QEMU can emulate a PCIe Endpoint Controller (EPC) that works with the
+Linux PCI Endpoint framework (``drivers/pci/endpoint/``). This allows
+running a Linux Endpoint Function driver, such as ``pci-epf-test``, and
+exercising it against the matching host-side PCI driver.
+
+Everything runs inside a single QEMU instance. One guest kernel acts as
+both sides. It drives the Endpoint Controller through the
+``pci-ep-generic`` platform driver and, when the Link comes up, it
+enumerates the resulting Function as a PCI host. Because there is only
+one guest, both sides share a single physical address space, so the
+Endpoint BARs and the outbound DMA window are plain aliases of guest RAM
+with no copying and no inter-process communication.
+
+Two devices cooperate:
+
+``pcie-ep-ctrl``
+   A SysBus device on the ``virt`` machine's platform bus that exposes an
+   MMIO based Endpoint Controller (EPC) controlled by the ``pci-ep-generic``
+   Linux EPC driver. The guest configures Endpoint Functions via configfs
+   and triggers operations (set_bar, raise_irq, map_addr, and so on)
+   through register writes. When the Link is brought up, the controller
+   creates a ``pcie-ep-generic`` Function and hotplugs it onto a Root Port.
+
+``pcie-ep-generic``
+   The PCI Endpoint Function. It is created programmatically by
+   ``pcie-ep-ctrl`` and cannot be instantiated with ``-device``. Its PCI
+   identity, BAR layout and interrupt capabilities come from the register
+   file the EPC driver programmed. Each BAR aliases guest RAM at the
+   address the controller was told to use, so the host and the Function
+   share the same memory.
+
+Architecture
+^^^^^^^^^^^^
+
+::
+
+   +------------------------- one QEMU / one kernel -------------------------+
+   |                                                                         |
+   |   EPF driver (pci-epf-test)              Host driver (pci-endpoint-test)|
+   |          |                                        ^                     |
+   |          | configfs                               | /dev/              |
+   |          v                                        |                     |
+   |   EPC driver (pci-ep-generic)              PCIe subsystem (pciehp)      |
+   |          |                                        ^                     |
+   |          | MMIO                                   | enumerate/hotplug   |
+   |          v                                        |                     |
+   |   +----------------+   create + hotplug   +---------------------+       |
+   |   |  pcie-ep-ctrl  |--------------------->|   pcie-ep-generic   |       |
+   |   +----------------+                      |   (on Root Port)    |       |
+   |          |                                +---------------------+       |
+   |          | alias                                   | alias              |
+   |          v                                         v                    |
+   |   +-------------------------------------------------------------+       |
+   |   |               guest RAM (single address space)              |       |
+   |   |   outbound DMA window aliases  +  Endpoint BAR backing       |      |
+   |   +-------------------------------------------------------------+       |
+   +-------------------------------------------------------------------------+
+
+Outbound maps add an alias of the target RAM into the controller's
+outbound window at the offset the driver chose, and unmaps remove it.
+Endpoint BAR accesses reach the same RAM the Function was given for its
+BAR backing buffers. No data is copied and no synchronization points are
+needed, because both sides address the same memory.
+
+Usage
+^^^^^
+
+A single invocation instantiates a Root Port and the Endpoint
+Controller, pointing the controller at the Root Port with ``target-bus``:
+
+.. parsed-literal::
+
+   |qemu_system_aarch64| -machine virt -cpu cortex-a57 -m 1G \\
+       -kernel Image -initrd rootfs.cpio.gz \\
+       -device pcie-root-port,id=rp0,bus=pcie.0,chassis=1,slot=1,hotplug=on \\
+       -device pcie-ep-ctrl,target-bus=rp0 \\
+       -append "console=ttyAMA0"
+
+pcie-ep-ctrl properties
+^^^^^^^^^^^^^^^^^^^^^^^^
+
+``target-bus=ID``
+   Device ID of the PCIe Root Port the Endpoint Function is hotplugged
+   onto when the Link comes up. Required.
+
+``outbound-size=SIZE``
+   Size of the outbound DMA window (default 16 MiB).
+
+Guest configuration
+^^^^^^^^^^^^^^^^^^^^
+
+Configure the Endpoint Function via configfs (using ``pci-epf-test`` as an
+example):
+
+.. code-block:: sh
+
+   mount -t configfs configfs /sys/kernel/config
+   # The controller directory is named after the address the platform bus
+   # assigned to the device; discover it rather than hardcoding:
+   ctrl=$(ls /sys/kernel/config/pci_ep/controllers/ | head -n 1)
+   mkdir /sys/kernel/config/pci_ep/functions/pci_epf_test/func0
+   echo 0x104c > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/vendorid
+   echo 0xb00d > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/deviceid
+   echo 1 > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/msi_interrupts
+   ln -s /sys/kernel/config/pci_ep/functions/pci_epf_test/func0 \
+       /sys/kernel/config/pci_ep/controllers/$ctrl/
+   echo 1 > /sys/kernel/config/pci_ep/controllers/$ctrl/start
+
+The ``start`` write brings the Link up and triggers the hotplug. The same
+kernel then enumerates the Endpoint on the Root Port as a standard PCI
+device, which the host driver binds to.
+
+Kernel requirements
+^^^^^^^^^^^^^^^^^^^^
+
+The single guest kernel needs both the Endpoint and the host support:
+
+- ``CONFIG_PCI_ENDPOINT=y``
+- ``CONFIG_PCI_EP_GENERIC=y`` (the ``pci-ep-generic`` platform driver)
+- EPF driver for your use case (e.g. ``CONFIG_PCI_EPF_TEST=y``)
+- Host driver matching the EPF's vendor/device ID (e.g.
+  ``CONFIG_PCI_ENDPOINT_TEST=y`` for ``pci-epf-test``)
+- PCIe hotplug (``pciehp``) so the enumerated Endpoint appears at runtime
+
+Limitations
+^^^^^^^^^^^
+
+- No DMA engine emulation. Transfers use the CPU, so the Endpoint
+  framework's DMA-backed tests do not complete.
+- Legacy INTx delivery is not routed on ARM ``virt``. Use MSI.
+- MSI-X is not implemented, so the controller does not advertise it and
+  the Endpoint framework will not offer it to a Function.
+- The doorbell path is not implemented.
+- Migration is not supported, as the controller mirrors Endpoint state
+  built at runtime.
+- Currently wired only for the ARM ``virt`` machine.

-- 
2.53.0



