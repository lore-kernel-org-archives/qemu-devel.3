Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C85B606A32A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gXMV+2ih
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNiI-0006o5-1j; Tue, 01 Dec 2026 08:16:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYNiF-0006js-NK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:16:03 -0500
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYNiD-0001b3-Kz
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:16:03 -0500
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c4395d31228so2041726566b.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796130960; x=1796735760; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=k0xeRSh5zR9xInZA+pb/KU/wpaJd+UeNBzX3Xlbeprs=;
 b=gXMV+2ihziC2kTKw+wmcNzzXOtGrxTkkBnw5AECgFxjvZO+iOPjfa5zGwbhn4s1VFl
 KG7bVdT1FQMI72qg41kp3UVHEEvyxcQLlmnZh20q1ppPbsuO/QgSoXYMGXGIAL+vfV/z
 SIX1YDAb5MEaPWATBV5qpIl5zslHITtVdvj2tKy/roKpX25WQt/OpzqJDvsKsNU/8nzC
 mfADVLe4nizdwpZAlsifZfyScjuJm+W4/kC+i946E0qRhxu3jmJcB82p2i0y3O0eVeP7
 IrkR4MqH7EaA5sDTM3TBnf2wRzehZvnRApohFR/oMR9+xICLRTDEhc7r70LwnutI7puF
 PX3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130960; x=1796735760;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k0xeRSh5zR9xInZA+pb/KU/wpaJd+UeNBzX3Xlbeprs=;
 b=dONiq98bIYCY8q4LP8DHKY3chCeB0lp1VtnumTYCRXvHdsL7ZlZby3Ci+aKKp2NkJB
 Z/LOpFIksgZ/uJn0f04L0vwPDQnhVXO+JCCN0kCAg/KFf0ROKg1JroCvGYs/Ub9NHsv5
 xGXf+PCFMJLD2OX6ATfG8s5xe2bg24fZMjZCIO2qQ7uiBLdwmIhzQN9AIGRz0l8IgVR/
 RSBxCe2O0eFJ937zEoMB9fdAWRqnepFdCsfW9a4SXigMoBQ8ZG9nsYc5nLmuo+fLRKxV
 sm8pQEVfTUkFd/M/UOTadgZPHivtHNEnXrx/1vqqyhXXdv4ldqNFp5gjRZVSBcsyXEd2
 R74g==
X-Forwarded-Encrypted: i=1;
 AL+hErG6kshT13x5zBuByuZjdSUYrLAlkq7bt/jPOnd1EdxhosssbDHgz7wDQ5PLjRoiQnSG/2dX+3tj6WQW@nongnu.org
X-Gm-Message-State: APuU4Z+njaTqYYO+LePYRsItSjw054ZKgevFs4vTuPuFwKNjpCGNDLyJ
 zM8MvYdTEZwiUrIwtkhCRRd3lXjCjMo0ojQx0LfEbaEBUeRnGteHwJ/+NggGpkvPNWk=
X-Gm-Gg: AZFdTZdEJOBDMRcvO0F4GJjUw7zhYrfOGa0H2ZLdvLrWiArUTzuvmxMMjpCEQXzdiWb
 U3UPtrRGSzcCIhqnWbSv3ZZsgFmyBMA3O2W776aRqRVU2ALayCbJcasrSbN8n6W4liS4FM2AGMu
 m+p/NTcADzdtaHYxQ2hGRXFpsejbeBFytm58l0Ds1C1x1h/BU8ri6/QDTdGWyTJZBJVrmYlKWzn
 gQvU0kUfca6q+Dqrp4ORlwhky502bx0KROFng3RL0sw7fQYhQkicf43yqSnMw3NS3tbfuOJvmvM
 M4vz26Xpg052KYr6GP5+9eLzFaw4yY6pVumXSmoLDWSl4v7v1ob2YBC3Ji91VpdfuWXQfipDYIA
 3+J9pppU5jg/YSajcNDXuAD97AFFGHokDbtttUp3AjQ8ycSoKJR0PYxT5m0Ghg3UAztGVA69f74
 LLJUbsD8EaXASurJQlYara6woCy5/cVM03r94xw2B7QEf6SA8udiOstapmMAbVae036IzW4HwIv
 tNUlWLjr0KGM0n26sRBhLOm8Z5nyLPmEKBFHglDG7TVqigUaTBETDmW+43oChj6GUwfHU+Icmnz
 Y/DuqyLsx/skqFbkI0BwmA0Yg+sX8EQ=
X-Received: by 2002:a17:907:9693:b0:c52:1f8a:6597 with SMTP id
 a640c23a62f3a-c521f8a67c1mr293256366b.4.1796130959923; 
 Tue, 01 Dec 2026 05:15:59 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:98ce:7668:4de0:ee9c])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513b03723bsm1244402866b.87.2026.12.01.05.15.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:15:59 -0800 (PST)
Date: Tue, 1 Dec 2026 13:15:57 +0000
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
Subject: Re: [PATCH v6 17/35] hw/arm/smmuv3: Scope IOTLB invalidation by
 SEC_SID
Message-ID: <aw7IjdOxxfjQ2WGU@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-8-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161753.3645568-8-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=jim.macarthur@linaro.org; helo=mail-ej1-x633.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:17:51AM +0800, Tao Tang wrote:
> IOTLB invalidation must select the security state represented in the
> cache key. Add SEC_SID matching to the invalidation helpers and propagate
> the command queue or command-selected state through TLBI handling.
> 
> Select stage-2 capability from the issuing command queue when deciding
> whether to match VMID, including SEL2 for the Secure command queue.
> Preserve full-cache invalidation for operations that require it and
> include SEC_SID in the affected invalidation traces.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  include/hw/arm/smmu-common.h |  1 +
>  hw/arm/smmu-common.c         | 18 +++++++++++
>  hw/arm/smmuv3.c              | 62 +++++++++++++++++++++++++++++-------
>  hw/arm/trace-events          |  3 +-
>  4 files changed, 71 insertions(+), 13 deletions(-)
> 

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>


