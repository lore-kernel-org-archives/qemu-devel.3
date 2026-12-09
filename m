Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E70606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XvI44zHj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CyP6wPz/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFNf-0003zz-LS; Wed, 09 Dec 2026 05:58:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbFNe-0003z8-0G
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:58:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbFNb-00066a-T0
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:58:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796813915;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=unkZ0A9rzlgfqqNit2YSq5tVDPXJFaGS2dORbG7eQ8k=;
 b=XvI44zHjhvgc360oXvCjyd31QF6FPa5G6XJCbwGXwgaCSGyiAnn7vpOpglM2ra9lAqlXeQ
 YLdSnFJymduoSQ8rCm0A7oW+NVgYDMYfCzkWtB8wo/KuNOYNVhq15SmsGPtv9Tl2c4K0q+
 J1ML6gB1tuyVa0WFsOZAjoVXjBQWdio=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-280-M4ShzUOmPHCLVwz3MBze-A-1; Wed, 9 Dec 2026 10:58:32 +0000
X-MC-Unique: M4ShzUOmPHCLVwz3MBze-A-1
X-Mimecast-MFC-AGG-ID: M4ShzUOmPHCLVwz3MBze-A_1796813912
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4903fc8537aso510527f8f.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 02:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796813911; x=1797418711; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=unkZ0A9rzlgfqqNit2YSq5tVDPXJFaGS2dORbG7eQ8k=;
 b=CyP6wPz/UgKvs2Ag6TQzFOua22rMcboWybs7ZEcr07rrNdGWOYQDmbNSrgM44dFhaD
 6QOzOil/YSFJUfNCEZ+RqUAGlXtovixetNY/O78ptVbSVlOO36WS2wLaLSY9ACpAqWAh
 vLIM2zjR/MU+XW0GeeQpPt0/ero9C548kKSp/3QwQvV+RBZIqS8itA4+L5mP/JlC8eII
 I/Jaci2bdRXf/75ys9qyHSxxe+PUeUGYZAjATk89vKv1rUKbvoefJIq8JlnoVb/Z5R+r
 S3tN+108MvWsaRRs9OPBvuo/uKT7OYT1n79RwgjmUbTOZXR2B5tU2axK1seuluVosFNm
 q79Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813911; x=1797418711;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=unkZ0A9rzlgfqqNit2YSq5tVDPXJFaGS2dORbG7eQ8k=;
 b=WpWIGnce+G/T8L+ArnkGmiXJ0JdzXEcQWsj8eC3Y/2zGO6Qepswg4R4/wRMvLuTv+D
 /F2doKQPNOTD9qv99dRHPKnWOyK1mjzfV5QRAemjcbiw3teStBlJ2wUPez9NTWiIU/7Q
 XdGBbrIceKmgPUFvnocQhvfF5low2lDdJgP1E4ZwITVSzLxRJ1GtDKvbmmx+nxfXLQ15
 cSrll3LnsXTmE11scsHh+A9gcr/15d8PGR1s6OiOXgkYvYo2wuM5W0Ygs/UZoDBB665b
 60KUlLgCNNI0w2EnxErJVWHF3B8ff+3XiV7Sf46sou7qU3EbslMjp4VzA6LpbOJbZkKs
 zGaw==
X-Forwarded-Encrypted: i=1;
 AL+hErFOd6x6noOgRcihL8B/84xmtRHvUx/s9BP/hE6SzBjD4TdcSHADq9jFmN/c41EVYg2AhIDP1tJgCBNx@nongnu.org
X-Gm-Message-State: AB4q+uEgBg41fM7ahas0ztdgKdC0Jg7LrTrCh2PDHoDFMVROAwouMXLm
 w5t0Yn16ewHi6Fj8rQNwb9+HZoV+Z7O4KXGrD5dV9C71STR0LMexMr84eqBDhtz06XZUe70RsZ2
 2kDDxhpLXQ1Z8hyhEUCwBXaUfxescwFtbdv0Ph4SXsfKB1aOHy0UAS0Kd
