Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21D9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OdN0Axu8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBLs-00011a-0C; Thu, 17 Dec 2026 08:16:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xeBLq-00010o-1l
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:16:54 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xeBLm-0005Cr-Sf
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:16:53 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so480936f8f.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797513409; x=1798118209; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=P3hOJY6ebGEgswWCjmjq+kWoUfZSSQUve1CmKTspw9U=;
 b=OdN0Axu8xUQHT+pkHg3GYrLx8+C43VKQJ1EAUc02D2JxzLCHiXLAfjYnxTJgpevxJ7
 ChlKx9Qz/cgFdEVVfzfuK5Uwk2SGLaMMdFj2SCRXEUaJ7Pswdp1jY5aAnhDzahL7rZEB
 BsLYd/h+jaHtz09y4TAHHxUx7PO8JYt/whXtTd3kmmC16LXfOsA7tc2wMu1+d6P+H6az
 tQW7/L2fRhF+qDPuQ/qXxqwFge3ahzHz0xEIPINY9+VKNPFYSHKilwYlLWNA6CZbFgL3
 Q9hiAGeFnJD8j9flewxn4CgKMoLLKAL6Bq3Obk8KWa4vfnjtSVC1WKrNyr9Xs6Ae0fhF
 u9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513409; x=1798118209;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=P3hOJY6ebGEgswWCjmjq+kWoUfZSSQUve1CmKTspw9U=;
 b=FzXuj78N09OojT9jhBmXTtlscCO5sWMuUD6689YFkHUzkzfjSzEzQ2pj0TPe0mLN9D
 szN83+Ek0njBXa4BDmrAxl4oO54FS61XafxhqbFvG6gIpbp5wy9dlWtAhDSR7xeZmF9q
 PSds1RPXsrQBBeXOQvOpPRs3wMjynQCwK+Ab92i0NCpAquaCYIKZif9F+Pdj1MWflsnt
 SHOFQ5FMbQJ7/SDWh/RXJkV3w1ShC8z6AbDhiwl1UWSoUw5dUTJ1FIFdsLJ5AmETJOX7
 94xbbtOnooP/rijgqXORdPgACaLwVwI2utdx1SyOiRHk9ZATD9/Bslp7GBWGGFBgpd91
 ijGw==
X-Gm-Message-State: AB4q+uE0jfDjk4GHXhqekkujeCYKv9NH3zSoGGa+6X65FGk9qwxDVg3Q
 Dth0h4TJQxbJVAQmmpng43+SM4MPJlKzxBmnwUYNIO62PRnsxz10Uc2JlLITfRAxuw2r394gPsx
 Bde/IIok=
X-Gm-Gg: AZFdTZe+oX6SaSSzFsRJeKCasS1z+4EOI1zsFf2hSVAMrPYBI29nUyJgs87T+Re5Wsi
 uE5mB/tIdrvo4Whg5vNv+69+W6WNN+hyYZrSLFp0JiwlUHnmAQkNcHzEBkI8f7P86XstM/Ua6cp
 4NcMyJ39yRjSEPuPZwRdWZcfdoQPWs/TQ7Bmkct+sybQ/7ehkv9rBh6TPfgVdhiP0EGURLASehw
 EP/689GUB9dI0ciddcWaRdGwbvvER20lC+qCcJ1+Sd511QpUYRCeXW5UPcLd9xShvRP8bbocvTp
 H/oeKhlfTKxQDu1HLnpEa7ndsbglLsu+VLzA8PkiFlNRmZYfLJ/xKQeRh8BTMu5hWY8TUqQr/f8
 2Q3c4+Ne108Hm3+SZb1Ec8v2+aE7+7fWBdOowwGXvCRUgVQC4amtGxVaAXw5egQZ1KliQGpWs/J
 AlipXtoBkRX6KxdQMCttizc+Yve1G+qm9nR847hN2Qvobou3oUz4qC8i+XeFV9yaFKEUGVbqSPe
 Y+zzMxET7FOrsAl9n/+rzh09Ep/AOr25zowc01enDlfOKLjaAJTQz+HL/DJfm7mPMPial9xUJwx
 HmIqMMAo3YeNPLCm4xg3/2QGfLZOvnmCtg/7czPuc98cmqNllavDdw==
X-Received: by 2002:a05:6000:420d:b0:4e5:5137:a620 with SMTP id
 ffacd0b85a97d-4ec1c8360e1mr3572514f8f.19.1797513408973; 
 Thu, 17 Dec 2026 05:16:48 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:11d4:dc4a:65ef:b2d4])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm12000294f8f.43.2026.12.17.05.16.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:16:48 -0800 (PST)
Date: Thu, 17 Dec 2026 13:16:46 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Eric Auger <eauger@redhat.com>
Cc: qemu-devel@nongnu.org, Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
 Gustavo Romero <gromero@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/2] hw/arm/smmuv3: define Root registers and x-root
 flag
Message-ID: <ayPgvsSBF2VsP3FG@linaro.org>
References: <20261126-jmac-smmu-root-registers-v3-0-b46a8ac59b6d@linaro.org>
 <20261126-jmac-smmu-root-registers-v3-1-b46a8ac59b6d@linaro.org>
 <18b5aaf4-e6bb-4622-899a-bc0c7984e7d5@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18b5aaf4-e6bb-4622-899a-bc0c7984e7d5@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wr1-x430.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 04:22:38PM +0100, Eric Auger wrote:
> Hi Jim,
> 
> On 11/26/26 10:44 AM, Jim MacArthur wrote:
> > From: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> > 
> > Adds all the non-optional SMMUv3.3 Root registers. These registers
> > do nothing at the moment, but accessors are provided for future
> > use.
> > 
> > The extra space will only be allocated if x-root is set to true. This
> > is off by default, and in most machines the Root registers will be
> > outside the SMMU register space and hence inaccessible.
> Naive question, what is the exact rationale to support MMIO without the rest of the functionality?

Fair question! Later on in our support for RME Device Assignment, we'll need
Granule Protection checks for the SMMU, and we'll need the Root registers to
do this. The actual GPC work relies on some of the SMMU patches Tao Tang is
trying to get in [1] so we're trying to get preliminary work in where
possible.

I'll add this point to the commit message and put in support for migration
in an upcoming patch series. Thanks for the review.

Jim

[1] https://lore.kernel.org/qemu-devel/20261215095517.3401069-1-tangtao1634@phytium.com.cn/

> 
> > 
> > Based on original work by Pierrick Bouvier <pierrick.bouvier@linaro.org>
> > 
> > Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
> > ---
> >  hw/arm/smmuv3.c                | 241 ++++++++++++++++++++++++++++++++++++++++-
> >  include/hw/arm/smmuv3-common.h |  30 +++++
> >  include/hw/arm/smmuv3.h        |  14 +++
> >  3 files changed, 284 insertions(+), 1 deletion(-)
> > 
> > diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> > index 2a9721b87e..70aecb92ea 100644
> > --- a/hw/arm/smmuv3.c
> > +++ b/hw/arm/smmuv3.c
> > @@ -316,6 +316,14 @@ static void smmuv3_init_id_regs(SMMUv3State *s)
> >      s->idr[5] = FIELD_DP32(s->idr[5], IDR5, GRAN64K, 1);
> >      s->aidr = 0x1;
> >      smmuv3_accel_idr_override(s);
> > +
> > +    /*
> > +     * Initialize Root bank. This register is inaccessible if we don't have
> > +     * Root, so the value can be 1 in all cases.
> > +     */
> > +    s->root.idr0 = FIELD_DP32(s->root.idr0, ROOT_IDR0, ROOT_IMPL, 1);
> > +    /* Set this to 1 when SMMU Realms are implemented */
> > +    s->root.idr0 = FIELD_DP32(s->root.idr0, ROOT_IDR0, REALM_IMPL, 0);
> >  }
> >  
> >  bool smmuv3_ats_enabled(SMMUv3State *s)
> > @@ -343,6 +351,11 @@ static void smmuv3_reset(SMMUv3State *s)
> >      s->gerrorn = 0;
> >      s->statusr = 0;
> >      s->gbpa = SMMU_GBPA_RESET_VAL;
> > +
> > +    s->root.cr0 = 0;
> > +    s->root.cr0ack = 0;
> > +    s->root.gpf_far = 0;
> > +    s->root.gpt_cfg_far = 0;
> >  }
> >  
> >  static int smmu_get_ste(SMMUv3State *s, dma_addr_t addr, STE *buf,
> > @@ -1769,6 +1782,110 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
> >      return MEMTX_OK;
> >  }
> >  
> > +/*
> > + * Check we are from the Root PA space to read from or write to the
> > + * SMMU Root register area.
> > + */
> > +static bool smmu_check_root_access(SMMUv3State *s, MemTxAttrs attrs,
> > +                                   hwaddr offset, bool is_read)
> > +{
> > +    /* Check if the access is from Root PA */
> > +    if (attrs.space != ARMSS_Root) {
> > +        qemu_log_mask(LOG_GUEST_ERROR,
> > +            "%s: Non-root %s attempt at offset 0x%" PRIx64 " (%s)\n",
> > +            __func__, is_read ? "read" : "write", offset,
> > +            is_read ? "RAZ" : "WI");
> > +        return false;
> > +    }
> > +    return true;
> > +}
> > +
> > +static MemTxResult smmu_root_writel(SMMUv3State *s, hwaddr offset,
> > +                                    uint64_t data, MemTxAttrs attrs)
> > +{
> For 64b registers don't you want to handle + 4 offsets too? Same for read? Looks strange you don't have any.> +    switch (offset) {
> > +    case A_ROOT_IDR0:
> > +    case A_ROOT_IIDR:
> > +    case A_ROOT_CR0ACK:
> > +        /* RO registers, write ignored */
> > +        return MEMTX_OK;
> > +    case A_ROOT_TLBI_CTRL:
> > +        /* Optional, not implemented. Present if IDR0.RGPTM == 1 */
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_BASE_UPDATE:
> > +        /* Unimplemented at present; has side effects */
> > +        return MEMTX_OK;
> > +    case A_ROOT_CR0:
> > +        s->root.cr0 = data;
> > +        s->root.cr0ack = s->root.cr0;
> > +        return MEMTX_OK;
> > +    default:
> > +        qemu_log_mask(LOG_UNIMP,
> > +                      "%s unhandled 32-bit access at 0x%"PRIx64" (WI)\n",
> > +                      __func__, offset);
> > +        /*
> > +         * Locations not associated with a register (including registers that we
> > +         * have not implemented yet) are RES0, and will follow RAZ/WI behaviour.
> > +         */
> > +        return MEMTX_OK;
> > +    }
> > +}
> > +
> > +static MemTxResult smmu_root_writell(SMMUv3State *s, hwaddr offset,
> > +                                     uint64_t data, MemTxAttrs attrs)
> > +{
> > +    switch (offset) {
> > +    case A_ROOT_GPT_BASE:
> > +        s->root.gpt_base = data;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_BASE_CFG:
> > +        s->root.gpt_base_cfg = data;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPF_FAR:
> > +        s->root.gpf_far = data;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_CFG_FAR:
> > +        s->root.gpt_cfg_far = data;
> > +        return MEMTX_OK;
> > +    case A_ROOT_TLBI:
> > +        /* Optional, not implemented. Present if ROOT_IDR0.RGPTM == 1 */
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_BASE2:
> > +        s->root.gpt_base2 = data;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPCBW:
> > +        /* Optional, not implemented. Present if ROOT_IDR0.GPTS == 1 */
> > +        return MEMTX_OK;
> > +    default:
> > +        qemu_log_mask(LOG_UNIMP,
> > +                      "%s unhandled 64-bit access at 0x%"PRIx64" (WI)\n",
> > +                      __func__, offset);
> > +        /* RES0; See smmu_root_writel */
> > +        return MEMTX_OK;
> > +    }
> > +}
> > +
> > +static MemTxResult smmu_write_root(SMMUv3State *s, hwaddr offset, uint64_t data,
> > +                                   unsigned size, MemTxAttrs attrs)
> > +{
> > +    MemTxResult r;
> > +
> > +    switch (size) {
> > +    case 8:
> > +        r = smmu_root_writell(s, offset, data, attrs);
> > +        break;
> > +    case 4:
> > +        r = smmu_root_writel(s, offset, data, attrs);
> > +        break;
> > +    default:
> > +        r = MEMTX_ERROR;
> > +        break;
> > +    }
> > +
> > +    trace_smmuv3_write_mmio(offset, data, size, r);
> > +    return r;
> > +}
> > +
> >  static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
> >                                     unsigned size, MemTxAttrs attrs)
> >  {
> > @@ -1776,6 +1893,18 @@ static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
> >      SMMUv3State *s = ARM_SMMUV3(sys);
> >      MemTxResult r;
> >  
> > +    if (offset >= SMMUV3_ROOT_REG_OFFSET) {
> > +        if (!smmu_check_root_access(s, attrs, offset, false)) {
> > +            /*
> > +             * As per 6.2.8, accesses in any PA space other
> > +             * than Root are completed as RAZ/WI.
> > +             */
> > +            trace_smmuv3_write_mmio(offset, data, size, MEMTX_OK);
> > +            return MEMTX_OK;
> > +        }
> > +        return smmu_write_root(s, offset, data, size, attrs);
> > +    }
> > +
> >      /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
> >      offset &= ~0x10000;
> >  
> > @@ -1918,6 +2047,99 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
> >      }
> >  }
> >  
> > +static MemTxResult smmu_root_readl(SMMUv3State *s, hwaddr offset,
> > +                                   uint64_t *data, MemTxAttrs attrs)
> > +{
> > +    switch (offset) {
> > +    case A_ROOT_IDR0:
> > +        *data = s->root.idr0;
> > +        return MEMTX_OK;
> > +    case A_ROOT_IIDR:
> > +        *data = s->root.iidr;
> > +        return MEMTX_OK;
> > +    case A_ROOT_TLBI_CTRL:
> > +        /* Optional, not implemented. Present if ROOT_IDR0.RGPTM == 1 */
> > +        *data = 0;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_BASE_UPDATE:
> > +        /* Not a regular register; reads as 0 once update is complete */
> > +        *data = 0;
> > +        return MEMTX_OK;
> > +    case A_ROOT_CR0:
> > +        *data = s->root.cr0;
> > +        return MEMTX_OK;
> > +    case A_ROOT_CR0ACK:
> > +        *data = s->root.cr0ack;
> > +        return MEMTX_OK;
> > +    default:
> > +        qemu_log_mask(LOG_UNIMP,
> > +                      "%s unhandled 32-bit access at 0x%"PRIx64" (RAZ)\n",
> > +                      __func__, offset);
> > +        *data = 0;
> > +        /* RES0; See smmu_root_writel */
> > +        return MEMTX_OK;
> > +    }
> > +}
> > +
> > +static MemTxResult smmu_root_readll(SMMUv3State *s, hwaddr offset,
> > +                                    uint64_t *data, MemTxAttrs attrs)
> > +{
> > +    switch (offset) {
> > +    case A_ROOT_GPT_BASE:
> > +        *data = s->root.gpt_base;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_BASE_CFG:
> > +        *data = s->root.gpt_base_cfg;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPF_FAR:
> > +        *data = s->root.gpf_far;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_CFG_FAR:
> > +        *data = s->root.gpt_cfg_far;
> > +        return MEMTX_OK;
> > +    case A_ROOT_TLBI:
> > +        /* Optional, not implemented. Present if ROOT_IDR0.RGPTM == 1 */
> > +        *data = 0;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPT_BASE2:
> > +        *data = s->root.gpt_base2;
> > +        return MEMTX_OK;
> > +    case A_ROOT_GPCBW:
> > +        /* Optional, not implemented. Present if ROOT_IDR0.GPTS == 1 */
> > +        *data = 0;
> > +        return MEMTX_OK;
> > +    default:
> > +        qemu_log_mask(LOG_UNIMP,
> > +                      "%s unhandled 64-bit access at 0x%"PRIx64" (RAZ)\n",
> > +                      __func__, offset);
> > +        *data = 0;
> > +        /* RES0; See smmu_root_writel */
> > +        return MEMTX_OK;
> > +    }
> > +}
> > +
> > +static MemTxResult smmu_read_root(SMMUv3State *s, hwaddr offset, uint64_t *data,
> > +                                  unsigned size, MemTxAttrs attrs)
> > +{
> > +    MemTxResult r;
> > +
> > +    switch (size) {
> > +    case 8:
> > +        r = smmu_root_readll(s, offset, data, attrs);
> > +        break;
> > +    case 4:
> > +        r = smmu_root_readl(s, offset, data, attrs);
> > +        break;
> > +    default:
> > +        r = MEMTX_ERROR;
> > +        break;
> > +    }
> > +
> > +    trace_smmuv3_read_mmio(offset, *data, size, r);
> can we have specific trace points for root accesses?> +    return r;
> > +}
> > +
> > +
> >  static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
> >                                    unsigned size, MemTxAttrs attrs)
> >  {
> > @@ -1925,6 +2147,19 @@ static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
> >      SMMUv3State *s = ARM_SMMUV3(sys);
> >      MemTxResult r;
> >  
> > +    if (offset >= SMMUV3_ROOT_REG_OFFSET) {
> > +        if (!smmu_check_root_access(s, attrs, offset, true)) {
> > +            /*
> > +             * As per 6.2.8, accesses in any PA space other
> > +             * than Root are completed as RAZ/WI.
> > +             */
> > +            trace_smmuv3_read_mmio(offset, *data, size, MEMTX_OK);
> > +            return MEMTX_OK;
> > +        }
> > +
> > +        return smmu_read_root(s, offset, data, size, attrs);
> > +    }
> > +
> >      /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
> >      offset &= ~0x10000;
> >  
> > @@ -2063,7 +2298,9 @@ static void smmu_realize(DeviceState *d, Error **errp)
> >      qemu_mutex_init(&s->mutex);
> >  
> >      memory_region_init_io(&sys->iomem, OBJECT(s),
> > -                          &smmu_mem_ops, sys, TYPE_ARM_SMMUV3, 0x20000);
> > +                          &smmu_mem_ops, sys, TYPE_ARM_SMMUV3,
> > +                          s->has_root ? SMMUV3_REGS_SIZE + SMMUV3_ROOT_PAGE_SIZE
> > +                                      : SMMUV3_REGS_SIZE);
> >  
> >      sys->mrtypename = TYPE_SMMUV3_IOMMU_MEMORY_REGION;
> >  
> > @@ -2153,6 +2390,8 @@ static const Property smmuv3_properties[] = {
> >      /* Identifier used for ACPI IORT SMMUv3 (and DSDT for CMDQV) generation */
> >      DEFINE_PROP_UINT8("identifier", SMMUv3State, identifier, 0),
> >      DEFINE_PROP_BOOL("accel", SMMUv3State, accel, false),
> > +    DEFINE_PROP_BOOL("x-root", SMMUv3State, has_root, false),
> > +
> >      /* GPA of MSI doorbell, for SMMUv3 accel use. */
> >      DEFINE_PROP_UINT64("msi-gpa", SMMUv3State, msi_gpa, 0),
> >      /*
> > diff --git a/include/hw/arm/smmuv3-common.h b/include/hw/arm/smmuv3-common.h
> > index 4609975edf..a8919d5be6 100644
> > --- a/include/hw/arm/smmuv3-common.h
> > +++ b/include/hw/arm/smmuv3-common.h
> > @@ -411,6 +411,36 @@ REG32(EVENTQ_IRQ_CFG2,     0xbc)
> >  
> >  #define A_IDREGS           0xfd0
> >  
> > +/*
> > + * SMMUV3_ROOT_REG_OFFSET is implementation dependent. QEMU fixes this at one
> implementation defined
> it is named Root Control Page in the spec, right? In the prositive can we use the same terminology here?> + * address for now, but this may need to vary at some point to suit actual
> > + * hardware implementations.
> Shouldn't be SMMUV3_ROOT_REG_OFFSET a property then. Why is it set to 0x20000
> Don't we have other pages inbetwee, optional pages, realm?> + */
> > +#define SMMUV3_PAGE_SIZE        0x10000
> > +#define SMMUV3_REGS_SIZE        (2 * SMMUV3_PAGE_SIZE) /* Page 0 and Page 1 */
> I would add mandatory pages> +#define SMMUV3_ROOT_REG_OFFSET  0x20000
> so you decide to put the root ctrl page at 0x20000. This is an arbitrary choice for the layout.
> 
> > +#define SMMUV3_ROOT_PAGE_SIZE   SMMUV3_PAGE_SIZE
> ROOT_CTRL_PAGE_SIZE would be clearer I think> +
> > +REG32(ROOT_IDR0,            0x0)
> > +    FIELD(ROOT_IDR0, ROOT_IMPL,   0,  1)
> > +    FIELD(ROOT_IDR0, BGTPM,       1,  1)
> > +    FIELD(ROOT_IDR0, RGPTM,       2,  1)
> > +    FIELD(ROOT_IDR0, REALM_IMPL,  3,  1)
> > +    FIELD(ROOT_IDR0, BA_REALM,   22, 10)
> > +
> > +REG32(ROOT_IIDR,             0x8)
> > +REG32(ROOT_CR0,             0x20)
> > +REG32(ROOT_CR0ACK,          0x24)
> > +REG64(ROOT_GPT_BASE,        0x28)
> > +REG64(ROOT_GPT_BASE_CFG,    0x30)
> > +REG64(ROOT_GPF_FAR,         0x38)
> > +REG64(ROOT_GPT_CFG_FAR,     0x40)
> > +REG64(ROOT_TLBI,            0x50)
> > +REG32(ROOT_TLBI_CTRL,       0x58)
> > +REG64(ROOT_GPT_BASE2,       0x60)
> > +REG32(ROOT_GPT_BASE_UPDATE, 0x68)
> > +REG32(ROOT_GPCBW,           0x70)
> this one is 64-bit> +
> >  /* Commands */
> >  
> >  typedef enum SMMUCommandType {
> > diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
> > index d39fe8850b..a8b354438c 100644
> > --- a/include/hw/arm/smmuv3.h
> > +++ b/include/hw/arm/smmuv3.h
> > @@ -34,6 +34,18 @@ typedef struct SMMUQueue {
> >       uint8_t log2size;
> >  } SMMUQueue;
> >  
> > +typedef struct SMMUv3RootRegBank {
> > +    uint32_t idr0;
> > +    uint32_t iidr;
> > +    uint32_t cr0;
> > +    uint32_t cr0ack;
> > +    uint64_t gpt_base;
> > +    uint64_t gpt_base_cfg;
> > +    uint64_t gpf_far;
> > +    uint64_t gpt_cfg_far;
> > +    uint64_t gpt_base2;
> > +} SMMUv3RootRegBank;
> > +
> so we add some regs in the state but we don't update VMStateDescription. What about migration?>  struct SMMUv3State {
> >      SMMUState     smmu_state;
> >  
> > @@ -80,6 +92,8 @@ struct SMMUv3State {
> >      OnOffAuto cmdqv;
> >  
> >      Notifier machine_done;
> > +    bool has_root;
> > +    SMMUv3RootRegBank root;
> >  };
> >  
> >  typedef enum {
> > 
> Thanks
> 
> Eric
> 

