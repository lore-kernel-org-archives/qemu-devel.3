Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9096606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 09:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJyPjsk2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfDF0-0007A0-Ex; Sun, 20 Dec 2026 04:30:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xfDEw-000785-Vy; Sun, 20 Dec 2026 04:30:03 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xfDEu-0000zk-9l; Sun, 20 Dec 2026 04:30:02 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6DC4941A26;
 Sun, 20 Dec 2026 09:29:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0650E1F000D9;
 Sun, 20 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797758996;
 bh=s2r4x76vg4V8MmMHe7cJ9y+xTUxEcMGM9pAB0izEwTY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fJyPjsk26BTPdu8xkBoGFxHNoRbsz5upAFtOv7eEgY34xuaKFqNpgv+tb1Aw9YdC7
 tB5aE2xx04z6naLyFNAemlSpJNpCsfln86KoheaJEYsUnhAeEb3+VZSO4UR2BnA8G7
 bDvHZgRpphNrqPQ8BeupNaN7sM+4XFk8cgXGGf3XvYH6FeJVfJiZY0q9ZBfczXMj67
 ldEVjZKKE2YI7jgxesjo0evCqYJZnKV1mDRqUiHoCFphLHGJ0d1T5nlZ0exiRNkIFs
 ucHrErDjRQeJ173lvNdRy7mj040vNfHc+Fjx4YPXBYDNyF/wqyN4LAD32ProTY2TUz
 w7gOqkE/SEZ6w==
Date: Sun, 20 Dec 2026 14:59:44 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Subject: Re: [PATCH v2 1/5] docs/system/devices: Add PCIe Endpoint emulation
 documentation
