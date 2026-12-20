Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72AB606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRcGzUc3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfGvX-0006eX-Ve; Sun, 20 Dec 2026 08:26:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xfGvW-0006dm-5i; Sun, 20 Dec 2026 08:26:14 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xfGvQ-0004vO-Hw; Sun, 20 Dec 2026 08:26:12 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 99BE6432B1;
 Sun, 20 Dec 2026 13:26:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013F71F000D9;
 Sun, 20 Dec 2026 13:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797773165;
 bh=BinIY6zsKGM2+eNUde04S+/lHMHjZ9Wg7JBjRofZteA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=PRcGzUc3t8mMb9QstMOHRW3vFgbbnNQswZ380J2wM8AedRf6sCTpT1YDsg5JuDeVG
 kPM0DW2Tu2b1j5B58Tj+RFRILbxz0KK/+lZxHLQQ1Ki0RJomyGhc7xQ7WZulJ/o5hJ
 geev+gp3wZ8U86UrUbZDqqJfch/FsNRoloPepQMaVuxGU4iARZ1aKdkOIJ0c3eQiI0
 1HnFdSoxBqAoSccxGv5i2UyksPjpXVg8oxW7nn4IVHsXbfbxGRrhs/8V4JdpvWpAwN
 F1p4mrDwZKsesjN4hQeLqTvEQ9jQ3r68IdPys9lnNEX0W8qrVeE0Kc0aAbrSZwsR1A
 e2ERf7bHPPicg==
Date: Sun, 20 Dec 2026 18:55:58 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Subject: Re: [PATCH v2 2/5] hw/pci: Add PCIe Endpoint Function device
 (pcie-ep-generic)
Message-ID: <ayfUS-sRpd_bWHrQ@debian>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-2-ce3b3a393e7f@kernel.org>
 <2f6350e4-cee3-40e2-8c48-0ecca4a6a9e3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2f6350e4-cee3-40e2-8c48-0ecca4a6a9e3@oss.qualcomm.com>
Received-SPF: pass client-ip=172.234.252.31; envelope-from=mani@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:32:33PM -0800, Pierrick Bouvier wrote:
> On 12/4/2026 5:02 AM, Manivannan Sadhasivam wrote:
> > From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> > 
> > Add the PCIe Endpoint Function device driven by the pcie-ep-ctrl
> > Endpoint Controller.
> > 
> > The device is created programmatically by the controller and hotplugged
> > onto a PCIe Root Port when the Link comes up. It is not instantiable
> > with -device.
> > 
> > Its PCI identity, BAR layout and interrupt capabilities all come from
> > the controller, which programs them from the register writes issued by
> > the pci-ep-generic Linux EPC driver.
> > 
> > Each enabled BAR is a memory region alias onto guest RAM at the address
> > the controller was given. This way, the Endpoint Function and the host
> > share the same backing memory without any copying.
> > 
> > Interrupts raised by the controller are delivered to the host through
> > msi_notify(), msix_notify() or a legacy INTx toggle.
> >
> 
> From cover letter, and code, msix is not implemented. Is the commit
> message incorrect?
> 

Yes, indeed. This seems outdated. Will fix it.

> > Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> > ---
> >  MAINTAINERS                      |   2 +
> >  hw/pci/Kconfig                   |   4 +
> >  hw/pci/meson.build               |   1 +
> >  hw/pci/pcie-ep-generic.c         | 236 +++++++++++++++++++++++++++++++++++++++
> >  include/hw/pci/pcie-ep-generic.h |  64 +++++++++++
> >  5 files changed, 307 insertions(+)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 87921e7dba..106319f72d 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -2319,6 +2319,8 @@ PCIe Endpoint Emulation
> >  M: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> >  S: Maintained
> >  F: docs/system/devices/pcie-ep.rst
> > +F: hw/pci/pcie-ep-generic.c
> > +F: include/hw/pci/pcie-ep-generic.h
> >  
> >  ARM PCI Hotplug
> >  M: Gustavo Romero <gromero@redhat.com>
> > diff --git a/hw/pci/Kconfig b/hw/pci/Kconfig
> > index fe70902cd8..c5719ec937 100644
> > --- a/hw/pci/Kconfig
> > +++ b/hw/pci/Kconfig
> > @@ -11,6 +11,10 @@ config PCI_DEVICES
> >  config PCIE_DEVICES
> >      bool
> >  
> > +config PCIE_EP_GENERIC
> > +    bool
> > +    select PCI_EXPRESS
> > +
> 
> PCIE_EP_GENERIC is enabled in next commit, maybe reorder commits to add
> Endpoint after controller (or keep both PCIE_EP_* KConfig separate and
> enabled in hw/arm/Kconfig at the end) ?
> 

