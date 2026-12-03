Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C036606A336
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YuEXaSmm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ97X-0007ZP-Gt; Thu, 03 Dec 2026 10:53:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ97J-0007G6-Uu
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:53:08 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ97H-0004kX-37
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:53:05 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso43365e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313180; x=1796917980; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3NwSe/W0cDVQeK+7bEKYLbqIZIBiXwlvIHdtRIsH/cU=;
 b=YuEXaSmm1te7tkZDQt28QgAS9Ao7bbTBy71bSgdigjYKsx7VA15Huj7gJ4lE0md/iC
 ShviHLmJju2DQtf1L5dV/lRzYjlvG8/oIp92MvrgpzOMtOBya6moPwbZk3mRO0AIDGZY
 i9pGeoE+4nlpH0ZM0auoG8XDx8CS/2o1dqhb+PSRrT1DGg7fc8UfPTfRsrMxxDXyG0W3
 1YcsDwBGBKDB6XrVwOvJMlRWOSv3R2g6nRtD/Csv2xQZM12Ed2XyX4SiE8TiWULbY8NY
 RP12VurS9anP7yK0boWTqMwvdD38S6hI1Sa6g8Jpn/mMfyYslb3k1Bvcp/6Zvjf3rGH8
 qT6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313180; x=1796917980;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3NwSe/W0cDVQeK+7bEKYLbqIZIBiXwlvIHdtRIsH/cU=;
 b=Bg8JpOo8MdUsCQqYySQ+BVTj+VwTLONpacpt1KVyWuCQnYQS5DiIChEp9nOx/pCNd9
 oIsY2a3PGJmHRorrV+ehf/KH1ObfG2xe5jcMzp5ZHr61sWpOy3meTRlclwD1vmrbQCZS
 ryFLRMRjCqE2iiwI4jas991JP56ncKOmzwYhXiC33/8Yz8SQyagDDwlZvJ4sD3XZu+Vx
 nTfi+RyzqHfcqfKtOtth8NOO+lKfEbZ9AjKmerELcnUo/0Dyx182ff70q9QswyY/VYdH
 5AxxIh0OijUGCYwS1a8fzlH+QUeMede7fyNd0RyNk87Y4BLVfV0hSP/FjR2sW18itrg1
 gyFg==
X-Forwarded-Encrypted: i=1;
 AL+hErE6Jrkf8BMBC0JGBw3ZB9S3k9uVYIeB9i50F5Bxo8gEhWZ9FMtRWfLCNUdxHfFFfoNhUCRLyVFaqQYy@nongnu.org
X-Gm-Message-State: APuU4Z9vqkSrc94AJxEO/LtHjh8aDEZvWilfAG9FhZTkgOJ/I7C6SocV
 1L+FkPrPoE5T9u/xyLzy1l/5anRiUhLpuMNzu/wxGWdillBNO+/P9WJUyNUE6zA/yQ==
X-Gm-Gg: AZFdTZfs/ptYayCyIS81rZ1GcvIlmeMH+FK1yiupuw5rqJdaYdP4DeFUkUEqg5PtZ1B
 aFKV7XPfokWaBQZYolCJuqWrn9bwZsVgyvWujBGdyJt8lbISOjrZ0ePQSMNbfokmUiAIm1uy8Oq
 AqPM+IopvGzRB9NwJ+Y+cw6ya2wCeB08/3/seNTRFLX6ySFDs4VGnMt/i/yT9M5KQHipFPMusQW
 DTBwP+LKbVzlublkUcNEe6tfTqzs8PaBQGsj456idTaR6tj7M9/+1v7BfSiTgSxaG3JLQblsrvF
 2hYElF4wAr/oqg65Uq7MUYwbAtpOLyN5QLn/miu/3Er8YidYYHUQrjomAkSQrNE12lnWXy5wJC2
 9SjQG6576yuaSlWKilxLOaZhXhoWKVLh1AHais9dsSjl///B7j+EnZDIiQlje4EjwK5NoUmOPYp
 NlK8TsevudVHNMfaI597iL0E3d98IQN+KNiDgMxaVzWE6aXxB/+4wYZfY0msmUEb0RUytv8lDHF
 QDHiITAKH6bkHdvoVVrtW9LFqmKfCXCMaQ5uil9NUdNuFhpPySHD3tJzOL+RwhivpVX5B/j6RZ4
 19w8ZBlpQFi8CvOMa7rLr9obuSL0daLCKhvWPpPP0ek+NeoEfN6pbnskMlQyCqH51jmNDw==
X-Received: by 2002:a05:600d:a:b0:4a1:d2f2:9fbd with SMTP id
 5b1f17b1804b1-4bbe21b7993mr961485e9.0.1796313179460; 
 Thu, 03 Dec 2026 07:52:59 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906e4ce6sm790300935e9.4.2026.12.03.07.52.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:52:58 -0800 (PST)
