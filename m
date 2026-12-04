Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CB8606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=eS3XxLhP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPoj-0007wH-3Y; Fri, 04 Dec 2026 04:43:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xZPoh-0007vT-9B
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:42:59 -0500
Received: from smtpout10.mo536.mail-out.ovh.net ([51.210.91.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>) id 1xZPod-00058X-WB
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:42:59 -0500
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net [79.137.60.226])
 by mo536.mail-out.ovh.net (Postfix) with ESMTPS id 4jgmkg6517z88Kn;
 Fri,  4 Dec 2026 09:42:51 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net. [127.0.0.1])
 by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jamin_lin@aspeedtech.com>; Fri,  4 Dec 2026 09:42:51 +0000 (UTC)
Received: from mta6.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.113.125])
 by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jgmkg5KbBz45wj; Fri,  4 Dec 2026 09:42:51 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.2])
 (Authenticated sender: clg@kaod.org)
 by mta6.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 3C35B1B42BC3;
 Fri,  4 Dec 2026 09:42:51 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-113S0074669362c-ed14-4875-a529-10d8481d2947,
 B28C945B33D13C9AABB67E0E1C477D3EE4429F37) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <1d44c4d6-aa96-40b1-bb17-0fd66123e43d@kaod.org>
Date: Fri, 4 Dec 2026 10:42:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/3] hw/usb/hcd-ehci-pci-aspeed: Add the AST2700 PCIe
 EHCI
To: Jamin Lin <jamin_lin@aspeedtech.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Kane Chen <kane_chen@aspeedtech.com>,
 "open list:ASPEED BMCs" <qemu-arm@nongnu.org>,
 "open list:All patches CC here" <qemu-devel@nongnu.org>
Cc: Troy Lee <troy_lee@aspeedtech.com>
References: <20261125031225.3810653-1-jamin_lin@aspeedtech.com>
 <20261125031225.3810653-4-jamin_lin@aspeedtech.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261125031225.3810653-4-jamin_lin@aspeedtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 10023605399669615627
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFXXEqnr5VRShwKJJSgkc4MxIF8fOD4q6RT+49i6B3QiHg4V3dyMfCryW4ArqyQVu8g+bRK3+LjGV2Fo19e/YSCFGOZR+nsfcumTrJNgLoMMt053Hwm9EhsFmdC9yipgVwng5o7QAcW2Wy7sy4C2Z+C5uEIqEgk4AF/WTPdEnst8/5lvF1+3KIRDIKn4KErH+zE2omtrdOTqAF0bBnZ7ebksGy4ksQyJL2a085LGecqdSZtpBGMte+jryXsptRil/6rVfngarTRhawVMgzzxsu+l643HKN9pq0coj5ShnjuqlTCicyswjnD9roF958zPDrLZLDgOuVz58I3kmfVaQn4Y8U3itEux0Z/LlYbW0V0fvUiE7v+ZyLAEM1Bap9K6o8NlhCWiKeNYyv68qg2F2CxDPBzTc/lDnnAaiVi4Frdk2t71B0BropKyzsZinpXyZFM7h7CYg7j2saA6wjha5C5nchs2tC/HBXPz8L/PSblbMJQ1hDn/y6tb59P1dP7LdoRDpt7PB4N/wRkl6quHvVq1a6VJNhCJ9wMy6VtX0oYk1wAS5WBVaBkVKeCVxBr3jP8wBRhbpi6eGlPHhslLzzzFpUSDd6lAcMsOZ2QcgohFNNeBGnSPVzV7VvidahaOeHgAYi3Fe7/OmyeGtHf/z38bMw8knK6ZgYUNudo4Y22QA
DKIM-Signature: a=rsa-sha256; bh=kBD9WAERWo8zx8Qgcw4mhF/LQ6xsKjSXqm/PMlA4zU0=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796377372; v=1;
 b=eS3XxLhP6unHPOkovK5dQiJbt7WamVDWLVghFS26vQOYTUP3man6w6fuYo8g7xY3JaqSJeWt
 BY2YSBEalD+fwhm1RMdsXzxwGSBkfl/D3g6MNbVbyGO+ifctAzJQ0lQgSQIpGi1cVfLm3ypEYX2
 1kMWeqKGTOjZHQTEaZaOWEqYIoxLmq4HiOlNIIIEk7Q/lIpTcCh0uHhmHWwUhRx4BSGoPjMx5DA
 6MI0sTClEC4IE1bQZ9BvLJtxJL2+mXLhOpaOCvu2oUOcLTpEx6INqtOgovk0btgu5GvNYFc5uS1
 ao8ZngqnLWyiSZPub0atcypctioJ5vZsf/93Hqj4SjRkw==
