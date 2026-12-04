Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE71606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=L36qBUZq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPcL-0003VS-KI; Fri, 04 Dec 2026 04:30:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>)
 id 1xZPcG-0003Ui-T7; Fri, 04 Dec 2026 04:30:09 -0500
Received: from smtpout1.mo2.mail-out.ovh.net ([79.137.123.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@kaod.org>)
 id 1xZPcE-0004sP-VK; Fri, 04 Dec 2026 04:30:08 -0500
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net [79.137.60.226])
 by mo2.mail-out.ovh.net (Postfix) with ESMTPS id 4jgmRt1vgmz4227;
 Fri,  4 Dec 2026 09:30:01 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net. [127.0.0.1])
 by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <jamin_lin@aspeedtech.com>; Fri,  4 Dec 2026 09:30:01 +0000 (UTC)
Received: from mta10.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.113.247])
 by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jgmRs0RTnz45x7;
 Fri,  4 Dec 2026 09:30:01 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.6])
 (Authenticated sender: clg@kaod.org)
 by mta10.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id
 816E21922BB7; Fri,  4 Dec 2026 09:30:00 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-95G0013a4f3a1d-0d1c-4d94-9ce5-62ec936e922b,
 B28C945B33D13C9AABB67E0E1C477D3EE4429F37) smtp.auth=clg@kaod.org
X-OVh-ClientIp: 82.64.250.170
Message-ID: <d3847ff1-6a13-4067-9e2f-7628da06097f@kaod.org>
Date: Fri, 4 Dec 2026 10:29:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/3] hw/usb/hcd-ehci-pci: Use DEFINE_TYPES
To: Jamin Lin <jamin_lin@aspeedtech.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Kane Chen <kane_chen@aspeedtech.com>,
 "open list:ASPEED BMCs" <qemu-arm@nongnu.org>,
 "open list:All patches CC here" <qemu-devel@nongnu.org>
Cc: Troy Lee <troy_lee@aspeedtech.com>
References: <20261125031225.3810653-1-jamin_lin@aspeedtech.com>
 <20261125031225.3810653-3-jamin_lin@aspeedtech.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261125031225.3810653-3-jamin_lin@aspeedtech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 9806869665589210123
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEZ5WsEP9UA+Jo7HvLZt0HgrquPtTM0f1t8BBXwr6rnedH7f1cO46SFHEk0EWHUql3wiAraAzxJt7XjmevKFanM9ot2nlg67pKwBZjKTfy2frAJTSwDsDOEwpTUTReDz4uAXbmZdg9ZrDqByubyS9I2BXSk5Eho5YY+aQBOThngd65kDpFbX7WkFKGHJ4Ax5Z+LZG/1UOK23PcYB1eGiMQbIc2zjF1KJ4pRhRMbI0w9bLfrKOUp1g8FZAQ6M2LLLnWvgkaKHjPN7Wd5usqo/TZE7GWdKsu8+AbH5/Z1ShvWkKFLcJCZeEJHhKhoBWQp3I3Iiq5F0J/SBNILNOaU12/9YqKS2tepmG5H8AKZI95nsYVuEAkKAtsD/iCjp+q1izT9hMBKKvlWyfPjXZR2Hu0vEuSa7lvFP/UzBOEwwvczIN3CRHjttbToLLbR2mvXeVe0vUitt3DgLlbnecwYmOuI+h6cIT09ciFNdHezUZ9ZCPbF4Vu+PAgxKjKUoemf6NWzSSo7Rdn3kuvgHhDQknQJAHUhAzczqnz3fTU6wHAZhhdTg5pTi2EAfONQR2EvU7EwPlkLPV07HFfVfacbvnlc638P8BNX65Ik0IA368TU2uF09faMuB8XRKZaiGCKQiS0DLJfOVXGa6n59piJLq3hvXnVtbx0+GImXiU7ZcmhxQ
DKIM-Signature: a=rsa-sha256; bh=uhB/4qDXK5+WNKknupZYZYuxHGPiewVogkgBMydHkRI=; 
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1796376603; v=1;
 b=L36qBUZq+hLhCBphDfFm3Y8qFiWU3pfte0Eo0m3tpOOykZ+TXm/O2WJHqkQ/IdSgzAX1YsH+
 HljXpYxrpZ8K32cJ2T9ALwqR+Qu4hUPR9fZIBbPzRSK6bJjN65qu7V8/WUGnVW3yHbrw8WTnSQl
 KpJOoDhVJ7oTp6aSWaT3jPtE8v+0R2wboBTXPbyzR1j2wHamXR+s1mXcPpTB/rDtZtPHC+KDZyO
 1Da+nPNP0IueBlAHE6rV3PgSYwiOQJVJ47/o55RJtfuxmiqf1IVZI345Bj3+3k4d0UyxJHiHTlz
 o4eIDqvxqZrD6PxrcHCQfja8BnZhj0rsd3z/JaYp75kSQ==
Received-SPF: pass client-ip=79.137.123.219; envelope-from=clg@kaod.org;
 helo=smtpout1.mo2.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 04:12, Jamin Lin wrote:
