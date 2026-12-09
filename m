Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77204606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HbmK59cw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p/URxDkP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFcy-0007M7-L8; Wed, 09 Dec 2026 06:14:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbFcr-0007KF-4p
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:14:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbFco-0005KB-Gg
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:14:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796814857;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=s3FmUsJ6KLam3qNcFmmCm9GIVYV8/gYgUx2LWPMXxcI=;
 b=HbmK59cwW5H3687IIvvsF4fWedoZeoYTkqIs9tO0Ko9DZIUJ4ORQoH9ncSnESLrL+HdTNU
 ttkdgRQdkUIZz+uVAKYbvMXh28sObmnqGXKuA0wzPX+qshWodeWryI1YNgS/z7jWTo/JIA
 7TZEUzpamzsMvFWKo+/bWrNKHuQKaqc=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-55-Dze38_6sNIyrKKwgz-VFdQ-1; Wed, 9 Dec 2026 11:14:15 +0000
X-MC-Unique: Dze38_6sNIyrKKwgz-VFdQ-1
X-Mimecast-MFC-AGG-ID: Dze38_6sNIyrKKwgz-VFdQ_1796814854
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4b9fde3044dso4186685e9.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 03:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796814854; x=1797419654; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s3FmUsJ6KLam3qNcFmmCm9GIVYV8/gYgUx2LWPMXxcI=;
 b=p/URxDkPTf2wU9v1pdMO54FrXZKrcOjtPnqqMBGdaQvXzF8WkymdC5kYP93dzY+job
 FRGNB/TGGQ1mu2tqHe586Fu1LShzQyY5u7OThMbgO+nTEW1iXXv2BG9hLgv+ZWA/drHV
 +GIqACVbDafbZhokWuZLrslodJ7SS4lVp8gnTb/27TJOEDWvJDAaEa1aFGcs0rHAhYdq
 TKs2GWc1QdmrKzN3r1KigFtGbXR7EEZoG3IALOs6vcd8XxIX6nPioKi+aX4Ga3sPEfw4
 RbKONxVfJDml1Wmc9qauuunN5bAfW3yfy5Mmws4hyrSXzhkRKYoM/+fIEz/9lmkvZ471
 OTJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814854; x=1797419654;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s3FmUsJ6KLam3qNcFmmCm9GIVYV8/gYgUx2LWPMXxcI=;
 b=zbA5XQ6GQmHB7jwRsiZHcDXSp1SpHE4fhZDI/VbvHY18Cu3SY/DLELkyYoHYuCKvkk
 4j9P1Bon/ub505B9W3jL0ZWDvKJIu1yyoFFOu95vnnTBnpgO/f6AuBb2FSOS87yrsbCG
 VnAkWGmX7TKrISBDWOnmGGMIsHqpoKa/poia2Qa9GcJhHzdqBsN/FMra6K5MeOHs0iUs
 JkbE7bd0rhTThHBcxDEGwW6TJ+vBT48+dGplJM0IqATyUulyJwwPkhYHiBchsPtxLviY
 85uroki9EOnmpo8PTviD9G8hzn+dW5AhOEOU1a5blPE1GiD6m1so3rOGUQLhXSRMHjRC
 c4/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHmPd9zjE4oiz/ZYE3iDanOhBIzsN+QJTV/RJaHoXXdB3CH8us51AtQMOzchH5GiNSIfxm5Id+MPnG3@nongnu.org
X-Gm-Message-State: APuU4Z8gNKiEtta8JFcKnb/VUqE6T4ZdW4tY1upxOS6/6GiS3d00Fsnt
 vytvmVLn+ninmEYM95xk1FTZ0i7aZyDbuilUaIwQtVy/i5pytoxu/xZOd4WjjF7HBHH21CQFe8Y
 XxCtTZ8D3yDnsSOYNua8AynCccngUBiPqaJ7q2N1vuXmsFyvGSXGNh2yn
X-Gm-Gg: AZFdTZduvgykNwMcDJnrNE8whLkyYuHd3kPxh8aLeh582RGk6eLHlv+blIOAsjAu0a5
 sI/UW0Rs2buuKtsxlRyAYZyGX2ubP9CgLtK323KebtVWqORkQGOcBWUEGbWSFxhDwpjkC5P/dGu
 uS+4EZyB6dxx5+Ob0mIqZzHnuJAJ1YobeUvGbpUTv0qQGkN9lSAuvccUKLCGJjeS5yti8oFKkqZ
 d9lHpYIy6V6zRH99zyOqJbn3KUujs65+BLqTeYvDE7X8L4P2iE+ZZ9pfd+/5QfXzmgkVm7HiCb1
 QD+WpXkTijPSkzuQoVnQXWzw6O+4D0doNt/WLiq1y9ulCFDk3q9xjmITUFGwO276TWk1s0uIsXI
 EahjhPYwmXxxVmyjPcCURRuNOKjZ62woOM21K5Na+zO5sO76nCYbaYGza74/+CSw92ATDO2Uc/I
 OADstJQtuloOT+L7E=
X-Received: by 2002:a05:600c:c093:b0:4bb:6947:3e1d with SMTP id
 5b1f17b1804b1-4bc0ed290aamr35236505e9.20.1796814854414; 
 Wed, 09 Dec 2026 03:14:14 -0800 (PST)