Received-SPF: pass client-ip=51.210.91.19; envelope-from=clg@kaod.org;
 helo=smtpout10.mo536.mail-out.ovh.net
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 04:12, Jamin Lin wrote:
> The AST2700 PCIe EHCI (1a03:2603, rev 0x72, subsystem 1a03:2603) has
> an MSI capability at 0x50 and uses INTA. It supports 64-bit
> addressing.
> 
> Add it as a new type, "aspeed-usb-ehci", based on the EHCI PCI device.
> The new type sets the IDs and the interrupt pin, adds the MSI
> capability, and turns on caps-64bit-addr by default.
> 
> The guest decides whether to use MSI. If MSI is on, the device sends
> an MSI each time the EHCI raises an interrupt. If MSI is off, the
> device uses INTA. If the board has no MSI support, the device uses
> INTA only.
> 
> Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>
> ---
>   hw/usb/hcd-ehci-pci-aspeed.c | 118 +++++++++++++++++++++++++++++++++++
>   hw/usb/meson.build           |   3 +-
>   2 files changed, 120 insertions(+), 1 deletion(-)
>   create mode 100644 hw/usb/hcd-ehci-pci-aspeed.c
> 
> diff --git a/hw/usb/hcd-ehci-pci-aspeed.c b/hw/usb/hcd-ehci-pci-aspeed.c
> new file mode 100644
> index 0000000000..e18fc047b5
> --- /dev/null
> +++ b/hw/usb/hcd-ehci-pci-aspeed.c
> @@ -0,0 +1,118 @@
> +/*
> + * ASPEED PCIe EHCI
> + *
> + * Copyright (c) 2026 ASPEED Technology Inc.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "hw/core/irq.h"
> +#include "hw/core/qdev-properties.h"
> +#include "hw/pci/msi.h"
> +#include "hw/usb/hcd-ehci.h"
> +
> +#define TYPE_ASPEED_EHCI_PCI "aspeed-usb-ehci"
> +OBJECT_DECLARE_TYPE(AspeedEHCIPCIState, AspeedEHCIPCIClass, ASPEED_EHCI_PCI)
> +
> +struct AspeedEHCIPCIState {
> +    EHCIPCIState parent_obj;
> +};
> +
> +struct AspeedEHCIPCIClass {
> +    PCIDeviceClass parent_class;
> +
> +    void (*parent_realize)(PCIDevice *dev, Error **errp);
> +    PCIUnregisterFunc *parent_exit;
> +};
> +
> +#define ASPEED_EHCI_PCI_MSI_CAP 0x50
> +
> +/* The EHCI core calls this function when its interrupt changes. */
> +static void aspeed_ehci_pci_set_irq(void *opaque, int n, int level)
> +{
> +    PCIDevice *dev = opaque;
> +
> +    /* MSI */
> +    if (msi_enabled(dev)) {
> +        if (level) {
> +            msi_notify(dev, 0);
> +        }
> +        return;
> +    }
> +
> +    /* INTx */
> +    pci_set_irq(dev, level);
> +}
> +
> +static void aspeed_ehci_pci_init(Object *obj)
> +{
> +    qdev_prop_set_bit(DEVICE(obj), "caps-64bit-addr", true);
> +}
> +
> +static void aspeed_ehci_pci_realize(PCIDevice *dev, Error **errp)
> +{
> +    AspeedEHCIPCIClass *ac = ASPEED_EHCI_PCI_GET_CLASS(dev);
> +    AspeedEHCIPCIState *s = ASPEED_EHCI_PCI(dev);
> +    EHCIState *ehci = &s->parent_obj.ehci;
> +    Error *err = NULL;
> +    int ret;
> +
> +    ac->parent_realize(dev, &err);
> +    if (err) {
> +        error_propagate(errp, err);
> +        return;
> +    }
> +
> +    /*
> +     * INTx uses INTA. Send the EHCI interrupt to
> +     * aspeed_ehci_pci_set_irq(), which picks MSI or INTx.
> +     */
> +    pci_set_byte(&dev->config[PCI_INTERRUPT_PIN], 1);
> +    qemu_free_irq(ehci->irq);
> +    ehci->irq = qemu_allocate_irq(aspeed_ehci_pci_set_irq, dev, 0);
> +
> +    /* If the board has no MSI, use INTx only. */
> +    ret = msi_init(dev, ASPEED_EHCI_PCI_MSI_CAP, 1, true, false, NULL);
> +    assert(!ret || ret == -ENOTSUP);

OK. This looks like the current idiom.

> +}
> +
> +static void aspeed_ehci_pci_exit(PCIDevice *dev)
> +{
> +    AspeedEHCIPCIClass *ac = ASPEED_EHCI_PCI_GET_CLASS(dev);
> +
> +    msi_uninit(dev);
> +    ac->parent_exit(dev);
> +}
> +
> +static void aspeed_ehci_pci_class_init(ObjectClass *klass, const void *data)
> +{
> +    AspeedEHCIPCIClass *ac = ASPEED_EHCI_PCI_CLASS(klass);
> +    PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
> +    DeviceClass *dc = DEVICE_CLASS(klass);
> +
> +    ac->parent_realize = k->realize;
> +    ac->parent_exit = k->exit;
> +    k->realize = aspeed_ehci_pci_realize;
> +    k->exit = aspeed_ehci_pci_exit;
> +    k->vendor_id = PCI_VENDOR_ID_ASPEED;
> +    k->device_id = 0x2603;
> +    k->revision = 0x72;
> +    k->subsystem_vendor_id = PCI_VENDOR_ID_ASPEED;
> +    k->subsystem_id = 0x2603;
> +    set_bit(DEVICE_CATEGORY_USB, dc->categories);
> +}
> +
> +static const TypeInfo aspeed_ehci_pci_types[] = {
> +    {
> +        .name          = TYPE_ASPEED_EHCI_PCI,
> +        .parent        = TYPE_PCI_EHCI,
> +        .instance_size = sizeof(AspeedEHCIPCIState),
> +        .instance_init = aspeed_ehci_pci_init,
> +        .class_size    = sizeof(AspeedEHCIPCIClass),
> +        .class_init    = aspeed_ehci_pci_class_init,
> +    },
> +};
> +
> +DEFINE_TYPES(aspeed_ehci_pci_types)
> diff --git a/hw/usb/meson.build b/hw/usb/meson.build
> index 240c5344b7..9e09310d1a 100644
> --- a/hw/usb/meson.build
> +++ b/hw/usb/meson.build
> @@ -18,7 +18,8 @@ system_ss.add(when: 'CONFIG_USB_OHCI', if_true: files('hcd-ohci.c'))
>   system_ss.add(when: 'CONFIG_USB_OHCI_PCI', if_true: files('hcd-ohci-pci.c'))
>   system_ss.add(when: 'CONFIG_USB_OHCI_SYSBUS', if_true: files('hcd-ohci-sysbus.c'))
>   system_ss.add(when: 'CONFIG_USB_EHCI', if_true: files('hcd-ehci.c'))
> -system_ss.add(when: 'CONFIG_USB_EHCI_PCI', if_true: files('hcd-ehci-pci.c'))
> +system_ss.add(when: 'CONFIG_USB_EHCI_PCI', if_true: files('hcd-ehci-pci.c',
> +                                                          'hcd-ehci-pci-aspeed.c'))


I think instead we should introduce a new USB_EHCI_PCI_ASPEED config
selected by ASPEED_SOC.

Thanks,

C.



>   system_ss.add(when: 'CONFIG_USB_EHCI_SYSBUS', if_true: files('hcd-ehci-sysbus.c'))
>   system_ss.add(when: 'CONFIG_USB_XHCI', if_true: files('hcd-xhci.c'))
>   system_ss.add(when: 'CONFIG_USB_XHCI_PCI', if_true: files('hcd-xhci-pci.c'))


