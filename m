Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4ADD606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OQJhw5ax
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZE1Y-00007F-Dx; Thu, 03 Dec 2026 16:07:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZE1W-000072-Uy
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:07:26 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZE1V-0008Bh-5L
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:07:26 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb6860f867so2955e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 13:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796332043; x=1796936843; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FnlFWwbgFg2R8eYT1wi47vCEQSMEu6O3yYxovuYu+ec=;
 b=OQJhw5ax8LuiSuCsc64Oy0bwIx0iGu1CXZZ9653crBmdb0o4/6ll9Cy3hJSlqcY6hk
 oQdGclJ08/LlPadG6abYbtK90LSZ6bccBMdniUe7fMJGcYIAREQ8qLjsRCaB/ol3veSZ
 X/67bSWKaIWRdGGqtlAbSdxsZMfdJLjNap2L3prLSDIzaaofIUlIFjru9Cj6dcV47Edu
 U/wkBVuvX6I0+qpcz6lwaiw7h/dy/GvSz41u4kzQ5RJ0tqtwoUR/Rebp/WGchOhcCE3x
 SwP+2Vgn1dJNS+i4L43XaB4DKPwO8A2g1asxUXOqZkAZooIu8vVu1yD3MKYysM9MCsMG
 LyyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332043; x=1796936843;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FnlFWwbgFg2R8eYT1wi47vCEQSMEu6O3yYxovuYu+ec=;
 b=P4nZxT32Xub1l5GZkbmN6jkWghc6sNb+LVkaknIT494cQM/kpVNjDT+A91Lxo2BcNC
 LKqrjy4J3+V7xIWMz8hOjjJnKWZRbCu0jqVl9CDdq3NUvaJQg+1wSJYVpVnlGXax/Ubt
 mn8t5s6tMHunlpkRVqQJXjCCX6NwS3CEUf+biZLn1ShXhhPO0fDIRT8pbmXB1rqLfDrY
 W2I/sUohyR3W37Sd+sab52oGz7z0ZU+ZFq5Ib2wOrS8nLdpJ/KmWL/9j7GBtBkqgc5fB
 ppvmHU9Vs39RV+unZbBaJjnoI3hZSr7L1VOqhOja9g6Swz0jhN2Dtwx+oLuR/SFZxgS1
 gbVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGmEurSKg7Z2Npwm+2UMWUjkaN0KkUZaa2DijnUT+l9LWvnvgi26k+HAzQ4iWXZMyaoABOfaCn44FSQ@nongnu.org
X-Gm-Message-State: APuU4Z+CJIN9nm/vvEhIABKjPv2DXVP0DBD8nfJWQbRHmdaoLX75Zuzn
 lTIrpqUYaWcJIEP+oKKJxgmqYy9pqp4FLdfasVTkd14J6tJtew+SevO+Pbx/3/19jQ==
X-Gm-Gg: AZFdTZcnhroo7WCmcqtoE3utLLhFGpNOd/wVBHphGmhAZEzqCA4KoUrbxSlxuVRuUBv
 jomMYw/o/4/hxJR6sy3uuIbV8UFOJRzDvMDnbdFkeq3CjZnpcJW83OoshHnditMKB6isO7xOUTX
 PJ2lS6c7Wo5gnCg3oMwJVdtvmSe+ZgvcLHc2zxPXKqfNCcBFjJztvbyZgu/OcaZ2H8q14c6i218
 qfZ+RcHjdwX4RX/3EuQ1IiqNU9u3UMo6pDriCZyBTsL3/6QZgxZ2kVLXlblXUVsa4TmHvIUm0lQ
 icW9QM2IKWrKVihMPMY+UQRvwaL2r3CA4b7DEo/pnTbdMyfKJunkzXLzY8cspOhuAzjT3v0vd9D
 yNXkJZTooO82XKDKDnMcbHMZTZRxU0DqQvkloazJLktFL3AY0PguuXHHIbSfgyVhIhPoMEYmUZL
 QtcAT4Q6BkO97YLDkxb8s1QjtEmlRO75gUsvngSxGw4lb+2yvle6cqK9+UE4+/r8rIYUSQfIYu3
 L764dGK0YwyXb2ch9ZqbcT/NlUAq65bMhDk000mt5tL7tczoLDK4n1lyDzO/EpL1JozBPyLoBLW
 7ixu9fXLbAZ5tmTol4vmhR9i7tqgBVbXpuTS20W/Jah9PzKYDhXp8YDsJuADJiMggH3hYA==
X-Received: by 2002:a05:600c:89a:b0:4bb:eadb:f8b7 with SMTP id
 5b1f17b1804b1-4bbeadce4c6mr9325e9.21.1796332042988; 
 Thu, 03 Dec 2026 13:07:22 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8aadsm1466359f8f.18.2026.12.03.13.07.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:07:22 -0800 (PST)
