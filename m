Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7544606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+YM2d1b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZDzX-0007RA-Lr; Thu, 03 Dec 2026 16:05:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZDzO-0007KH-8f
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:05:15 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZDzK-0005q5-HX
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:05:12 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a018493d57so21085e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 13:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796331908; x=1796936708; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HJ2yko7y3s93sxKRIfZW3lHry9VbuokLHr7cDAdU24A=;
 b=S+YM2d1b+MD/VokyM7zITXV5ijBWFsHpsJxe61YZn61fWQdMbmBMuX481T84DK78o1
 29qYXaFV+Qri7vwo5pdNFEx90dRY8gc5Jp9mP7+8iiUXcE/cWq+aka+hEJZRHxLFE6zQ
 rxLVU9GKIIaMZRpVCtP8ahmn6fQNna5Sf+LbmkmGq2Ompb/mMupUzTTrvLCW+LzApPO0
 phQnozhL4/MMnbbz9v/Dtdie6lvXanGkxYfTu6Y8/ZDvPPoJBbieFY1K1RXlDOqnamz8
 nCOwpv1M6Ls+xr7A/nA4Rh/naZ/PFWJiWCcsmp7iKP7T3I6+mpMjKzChaKOvEw0IEpNb
 5umw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796331908; x=1796936708;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HJ2yko7y3s93sxKRIfZW3lHry9VbuokLHr7cDAdU24A=;
 b=wXBMFMVtumuXGMjoWZ6xM6O+fLVyqR/vBVs68+5+EaXp04osHNCJhsxzTu5YxyHgvp
 Y3Ak6cAER4WnzF7Ws31ulC56jzuVo5IM/vVGt+nXA9zVa21tdvcZPW9gXqKFT4r4FMWj
 oz02HXSx5pompmtoi/hAb6q1E+EuTU2xtbkcp+Ajnw7O8r/8AMjuzpny+JyiyW6fQvzT
 cNjCiLmAcxDXz5ENZKJYCOSU7BRonwOzcEEKoWrw3KCR1o2VB7yw9BCStgERKWZ/OLu+
 UOitvCj1+tpBDpCGGn6BJI4FAvIVKcuIzkGooZ1ITRswrn40ov9AcMOz9ytbzGgVe60D
 SfpA==
X-Forwarded-Encrypted: i=1;
 AL+hErGnz03xFHy4lPCN02WSnc4oBimZRacGrIAd/cjCVbRWx7np4g+QHKtNqOS+9ZONeaAz4JH453lWMroa@nongnu.org
X-Gm-Message-State: APuU4Z+9W/yjnHHvRy7HXIVqoOlghT14N9K0WBTQjl1VvZYN3om9+aoe
 JKVID0PmRaXSIIlOred4Vcf5ADAo4JYY0g/cxCCUNhsgNG85nKED+eLhmPwhKa1aKA==
X-Gm-Gg: AZFdTZeCKmo4S0TO+4wxGyrndMN4WbkwlTm3ODmq4dUsV271kHJvvf1GJlr+xeBZVNh
 AAOcKhKwWG0Xa2gXERGNpRhcXwmxyZ+m0l2q0NtiDCkzYJgTw/fwQ/Pkl2uxlDOkZks625uys84
 2H3o76++ECUos+hiV+2kBoC8W1FKmUXoEFG24OwFzVe8EuBhRxjmrmeGiltVo+qGDPmzLk7PZDp
 RQGWeR/JU2XpnK/EcCZbWDgRD5fT6pEi4zJiBXTYIVfFIQQoUHO51zsraI/BFLz+Po7lt+H5UYn
 3cgC6kaixfRX1Gmo7+e7qZZYRK3bwueTmZnwCt4WEd7lABE3RB9TfxZNOn4b08yNT+Fape0Exrx
 AaRrt0PduBcggasiSPQpUrJyxWa8VQVyKlgLDZbISQxCkF18g6x9eaKyG40N63E8W7A7cNfE6kt
 4qS+y1/F4eU0S7Ea6hH/s3UHMEvWLf8TQI9oVRtLed9/WfPjfCq8Or62vXRPJ6u9BMpATvMouNA
 6B6nUBGuFjeBvEHEXbfrNG24Bdoow3+NDgbUv9OhXHDNzEjypab7pKdjIPYCh0Dy+wpbVlBu4EI
 nc99IUMgGUeFxvmE2sEkxUXywkULJxqh21dmLg+5OJ9sefjREqie12uhzsRtZdDh3vkXag==