> Register the EHCI PCI types with one TypeInfo array and DEFINE_TYPES().
> This is the current QEMU style for registering types.
> 
> No functional change.
> 
> Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>
> ---
>   hw/usb/hcd-ehci-pci.c | 99 ++++++++++++++++++++++---------------------
>   1 file changed, 50 insertions(+), 49 deletions(-)
> 
> diff --git a/hw/usb/hcd-ehci-pci.c b/hw/usb/hcd-ehci-pci.c
> index fd35d25340..c35529eece 100644
> --- a/hw/usb/hcd-ehci-pci.c
> +++ b/hw/usb/hcd-ehci-pci.c
> @@ -23,7 +23,6 @@
>   #include "qemu/range.h"
>   
>   typedef struct EHCIPCIInfo {
> -    const char *name;
>       uint16_t vendor_id;
>       uint16_t device_id;
>       uint8_t  revision;
> @@ -164,20 +163,6 @@ static void ehci_class_init(ObjectClass *klass, const void *data)
>       device_class_set_legacy_reset(dc, usb_ehci_pci_reset);
>   }
>   
> -static const TypeInfo ehci_pci_type_info = {
> -    .name = TYPE_PCI_EHCI,
> -    .parent = TYPE_PCI_DEVICE,
> -    .instance_size = sizeof(EHCIPCIState),
> -    .instance_init = usb_ehci_pci_init,
> -    .instance_finalize = usb_ehci_pci_finalize,
> -    .abstract = true,
> -    .class_init = ehci_class_init,
> -    .interfaces = (const InterfaceInfo[]) {
> -        { INTERFACE_CONVENTIONAL_PCI_DEVICE },
> -        { },
> -    },
> -};
> -
>   static void ehci_data_class_init(ObjectClass *klass, const void *data)
>   {
>       PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
> @@ -193,42 +178,58 @@ static void ehci_data_class_init(ObjectClass *klass, const void *data)
>       }
>   }
>   
> -static struct EHCIPCIInfo ehci_pci_info[] = {
> -    {
> -        .name      = "usb-ehci",
> -        .vendor_id = PCI_VENDOR_ID_INTEL,
> -        .device_id = PCI_DEVICE_ID_INTEL_82801D, /* ich4 */
> -        .revision  = 0x10,
> -    },{
> -        .name      = "ich9-usb-ehci1", /* 00:1d.7 */
> -        .vendor_id = PCI_VENDOR_ID_INTEL,
> -        .device_id = PCI_DEVICE_ID_INTEL_82801I_EHCI1,
> -        .revision  = 0x03,
> -        .companion = true,
> -    },{
> -        .name      = "ich9-usb-ehci2", /* 00:1a.7 */
> -        .vendor_id = PCI_VENDOR_ID_INTEL,
> -        .device_id = PCI_DEVICE_ID_INTEL_82801I_EHCI2,
> -        .revision  = 0x03,
> -        .companion = true,
> -    }
> +static const EHCIPCIInfo usb_ehci_info = {
> +    .vendor_id = PCI_VENDOR_ID_INTEL,
> +    .device_id = PCI_DEVICE_ID_INTEL_82801D, /* ich4 */
> +    .revision  = 0x10,
>   };
>   
> -static void ehci_pci_register_types(void)
> -{
> -    TypeInfo ehci_type_info = {
> -        .parent        = TYPE_PCI_EHCI,
> -        .class_init    = ehci_data_class_init,
> -    };
> -    int i;
> +static const EHCIPCIInfo ich9_usb_ehci1_info = {
> +    .vendor_id = PCI_VENDOR_ID_INTEL,
> +    .device_id = PCI_DEVICE_ID_INTEL_82801I_EHCI1,
> +    .revision  = 0x03,
> +    .companion = true,
> +};
>   
> -    type_register_static(&ehci_pci_type_info);
> +static const EHCIPCIInfo ich9_usb_ehci2_info = {
> +    .vendor_id = PCI_VENDOR_ID_INTEL,
> +    .device_id = PCI_DEVICE_ID_INTEL_82801I_EHCI2,
> +    .revision  = 0x03,
> +    .companion = true,
> +};
>   
> -    for (i = 0; i < ARRAY_SIZE(ehci_pci_info); i++) {
> -        ehci_type_info.name = ehci_pci_info[i].name;
> -        ehci_type_info.class_data = ehci_pci_info + i;
> -        type_register_static(&ehci_type_info);
> -    }
> -}
> +static const TypeInfo ehci_pci_types[] = {
> +    {
> +        .name          = TYPE_PCI_EHCI,
> +        .parent        = TYPE_PCI_DEVICE,
> +        .instance_size = sizeof(EHCIPCIState),
> +        .instance_init = usb_ehci_pci_init,
> +        .instance_finalize = usb_ehci_pci_finalize,
> +        .abstract      = true,
> +        .class_init    = ehci_class_init,
> +        .interfaces    = (const InterfaceInfo[]) {
> +            { INTERFACE_CONVENTIONAL_PCI_DEVICE },
> +            { },
> +        },
> +    },
> +    {
> +        .name          = "usb-ehci",
> +        .parent        = TYPE_PCI_EHCI,
> +        .class_init    = ehci_data_class_init,
> +        .class_data    = &usb_ehci_info,
> +    },
> +    {
> +        .name          = "ich9-usb-ehci1", /* 00:1d.7 */
> +        .parent        = TYPE_PCI_EHCI,
> +        .class_init    = ehci_data_class_init,
> +        .class_data    = &ich9_usb_ehci1_info,
> +    },
> +    {
> +        .name          = "ich9-usb-ehci2", /* 00:1a.7 */
> +        .parent        = TYPE_PCI_EHCI,
> +        .class_init    = ehci_data_class_init,
> +        .class_data    = &ich9_usb_ehci2_info,
> +    },
> +};
>   
> -type_init(ehci_pci_register_types)
> +DEFINE_TYPES(ehci_pci_types)

Reviewed-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.


