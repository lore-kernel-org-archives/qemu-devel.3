Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA87D606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hCFq1CgX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qt9IouLg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfa7Y-0002pP-By; Mon, 21 Dec 2026 04:55:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfa7W-0002p7-FE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:55:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfa7T-0001Dp-1V
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:55:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797846950;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=rpxIoa8XQReGLdRvRet0/8tNqTcYbboJsJRSEGlUpdg=;
 b=hCFq1CgXyLG+Xb9s8/LY4uhKblxhxQBZUL5jlQqfCcbrDqtInXqD/8UqdYHfSmjr+SEgz3
 l7JqYACYcfYoJgVRM+xb4RDZm/1Pd3pyXrUbLV3qfU1rz3lt4/nEe8bCocTlCSDAoEEjMu
 pShIhU/b7j0c+knEKlVHmlqZFaj2fBs=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-340-a7LXyhcxNr-QSkotZGpXqg-1; Mon, 21 Dec 2026 09:55:48 +0000
X-MC-Unique: a7LXyhcxNr-QSkotZGpXqg-1
X-Mimecast-MFC-AGG-ID: a7LXyhcxNr-QSkotZGpXqg_1797846948
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a204f135ffso24906985e9.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797846947; x=1798451747; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rpxIoa8XQReGLdRvRet0/8tNqTcYbboJsJRSEGlUpdg=;
 b=qt9IouLghktWYwDcEd1B3ImcMqdMnO4dkDGDn6RzktLD9xD5WrbhzfmG6yiwkRPVJa
 xI0poibpSO8+9SE3RNPppsQZ0GaRh+2MX0If0WnxVO4xaF3r/QvKZPzZGM3hlzhdPvaI
 N6GAlMc1F+/suONaQ3um0tLMxTHd1kVl3UUbIyiJ5zPZqEu7GpLPw4Rzj9OIdGXxri6w
 3Vzrx0o+lnWgcuTp30ALq+uJLnFnIb6uHQ10df7P9vR6kmvHV8IqOU6Jd8pRarOwTXPn
 S5tx9vqsP4OrJ/mWavphYrFBEoWcbODBQsug6azm9B7WKZem+ubFGDVXhJnw3tJGxoVo
 TaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846947; x=1798451747;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rpxIoa8XQReGLdRvRet0/8tNqTcYbboJsJRSEGlUpdg=;
 b=SulsRFZuYkjfvipGOpxVZccjaSR2G5RY51jtgw0RhyS3hcoJeNcBjspJlV+ZP6U8S4
 4IJTQOJFcpmzyZ6t2Z/yZURjnmsjGaGtH5lDNPfH2T9FMSx265Q5TL374W0RviNYH4TZ
 inMa/dmrYo8luI9fC3srxmDRpPLgNZE2LCzIGjHU7ZuqBeL2C5QUH9Kph3zuD/+KTOVC
 holorn/EwdfGcdWrku5Oud6146hY+Jh/S/msrIyqP1uJABhsBE+FiQGZwgy/N7pnbQIv
 3pOWNnhXergUUeCErCiw++n5HnlyRTenUKaR35GGDqA4nZ5OlyMgKwZlVrpufO1ACd/w
 32yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFB+bvhrQy08gJcBvZwipcD2Q8oxs4LDL7zGWtVixlo7BBiDtAD97Xr8T5/HBbOj1s1QLVFGmT+TNBq@nongnu.org
X-Gm-Message-State: AB4q+uG52cdEVy+donCehjApOepJtY2eb+pRfSGJw3KtYLtoN/T1Oypx
 EVXImL9JkinbkqNym6RN7knY0Mlhs4E/ZpP6CG8ZaJD6KlJ+YP9INLrk2JLRjoYwAixQOCrTxiP
 eukZfe+MG811ilutlBdROCqAag12qmQK7KXpSK3HMnRSpAsdp5kOm2cnT
