Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16D2606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ro1SUaIh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QXm0zraS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYS77-0002Px-CQ; Tue, 01 Dec 2026 12:58:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYS6v-0002PR-Py
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:57:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYS6s-0005as-F2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:57:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796147864;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=CXNmOTmhM4/hquo9zLfQ0KDK4E24LsM6e35QO4vdm5k=;
 b=Ro1SUaIhqMhaNX7XqRwYwY1FETtWU974zFRoK/0/MAN3p1AvWkxR4JOC4E2P+I6ugxKVQt
 ICHuQh2EyG7l9o4B9xlE6p5pR1rrFvPf80ywrcK7HH6PAAVCG9jc97hg2nxG9XraF0dmV5
 AHxfE3cI6UGqQuJOYuiqx13ckYsjh7w=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-684-BvU5swPoMpO5aV150H87Ug-1; Tue, 1 Dec 2026 17:57:41 +0000
X-MC-Unique: BvU5swPoMpO5aV150H87Ug-1
X-Mimecast-MFC-AGG-ID: BvU5swPoMpO5aV150H87Ug_1796147860
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a0284121c6so41399265e9.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 09:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796147860; x=1796752660; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CXNmOTmhM4/hquo9zLfQ0KDK4E24LsM6e35QO4vdm5k=;
 b=QXm0zraSpPmNltvmwhZtaEAlP/v4DkcutTi3+NTNVJCxuPXKm3y9p3g3bxtBQ8OHMn
 +jpnsGeoOkSjqKcfqsZhQMIrHbWpOkLxg5qH3cMUB33iCWmkwODXAHqJT8yup0dPA7Yk
 WgJKsGcHwZejYFrSG8yfSC1I1dxp+DPDyqosWpoA3clpkpPFQGAmFuo/rV7Auvo1JLP0
 v8fcaFm0b2tYIt7lW8dUP0ZlueHPpQydnLf318IZaKhnPMrx9Bcz55qstr3EVb/5BnzX
 /iZ8RGD3MgzwCdRyW1St9WNdZbhWeHvwSk8TKUXDx9uYaISFPmTvxow3FNQzawh8jvWW
 1fmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796147860; x=1796752660;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CXNmOTmhM4/hquo9zLfQ0KDK4E24LsM6e35QO4vdm5k=;
 b=c2rzL+9lUfU+L+1cx6rWIIrzunxiHuOHTSFUNNGO7X1ZYfGcASjHjD8Xqjl0NDisda
 CO0NyJB6boWKl3a9jDoUlIdGyrYRnl/WpIeom8iSEpdtuB9xnfFGK8zhk8Iq92pl67Sr
 5z6ftMud9schWYu5PoqNhN94EiTs8hAKEnSl8VvLFyilM3MqqNKSoWI0jhLUJKRgZ5lo
 dZe189CRGRz5rVMHPk27+Zhnj/+TomXg4uXQov6qGaU8bgrj1rMgtdvOvI4xhtZaVKuH
 9BkhZ4BCZS5hpuI9nUPe2xaRDBWoe4SQzdFxM28s1gAHsx6G7x0NyZrt+X3gQI+GOhvu
 9nGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE9KxckWcjGxlp8r8tzO92thS2JiwJjWfZxvjuOvdszS1tROTSq5bW72Ylkcb82uJlhkiIuejgpAsXj@nongnu.org
X-Gm-Message-State: APuU4Z95trvTT5zhAA0SAs8jbWL2CAsUcoCQEUEuax1X66xT+cxzqCQo
 LCawDsEGtrzqyrZf8sTOuLfOuoqC7SnZY449qDIDskQVgh9kog7YJHRsxDXHkCXwANwg5sSXjjx
 D06NduqzuIGDVyRAk6NjXV/NMtBh0wK39mITkPjR68vUJ/u+Z13VS420X