X-Received: by 2002:a05:600c:c093:b0:4bb:6947:3e1d with SMTP id
 5b1f17b1804b1-4bc0ed290aamr35236175e9.20.1796814854000; 
 Wed, 09 Dec 2026 03:14:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11da44e0sm28915395e9.10.2026.12.09.03.14.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 03:14:13 -0800 (PST)
Message-ID: <a208815c-3d02-4310-a61b-f22ff16a451f@redhat.com>
Date: Wed, 9 Dec 2026 12:14:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 30/35] hw/pci: Add sec-sid property to PCIDevice
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, "Michael S . Tsirkin" <mst@redhat.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114160714.3629275-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114160714.3629275-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On 11/14/26 5:07 PM, Tao Tang wrote:
> Arm SMMUv3 uses a SEC_SID (StreamID Security state) to determine the
> security state of the programming interface that controls a transaction.
> The architecture explicitly states that the association between a device
> and its SEC_SID is a system-defined property, not something derived from
> the physical address space.
> 
> We need a way to represent this system-defined SEC_SID for PCI devices
> if we want to implement SMMU's Secure state. So that SMMUv3 can select
> the correct register bank and configuration when handling their streams.
> 
> This patch adds a new char *sec_sid field to PCIDevice, together with
> a "sec-sid" QOM property. The property is intended to carry the
> platform-defined SEC_SID for the device; for now only Non-secure and
> Secure security states are supported.
> 
> Validate the property in the PCI setter, accepting only the
> case-sensitive strings "non-secure" and "secure". Reject other values
> with an error when the property is set, so invalid values are caught
> in the PCI layer before reaching an SMMU.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  include/hw/pci/pci_device.h |  3 +++
>  hw/pci/pci.c                | 48 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 51 insertions(+)
> 
> diff --git a/include/hw/pci/pci_device.h b/include/hw/pci/pci_device.h
> index 5cac6e16886..6e6c49fdd19 100644
> --- a/include/hw/pci/pci_device.h
> +++ b/include/hw/pci/pci_device.h
> @@ -187,6 +187,9 @@ struct PCIDevice {
>      uint32_t max_bounce_buffer_size;
>  
>      char *sriov_pf;
> +
> +    /* Arm SMMU SEC_SID */
> +    char *sec_sid;
>  };
>  
>  static inline int pci_intx(PCIDevice *pci_dev)
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index d8b117799f3..c0ca836fce9 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -51,6 +51,7 @@
>  #include "hw/core/boards.h"
>  #include "hw/nvram/fw_cfg.h"
>  #include "qapi/error.h"
> +#include "qapi/visitor.h"
>  #include "qemu/cutils.h"
>  #include "pci-internal.h"
>  #include "qapi/qapi-builtin-type-infos.h"
> @@ -86,6 +87,46 @@ static const PropertyInfo prop_pci_busnr = {
>      .get = prop_pci_busnr_get,
>  };
>  
> +static void prop_pci_sec_sid_get(Object *obj, Visitor *v, const char *name,
> +                                void *opaque, Error **errp)
> +{
> +    qdev_prop_string.get(obj, v, name, opaque, errp);
> +}
> +
> +static void prop_pci_sec_sid_set(Object *obj, Visitor *v, const char *name,
> +                                void *opaque, Error **errp)
> +{
> +    PCIDevice *dev = PCI_DEVICE(obj);
> +    g_autofree char *value = NULL;
> +
> +    if (!visit_type_str(v, name, &value, errp)) {
> +        return;
> +    }
> +
> +    if (strcmp(value, "non-secure") && strcmp(value, "secure")) {
> +        error_setg(errp, "Invalid %s value '%s'; "
> +                   "expected 'non-secure' or 'secure'", name, value);
> +        return;
> +    }
> +
> +    g_free(dev->sec_sid);
> +    dev->sec_sid = g_steal_pointer(&value);
> +}
> +
> +static void prop_pci_sec_sid_release(Object *obj, const char *name,
> +                                    void *opaque)
> +{
> +    qdev_prop_string.release(obj, name, opaque);
> +}
> +
> +static const PropertyInfo prop_pci_sec_sid = {
> +    .type = "str",
> +    .qapi_type = &str_type_info,
> +    .get = prop_pci_sec_sid_get,
> +    .set = prop_pci_sec_sid_set,
> +    .release = prop_pci_sec_sid_release,
> +};
> +
>  static const Property pci_props[] = {
>      DEFINE_PROP_PCI_DEVFN("addr", PCIDevice, devfn, -1),
>      DEFINE_PROP_STRING("romfile", PCIDevice, romfile),
> @@ -107,6 +148,13 @@ static const Property pci_props[] = {
>      DEFINE_PROP_STRING("sriov-pf", PCIDevice, sriov_pf),
>      DEFINE_PROP_BIT("x-pcie-ext-tag", PCIDevice, cap_present,
>                      QEMU_PCIE_EXT_TAG_BITNR, true),
> +
> +    /*
> +     * System-defined, statically configured SEC_SID for this PCI device, used
> +     * by Arm SMMU. Only support "non-secure" and "secure" security states.
> +     */
> +    DEFINE_PROP("sec-sid", PCIDevice, sec_sid, prop_pci_sec_sid, char *),
can't you use a DEFINE_PROP_STRING and implement those checks on pci_qdev_realize()?

Thanks

Eric>      { .name = "busnr", .info = &prop_pci_busnr },
>  };
>  