Date: Thu, 3 Dec 2026 15:52:54 +0000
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
Subject: Re: [PATCH v6 15/35] hw/arm/smmuv3: Limit IOMMU notifications to
 Non-secure targets
Message-ID: <axGQVtSxeJhNB1Kh@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=smostafa@google.com; helo=mail-wm1-x330.google.com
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

On Sun, Nov 15, 2026 at 12:17:49AM +0800, Tao Tang wrote:
> IOMMU notifiers are supported only for Non-secure devices. Add a wrapper
> for full invalidation notifications and filter range notifications by
> the target SEC_SID before walking the registered notifier list.
> 
> Keep the underlying common notifier helpers unchanged. Command handlers
> can then select whether to notify according to the invalidation target.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>

Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 27 +++++++++++++++++++++------
>  1 file changed, 21 insertions(+), 6 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index f7ca3859bc2..ce00461210b 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1307,10 +1307,16 @@ static void smmuv3_notify_iova(IOMMUMemoryRegion *mr,
>  /* invalidate an asid/vmid/iova range tuple in all mr's */
>  static void smmuv3_inv_notifiers_iova(SMMUState *s, int asid, int vmid,
>                                        dma_addr_t iova, uint8_t tg,
> -                                      uint64_t num_pages, int stage)
> +                                      uint64_t num_pages, int stage,
> +                                      SMMUSecSID sec_sid)
>  {
>      SMMUDevice *sdev;
>  
> +    /* IOMMU notifiers are supported only for Non-secure devices. */
> +    if (sec_sid != SMMU_SEC_SID_NS) {
> +        return;
> +    }
> +
>      QLIST_FOREACH(sdev, &s->devices_with_notifiers, next) {
>          IOMMUMemoryRegion *mr = &sdev->iommu;
>          IOMMUNotifier *n;
> @@ -1324,6 +1330,14 @@ static void smmuv3_inv_notifiers_iova(SMMUState *s, int asid, int vmid,
>      }
>  }
>  
> +static void smmuv3_inv_notifiers_all(SMMUState *s, SMMUSecSID sec_sid)
> +{
> +    /* IOMMU notifiers are supported only for Non-secure devices. */
> +    if (sec_sid == SMMU_SEC_SID_NS) {
> +        smmu_inv_notifiers_all(s);
> +    }
> +}
> +
>  static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>                                 SMMUSecSID sec_sid)
>  {
> @@ -1352,7 +1366,8 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>      if (!tg) {
>          trace_smmuv3_range_inval(sec_sid, vmid, asid, addr,
>                                   tg, 1, ttl, leaf, stage);
> -        smmuv3_inv_notifiers_iova(s, asid, vmid, addr, tg, 1, stage);
> +        smmuv3_inv_notifiers_iova(s, asid, vmid, addr, tg, 1, stage,
> +                                  sec_sid);
>          if (stage == SMMU_STAGE_1) {
>              smmu_iotlb_inv_iova(s, asid, vmid, addr, tg, 1, ttl, sec_sid);
>          } else {
> @@ -1376,7 +1391,7 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>          trace_smmuv3_range_inval(sec_sid, vmid, asid, addr, tg,
>                                   num_pages, ttl, leaf, stage);
>          smmuv3_inv_notifiers_iova(s, asid, vmid, addr, tg,
> -                                  num_pages, stage);
> +                                  num_pages, stage, sec_sid);
>          if (stage == SMMU_STAGE_1) {
>              smmu_iotlb_inv_iova(s, asid, vmid, addr, tg,
>                                  num_pages, ttl, sec_sid);
> @@ -1530,7 +1545,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>  
>              trace_smmuv3_cmdq_tlbi_nh_asid(sec_sid, asid);
> -            smmu_inv_notifiers_all(&s->smmu_state);
> +            smmuv3_inv_notifiers_all(bs, sec_sid);
>              smmu_iotlb_inv_asid_vmid(bs, asid, vmid, sec_sid);
>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
> @@ -1561,7 +1576,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>          }
>          case SMMU_CMD_TLBI_NSNH_ALL:
>              trace_smmuv3_cmdq_tlbi_nsnh();
> -            smmu_inv_notifiers_all(&s->smmu_state);
> +            smmuv3_inv_notifiers_all(bs, SMMU_SEC_SID_NS);
>              smmu_iotlb_inv_all(bs);
>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>                  cmd_error = SMMU_CERROR_ILL;
> @@ -1590,7 +1605,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>              }
>  
>              trace_smmuv3_cmdq_tlbi_s12_vmid(vmid);
> -            smmu_inv_notifiers_all(&s->smmu_state);
> +            smmuv3_inv_notifiers_all(bs, SMMU_SEC_SID_NS);
>              smmu_iotlb_inv_vmid(bs, vmid, SMMU_SEC_SID_NS);
>              break;
>          }
> -- 
> 2.34.1
> 

