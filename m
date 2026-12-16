Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D630606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S2GNHpeu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HtpEmCao
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlha-0008Ir-B7; Wed, 16 Dec 2026 04:53:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdlhK-0007wp-CC
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:53:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdlhI-0004wz-3s
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:53:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797414797;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=6mlkxS/qzIah2yR8ZnHexnZexosPpwMbflvBWj2Soho=;
 b=S2GNHpeuNzM5WyFP5590XOrpm2JuPL9hfxHByjpFovAaM7D62dc1jWYfecLHswpCiKE9DZ
 fGmfzYsBWSRKvuqPY/6ZbyA3y94QgeYDulf/Phv8zlO++NpWwbdO/Fwd+T6etUN+HV5a/N
 NGGr92BHD4z7ygNNrqC5kay95YP+mJA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-396-s_mtryFOMaqdhvsobco3gA-1; Wed, 16 Dec 2026 09:53:15 +0000
X-MC-Unique: s_mtryFOMaqdhvsobco3gA-1
X-Mimecast-MFC-AGG-ID: s_mtryFOMaqdhvsobco3gA_1797414794
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc3a3f2161so12815135e9.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797414794; x=1798019594; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6mlkxS/qzIah2yR8ZnHexnZexosPpwMbflvBWj2Soho=;
 b=HtpEmCaoFdF6r6ykO8EfuC31BybPPQCGeqD1CIuXWkYpJzvnups++ISGVu86kiA7dM
 BlaIcJvbiIxnV2/lRdyR5f8gPG6VLugBVVNQfMh7M1QYQzeHy8lS86+pSNrsKQKIbl/c
 pKojP2eWVtg0PrvJPgiu18s5BV0BdTNWWLt9Pujvyvj+vtDhbez+g26iw2cDzAi/pjzY
 du2l+qcz1kcKXaj2a3HyDDUwZ155XvbK61/CVCn2p0Z69d80dOEomOGkp242m7N3L3XR
 focTQuap9sfUZDAxjBHBk42X4sEBSzQi7Mu741QJyrnKdtv9Uksn/cZv3rAuep/3fJwV
 y1CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414794; x=1798019594;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6mlkxS/qzIah2yR8ZnHexnZexosPpwMbflvBWj2Soho=;
 b=tPo6RWh6NcswX4gG7+WrLIYSHaB3ydiueEFYriHwHha7yf9gRWGrJdkVvYmE3hA8og
 51awxhXyZGPnQ+Th2fnBlJR2iWdGEKCmT49FONHTAVUUSZcdhAx8dowf/d4xybj6GBpA
 b2NFbtlGw5+/MlFrjjNnIUAx+BDgSmGZcZl2vXmilX4ZPCdp8kQ5qGbJjfXIYwRQfA+f
 wjCSMaNJQz9x5PM9SsNBVVSqZXhAcO/WHZ05ouuAt8Z0UVSSOSunWOcNY0fxAj3ki4d3
 mZJsN7xsbPJCoGdRBg9jBVKs2BZqQo8y+kSCID+81wU/rfwimLPcMfWNUTnwDlPeJmMF
 B9IA==
X-Forwarded-Encrypted: i=1;
 AL+hErFePGuXIeRucjSNWVn2PaDLSk9FsoAtDz0Xd6y5kTcJc5VONWGBLmYwU9OdKltcggNC/ZmFm4XLiC/n@nongnu.org
X-Gm-Message-State: AB4q+uGZg5Fbx3o3FHtNeoCfUzgUY+aCSGHkN4YOGX4dJq/GyIVJztEA
 Zmn1Z7wsWl2e3be0V1qDZY8QGU9pJpfauWBADGqSW2IbIhKnzKTsbbzyyW4Wq9cL2V/vuQCJ820
 KynxubJH9rZFVW+XY479CkvgenAl4XBnN6jAJHutqvCxyTBHY/KIPWgfE
X-Gm-Gg: AZFdTZfO7PsZRaajB/O1j5AntwCQuBUKpZH37jUQnfH0yHrqJy2tQs7fyf6r2WjhIA4
 SM2TjTc+MGP71SMhfOTp4BeUu1hwEmYF8EoPCW/sKkcbUEKK6bc4puv06STUiM4jl1s+UPe641I
 JT2/jujRjSrVqyx+nM6QW8aH3osiomNg5QkS+xPrzmbCyuXIOvB0rDXHt6S/SEaC2+FXQCcPAXK
 zEHPjNIR/lHiNEOGsQnJkUjQef/aQ2N9wZl8B9+lxc19mtf9DMVccJX84Qg5GhwfzlquW/aJfbB
 fuBSFaVocthNPpIXZTrpr1UummGRWAsrjk9DWEXOMqS60Er4u4NGmzf9F80K/ipXQZ7Mzjgm0Qs
 ZMec60QQYONzt7XKhCe1x3ZIqPFTao/xgToCnc67qvVmgAGWiyUCcmPk=
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id
 5b1f17b1804b1-4bd92d2f8c9mr35571865e9.19.1797414794438; 
 Wed, 16 Dec 2026 01:53:14 -0800 (PST)
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id
 5b1f17b1804b1-4bd92d2f8c9mr35571505e9.19.1797414794063; 
 Wed, 16 Dec 2026 01:53:14 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f2722sm4255514f8f.50.2026.12.16.01.53.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:53:13 -0800 (PST)