X-Gm-Gg: AZFdTZeBBayVCskSRq5dovNWls4JWb4VJxOk/oXZsJsaopFrtyHPVaSAFzSz3f6L8Qi
 gqRh5ZW5Amd+E9HKphLP61N1LhOA1fWK/OQWxBNjYEWYsmMKtgZa4pFWSZTSpuOoJtpzEYEy/D4
 RtWpyQk98flo9Wd1NGcEBE3VxdFb7FcqtShX1kyACzC8rnHvRulxh0TSKtD4zsc6mGbWKpI8YvR
 MmFt2WLYB9f+NIh0SL+6P619/gAR43WCGHIYFEXSjK8ZK681RuvNQg3UU8e2X0f7XZZcT2llvyo
 1hsaKd2U526bcsw5KWjZHWcr7Oz0vaeYkeeG73INJR8vpKmhNzkCm4z5HY+FVHfLE0L/MRzbB13
 s8k4W1avvaFDvVeMmkfwB+nX4W/nUN5YOiVpcvCx8segtqXrmXFA1eBNfu0+gAENf7d+zOUWm8i
 8+1YYwy4ri4Xo4oFE=
X-Received: by 2002:a05:6000:420d:b0:4ac:7595:6f67 with SMTP id
 ffacd0b85a97d-4e04737c0cdmr4369331f8f.40.1796813911642; 
 Wed, 09 Dec 2026 02:58:31 -0800 (PST)
X-Received: by 2002:a05:6000:420d:b0:4ac:7595:6f67 with SMTP id
 ffacd0b85a97d-4e04737c0cdmr4369299f8f.40.1796813911180; 
 Wed, 09 Dec 2026 02:58:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671560sm5593565f8f.23.2026.12.09.02.58.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:58:30 -0800 (PST)
