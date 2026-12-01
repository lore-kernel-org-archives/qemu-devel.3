Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479CE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dEsBr9lr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLNU-0000IQ-90; Tue, 01 Dec 2026 05:46:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYLNS-0000Hv-D6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:46:26 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYLNQ-0001mg-JF
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:46:26 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so68315515e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 02:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796121982; x=1796726782; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=38EfyUxxDaMesAXd72DGfHaoyEVOTdaGy6BdFvjOhDg=;
 b=dEsBr9lryIQ1OpLde6Wn72DGGyCGCEPpXIijCaKMNjfzMqhI+ArT9y1XcRKTu+oixR
 c7v6Ybm9zzerI+MpdnyhGxMqeHNUdkyo/BjXL5gaYznCeHv6j8CTl4e7VVTn/vrvLt1Q
 fjPfVNDPf4oaPERklea00CXqhfI7LiI1cErT7U3TWIG/wXH2FhWG7GU3hccWkAWBwnxw
 4aWe7z4mZHNXTDMH0pPVJebFI6fqqQjRaMT/awJvQ5befQO21pu3oC/TqUzx+wFuIn2P
 eRpCfUY3RbFomStci/BfqDNOZ0eVMzGVbZEAprkCilmHKz8NjQrs0BB9XtZxC/O83aAX
 NB/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796121982; x=1796726782;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=38EfyUxxDaMesAXd72DGfHaoyEVOTdaGy6BdFvjOhDg=;
 b=sytSEuB94PqQHSu0/tgpp9ZUctR/oKqQnslcgk2GNrOiwbeKT7Db3xcQnQy9ws8lSJ
 SSlAOp2GyuPnDsDtlBN7pav0rE77kIJ9B8cXo8T7bEqVqWXq7OQU0NxyK5O8DPSlfX2K
 zZ73TFN0lNaXD3iez2Iki7qrpXTu+K/nPglntptwoZYOgXdDuIQL1LDnms+oNv3P80EN
 /B6Tcn3WvoulN1hQTJTj++Kg0AKEB+jBzHPzv7SWP6lQ/YIENN7WbGRYFhr9PL7W86sq
 6Cz+LrdsiG/ejcslKO+RorX7RcnvBY1Cne0cyGj8CRWxy4RORvm95f+gZm1hIwWV5U3o
 HqMw==
X-Forwarded-Encrypted: i=1;
 AL+hErHifRWlTFM4SaultgBYaMkFqC2dBBFGr2svOOVASKhhIYVXXYjwx2dDGySKiHRynuNzm1Hz0FMkzeZc@nongnu.org
X-Gm-Message-State: APuU4Z9Djl9Emqb4SeQR0dYL/Llt3eBq7cocVBOZtsU+tUiOfGNdYMFH
 fg+Th1knIy5eNtgkluttlkpy7wEiBXXnBYZ93N2Vmg+GY35dcQYQiYVLBHJlzBRn8PI=
X-Gm-Gg: AZFdTZdSxAoL5RlCC9fMODSf7/gF48tVpJjQNg2K1nw/BzPjQcI0sin8kKLdiTl3+ly
 9XptfNBAE1V/+NNdO9QPYMk0L/nIzJshCs4jv8SktiecDZNnwBOEXcpRzlUiq74AEnfoloUHqyl
 jSW8vPPWTY91HUyGbQiMi5JeGUJNOVP6+/grWo7cbE5s4GPdDg4xxjuOqorrEXpRN+FokZ7igb4
 wiQpDOg+HKeEHVSGmmFezyfoAanffL6LekmNP7WsLoX4Fxw6Iyze9ijGCg9deg32fFGVcwzXqWZ
 lzYpeGtUD4hp4cZlYo3o2SNM8tj2Y5YKeNaXehaVX/jvxjd1KYLSt4+4+T76EsNG8QilXEJXXzE
 qXooHj6Prr+bPtbOFR+BxskwOBPmrbjOTEGAKQdmtgSj6QPq0Y+1TICpIqey5gKRfvpzAxg76az
 WqQUxr4Eatt38EP0yIDbaXZG2uivT6Jj9M+Klb2CK/3qKOaozMWDggxH+PuKxtV6Wsc28TUsr0j
 CnVa2ilNRgoRhkH+7ZrMH4GX/puhPvMQmz+yLt7MvGmPlARCbeWgKpqEiBUpkHEh+QHUAcTsNdY
 Lg1Sdar2W7rvnGOkWQlIYtfRc3p0/0o=
X-Received: by 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id
 5b1f17b1804b1-4bb8893014dmr734208415e9.23.1796121982270; 
 Tue, 01 Dec 2026 02:46:22 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442995sm1060737715e9.2.2026.12.01.02.46.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 02:46:21 -0800 (PST)
Date: Tue, 1 Dec 2026 10:46:20 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>
Subject: Re: [PATCH v6 15/35] hw/arm/smmuv3: Limit IOMMU notifications to
 Non-secure targets
Message-ID: <aw6lfM6YDTm1B4DQ@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x329.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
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

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>