X-Gm-Gg: AZFdTZdQSh4zX3Mp+Wuhea149z6hQAfCXq5SyI4agGZk/lCDzp0l9Wj0wI7xVvyIHXV
 VXfizyp/XIv/jAFeFQRMPubKDlF4Y24GNwTMOY+yxoEet3CEV7od+fkZG9bUluNzes9jsIhLy8Z
 IVPMTtM1wDSzyzi5XCwRMyaLECGIxTLr4mRUBxb38ZjUu6O9J+0xanIW1cgV6A2z1jTOle+tbJc
 UhWC4nWtE0erNt2jaO2B2d9/HkRaTNa0Xqa4X36OomEn4gU562puuVSeyoFHhb8V5xAWBTqc/aH
 gCzWPwyNNveDfaDzluIAJ+lztvsSXKVcDVXUd6zAXr5vecgGmhlg8/2CLTust2yQ62XnvV/ofwl
 ESRKSw8oyvXShYYqCgt5+gQ4z/wGurzNLYYa/6m+Tf5rYwpjyBcIUTnLKpTnDsmnolf3pwMoQBf
 j3N/JSzXWXEgk3VcRfuvl7q3KKRA==
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id
 5b1f17b1804b1-4bdb253d6c3mr100829745e9.5.1797846947579; 
 Mon, 21 Dec 2026 01:55:47 -0800 (PST)
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id
 5b1f17b1804b1-4bdb253d6c3mr100829245e9.5.1797846947141; 
 Mon, 21 Dec 2026 01:55:47 -0800 (PST)