Message-ID: <ayef6HoIe_0UkWFx@debian>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-1-ce3b3a393e7f@kernel.org>
 <4945f3d0-163a-485a-9873-3b81227d6a03@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4945f3d0-163a-485a-9873-3b81227d6a03@oss.qualcomm.com>
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=mani@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:44:50PM -0800, Pierrick Bouvier wrote:
> On 12/4/2026 5:02 AM, Manivannan Sadhasivam wrote:
> > From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> > 
> > Document the PCIe Endpoint Controller (pcie-ep-ctrl) and the Endpoint
> > Function (pcie-ep-generic), including how they share a single guest
> > address space.
> > 
> > The documentation walks through the QEMU invocation and the configfs
> > bring-up of an Endpoint Function. It also covers the kernel
> > configuration needed for a single guest to act as both the Endpoint
> > Controller and the PCI host that enumerates the Function. The current
> > limitations are listed at the end.
> > 
> > Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> > ---
> >  MAINTAINERS                      |   5 ++
> >  docs/system/device-emulation.rst |   1 +
> >  docs/system/devices/pcie-ep.rst  | 141 +++++++++++++++++++++++++++++++++++++++
> >  3 files changed, 147 insertions(+)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index ad9dfc4389..87921e7dba 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -2315,6 +2315,11 @@ F: docs/pci*
> >  F: docs/specs/*pci*
> >  F: docs/system/sriov.rst
> >  
> > +PCIe Endpoint Emulation
> > +M: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> > +S: Maintained
> > +F: docs/system/devices/pcie-ep.rst
> > +
> >  ARM PCI Hotplug
> >  M: Gustavo Romero <gromero@redhat.com>
> >  L: qemu-arm@nongnu.org
> > diff --git a/docs/system/device-emulation.rst b/docs/system/device-emulation.rst
> > index a7d247a270..08053bd2cf 100644
> > --- a/docs/system/device-emulation.rst
> > +++ b/docs/system/device-emulation.rst
> > @@ -95,6 +95,7 @@ Emulated Devices
> >     devices/keyboard.rst
> >     devices/net.rst
> >     devices/nvme.rst
> > +   devices/pcie-ep.rst
> >     devices/scsi/index.rst
> >     devices/ufs.rst
> >     devices/usb-u2f.rst
> > diff --git a/docs/system/devices/pcie-ep.rst b/docs/system/devices/pcie-ep.rst
> > new file mode 100644
> > index 0000000000..1f1c87e47b
> > --- /dev/null
> > +++ b/docs/system/devices/pcie-ep.rst
> > @@ -0,0 +1,141 @@
> > +.. SPDX-License-Identifier: GPL-2.0-or-later
> > +
> > +PCIe Endpoint Emulation
> > +-----------------------
> > +
> > +QEMU can emulate a PCIe Endpoint Controller (EPC) that works with the
> > +Linux PCI Endpoint framework (``drivers/pci/endpoint/``). This allows
> > +running a Linux Endpoint Function driver, such as ``pci-epf-test``, and
> > +exercising it against the matching host-side PCI driver.
> > +
> > +Everything runs inside a single QEMU instance. One guest kernel acts as
> > +both sides. It drives the Endpoint Controller through the
> > +``pci-ep-generic`` platform driver and, when the Link comes up, it
> > +enumerates the resulting Function as a PCI host. Because there is only
> > +one guest, both sides share a single physical address space, so the
> > +Endpoint BARs and the outbound DMA window are plain aliases of guest RAM
> > +with no copying and no inter-process communication.
> > +
> > +Two devices cooperate:
> > +
> > +``pcie-ep-ctrl``
> > +   A SysBus device on the ``virt`` machine's platform bus that exposes an
> > +   MMIO based Endpoint Controller (EPC) controlled by the ``pci-ep-generic``
> > +   Linux EPC driver. The guest configures Endpoint Functions via configfs
> > +   and triggers operations (set_bar, raise_irq, map_addr, and so on)
> > +   through register writes. When the Link is brought up, the controller
> > +   creates a ``pcie-ep-generic`` Function and hotplugs it onto a Root Port.
> > +
> > +``pcie-ep-generic``
> > +   The PCI Endpoint Function. It is created programmatically by
> > +   ``pcie-ep-ctrl`` and cannot be instantiated with ``-device``. Its PCI
> > +   identity, BAR layout and interrupt capabilities come from the register
> > +   file the EPC driver programmed. Each BAR aliases guest RAM at the
> > +   address the controller was told to use, so the host and the Function
> > +   share the same memory.
> > +
> > +Architecture
> > +^^^^^^^^^^^^
> > +
> > +::
> > +
> > +   +------------------------- one QEMU / one kernel -------------------------+
> > +   |                                                                         |
> > +   |   EPF driver (pci-epf-test)              Host driver (pci-endpoint-test)|
> > +   |          |                                        ^                     |
> > +   |          | configfs                               | /dev/              |
> > +   |          v                                        |                     |
> > +   |   EPC driver (pci-ep-generic)              PCIe subsystem (pciehp)      |
> > +   |          |                                        ^                     |
> > +   |          | MMIO                                   | enumerate/hotplug   |
> > +   |          v                                        |                     |
> > +   |   +----------------+   create + hotplug   +---------------------+       |
> > +   |   |  pcie-ep-ctrl  |--------------------->|   pcie-ep-generic   |       |
> > +   |   +----------------+                      |   (on Root Port)    |       |
> > +   |          |                                +---------------------+       |
> > +   |          | alias                                   | alias              |
> > +   |          v                                         v                    |
> > +   |   +-------------------------------------------------------------+       |
> > +   |   |               guest RAM (single address space)              |       |
> > +   |   |   outbound DMA window aliases  +  Endpoint BAR backing       |      |
> > +   |   +-------------------------------------------------------------+       |
> > +   +-------------------------------------------------------------------------+
> > +
> > +Outbound maps add an alias of the target RAM into the controller's
> > +outbound window at the offset the driver chose, and unmaps remove it.
> > +Endpoint BAR accesses reach the same RAM the Function was given for its
> > +BAR backing buffers. No data is copied and no synchronization points are
> > +needed, because both sides address the same memory.
> > +
> > +Usage
> > +^^^^^
> > +
> > +A single invocation instantiates a Root Port and the Endpoint
> > +Controller, pointing the controller at the Root Port with ``target-bus``:
> > +
> > +.. parsed-literal::
> > +
> > +   |qemu_system_aarch64| -machine virt -cpu cortex-a57 -m 1G \\
> > +       -kernel Image -initrd rootfs.cpio.gz \\
> > +       -device pcie-root-port,id=rp0,bus=pcie.0,chassis=1,slot=1,hotplug=on \\
> > +       -device pcie-ep-ctrl,target-bus=rp0 \\
> > +       -append "console=ttyAMA0"
> > +
> 
> Doc fails to build:
> 
> /home/runner/work/qemu-ci/qemu-ci/docs/system/devices/pcie-ep.rst:78:
> ERROR: Undefined substitution referenced: "qemu_system_aarch64". [docutils]
> 
> Just use qemu-system-aarch64 (without | |) instead.
> 

Okay sure.

> > +pcie-ep-ctrl properties
> > +^^^^^^^^^^^^^^^^^^^^^^^^
> > +
> > +``target-bus=ID``
> > +   Device ID of the PCIe Root Port the Endpoint Function is hotplugged
> > +   onto when the Link comes up. Required.
> > +
> > +``outbound-size=SIZE``
> > +   Size of the outbound DMA window (default 16 MiB).
> > +
> > +Guest configuration
> > +^^^^^^^^^^^^^^^^^^^^
> > +
> > +Configure the Endpoint Function via configfs (using ``pci-epf-test`` as an
> > +example):
> > +
> > +.. code-block:: sh
> > +
> > +   mount -t configfs configfs /sys/kernel/config
> > +   # The controller directory is named after the address the platform bus
> > +   # assigned to the device; discover it rather than hardcoding:
> > +   ctrl=$(ls /sys/kernel/config/pci_ep/controllers/ | head -n 1)
> > +   mkdir /sys/kernel/config/pci_ep/functions/pci_epf_test/func0
> > +   echo 0x104c > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/vendorid
> > +   echo 0xb00d > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/deviceid
> > +   echo 1 > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/msi_interrupts
> > +   ln -s /sys/kernel/config/pci_ep/functions/pci_epf_test/func0 \
> > +       /sys/kernel/config/pci_ep/controllers/$ctrl/
> > +   echo 1 > /sys/kernel/config/pci_ep/controllers/$ctrl/start
> > +
> > +The ``start`` write brings the Link up and triggers the hotplug. The same
> > +kernel then enumerates the Endpoint on the Root Port as a standard PCI
> > +device, which the host driver binds to.
> > +
> > +Kernel requirements
> > +^^^^^^^^^^^^^^^^^^^^
> > +
> > +The single guest kernel needs both the Endpoint and the host support:
> > +
> > +- ``CONFIG_PCI_ENDPOINT=y``
> > +- ``CONFIG_PCI_EP_GENERIC=y`` (the ``pci-ep-generic`` platform driver)
> > +- EPF driver for your use case (e.g. ``CONFIG_PCI_EPF_TEST=y``)
> > +- Host driver matching the EPF's vendor/device ID (e.g.
> > +  ``CONFIG_PCI_ENDPOINT_TEST=y`` for ``pci-epf-test``)
> > +- PCIe hotplug (``pciehp``) so the enumerated Endpoint appears at runtime
> > +
> > +Limitations
> > +^^^^^^^^^^^
> > +
> > +- No DMA engine emulation. Transfers use the CPU, so the Endpoint
> > +  framework's DMA-backed tests do not complete.
> > +- Legacy INTx delivery is not routed on ARM ``virt``. Use MSI.
> > +- MSI-X is not implemented, so the controller does not advertise it and
> > +  the Endpoint framework will not offer it to a Function.
> > +- The doorbell path is not implemented.
> > +- Migration is not supported, as the controller mirrors Endpoint state
> > +  built at runtime.
> > +- Currently wired only for the ARM ``virt`` machine.
> > 
> 
> For the rest, it looks good to me.
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> 
> Also, I reproduced and tested the full setup from those instructions and
> kernel linked in cover letter, it works well.
> Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> 

Thanks!

- Mani

-- 
மணிவண்ணன் சதாசிவம்