Date: Thu, 3 Dec 2026 21:07:18 +0000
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
Subject: Re: [PATCH v6 28/35] hw/arm/smmuv3: Implement SMMU_S_INIT register
Message-ID: <axHaBrROQp16-43y@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161944.3648321-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161944.3648321-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=smostafa@google.com; helo=mail-wm1-x336.google.com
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
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:19:44AM +0800, Tao Tang wrote:
> Implement read/write handlers for the SMMU_S_INIT Secure-only register.
> 
> Writing INV_ALL provides a mechanism for software to perform a global
> invalidation of ALL caches within the SMMU, including IOTLBs and
> configuration caches across all security states.
> 
> The MMIO dispatcher decodes the target register bank from the offset and
> normalizes Secure-window offsets by subtracting SMMU_SECURE_REG_START
> before switching on the bank-local offset. S_INIT is a Secure-only
> register and its A_S_INIT constant is an absolute Secure-window offset,
> so the handler matches it using A_S_INIT - SMMU_SECURE_REG_START and
> rejects accesses through Non-secure banks.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  hw/arm/smmuv3.c     | 37 +++++++++++++++++++++++++++++++++++++
>  hw/arm/trace-events |  1 +
>  2 files changed, 38 insertions(+)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 97a8663349e..5c3d8b4bd98 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -402,6 +402,23 @@ static int smmu_get_ste(SMMUv3State *s, dma_addr_t addr, STE *buf,
>  
>  }
>  
> +static void smmuv3_invalidate_all_caches(SMMUv3State *s)
> +{
> +    SMMUState *bs = &s->smmu_state;
> +    QEMU_LOCK_GUARD(&s->mutex);
> +
> +    trace_smmuv3_invalidate_all_caches();
> +
> +    /* Clear all cached configs including STE and CD */
> +    if (bs->configs) {
> +        g_hash_table_remove_all(bs->configs);
> +    }
> +
> +    /* Invalidate all SMMU IOTLB entries */
> +    smmu_inv_notifiers_all(&s->smmu_state);
> +    smmu_iotlb_inv_all(bs);
> +}
> +
>  static SMMUTranslationStatus smmuv3_do_translate(SMMUv3State *s, hwaddr addr,
>                                                   SMMUTransCfg *cfg,
>                                                   SMMUEventInfo *event,
> @@ -2005,7 +2022,21 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>      case A_EVENTQ_IRQ_CFG1:
>      case A_EVENTQ_IRQ_CFG2:
>          return MEMTX_OK;
> +    case A_S_INIT - SMMU_SECURE_REG_START:
> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
> +            goto unhandled;
> +        }

Do we need these checks? Can't that be handled in smmuv3_reg_is_raz_wi()
instead. Otherwise:
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> +        if (data & R_S_INIT_INV_ALL_MASK) {
> +            /*
> +             * Complete synchronously, including when SMMUEN is set. Root
> +             * and GPC are not implemented; GPCEN must gate this operation
> +             * when that support is added.
> +             */
> +            smmuv3_invalidate_all_caches(s);
> +        }
> +        break;
>      default:
> +    unhandled:
>          qemu_log_mask(LOG_UNIMP,
>                        "%s Unexpected 32-bit access to 0x%"PRIx64" (WI)\n",
>                        __func__, offset);
> @@ -2186,6 +2217,12 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>      case A_EVENTQ_IRQ_CFG2:
>          *data = 0;
>          return MEMTX_OK;
> +    case A_S_INIT - SMMU_SECURE_REG_START:
> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
> +            goto unhandled;
> +        }
> +        *data = 0;
> +        return MEMTX_OK;
>      default:
>      unhandled:
>          *data = 0;
> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
> index 4130d16fad5..143f91a03e2 100644
> --- a/hw/arm/trace-events
> +++ b/hw/arm/trace-events
> @@ -67,6 +67,7 @@ smmuv3_cmdq_tlbi_s12_vmid(int vmid) "vmid=%d"
>  smmuv3_notify_flag_add(const char *iommu) "ADD SMMUNotifier node for iommu mr=%s"
>  smmuv3_notify_flag_del(const char *iommu) "DEL SMMUNotifier node for iommu mr=%s"
>  smmuv3_inv_notifiers_iova(const char *name, int asid, int vmid, uint64_t iova, uint8_t tg, uint64_t num_pages, int stage) "iommu mr=%s asid=%d vmid=%d iova=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" stage=%d"
> +smmuv3_invalidate_all_caches(void) "Invalidate all SMMU caches and TLBs"
>  smmu_reset_exit(void) ""
>  
>  #smmuv3-accel.c
> -- 
> 2.34.1
> 