Received: from ?IPV6:2001:861:3f15:4310:2072:4859:bb20:939e?
 ([2001:861:3f15:4310:2072:4859:bb20:939e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm8222190f8f.37.2026.12.21.01.55.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:55:46 -0800 (PST)
Message-ID: <e29549c7-024b-4e13-bab0-884dbbc529a5@redhat.com>
Date: Mon, 21 Dec 2026 10:55:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] ppc/spapr: Preserve VFIO MSI-X shadow and block
 BAR mmap on EEH reset
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
 <20261215131248.80076-3-nnmlinux@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261215131248.80076-3-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 14:12, Narayana Murty N wrote:
> Prepare VFIO PCI devices before a pSeries EEH hot or fundamental PE
> reset without destroying the MSI-X state that the guest needs to
> recover interrupts.
> 
> The existing path clears MSI-X Enable and then calls msix_reset(). On
> pSeries with vfio-no-msix-emulation=true, QEMU keeps the MSI-X messages
> used by ibm,change-msi in its software shadow. The Linux EEH recovery
> sequence does not necessarily issue ibm,change-msi again. Clearing the
> shadow with msix_reset() therefore loses the message address/data needed
> when MSI-X is enabled again.
> 
> Preserve the shadow by removing msix_reset(). Read the MSI-X Message
> Control value from QEMU's cached PCI config space, clear only MSI-X
> Enable, and write it through pci_host_config_write_common(). This keeps
> the normal VFIO MSI-X disable/enable transition.
> 
> Also block direct BAR mmap access before changing MSI-X state by calling
> vfio_pci_mmap_block(). Testing with a VFIO-passed-through BCM5719
> showed that restoring direct mmap after VFIO_EEH_PE_CONFIGURE can leave
> the device inaccessible again during guest resume, while keeping BAR
> access on the VFIO region read/write path allows EEH recovery to
> complete and the device to remain functional. Release the existing BAR
> mappings rather than retaining them in a disabled state. Blocking mmap
> first also prevents subsequent interrupt-mode transitions from
> re-enabling the mmap path through the normal INTx policy.
> 
> The generic VFIO helper provides only the persistent mmap-block
> mechanism; the decision to use it for EEH remains local to the sPAPR
> recovery code. No post-configure mmap restore is added because the
> current testing does not establish a safe mechanism for re-establishing
> direct BAR mappings after the PE reset.
> 
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>   hw/ppc/spapr_pci_vfio.c | 75 ++++++++++++++++++++++++++++-------------
>   1 file changed, 51 insertions(+), 24 deletions(-)
> 
> diff --git a/hw/ppc/spapr_pci_vfio.c b/hw/ppc/spapr_pci_vfio.c
> index a748a0bf4c..c164a7a6ce 100644
> --- a/hw/ppc/spapr_pci_vfio.c
> +++ b/hw/ppc/spapr_pci_vfio.c
> @@ -32,6 +32,8 @@
>    * Interfaces for IBM EEH (Enhanced Error Handling)
>    */
>   #ifdef CONFIG_VFIO_PCI
> +#include "hw/vfio/pci.h"
> +
>   static bool vfio_eeh_container_ok(VFIOLegacyContainer *container)
>   {
>       /*
> @@ -233,47 +235,72 @@ int spapr_phb_vfio_eeh_get_state(SpaprPhbState *sphb, int *state)
>       return RTAS_OUT_SUCCESS;
>   }
>   
> -static void spapr_phb_vfio_eeh_clear_dev_msix(PCIBus *bus,
> -                                              PCIDevice *pdev,
> -                                              void *opaque)
> +static void spapr_phb_vfio_eeh_prepare_dev(PCIBus *bus,
> +                                           PCIDevice *pdev,
> +                                           void *opaque)
>   {
> -    /* Check if the device is VFIO PCI device */
> +    VFIOPCIDevice *vdev;
> +    uint16_t flags;
> +
>       if (!object_dynamic_cast(OBJECT(pdev), "vfio-pci")) {
>           return;
>       }
>   
> +    vdev = VFIO_PCI_DEVICE(pdev);
> +
>       /*
> -     * The MSIx table will be cleaned out by reset. We need
> -     * disable it so that it can be reenabled properly. Also,
> -     * the cached MSIx table should be cleared as it's not
> -     * reflecting the contents in hardware.
> +     * Direct BAR mmap access may not be reliable after an EEH PE reset.
> +     * Block mmap before changing MSI-X state so any resulting interrupt
> +     * mode transition cannot re-enable it, and keep BAR accesses on the
> +     * VFIO pread()/pwrite() path after the reset.  This avoids restoring
> +     * the direct mmap path at an unproven point in EEH recovery.
>        */


> -    if (msix_enabled(pdev)) {
> -        uint16_t flags;
> -
> -        flags = pci_host_config_read_common(pdev,
> -                                            pdev->msix_cap + PCI_MSIX_FLAGS,
> -                                            pci_config_size(pdev), 2);
> -        flags &= ~PCI_MSIX_FLAGS_ENABLE;
> -        pci_host_config_write_common(pdev,
> -                                     pdev->msix_cap + PCI_MSIX_FLAGS,
> -                                     pci_config_size(pdev), flags, 2);
> +    vfio_pci_mmap_block(vdev);

not useful. Just replace with :

     for (i = 0; i < PCI_ROM_SLOT; i++) {
         vfio_region_unmap(&vdev->bars[i].region);
     }


> +
> +    if (!msix_enabled(pdev)) {
> +        return;
>       }
>   
> -    msix_reset(pdev);

ok. That's the fix to preserve the software shadow.

> +    /*
> +     * Disable MSI-X by clearing the Enable bit in the MSI-X Message
> +     * Control register.  We use the cached config value to avoid a
> +     * config-space read while the PE may still be frozen.
> +     *
> +     * Writing through pci_host_config_write_common() causes VFIO to:
> +     *   - release the active MSI-X vector eventfds,
> +     *   - remove the KVM irqchip routes,
> +     *   - disable the VFIO MSIX_IRQ_INDEX,
> +     * so that the subsequent MSI-X Enable write from the guest driver
> +     * is seen as a clean disabled-to-enabled transition and all
> +     * vectors are re-armed through vfio_msix_vector_do_use().
> +     *> +     * Do NOT call msix_reset() here.  On pSeries, QEMU's MSI-X table
> +     * is a software shadow populated by the ibm,change-msi RTAS call.
> +     * The EEH recovery sequence does not necessarily re-issue
> +     * ibm,change-msi, so the shadow contains the only copy of the
> +     * message addresses and data that Linux EEH will restore.
> +     * msix_reset() would zero those shadow entries, leaving
> +     * vfio_msix_enable() with no vectors to pass to
> +     * vfio_msix_vector_do_use() and the device would never recover
> +     * interrupts.
> +     */
> +    flags = pci_get_word(pdev->config + pdev->msix_cap + PCI_MSIX_FLAGS);
> +    flags &= ~PCI_MSIX_FLAGS_ENABLE;
> +    pci_host_config_write_common(pdev,
> +                                 pdev->msix_cap + PCI_MSIX_FLAGS,
> +                                 pci_config_size(pdev), flags, 2);
>   }
>   
> -static void spapr_phb_vfio_eeh_clear_bus_msix(PCIBus *bus, void *opaque)
> +static void spapr_phb_vfio_eeh_prepare_bus(PCIBus *bus, void *opaque)
>   {
> -       pci_for_each_device_under_bus(bus, spapr_phb_vfio_eeh_clear_dev_msix,
> -                                     NULL);
> +    pci_for_each_device_under_bus(bus, spapr_phb_vfio_eeh_prepare_dev, NULL);
>   }
>   
>   static void spapr_phb_vfio_eeh_pre_reset(SpaprPhbState *sphb)
>   {
> -       PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
> +    PCIHostState *phb = PCI_HOST_BRIDGE(sphb);
>   
> -       pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_clear_bus_msix, NULL);
> +    pci_for_each_bus(phb->bus, spapr_phb_vfio_eeh_prepare_bus, NULL);
>   }

The EEH walk covers the whole PHB, so healthy devices also lose the fast
path permanently :/

Have you tried to call vfio_region_mmap() after a successful ibm,configure-pe
to restore the mappings ?

Thanks,

C.

>   int spapr_phb_vfio_eeh_reset(SpaprPhbState *sphb, int option)