Ack.

> >  config MSI_NONBROKEN
> >      # selected by interrupt controllers that do not support MSI,
> >      # or support it and have a good implementation. See commit
> > diff --git a/hw/pci/meson.build b/hw/pci/meson.build
> > index 984c7327e5..c6b9f2e2a2 100644
> > --- a/hw/pci/meson.build
> > +++ b/hw/pci/meson.build
> > @@ -19,6 +19,7 @@ endif
> >  pci_ss.add(files('pcie.c', 'pcie_aer.c'))
> >  pci_ss.add(files('pcie_doe.c'))
> >  system_ss.add(when: 'CONFIG_PCI_EXPRESS', if_true: files('pcie_port.c', 'pcie_host.c'))
> > +system_ss.add(when: 'CONFIG_PCIE_EP_GENERIC', if_true: files('pcie-ep-generic.c'))
> >  system_ss.add_all(when: 'CONFIG_PCI', if_true: pci_ss)
> >  
> >  stub_ss.add(files('pci-stub.c'))
> > diff --git a/hw/pci/pcie-ep-generic.c b/hw/pci/pcie-ep-generic.c
> > new file mode 100644
> > index 0000000000..cc7afb0a88
> > --- /dev/null
> > +++ b/hw/pci/pcie-ep-generic.c
> > @@ -0,0 +1,236 @@
> > +/*
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + *
> > + * PCIe Endpoint Function device (pcie-ep-generic).
> > + *
> > + * Created programmatically by pcie-ep-ctrl and hotplugged onto a PCIe Root
> > + * Port when the EP driver brings the Link up. Its PCI identity, BAR layout
> > + * and interrupt capabilities come from a PCIeEPConfig handed over
> > + * before realize. Because it is realised after machine initialisation,
> > + * dev->hotplugged is true and pcie_cap_slot_plug_cb() fires the PDC interrupt
> > + * so pciehp on the RC guest enumerates it.
> > + *
> > + * Each BAR aliases normal guest RAM at the address the Endpoint Controller
> > + * programmed (the Function's dma_alloc_coherent buffer), so the RC host and
> > + * the Endpoint Function share one address space with no copying. The BAR is
> > + * a small container holding a low-priority RAM alias, so a capability that
> > + * owns part of a BAR can overlay its own subregions on top.
> > + */
> > +
> > +#include "qemu/osdep.h"
> > +#include "qapi/error.h"
> > +#include "qemu/log.h"
> > +#include "hw/pci/pci.h"
> > +#include "hw/pci/pci_device.h"
> > +#include "hw/pci/pcie.h"
> > +#include "hw/pci/msi.h"
> > +#include "hw/pci/pcie-ep-generic.h"
> > +#include "system/address-spaces.h"
> > +#include "migration/vmstate.h"
> > +
> > +/* PCIe / MSI capability offsets in the Endpoint's Configuration Space. */
> > +#define EP_PCIE_CAP_OFFSET  0x80
> > +#define EP_MSI_CAP_OFFSET   0x60
> > +
> > +OBJECT_DECLARE_SIMPLE_TYPE(PCIeEPState, PCIE_EP_ENDPOINT)
> > +
> > +struct PCIeEPState {
> > +    PCIDevice parent_obj;
> > +
> > +    PCIeEPConfig cfg;
> > +
> > +    MemoryRegion bar_mr[PCI_STD_NUM_BARS];
> > +    MemoryRegion bar_alias[PCI_STD_NUM_BARS];
> > +};
> > +
> > +void pcie_ep_endpoint_set_config(DeviceState *dev,
> > +                                 const PCIeEPConfig *cfg)
> > +{
> > +    PCIeEPState *ep = PCIE_EP_ENDPOINT(dev);
> > +
> > +    ep->cfg = *cfg;
> > +}
> > +
> > +void pcie_ep_endpoint_raise_irq(DeviceState *dev, uint32_t irq_type,
> > +                                uint32_t irq_num)
> > +{
> > +    PCIDevice *pdev = PCI_DEVICE(dev);
> > +    unsigned nr_vectors;
> > +    unsigned vector;
> > +
> > +    /* The Endpoint framework numbers interrupts from 1 */
> > +    if (!irq_num) {
> > +        qemu_log_mask(LOG_GUEST_ERROR,
> > +                      "pcie-ep-generic: IRQ number 0 is not valid\n");
> > +        return;
> > +    }
> > +    vector = irq_num - 1;
> > +
> > +    switch (irq_type) {
> > +    case PCIE_EP_IRQ_INTX:
> > +        pci_set_irq(pdev, 1);
> > +        pci_set_irq(pdev, 0);
> 
> You mentioned that it's not routed on virt, maybe do not implement and
> advertise support for INTx for now?
> 

Yeah, like commit message, this is also outdated. I'll drop it.

> Could the problem be that the two set_irq are set directly, without
> coming back to host meanwhile?
> 

That's true. Since INTx is a level triggered interrupt, QEMU can't just set and
clear instantaneously. Will implement it properly later if required.

> > +        break;
> > +    case PCIE_EP_IRQ_MSI:
> > +        if (!msi_enabled(pdev)) {
> > +            break;
> > +        }
> > +        nr_vectors = msi_nr_vectors_allocated(pdev);
> > +        if (vector >= nr_vectors) {
> > +            qemu_log_mask(LOG_GUEST_ERROR,
> > +                          "pcie-ep-generic: MSI %u is beyond the %u vectors "
> > +                          "the RC enabled\n", irq_num, nr_vectors);
> > +            break;
> > +        }
> > +        msi_notify(pdev, vector);
> > +        break;
> > +    case PCIE_EP_IRQ_MSIX:
> > +        qemu_log_mask(LOG_UNIMP, "pcie-ep-generic: MSI-X is not implemented\n");
> > +        break;
> > +    default:
> > +        qemu_log_mask(LOG_GUEST_ERROR,
> > +                      "pcie-ep-generic: unknown IRQ type %u\n", irq_type);
> > +        break;
> > +    }
> > +}
> > +
> > +void pcie_ep_endpoint_get_msi_state(DeviceState *dev, PCIeEPMsiState *out)
> > +{
> > +    PCIDevice *pdev = PCI_DEVICE(dev);
> > +
> > +    memset(out, 0, sizeof(*out));
> > +
> > +    if (msi_enabled(pdev) && pdev->msi_cap) {
> > +        uint16_t ctl = pci_get_word(pdev->config + pdev->msi_cap +
> > +                                    PCI_MSI_FLAGS);
> > +        uint8_t mme = (ctl & PCI_MSI_FLAGS_QSIZE) >> 4;
> > +        MSIMessage m = msi_get_message(pdev, 0);
> > +
> > +        out->msi_vectors = 1u << mme;
> > +        out->msi_addr_lo = (uint32_t)m.address;
> > +        out->msi_addr_hi = (uint32_t)(m.address >> 32);
> > +        out->msi_data = m.data;
> > +    }
> > +}
> > +
> > +static void pcie_ep_endpoint_realize(PCIDevice *pdev, Error **errp)
> > +{
> > +    PCIeEPState *ep = PCIE_EP_ENDPOINT(pdev);
> > +    PCIeEPConfig *cfg = &ep->cfg;
> > +    int i;
> > +
> > +    /* Apply PCI identity from the staged Header. */
> > +    pci_config_set_vendor_id(pdev->config, cfg->vendor_id);
> > +    pci_config_set_device_id(pdev->config, cfg->device_id);
> > +    pci_config_set_revision(pdev->config, cfg->rev_id);
> > +    pci_config_set_class(pdev->config, (uint16_t)(cfg->base_class << 8) |
> > +                                                   cfg->sub_class);
> > +    pci_config_set_prog_interface(pdev->config, cfg->progif);
> > +    pci_set_word(pdev->config + PCI_SUBSYSTEM_VENDOR_ID, cfg->subsys_vendor_id);
> > +    pci_set_word(pdev->config + PCI_SUBSYSTEM_ID, cfg->subsys_id);
> > +    pci_config_set_interrupt_pin(pdev->config,
> > +                                 cfg->interrupt_pin ? cfg->interrupt_pin : 1);
> > +
> 
> Check that interrupt_pin is <= 4.
> 

Since INTx is going to be dropped, I'll hardcode it to 0.

> > +    if (pcie_endpoint_cap_init(pdev, EP_PCIE_CAP_OFFSET) < 0) {
> > +        error_setg(errp, "pcie-ep-generic: failed to init PCIe capability");
> > +        return;
> > +    }
> > +
> > +    if (cfg->num_msi > 0) {
> > +        if (msi_init(pdev, EP_MSI_CAP_OFFSET, cfg->num_msi,
> > +                     true, false, errp) < 0) {
> > +            goto err_pcie_cap;
> > +        }
> > +    }
> > +
> > +    /*
> > +     * BARs alias guest RAM at the controller-programmed address. The alias
> > +     * goes into a container at low priority, leaving room for a capability
> > +     * that owns part of a BAR to overlay its own subregions.
> > +     */
> > +    for (i = 0; i < PCI_STD_NUM_BARS; i++) {
> > +        char name[32];
> > +
> > +        if (!cfg->bar[i].enabled || cfg->bar[i].size == 0) {
> > +            continue;
> > +        }
> > +
> > +        snprintf(name, sizeof(name), "pcie-ep-bar%d", i);
> > +        memory_region_init(&ep->bar_mr[i], OBJECT(ep), name, cfg->bar[i].size);
> > +
> > +        snprintf(name, sizeof(name), "pcie-ep-bar%d-ram", i);
> > +        memory_region_init_alias(&ep->bar_alias[i], OBJECT(ep), name,
> > +                                 get_system_memory(), cfg->bar[i].phys,
> > +                                 cfg->bar[i].size);
> 
> The config is accepted without any further check. Even though it's set
> by controller, the endpoint should check it's correct.
> 
> In particular, check that the entire physical region [phys,phys+size[ is
> mapped and in RAM (memory_region_find + memory_region_is_ram).
> 

Ack.

> > +        memory_region_add_subregion_overlap(&ep->bar_mr[i], 0,
> > +                                            &ep->bar_alias[i], -1);
> > +
> > +        pci_register_bar(pdev, i,
> > +                         cfg->bar[i].flags & (PCI_BASE_ADDRESS_MEM_TYPE_64  |
> > +                                              PCI_BASE_ADDRESS_MEM_PREFETCH |
> > +                                              PCI_BASE_ADDRESS_SPACE),
> > +                         &ep->bar_mr[i]);
> > +    }
> 
> 
> 
> > +
> > +    return;
> > +
> > +    /*
> > +     * QEMU does not call ->exit on realize failure, so undo the capabilities
> > +     * here. BAR regions are owned by this object and freed on finalise.
> > +     */
> > +err_pcie_cap:
> > +    pcie_cap_exit(pdev);
> > +}
> > +
> > +static void pcie_ep_endpoint_exit(PCIDevice *pdev)
> > +{
> > +    msi_uninit(pdev);
> > +    pcie_cap_exit(pdev);
> > +}
> > +
> > +/*
> > + * The Endpoint is created programmatically at runtime and mirrors live EP
> > + * state, so it is not migratable.
> > + */
> > +static const VMStateDescription vmstate_pcie_ep_endpoint = {
> > +    .name = "pcie-ep-generic",
> > +    .unmigratable = 1,
> > +};
> > +
> > +static void pcie_ep_endpoint_class_init(ObjectClass *oc, const void *data)
> > +{
> > +    DeviceClass *dc = DEVICE_CLASS(oc);
> > +    PCIDeviceClass *k = PCI_DEVICE_CLASS(oc);
> > +
> > +    k->realize = pcie_ep_endpoint_realize;
> > +    k->exit = pcie_ep_endpoint_exit;
> > +    /* Placeholder identity, overwritten in realize() from staged config */
> > +    k->vendor_id = PCI_VENDOR_ID_REDHAT;
> 
> Probably better to leave this as zero by default.
> 

Ack.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