X-Gm-Gg: AZFdTZdXeHnqMxsQ8v2QtpGlU8ZXGfRV5gYC1vo6QmEpxuYybt2Qeboqw5Qe8tDOBXj
 LhW+zHLwZA8RfOPB6cOdZjJqFu23aJfYC+X3iPZnsCkSSuUqB8DgLGcCH1N5CAksLeIDa9KSI4c
 +OoFFv0TKZ+DQjSgGgSV1Vq/JZDjnvenZCrj5zQuXiJNPwjUkrXO40iF4sQDPhiW4VRXqeyBL6P
 ahJQDTgeAsD+7AunpO93mQWgmpv9Qp2x7RbJTuHNHV4oTWLQmxUBzn6p+DiWcb/IZ2s3caycFcg
 0U4U0v42Nnn7W7Y0fzdUDj9NHRRzWcj4MlkFnIBOdR+444qyhr0NPFgwtyyPXtHY/wNEIP5N85N
 Rp+9ThzGFDIZbw8QDl+NLY6Be4sX8a9mdTcmAFf1FgZbCnT9nqZ+hPTE/RmrELp3jNp5VOHeO2v
 Ora2WQr+Ijnymg
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id
 5b1f17b1804b1-4bb8881059bmr908378205e9.12.1796147860326; 
 Tue, 01 Dec 2026 09:57:40 -0800 (PST)
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id
 5b1f17b1804b1-4bb8881059bmr908377755e9.12.1796147859852; 
 Tue, 01 Dec 2026 09:57:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a68048esm75981677f8f.29.2026.12.01.09.57.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 09:57:39 -0800 (PST)
Message-ID: <af9fde4f-47fc-4a17-8a01-09ca23877907@redhat.com>
Date: Tue, 1 Dec 2026 18:57:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261123081546.49210-4-nnmlinux@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261123081546.49210-4-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Narayana,

