Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004C6606A33E
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g0QRcR0Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZE3M-0000uu-E2; Thu, 03 Dec 2026 16:09:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZE3G-0000r8-A8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:09:16 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZE3D-0007wZ-Ep
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:09:13 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4a018493d57so21625e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 13:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796332150; x=1796936950; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q8HzTy7PES1CPahD0AtP9aOWCpkKnF2/Qo5ucVSaiaI=;
 b=g0QRcR0ZdfN9Ol4piPpkhYdfr5SDbyT1t5Zh95iZAGznRUkuKM1nn/poUw/DXuVoTn
 HponP+yb9uugRoUo0LIMk75HPM+on3kU9kthtNBHm7SMPzVTYu9Uh0A9srtoksl0GpZD
 lLS37d9csO2/5t9Xz96+Xe3kxT3hAcJ7M8WS6BQnXgUspHN+jcvPiH8RAaAwkVIpumZE
 8CYBRa596G4rfH8zLkMFaWy4yLSWv2TkZyBesj56sqS/KlDfVsN+K8D/sE4XoGEwjEjN
 qLSwNEfVcgWu7Fpvt6TvBzG0iSAUx99Ota0r/6mxzr1EUc3BUvqLcuHESQH8Yz/mAUVI
 fCEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332150; x=1796936950;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q8HzTy7PES1CPahD0AtP9aOWCpkKnF2/Qo5ucVSaiaI=;
 b=WejJecLpJlFLbmjXG06EgCQCTwvkPhL++XecKv09hXcEtsdlvYMN9YyVZKD/jc5Z8k
 R3dTiixAoxbz3jEbjGUCbkPXrPotd1oAK337EwlP67/uaK9g9h7XOuU5lUW1GKYguFJ4
 aTHqVE0/Kl/jKZFMHBg2uhYTYzzGAuYDTXf/yDPB1pRkzRWKZyvjSurz4bWQuZtq66W3
 ByfQ3iKC4vlyBDBi126gHfNlzEhPGVkM+yN1r+Qq3iB8mnGlz9eVXLonEgJlMFyQAgBo
 pZ6qjPx/dbd02hMlyKUbUbG1hLmWZ0RdZGoURgHHjpp8lnQwF05TM8GiLLB2sei7yZAO
 KGYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGvssNaZ9tYUveWi8JByo2/uffbHes0Qis37Xyu4W1aoPXRhpxvDsc2Z1NyP+9qQv6xtKtTCgZbayvS@nongnu.org
X-Gm-Message-State: APuU4Z/hMiOJ+U6Kcxu7A3coy8FL0ZzKGBgSskXx5HExseYeqnj/1Fgl
 39+gjRGBP7otMIacwNrb4NWKKEeVWzDG8cNd6fvIHOVKFzWOm90qTuCpSnR+3+cQXA==
X-Gm-Gg: AZFdTZcZaWfTTYm+IUrQSJlodyd93e0nW7V5dIthCtU0aIC5N1qWWX4ivgsWh1fPMyZ
 MWJvXi2J/6lGUJI17eAQSg1XMPVdg7PQ68SVfOifYiU2rv85o1Zw6EJcBD4L7iqAl+7rMvDWhkr
 H/IB29/JRok+ueYEEgO8YeLE7wXFnPi6rjajf4VVdwUohR1ZzgjJViTdylSSCsJqPCsxkJEO1SP
 CN61w65TdJnDPSzBGQq8dVsedV6RKLCp2EZzien2PjtT6kfmdJ27aEhLTphinEIPYGEkMR1JK/g
 adPRmz87W2kypdzoQpIxl43KZJdMOpKiMeo2FGfHwCCC60CxdQu4zKSaAZzbRVusY8xpKwq3XG1
 2axD38FN8Nv3RUc5/d/vKXJ17/aQlxryjOCKRLjH+nZg4dl8WVqJuihjMbyef/5ggtve/Xgocz5
 hKqMYInIu9c10EO3WdmY2oL3KBLFllIn0GJ/86TIk2TjmxBIMm6ZbFnLgUNCISWwZ5hXIfZo674
 sadRzVbvJ3BzELp7id6wv6pFpscav0as/NvNpgQJzJvVY6O6pu4WR+x+SQ9PPvWA4bFkZRNib+v
 GgdPKAlNsuAvqjKgT5HHeB5a7ey3r8pp7k/eToHwwJB+DUM3s1bSRH0tB4aiUNraSy8YcQ==
X-Received: by 2002:a05:600d:864f:20b0:4a1:6f41:90f9 with SMTP id
 5b1f17b1804b1-4bbead202c8mr34235e9.14.1796332149568; 
 Thu, 03 Dec 2026 13:09:09 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792besm101579665e9.4.2026.12.03.13.09.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:09:08 -0800 (PST)
Date: Thu, 3 Dec 2026 21:09:05 +0000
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
Subject: Re: [PATCH v6 32/35] hw/arm/smmuv3: Reject IOMMU notifiers for
 non-NS devices
Message-ID: <axHacXDUR5tEjv7W@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114162001.3648796-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114162001.3648796-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32a.google.com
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

On Sun, Nov 15, 2026 at 12:20:01AM +0800, Tao Tang wrote:
> VFIO and vhost IOMMU notifiers currently support only the Non-secure
> system-memory path. Reject notifier registration for non-NS devices
> instead of allowing an unsupported configuration.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> Reviewed-by: Eric Auger <eric.auger@redhat.com>

Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 04955d0691b..9ca52a10a37 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -2663,6 +2663,13 @@ static int smmuv3_notify_flag_changed(IOMMUMemoryRegion *iommu,
>      SMMUv3State *s3 = sdev->smmu;
>      SMMUState *s = &(s3->smmu_state);
>  
> +    if (new != IOMMU_NOTIFIER_NONE && sdev->sec_sid != SMMU_SEC_SID_NS) {
> +        error_setg(errp,
> +                   "SMMUv3 does not support IOMMU notifiers for "
> +                   "Secure devices");
> +        return -EINVAL;
> +    }
> +
>      if (new & IOMMU_NOTIFIER_DEVIOTLB_UNMAP) {
>          error_setg(errp, "SMMUv3 does not support dev-iotlb yet");
>          return -EINVAL;
> -- 
> 2.34.1
> 