X-Received: by 2002:a05:600c:8b34:b0:4bb:a5e1:74a1 with SMTP id
 5b1f17b1804b1-4bbead25fb6mr64355e9.1.1796331907934; 
 Thu, 03 Dec 2026 13:05:07 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb63sm1392007f8f.37.2026.12.03.13.05.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:05:06 -0800 (PST)
Date: Thu, 3 Dec 2026 21:05:02 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 26/35] hw/arm/smmuv3: Determine register bank from
 MMIO offset
Message-ID: <axHZfiLD29if3cLe@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161940.3648277-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161940.3648277-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.099, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:19:40AM +0800, Tao Tang wrote:
> Modify the main MMIO handlers to select the target register bank from the
> memory-mapped offset.
> 
> Offsets in the Secure register window select SMMU_SEC_SID_S and are
> normalized by subtracting SMMU_SECURE_REG_START. Other offsets select the
> Non-secure bank. Pass the selected SEC_SID to the register access helpers,
> where the normalized bank-local offset identifies the register.
> 
> Keep bank-specific differences explicit, such as S_IDR5 being unimplemented.
> This patch implements Non-secure and Secure bank dispatch and prepares for
> later access checks; Realm and Root programming interfaces are not modeled.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> Reviewed-by: Eric Auger <eric.auger@redhat.com>
> ---
>  hw/arm/smmuv3.c | 84 ++++++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 70 insertions(+), 14 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 138ca178a1a..54647964c21 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1742,10 +1742,25 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>      return 0;
>  }
>  
> +static bool smmuv3_reg_is_raz_wi(hwaddr offset, SMMUSecSID reg_sec_sid)
> +{
> +    switch (offset) {
> +    case A_IDR5:
> +    case A_IIDR:
> +    case A_STATUSR:
> +    case A_IDREGS ... A_IDREGS + 0x2f:
> +        return reg_sec_sid != SMMU_SEC_SID_NS;

This check and the next one (reg_sec_sid == SMMU_SEC_SID_S) are the
same and can be replaced with the helper smmu_sec_sid_is_secure()

> +    case A_AIDR:
> +        return reg_sec_sid == SMMU_SEC_SID_S;
> +    default:
> +        return false;
> +    }
> +}
> +
>  static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
> -                               uint64_t data, MemTxAttrs attrs)
> +                                uint64_t data, MemTxAttrs attrs,
> +                                SMMUSecSID reg_sec_sid)
>  {
> -    SMMUSecSID reg_sec_sid = SMMU_SEC_SID_NS;
>      SMMUv3RegBank *bank = smmuv3_bank(s, reg_sec_sid);
>  
>      switch (offset) {
> @@ -1798,16 +1813,20 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>  }
>  
>  static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
> -                               uint64_t data, MemTxAttrs attrs)
> +                               uint64_t data, MemTxAttrs attrs,
> +                               SMMUSecSID reg_sec_sid)
>  {
>      Error *local_err = NULL;
> -    SMMUSecSID reg_sec_sid = SMMU_SEC_SID_NS;
>      SMMUv3RegBank *bank = smmuv3_bank(s, reg_sec_sid);
>  
>      switch (offset) {
>      case A_CR0:
> +        if (reg_sec_sid == SMMU_SEC_SID_S) {
> +            data &= ~SMMU_S_CR0_RESERVED;
> +        }
>          bank->cr[0] = data;
> -        bank->cr0ack = data & ~SMMU_CR0_RESERVED;
> +        bank->cr0ack = data & ~(reg_sec_sid == SMMU_SEC_SID_S ?
> +                               SMMU_S_CR0_RESERVED : SMMU_CR0_RESERVED);
>          /* in case the command queue has been enabled */
>          smmuv3_cmdq_consume(s, &local_err, reg_sec_sid);
>          if (local_err) {
> @@ -1850,7 +1869,9 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          if (data & R_GBPA_UPDATE_MASK) {
>              /* Ignore update bit as write is synchronous. */
>              bank->gbpa = data & ~R_GBPA_UPDATE_MASK;
> -            smmuv3_accel_attach_gbpa_hwpt(s, &local_err);
> +            if (reg_sec_sid == SMMU_SEC_SID_NS) {
> +                smmuv3_accel_attach_gbpa_hwpt(s, &local_err);
> +            }
>          }
>          break;
>      case A_STRTAB_BASE: /* 64b */
> @@ -1991,16 +2012,35 @@ static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
>      SMMUState *sys = opaque;
>      SMMUv3State *s = ARM_SMMUV3(sys);
>      MemTxResult r;
> +    SMMUSecSID reg_sec_sid = SMMU_SEC_SID_NS;
>  
>      /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
>      offset &= ~0x10000;
>  
> +    /*
> +     * Dispatch the Non-secure window directly. After access validation,
> +     * translate the Secure window to its bank-local register offsets.
> +     */
> +    if (offset >= SMMU_SECURE_REG_START) {
> +        reg_sec_sid = SMMU_SEC_SID_S;
> +        offset -= SMMU_SECURE_REG_START;
> +    }
> +
> +    if (smmuv3_reg_is_raz_wi(offset, reg_sec_sid)) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: write to undefined register: bank=%d "
> +                      "offset=0x%" PRIx64 " (WI)\n",
> +                      __func__, reg_sec_sid, offset);
> +        trace_smmuv3_write_mmio(offset, data, size, MEMTX_OK);
> +        return MEMTX_OK;
> +    }
> +
>      switch (size) {
>      case 8:
> -        r = smmu_writell(s, offset, data, attrs);
> +        r = smmu_writell(s, offset, data, attrs, reg_sec_sid);
>          break;
>      case 4:
> -        r = smmu_writel(s, offset, data, attrs);
> +        r = smmu_writel(s, offset, data, attrs, reg_sec_sid);
>          break;
>      default:
>          r = MEMTX_ERROR;
> @@ -2012,9 +2052,9 @@ static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
>  }
>  
>  static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
> -                               uint64_t *data, MemTxAttrs attrs)
> +                               uint64_t *data, MemTxAttrs attrs,
> +                               SMMUSecSID reg_sec_sid)
>  {
> -    SMMUSecSID reg_sec_sid = SMMU_SEC_SID_NS;
>      SMMUv3RegBank *bank = smmuv3_bank(s, reg_sec_sid);
>  
>      switch (offset) {
> @@ -2043,9 +2083,9 @@ static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
>  }
>  
>  static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
> -                              uint64_t *data, MemTxAttrs attrs)
> +                              uint64_t *data, MemTxAttrs attrs,
> +                              SMMUSecSID reg_sec_sid)
>  {
> -    SMMUSecSID reg_sec_sid = SMMU_SEC_SID_NS;
>      SMMUv3RegBank *bank = smmuv3_bank(s, reg_sec_sid);
>  
>      switch (offset) {
> @@ -2135,6 +2175,7 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>          *data = 0;
>          return MEMTX_OK;
>      default:
> +    unhandled:

This label is unused.

Otherwise,
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

>          *data = 0;
>          qemu_log_mask(LOG_UNIMP,
>                        "%s unhandled 32-bit access at 0x%"PRIx64" (RAZ)\n",
> @@ -2149,16 +2190,31 @@ static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
>      SMMUState *sys = opaque;
>      SMMUv3State *s = ARM_SMMUV3(sys);
>      MemTxResult r;
> +    SMMUSecSID reg_sec_sid = SMMU_SEC_SID_NS;
>  
>      /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
>      offset &= ~0x10000;
> +    if (offset >= SMMU_SECURE_REG_START) {
> +        reg_sec_sid = SMMU_SEC_SID_S;
> +        offset -= SMMU_SECURE_REG_START;
> +    }
> +
> +    if (smmuv3_reg_is_raz_wi(offset, reg_sec_sid)) {
> +        *data = 0;
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "%s: read from undefined register: bank=%d "
> +                      "offset=0x%" PRIx64 " (RAZ)\n",
> +                      __func__, reg_sec_sid, offset);
> +        trace_smmuv3_read_mmio(offset, *data, size, MEMTX_OK);
> +        return MEMTX_OK;
> +    }
>  
>      switch (size) {
>      case 8:
> -        r = smmu_readll(s, offset, data, attrs);
> +        r = smmu_readll(s, offset, data, attrs, reg_sec_sid);
>          break;
>      case 4:
> -        r = smmu_readl(s, offset, data, attrs);
> +        r = smmu_readl(s, offset, data, attrs, reg_sec_sid);
>          break;
>      default:
>          r = MEMTX_ERROR;
> -- 
> 2.34.1
> 