Message-ID: <8656c6ed-bf15-432c-b8ec-bdcb521ddd60@redhat.com>
Date: Wed, 16 Dec 2026 10:53:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/15] hw/pci/pci_bridge: Implement
 pci_bridge_engaged_in_io()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-14-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-14-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> Implement a helper function pci_bridge_engaged_in_io() which checks
> and warns if any device downstream of this bridge is trying to do DMA
> to this PCI bridge's control registers.  This can be used in places
> like rp_write_config() before calling pci_bridge_write_config() or
> pcie_cap_slot_write_config().
> 
> For PCI controllers, this kind of access to a control register is
> always something to warn on, because in real hardware the PCI device
> can't issue memory transactions that can reach the root port control
> registers at all.
> 
> Cc to stable as a following bugfix will require this function.
> 
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   include/hw/pci/pci_bridge.h | 20 ++++++++++++++++++++
>   hw/pci/pci_bridge.c         | 16 ++++++++++++++++
>   2 files changed, 36 insertions(+)
> 
> diff --git a/include/hw/pci/pci_bridge.h b/include/hw/pci/pci_bridge.h
> index f114f0a6517..3939d6ab190 100644
> --- a/include/hw/pci/pci_bridge.h
> +++ b/include/hw/pci/pci_bridge.h
> @@ -148,6 +148,26 @@ void pci_bridge_dev_unplug_cb(const HotplugHandler *hotplug_dev, DeviceState *de
>   void pci_bridge_dev_unplug_request_cb(const HotplugHandler *hotplug_dev,
>                                         DeviceState *dev, Error **errp);
>   
> +/**
> + * pci_bridge_engaged_in_io - check if any device under this bridge is doing IO
> + * @d: the PCI bridge to check
> + *
> + * Returns true if any device downstream of this bus has its
> + * MemReentrancyGuard engaged, meaning that it is currently inside
> + * e.g. one of its MMIO read or write functions. If true, this will be
> + * logged via warn_report_once().
> + *
> + * This should be used before calling functions like pci_bridge_write_config()
> + * or pcie_cap_slot_write_config(). If it returns true then the guest is
> + * trying to get some device on this bridge to do DMA to its own control
> + * registers. That is not possible on real PCI hardware, but it can happen on
> + * QEMU due to deficiencies in how we model the PCI address space. We mustn't
> + * allow the device to be re-entered via e.g. its reset method or hot-unplugged
> + * while it is in the middle of DMA, so the caller of this function should
> + * abandon processing the write attempt.
> + */
> +bool pci_bridge_engaged_in_io(PCIDevice *d);
> +
>   /*
>    * before qdev initialization(qdev_init()), this function sets bus_name and
>    * map_irq callback which are necessary for pci_bridge_initfn() to
> diff --git a/hw/pci/pci_bridge.c b/hw/pci/pci_bridge.c
> index e85932e41a9..c2322c8c864 100644
> --- a/hw/pci/pci_bridge.c
> +++ b/hw/pci/pci_bridge.c
> @@ -35,6 +35,7 @@
>   #include "hw/pci/pci_bus.h"
>   #include "qemu/module.h"
>   #include "qemu/range.h"
> +#include "qemu/error-report.h"
>   #include "qapi/error.h"
>   #include "hw/acpi/acpi_aml_interface.h"
>   #include "hw/acpi/pci.h"
> @@ -248,6 +249,21 @@ void pci_bridge_update_mappings(PCIBridge *br)
>       memory_region_transaction_commit();
>   }
>   
> +bool pci_bridge_engaged_in_io(PCIDevice *d)
> +{
> +    PCIBridge *s = PCI_BRIDGE(d);
> +    g_autofree char *name = NULL;
> +
> +    if (!qbus_engaged_in_io(BUS(pci_bridge_get_sec_bus(s)))) {
> +        return false;
> +    }
> +
> +    name = qdev_get_human_name(DEVICE(d));
> +    warn_report_once("Blocked reentrant IO to PCI bridge %s control registers",

I'd maybe say "Detected" instead of "Blocked", since the blocking does not 
take place here yet?

  Thomas


> +                     name);
> +    return true;
> +}
> +
>   /* default write_config function for PCI-to-PCI bridge */
>   void pci_bridge_write_config(PCIDevice *d,
>                                uint32_t address, uint32_t val, int len)


