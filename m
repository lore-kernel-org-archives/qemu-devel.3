Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A385606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HEAhP7rO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NAbXdT0p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUW8-0005wf-70; Fri, 04 Dec 2026 09:44:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZUW0-0005w6-GZ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:44:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZUVy-0000cv-TQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:44:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796395438;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=qXhDE9X1d2OPZQuPaAHhg2VNRqjZvNS3LfRSLoSNSNA=;
 b=HEAhP7rO5KsskArvrASn2hV5MI1c60BoN3A7MlM/L0I9EEffaxxf2ggoGmwgw1i9ITEu8p
 wCRDXwk7u+THUQ9Zrf6/slvf/tb6TasV9FLAtdkGHP7lqr4UVsA6bFAXuOVvpAv31ocnjl
 KD/oGnnUyKZGGUVEctlmxedC3UEdOdA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-43-pwxAyV_HOQ61nD7Y_0_lmw-1; Fri, 4 Dec 2026 14:43:55 +0000
X-MC-Unique: pwxAyV_HOQ61nD7Y_0_lmw-1
X-Mimecast-MFC-AGG-ID: pwxAyV_HOQ61nD7Y_0_lmw_1796395433
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bb67b2c00cso13326295e9.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 06:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796395433; x=1797000233; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qXhDE9X1d2OPZQuPaAHhg2VNRqjZvNS3LfRSLoSNSNA=;
 b=NAbXdT0pMXiBRovLZr3UQBtmyWerfXYmkJlYUeeb7m5uhtwf5Fi+78zHpj4ZByBUqZ
 jlM51zLVxDNgb4n4cR8ssJ6Imn3egQdcTubfGa2emDYZyx4T3XUKKw06bwIzHXZamG62
 FoEN17oeSd7FXDyBKF/ruBOMIFQrhxZ82SlRfcxMvDATf8RHH7Xvvq/F1LzzaHtMhhVN
 IXsvpXzNF4YnTPi6iaTdNxYr8byelrBSV7PFs4BAgzufAyGyW/BXPyeLWx4AiqPdwewo
 eWNd4ay9HLnah2FnNaK9pSB5a4boe/WDrKTXNGxNGJ6ym/4Rx3qclnAlpWGzkOtLPUr7
 D3kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796395433; x=1797000233;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qXhDE9X1d2OPZQuPaAHhg2VNRqjZvNS3LfRSLoSNSNA=;
 b=sGQYEN9HB9X0eT1TZfalkgNKHErTWaOJIVt+A0YhO+vDCBkV7CZCegxV9seM/DhaEI
 NV3473ndXb5904qD1hv8LVe/TQWFh83PFeJbLKJbi9NpYSyinjYVxZAMAsdetRJ2Bjf5
 3PfHD61yM76he9L2ft35QTHuq+VEV5yFuMZFizfTYtpdGSqusE3869cKrBThv23mvOuL
 GEjgJ6WGOCNHMRJKQyCRJTZZ8LesDVFNe0oqiHYxn7isRaviODWB5LTC3UM/xUc7Qhk2
 m+gj2jFVOBCWcHz/tdc/QYwVr6mrd7KSGMAzJhZQRA2CKqJtSsK4Dibs7+H8xOv47gCH
 ulhg==
X-Gm-Message-State: APuU4Z88D4skVo5FaYnFe+XvqUbKmzRIzAv7n0efjBkiEbVeePeZIYrK
 YS5q6IDGR2ZxwzX0kWNJmr0kRA/DYMOC2vlbFXMGxb1fRwCpYDHU/hDj/LcUKbqx19pmiJXu8TD
 eXZ/SEMpeE/T3GsqP38wPE2m8R5iITMhsqozsww32jxwTRWakRj1HMK5K
X-Gm-Gg: AZFdTZexAJfpR2jYu9LLEt5PhawYw9l+Ar5zZkxAO+ZzPcoJy/ZgvqTsf9HE4gLn+Cm
 +51nRC9JXm6X4oaEX36UPLcejmUQjfRTyYpciGD1/wS/FDYpU5exWNTMMMaEi3lqYAVcHSUJotW
 6n16aqt+jHx2ACtCFBLwrGFj7M5ME3rd3gYIA8iDnBe/fz9ObCWHP4N71KIwmb1fScoeL4u72BV
 zWIna9sgzPepV8RVBRyDnE06qBjnXz7b1Q0T97o453mFJW5g9UNi4HXYexCevaFR1t/nh/KgimA
 LuGFUfZeZtXoPWp25125kFg1yfpwCZTuXrkvpSBnJ/CiM4mQUQxf37q6V2V4b4p41PL8aDtFOYC
 eZZ7LLW7sapGig49niEFaKW6n6RUjoBr/q6IlaF2pxdv8NzZgYTU+ADT+tFFRCIY62QZNV9LyAb
 jj8jpozv0h6BRpJZw=
X-Received: by 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id
 5b1f17b1804b1-4bbeb8bb2ebmr46703875e9.14.1796395433091; 
 Fri, 04 Dec 2026 06:43:53 -0800 (PST)
X-Received: by 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id
 5b1f17b1804b1-4bbeb8bb2ebmr46703575e9.14.1796395432689; 
 Fri, 04 Dec 2026 06:43:52 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25cd84sm57333125e9.3.2026.12.04.06.43.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 06:43:52 -0800 (PST)
Message-ID: <41d5a1ed-ffc1-4d6b-a6da-42c3d515179b@redhat.com>
Date: Fri, 4 Dec 2026 15:43:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 15/35] hw/arm/smmuv3: Limit IOMMU notifications to
 Non-secure targets
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161753.3645568-6-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:17 PM, Tao Tang wrote:
> IOMMU notifiers are supported only for Non-secure devices. Add a wrapper
> for full invalidation notifications and filter range notifications by
> the target SEC_SID before walking the registered notifier list.
> 
> Keep the underlying common notifier helpers unchanged. Command handlers
> can then select whether to notify according to the invalidation target.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric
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