On 11/23/26 09:15, Narayana Murty N wrote:
> This series fixes two independent but related problems in the sPAPR EEH
> PE reset path for VFIO pass-through devices.
> 
> Patch 1 fixes MSI-X interrupt delivery after EEH recovery.  The existing
> pre-reset path calls msix_reset(), which clears QEMU's MSI-X table shadow.
> On pSeries, this shadow is populated through:
> 
>      ibm,change-msi
>          -> spapr_msi_setmsg()
>          -> msix_set_message()
> 
> and is not necessarily rebuilt before the guest restores MSI-X after an
> EEH reset.
> 
> Instead of resetting the MSI-X state, disable MSI-X by clearing only the
> Enable bit using QEMU's cached PCI configuration value and dispatch the
> write through pci_host_config_write_common().  This lets VFIO tear down
> the active vectors and KVM irqfd routes through vfio_msix_disable() while
> preserving the MSI-X shadow needed when the guest later re-enables MSI-X.
> 
> Patch 2 handles BAR mmap access while the PE is undergoing an EEH reset.
> BAR mmap access is disabled before issuing the hot or fundamental PE
> reset and restored only after VFIO_EEH_PE_CONFIGURE completes
> successfully.  During this interval BAR accesses fall back to the VFIO
> region read/write path.
> 
> Following review feedback, the BAR mmap and INTx mmap timer handling are
> now encapsulated in VFIO PCI helpers instead of accessing
> VFIOPCIDevice internals directly from the pSeries code.  The pre-reset
> helper cancels a pending INTx mmap re-enable timer and disables the BAR
> mmap path after interrupt teardown.  The post-configure helper restores
> the normal mmap/INTx timer policy after successful PE configuration.
> 
> Without the fixes, EEH recovery itself reports success for the
> passed-through BCM5719/tg3 device, but the interface does not recover its
> link:
> <snip>
>      EEH: Beginning: 'resume'
>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>      EEH: Finished:'resume'
>      EEH: Recovery successful.
> </snip>
> <snip>
>      # ethtool enP1p0s1 | grep Link
>              Link detected: no
> </snip>
> 
> With the series applied, EEH recovery completes and the link subsequently
> comes back:
> 
> <snip>
>      EEH: Beginning: 'resume'
>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>      EEH: Finished:'resume'
>      EEH: Recovery successful.
>      tg3 0001:00:01.0 enP1p0s1: Link is up at 1000 Mbps, full duplex
>      tg3 0001:00:01.0 enP1p0s1: Flow control is on for TX and on for RX
> </snip>
> <snip>
>      # ethtool enP1p0s1 | grep Link
>              Link detected: yes
> </snip>
> 
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
> Change log:
> v2:
> - Reworked the BAR mmap handling based on review feedback so that generic
>    VFIO provides only the mmap mechanism and the pSeries code retains the
>    EEH policy.
> - Replaced the EEH-specific generic VFIO helpers
>    `vfio_pci_eeh_pre_reset()` and `vfio_pci_eeh_post_configure()` with a
>    neutral `vfio_pci_mmap_block()` helper.
> - Added per-device `mmap_blocked` state in vfio-pci.  Once BAR mmap is
>    blocked, later attempts to re-enable the mmap subregions, including
>    those from INTx timer or interrupt-mode transitions, are ignored.
> - Changed the BAR mmap handling from temporary disable/restore to a
>    persistent block after an EEH PE reset.  In particular, BAR mmap is no
>    longer restored after `VFIO_EEH_PE_CONFIGURE`.
> - Removed the pSeries post-configure device/bus walkers that were added
>    in v2 solely to restore BAR mmap.
> - Moved the generic mmap-block implementation into patch 1/2 and kept
>    the pSeries EEH use of that mechanism in patch 2/2.
> - Block BAR mmap before changing MSI-X state during EEH reset
>    preparation, so subsequent VFIO interrupt-mode activity cannot restore
>    the direct mmap path.
> - Retained the v2 MSI-X shadow preservation behavior: clear only
>    `PCI_MSIX_FLAGS_ENABLE` through the normal PCI config-write path and
>    do not call `msix_reset()`.
> - Updated the BAR mmap recovery policy based on BCM5719 passthrough
>    testing: restoring direct BAR mmap after PE configure could result in
>    the device becoming inaccessible again during guest resume, while
>    keeping BAR accesses on the VFIO region read/write path allowed the
>    Guest-2 EEH recovery to complete and the device to remain functional.
> 
> v1:
> - Move BAR mmap and INTx mmap timer handling into VFIO PCI helpers,
>    as suggested by Mahesh.
> - Avoid direct access to VFIOPCIDevice BAR and INTx internals from
>    spapr_pci_vfio.c.
> - Restore normal INTx mmap handling after successful PE configuration.
> - Keep BAR mmap disabled when VFIO_EEH_PE_CONFIGURE fails.
> - Keep the MSI-X shadow preservation behavior from patch 1 unchanged.
>    v1: https://lore.kernel.org/qemu-devel/20260902114758.85160-1-nnmlinux@linux.ibm.com
> 
> Narayana Murty N (2):
>    vfio/pci: Add persistent BAR mmap blocking helper
>    ppc/spapr: Preserve VFIO MSI-X shadow and block BAR mmap on EEH reset
> 
>   hw/ppc/spapr_pci_vfio.c | 75 ++++++++++++++++++++++++++++-------------
>   hw/vfio/pci.c           | 59 ++++++++++++++++++++++++++++++++
>   hw/vfio/pci.h           |  7 ++++
>   3 files changed, 117 insertions(+), 24 deletions(-)



This series needs a background section. As posted, the cover letter
assumes the reader already knows EEH, PEs and the pSeries VFIO
error-recovery path, and the majority of qemu-devel does not. Please
rewrite it to start with a problem background that answers:

- What is EEH ?
- How does it differ from PCIe AER ? be explicit about the differences.
- How does this relate to the ongoing proposals to report PCIe errors
   to userspace and drive recovery from it [1] ?
- Which platform, which processors ? PowerNV bare metal ? pSeries
   guests under PowerVM/KVM ?
- What is a PE ?
- How does recovery work on the host?
- How does it reach the guest ?
- What is RTAS ?
  
And then state the problems, not just the symptoms.

Please also fix the cover letter. It seems to still describe the v1
disable/restore design, and has no v3. changelog section is confusing.

Thanks,

C.


[1] [RFC PATCH v2 00/16] vfio/pci: Handle PCI error recovery and report state to userspace
     https://lore.kernel.org/all/20260929173305.204856-1-skolothumtho@nvidia.com/