Message-ID: <b24a17aa-a4f9-4f63-baac-2cbc2cfc7a7b@redhat.com>
Date: Wed, 9 Dec 2026 11:58:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 34/35] hw/arm/smmuv3: Add the secure-impl property
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Zhao Liu <zhao1.liu@intel.com>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114160731.3629605-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114160731.3629605-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:07 PM, Tao Tang wrote:
> Add the secure-impl property and advertise the resolved value through
> S_IDR1.SECURE_IMPL. The default auto mode follows the availability of
> the Secure memory address space, allowing the SMMU to follow the
> machine's Secure configuration without a separate global override.
> 
> Resolve auto and validate the result in smmu_validate_property(). Reject
> secure-impl=on without Secure memory or stage-1 translation support.
> Select the available IRQ outputs after resolving the property.
> 
> Document the relationship to virt Secure configuration and explicit
> arm-smmuv3 device creation.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  docs/system/arm/virt.rst | 11 +++++++++++
>  include/hw/arm/smmuv3.h  |  2 ++
>  hw/arm/smmuv3.c          | 37 ++++++++++++++++++++++++++++++++++++-
>  hw/core/machine.c        |  1 +
>  4 files changed, 50 insertions(+), 1 deletion(-)
> 
> diff --git a/docs/system/arm/virt.rst b/docs/system/arm/virt.rst
> index 5f6dd179786..1876fb02e88 100644
> --- a/docs/system/arm/virt.rst
> +++ b/docs/system/arm/virt.rst
> @@ -289,6 +289,17 @@ User-creatable SMMUv3 devices
>        -device pxb-pcie,id=pcie.1,numa_node=1
>        -device arm-smmuv3,primary-bus=pcie.1,id=smmuv3.1
>  
> +  ``secure-impl`` accepts ``on``, ``off``, or the default ``auto``. In
> +  ``auto`` mode, the ``secure-memory`` link determines whether the Secure
> +  programming interface is enabled. On virt, this link is controlled by the
> +  machine's ``secure`` option. Secure support requires Secure memory and
> +  Stage 1 support. Secure Stage 2 is not supported.
> +
> +  This property also applies to user-created devices, for example::
> +
> +      -M virt,secure=on
> +      -device arm-smmuv3,primary-bus=pcie.0,secure-impl=on
> +
>    *Accelerated SMMUv3 (nested translation)*
>  
>    The ``accel=on`` option enables hardware-accelerated nested translation
> diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
> index cb05cb19e32..b7574107038 100644
> --- a/include/hw/arm/smmuv3.h
> +++ b/include/hw/arm/smmuv3.h
> @@ -89,6 +89,8 @@ struct SMMUv3State {
>      OnOffAuto ats;
>      OasMode oas;
>      SsidSizeMode ssidsize;
> +    OnOffAuto secure_impl;
> +
>      /* SMMU CMDQV extension */
>      OnOffAuto cmdqv;
>  
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index b37b388c75e..6a00f6b99fa 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -354,6 +354,8 @@ static void smmuv3_init_id_regs(SMMUv3State *s)
>  
>      sbank->idr[1] = FIELD_DP32(sbank->idr[1], S_IDR1, S_SIDSIZE,
>                                 SMMU_IDR1_SIDSIZE);
> +    sbank->idr[1] = FIELD_DP32(sbank->idr[1], S_IDR1, SECURE_IMPL,
> +                               s->secure_impl == ON_OFF_AUTO_ON);
>      smmuv3_accel_idr_override(s);
>  }
>  
> @@ -2409,7 +2411,7 @@ static const MemoryRegionOps smmu_mem_ops = {
>  
>  int smmuv3_get_num_irqs(SMMUv3State *s)
>  {
> -    return SMMU_IRQ_NUM;
> +    return s->secure_impl == ON_OFF_AUTO_ON ? SMMU_IRQ_NUM : SMMU_IRQ_NUM_NS;
>  }
>  
>  static void smmu_init_irq(SMMUv3State *s, SysBusDevice *dev)
> @@ -2442,6 +2444,32 @@ static void smmu_reset_exit(Object *obj, ResetType type)
>  
>  static bool smmu_validate_property(SMMUv3State *s, Error **errp)
>  {
> +    SMMUState *bs = ARM_SMMU(s);
> +    bool secure_as_available = bs->secure_memory != NULL;
> +
> +    if (s->secure_impl == ON_OFF_AUTO_AUTO) {
> +        s->secure_impl = secure_as_available ? ON_OFF_AUTO_ON
> +                                             : ON_OFF_AUTO_OFF;
> +    }
> +
else if to avoid redoing the check?> +    if (s->secure_impl == ON_OFF_AUTO_ON && !secure_as_available) {
> +        error_setg(errp,
> +                   "secure-impl=on requires a secure-memory address space");
> +        return false;
> +    }
> +
> +    /*
> +     * When SECURE_IMPL == 1, stage 1 must be supported according to
> +     * (IHI 0070G.b) 6.3.53 SMMU_S_IDR1, Page 442.
> +     */
> +    if (s->secure_impl == ON_OFF_AUTO_ON &&
> +        s->stage && !strcmp(s->stage, "2")) {
> +        error_setg(errp,
> +                    "secure-impl=on requires stage=1 or stage=nested");
> +        return false;
> +    }
> +
> +
>      if (s->oas != OAS_MODE_44 && s->oas != OAS_MODE_48 &&
>          s->oas != OAS_MODE_AUTO) {
>          error_setg(errp, "QEMU SMMUv3 model only implements auto, "
> @@ -2626,6 +2654,13 @@ static const Property smmuv3_properties[] = {
>      DEFINE_PROP_SSIDSIZE_MODE("ssidsize", SMMUv3State, ssidsize,
>                                SSID_SIZE_MODE_AUTO),
>      DEFINE_PROP_ON_OFF_AUTO("cmdqv", SMMUv3State, cmdqv, ON_OFF_AUTO_AUTO),
> +    /*
> +     * SECURE_IMPL field in S_IDR1 register.
> +     * Indicates whether Secure state is implemented.
> +     * Defaults to auto.
> +     */
> +    DEFINE_PROP_ON_OFF_AUTO("secure-impl", SMMUv3State, secure_impl,
> +                            ON_OFF_AUTO_AUTO),
>  };
>  
>  static void smmuv3_instance_init(Object *obj)
> diff --git a/hw/core/machine.c b/hw/core/machine.c
> index ed9bf8f5008..cd69f1d9159 100644
> --- a/hw/core/machine.c
> +++ b/hw/core/machine.c
> @@ -46,6 +46,7 @@ GlobalProperty hw_compat_11_1[] = {
>      { "pci-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
>      { "pcie-root-port", "speed", "16" },
>      { "virtio-blk-device", "fua", "off" },
> +    { TYPE_ARM_SMMUV3, "secure-impl", "off" },
>  };
>  const size_t hw_compat_11_1_len = G_N_ELEMENTS(hw_compat_11_1);
>  


Besides looks goot to me

Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric


