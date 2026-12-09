Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED5E606A339
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gxSP90ff;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DbPQEeg3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLBV-0001N5-UV; Wed, 09 Dec 2026 12:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbLBS-0001MY-Nz
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:10:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbLBQ-0002hC-Ad
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:10:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796836222;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3c0EH1CrW4Bsvz3a3Hy9J3r/3yJpPNsYAhsb4NjUKEM=;
 b=gxSP90ffFxljS8t1XpCyeQAs6Tv5dXYwV/TO0DKBJ0iQlBwAdgQPNT13Pgu1LHIt9ysgC+
 q0b35POR1M+2jmcBWRLZE5r7zmssCg3G8tjSg1gkmCrvlvrP0naMz+y8/tKntMcLtaIM5x
 BCnMAWtrXcyAOfQMUAQEW9DD2NEAilI=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-214-qt14Ot8zOFGqglCO4MJNQQ-1; Wed, 9 Dec 2026 17:10:17 +0000
X-MC-Unique: qt14Ot8zOFGqglCO4MJNQQ-1
X-Mimecast-MFC-AGG-ID: qt14Ot8zOFGqglCO4MJNQQ_1796836216
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bc0743d26bso9960665e9.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 09:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796836216; x=1797441016; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3c0EH1CrW4Bsvz3a3Hy9J3r/3yJpPNsYAhsb4NjUKEM=;
 b=DbPQEeg3e509+KDqeZRhyP92MaIObHfaiMbYfqfeu63nkI+PfEtZvTMqzuvAKy34sd
 cEH5k5695nXbF1uEt0PqrR8h7U2UNhYYtRYWi/VAUYDttvSVA+LG8Y2kB7CsTs6FKjnd
 0k7yQdSmYc9Q5CgYlFOTPCTmhjXkGixLItxYjil8qsiDDiM6yvx/Dra23V+d+8uoKdPc
 6baFQe9fWjuJzWLmeUVxoQXXSgWiwyC34ht+n0HN5s6UmtJFMoZfP/BohAI4/xgpqFb4
 SJX+Pp9M61yiAdRBvRfa1Btd7EPcM3XAFISbWZwSWErj8iWRKTF7/VNLCk5lAS3FO2EM
 14bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796836216; x=1797441016;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3c0EH1CrW4Bsvz3a3Hy9J3r/3yJpPNsYAhsb4NjUKEM=;
 b=eOipj+5dfQj2g9MAy8nHVi3gbb6vYSieLyy/IGdMXsjn65HE5jMrxxyvOKW8ygPGf4
 DVfuUo1U8LGhttdQAJYS3mJdUcS9CvhVofFF8R5zGmEbJJJ8rUtQDqPGQhxrqgfLNVMc
 2oHK67nXShn7xlrq7F4g7g/Rr6PyBM6nUEXHj0+eaApyyxWpgHPr0U0ra+53pDr3ld9j
 b/UkCIlnXIm8qppK+J5EihDdamTl0wdoZy2Sas+OnY7CAFjuLGL0J8SbQJ2M/3qHj09z
 Wf05oe64yd/foRLlvF3ESoBgTxTEkjjJp7jwAHwtt753hjf0o4kN+NSqcgclHCTiz7aP
 stlw==
X-Forwarded-Encrypted: i=1;
 AL+hErEpnEYQ8RebX5ukcsMsOWlXiG/H5rLeWb/m4N52+OWQEey14il92IanDfbpsvDNkLo59Fi30DXPSzyg@nongnu.org
X-Gm-Message-State: APuU4Z+USCEIew+XJ2ybzPWVTI5NxvC///aCifoR9iGXxJFhlaKqybTp
 2KfqRA/hWOcHPVrXHadhO582jGkprHmi7Ds3n/VyytNkvI5LCUTTnaxy+Ex6RlycBMI3ib4TThz
 mlD4NxBnkP9/9tkdkSLipqFd14favZo8CYFnHD/PwY1F6vgyJjDTUVY16
X-Gm-Gg: AZFdTZcB0NU4vZBhIo5u5ePqlig5+l3wt6EDnu7Zqf3YZU6KY9+jgmYavSiw6wUytQO
 4H8wlVS5SealmuiHbooEuMLGVfSNi8duGcpWxM66qPgSAR7v4H+SThK40fdqBEklhXslhcmGNvI
 kY+JoEL1IS0ix3glkfB1pWF0YLJab2Jyj3XUCcjVjsVXP2JjMYiTJYA7NhOLjCtzKziuLz9doRk
 Es3n1lGkiVtWp4jhhCffDHq3mt7VFb/4XntlsONoHb9iJw/8zyvUoh4dhX4Q5c5gQ5xDsJjYQpg
 119tbmawzDfub03oLPCt/W0YbMnRr+5aYvMnUodB2jfWeH4h5APQFRqAApdBFI+TyHTdaR6SNuL
 WdAJXFDZ59Wl/wBUbBe19M5NT0JaylFDJHo1RIpRfOIhfGuYn2l5+EE6YuqRbe0azsPUdvDLN2w
 LzSysjesKOqLjXFjI=
X-Received: by 2002:a05:600c:83c3:b0:4a6:eca1:7d5c with SMTP id
 5b1f17b1804b1-4bc0ed44dfcmr65453875e9.32.1796836216088; 
 Wed, 09 Dec 2026 09:10:16 -0800 (PST)
X-Received: by 2002:a05:600c:83c3:b0:4a6:eca1:7d5c with SMTP id
 5b1f17b1804b1-4bc0ed44dfcmr65453155e9.32.1796836215431; 
 Wed, 09 Dec 2026 09:10:15 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0edc66a1sm50161835e9.2.2026.12.09.09.10.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 09:10:14 -0800 (PST)
Message-ID: <78c4a37d-f7c9-46c2-8406-bd7b1b0f33bf@redhat.com>
Date: Wed, 9 Dec 2026 18:10:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 31/35] hw/arm/smmuv3: Select sec-sid from PCI property
 and validate SECURE_IMPL
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 skolothumtho@nvidia.com
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114160722.3629356-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114160722.3629356-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On 11/14/26 5:07 PM, Tao Tang wrote:
> Read each PCI device's sec-sid property in smmu-common and cache the
> corresponding SEC_SID in SMMUDevice::sec_sid, defaulting to Non-secure
> when the property is unset. The PCI property setter validates explicit
> values. Use sdev->sec_sid in smmuv3_translate() to select the register
> bank instead of hardcoding the Non-secure context.
> 
> Add a SMMUv3-specific compatibility check through
> PCIIOMMUOps.supports_address_space(). Reject sec-sid=secure when
> SMMU_S_IDR1.SECURE_IMPL is 0 or SMMUv3 acceleration is enabled.
> Propagate errors through errp so incompatible PCI hotplug requests
> fail without terminating QEMU.
> 
> Typically, SEC_SID is a system-defined attribute (e.g. sideband or tied-off)
> rather than something a PCIe endpoint can freely toggle in pre-RME scenario.
> So this PCI sec-sid property is used as a static platform/testing knob to
> drive the SMMU bank selection.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> ---
>  include/hw/arm/smmu-common.h |  8 +++++
>  hw/arm/smmu-common.c         | 65 ++++++++++++++++++++++++++++++++++++
>  hw/arm/smmuv3-accel.c        |  2 +-
>  hw/arm/smmuv3.c              | 48 +++++++++++++++++++++++++-
>  4 files changed, 121 insertions(+), 2 deletions(-)
> 
> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
> index a21c6061808..c94bce0e04f 100644
> --- a/include/hw/arm/smmu-common.h
> +++ b/include/hw/arm/smmu-common.h
> @@ -50,6 +50,8 @@ typedef enum SMMUSecSID {
>  
>  MemTxAttrs smmu_get_txattrs(SMMUSecSID sec_sid);
>  ARMSecuritySpace smmu_get_security_space(SMMUSecSID sec_sid);
> +int smmu_attrs_to_index(IOMMUMemoryRegion *iommu, MemTxAttrs attrs);
> +int smmu_num_indexes(IOMMUMemoryRegion *iommu);
>  
>  /*
>   * Page table walk error types
> @@ -134,6 +136,7 @@ typedef struct SMMUDevice {
>      void               *smmu;
>      PCIBus             *bus;
>      int                devfn;
> +    SMMUSecSID         sec_sid;
>      IOMMUMemoryRegion  iommu;
>      AddressSpace       as;
>      uint32_t           cfg_cache_hits;
> @@ -204,6 +207,8 @@ struct SMMUBaseClass {
>      /*< public >*/
>  
>      DeviceRealize parent_realize;
> +    bool (*validate_sec_sid)(struct SMMUState *s, SMMUSecSID sec_sid,
> +                            int bus_num, int devfn, Error **errp);
>  
>  };
>  
> @@ -221,6 +226,9 @@ SMMUPciBus *smmu_get_sbus(SMMUState *s, PCIBus *bus);
>  /* Initialize SMMUDevice handle associated to a SMMUPciBus */
>  void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn);
>  
> +bool smmu_supports_address_space(PCIBus *bus, void *opaque, int devfn,
> +                                Error **errp);
> +
>  
>  static inline bool smmu_sec_sid_is_secure(SMMUSecSID sec_sid)
>  {
> diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
> index 0408fd25b3a..eec270dac1d 100644
> --- a/hw/arm/smmu-common.c
> +++ b/hw/arm/smmu-common.c
> @@ -21,6 +21,7 @@
>  #include "exec/target_page.h"
>  #include "hw/core/cpu.h"
>  #include "hw/pci/pci_bridge.h"
> +#include "hw/pci/pci_device.h"
>  #include "hw/core/qdev-properties.h"
>  #include "qapi/error.h"
>  #include "qemu/jhash.h"
> @@ -91,6 +92,19 @@ AddressSpace *smmu_get_address_space(SMMUState *s, SMMUSecSID sec_sid)
>      g_assert_not_reached();
>  }
>  
> +int smmu_attrs_to_index(IOMMUMemoryRegion *iommu, MemTxAttrs attrs)
> +{
> +    if (attrs.unspecified) {
> +        return SMMU_SEC_SID_NS;
> +    }
> +    return attrs.secure ? SMMU_SEC_SID_S : SMMU_SEC_SID_NS;
> +}

maybe you could have used that earlier in 29/35?

> +
> +int smmu_num_indexes(IOMMUMemoryRegion *iommu)
> +{
> +    return SMMU_SEC_SID_NUM;
> +}

I don't see much value having that that kind of indirection. Also the semantic of the helper is not really understandable from its name

> +
>  /* IOTLB Management */
>  
>  static guint smmu_iotlb_key_hash(gconstpointer v)
> @@ -1096,15 +1110,52 @@ SMMUPciBus *smmu_find_smmu_pcibus(SMMUState *s, uint8_t bus_num)
>      return NULL;
>  }
>  
> +static SMMUSecSID smmu_parse_pci_sec_sid(PCIDevice *pdev)
> +{
> +    if (!pdev || !pdev->sec_sid ||
> +        !strcmp(pdev->sec_sid, "non-secure")) {
> +        return SMMU_SEC_SID_NS;
> +    }
> +
> +    assert(!strcmp(pdev->sec_sid, "secure"));
> +    return SMMU_SEC_SID_S;
> +}
> +
> +bool smmu_supports_address_space(PCIBus *bus, void *opaque, int devfn,
> +                                Error **errp)
> +{
> +    SMMUState *s = opaque;
> +    SMMUBaseClass *sbc = ARM_SMMU_GET_CLASS(s);
> +    int bus_num = pci_bus_num(bus);
> +    PCIDevice *pdev = pci_find_device(bus, bus_num, devfn);
> +    SMMUSecSID sec_sid = smmu_parse_pci_sec_sid(pdev);
> +
> +    return !sbc->validate_sec_sid ||
> +           sbc->validate_sec_sid(s, sec_sid, bus_num, devfn, errp);
> +}
> +
>  void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn)
>  {
>      static unsigned int index;
>      g_autofree char *name = g_strdup_printf("%s-%d-%d", s->mrtypename, devfn,
>                                              index++);
> +    SMMUBaseClass *sbc = ARM_SMMU_GET_CLASS(s);
> +    PCIDevice *pdev;
> +    int bus_num;
> +
>      sdev->smmu = s;
>      sdev->bus = bus;
>      sdev->devfn = devfn;
>  
> +    bus_num = pci_bus_num(bus);
> +    pdev = pci_find_device(bus, bus_num, devfn);
> +
> +    sdev->sec_sid = smmu_parse_pci_sec_sid(pdev);
> +    /* Also check devices realized before the SMMU was attached. */

If I understand correctly this check is in case devices are registered BEFORE the smmu is attached, which can happen with user creatable smmuv3-device.  
sounds to me that the pci subsystem should rather call supports_address_space() in that situation too instead of hacking the check in the SMMU directily.
Adding Shameer in TO.

> +    if (sbc->validate_sec_sid) {
> +        sbc->validate_sec_sid(s, sdev->sec_sid, bus_num, devfn, &error_fatal);
> +    }
> +
>      memory_region_init_iommu(&sdev->iommu, sizeof(sdev->iommu),
>                               s->mrtypename, OBJECT(s), name, UINT64_MAX);
>      address_space_init(&sdev->as, MEMORY_REGION(&sdev->iommu), name);
> @@ -1129,18 +1180,32 @@ static AddressSpace *smmu_find_add_as(PCIBus *bus, void *opaque, int devfn)
>  {
>      SMMUState *s = opaque;
>      SMMUPciBus *sbus = smmu_get_sbus(s, bus);
> +    SMMUBaseClass *sbc = ARM_SMMU_GET_CLASS(s);
>      SMMUDevice *sdev;
> +    PCIDevice *pdev;
> +    SMMUSecSID sec_sid;
> +    int bus_num;
>  
>      sdev = sbus->pbdev[devfn];
>      if (!sdev) {
>          sdev = sbus->pbdev[devfn] = g_new0(SMMUDevice, 1);
>          smmu_init_sdev(s, sdev, bus, devfn);
> +    } else {
> +        bus_num = pci_bus_num(bus);
> +        pdev = pci_find_device(bus, bus_num, devfn);
> +        sec_sid = smmu_parse_pci_sec_sid(pdev);
> +
> +        if (sbc->validate_sec_sid) {
> +            sbc->validate_sec_sid(s, sec_sid, bus_num, devfn, &error_fatal);

do we need to check again given we implemented it already on supports_address_space path and smmu_init_sdev path? sec_sid is not going to change, right?

> +        }
> +        sdev->sec_sid = sec_sid;
>      }
>  
>      return &sdev->as;
>  }
>  
>  static const PCIIOMMUOps smmu_ops = {
> +    .supports_address_space = smmu_supports_address_space,
>      .get_address_space = smmu_find_add_as,
>  };


>  
> diff --git a/hw/arm/smmuv3-accel.c b/hw/arm/smmuv3-accel.c
> index 6fac9420cdf..5a0a689ebc9 100644
> --- a/hw/arm/smmuv3-accel.c
> +++ b/hw/arm/smmuv3-accel.c
> @@ -899,7 +899,7 @@ static bool smmuv3_accel_supports_as(PCIBus *bus, void *opaque, int devfn,
>          }
>          return false;
>      }
> -    return true;
> +    return smmu_supports_address_space(bus, opaque, devfn, errp);
>  }
>  /*
>   * Find or add an address space for the given PCI device.
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 0c367dc5221..04955d0691b 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1162,6 +1162,20 @@ static void smmuv3_fixup_event(SMMUEventInfo *event, hwaddr iova)
>      }
>  }
I think you should split that patch. First patch dedicated to sec_sid settings and validation, second related to the changes below.>  
> +static AddressSpace *smmuv3_bypass_target_as(SMMUv3State *s,
> +                                             SMMUSecSID sec_sid,
> +                                             int iommu_idx)
why is it called "bypass"> +{
> +    g_assert(iommu_idx >= SMMU_SEC_SID_NS &&
> +             iommu_idx < SMMU_SEC_SID_NUM);
> +
> +    if (smmu_sec_sid_is_secure(sec_sid) &&
> +        iommu_idx == SMMU_SEC_SID_S) {
> +        return smmu_get_address_space(&s->smmu_state, SMMU_SEC_SID_S);
> +    }
> +    return smmu_get_address_space(&s->smmu_state, SMMU_SEC_SID_NS);
> +}
> +
>  /* Entry point to SMMU, does everything. */
>  static IOMMUTLBEntry smmuv3_translate(IOMMUMemoryRegion *mr, hwaddr addr,
>                                        IOMMUAccessFlags flag, int iommu_idx)
> @@ -1169,7 +1183,7 @@ static IOMMUTLBEntry smmuv3_translate(IOMMUMemoryRegion *mr, hwaddr addr,
>      SMMUDevice *sdev = container_of(mr, SMMUDevice, iommu);
>      SMMUv3State *s = sdev->smmu;
>      uint32_t sid = smmu_get_sid(sdev);
> -    SMMUSecSID sec_sid = SMMU_SEC_SID_NS;
> +    SMMUSecSID sec_sid = sdev->sec_sid;
>      SMMUv3RegBank *bank = smmuv3_bank(s, sec_sid);
>      SMMUEventInfo event = {.type = SMMU_EVT_NONE,
>                             .sid = sid,
> @@ -1186,6 +1200,8 @@ static IOMMUTLBEntry smmuv3_translate(IOMMUMemoryRegion *mr, hwaddr addr,
>      };
>      SMMUTLBEntry *cached_entry = NULL;
>  
> +    entry.target_as = smmuv3_bypass_target_as(s, sec_sid, iommu_idx);
> +
>      qemu_mutex_lock(&s->mutex);
>  
>      if (!smmu_enabled(s, sec_sid)) {
> @@ -1461,6 +1477,32 @@ static inline bool smmu_hw_secure_implemented(SMMUv3State *s)
>      return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SECURE_IMPL);
>  }
>  
> +static bool smmuv3_validate_sec_sid(SMMUState *bs, SMMUSecSID sec_sid,
> +                                    int bus_num, int devfn, Error **errp)
> +{
> +    SMMUv3State *s = ARM_SMMUV3(bs);
> +
> +    if (sec_sid != SMMU_SEC_SID_S) {
> +        return true;
> +    }
> +
> +    if (s->accel) {
> +        error_setg(errp, "PCI device %02x:%02x.%x: sec-sid=secure "
> +                   "is not supported with SMMUv3 acceleration",
> +                   bus_num, PCI_SLOT(devfn), PCI_FUNC(devfn));
> +        return false;
> +    }
> +
> +    if (!smmu_hw_secure_implemented(s)) {
> +        error_setg(errp, "PCI device %02x:%02x.%x: sec-sid=secure "
> +                   "requires S_IDR1.SECURE_IMPL=1",
> +                   bus_num, PCI_SLOT(devfn), PCI_FUNC(devfn));
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>  {
>      SMMUState *bs = ARM_SMMU(s);
> @@ -2567,6 +2609,7 @@ static void smmuv3_class_init(ObjectClass *klass, const void *data)
>      DeviceClass *dc = DEVICE_CLASS(klass);
>      ResettableClass *rc = RESETTABLE_CLASS(klass);
>      SMMUv3Class *c = ARM_SMMUV3_CLASS(klass);
> +    SMMUBaseClass *sbc = ARM_SMMU_CLASS(klass);
>  
>      dc->vmsd = &vmstate_smmuv3;
>      resettable_class_set_parent_phases(rc, NULL, NULL, smmu_reset_exit,
> @@ -2576,6 +2619,7 @@ static void smmuv3_class_init(ObjectClass *klass, const void *data)
>      device_class_set_props(dc, smmuv3_properties);
>      dc->hotpluggable = false;
>      dc->user_creatable = true;
> +    sbc->validate_sec_sid = smmuv3_validate_sec_sid;
>  
>      object_class_property_set_description(klass, "accel",
>          "Enable SMMUv3 accelerator support. Allows host SMMUv3 to be "
> @@ -2649,6 +2693,8 @@ static void smmuv3_iommu_memory_region_class_init(ObjectClass *klass,
>  
>      imrc->translate = smmuv3_translate;
>      imrc->notify_flag_changed = smmuv3_notify_flag_changed;
> +    imrc->attrs_to_index = smmu_attrs_to_index;
> +    imrc->num_indexes = smmu_num_indexes;
>  }
>  
>  static const TypeInfo smmuv3_type_info = {
Thanks

Eric

