Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69941606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T5oSRqTR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr9E-0003uw-NP; Wed, 16 Dec 2026 10:42:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdr93-0003oe-1Z
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:42:25 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdr8y-0005vR-PX
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:42:19 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f07a960666so15069595ad.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797435735; x=1798040535; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oZ6w2ZDGAawGBxMA2b7as9kASFDCw0A9mZtuFEKSGgI=;
 b=T5oSRqTRS0THtOb0XmBWc3IRbYe9rYWl/yThVr7VLNflU/e+LAG2gsvPPF5/SLTAGA
 ReG3dcip4ASAySGQsGsQm0WGAwbL6eCuxxlUSeVrYdGvNa08K1ayVuekLf4JTMKvSxt7
 2rHN9vgmv1YH8dVcUAtVvDRXpUE9AsfMa8yg/KglC5Aeob9yBBSC7d1jr0nle8TZK/CC
 8xawBXB2AVwlaWLnEVfqUHtrvDuirmWTgYnIWH7CAqFS2yVbtArMPWDy4OVfptlgEJN4
 NqrYbdAFDcRehTFf0ab92UiyPzza+zBWFhRe0nvGwRT+6q4eSq3pgQ/1YJzh5uDAoOz0
 Q/ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435735; x=1798040535;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oZ6w2ZDGAawGBxMA2b7as9kASFDCw0A9mZtuFEKSGgI=;
 b=whbbwV0GNMLTkPc06aK0lPDoMrcu5wkCxea7K0igmTYOkGRh2Iyrg+ORYZ1gH/dN8c
 UUu3i/LdP42FpYAgHO/WEbfuTLhn5U4H7PxOnze0fLjBIYB8PYpUie32IEzk6tl0eXr2
 E1rOulxjcVGxsRAbUJa/oeHFrawaidH0JLX5KfyAhsi/u74k16krSE1Vq9z47QEV5ejV
 4GXraXs7uysP8VyKo5GwK9ICxiq29uRf2vXgQJB6zMsv3kAtKqyrlHkA+t4OTemTankW
 RQ3qppQoAd5yIfV5Hyaa/0KMWKIPhmy0V38oEW9yHfG/rFClOzdItiEsXCXEVyFNNpJc
 Q0XA==
X-Forwarded-Encrypted: i=1;
 AL+hErGdQdqdpqcdV4MuHzikVFhAItkjAVx6eDQSZL1OiLvoYcNPMtb39kC0W1PNDI6Pd2wns6arnx6T4Fw1@nongnu.org
X-Gm-Message-State: AB4q+uFV4yyBNWeg7vraOHNs2mcdJa6A0HlUSP8olso56cct7kbXXYkq
 llRVf9K0UuqDLW3GzvPe0bpmWT3nkEZhuzDZvEm/2JykW7jK2gCMU3k4v/eecwbmbhLrh1pwklJ
 5TVqSrcc=
X-Gm-Gg: AZFdTZeZwuGOCBaJaoQsUeAE15s4q1T1XV99QMKz4QM0DbBrHm4rdQyWxd9ax/CVUkt
 lXZa3gt1AxMkvCnPZc5fMH1+ejaXTXqYkIwu0TVC7by2mlPqmlXxtwC/MX3u4sz+tqS+RsBdu6f
 dn+vrrfLKLMFbS+LcepRtu0Bx4oEeaefEA3Xw1HY19PbGQiqg4dujrTiMfufalgRTzrI/xvzmBf
 uM66TxuPqewWTtHGtAQEAVrYBi0G36S5SdEyIZ3empVUIjBM0LP/a3oD0tuILt1v0fMyUrwLh0g
 R7pB7GqWhfn+IajwnlshRHgEBhed/OzgMF0GhSSPtqYJ1ANyMwMryiip76lt7pE/14Z0omzt1WL
 yPFO44PDDjIHVR7JWTOYpvsHEKFgnsc5rd29maDxLr1dJ53/B80+sxBDW7fNMF6qTLAyTV82BWE
 lVp7uMX+NZKoP/8aJCqYEwqc9B8OvZziWsmQPcAH32P8bSUCAnd5F+W3RaAEWWCwuxEwi/LkJEo
 1hJfLe1JhCBcSYedXSqK/JfLFGPQbP9a1IgoxLE6Lt1SgevegqHFpoRog/przl9ZRJ0/e3gLu+Q
 xOm8+kstxKPk4rr5z1nsSHqTol47SGmIOe8u6wuS5cqYjzD4zPDU7ADXqLRYB1AGoUfivltPfWd
 wet4bdpsiekkdWJ+mRXO0ycQaZZDcjEPkCmfloaA=
X-Received: by 2002:a17:903:1905:b0:2f4:98f6:1e69 with SMTP id
 d9443c01a7336-2f521263cdcmr28499065ad.37.1797435735120; 
 Wed, 16 Dec 2026 07:42:15 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5339e13e1sm13032105ad.25.2026.12.16.07.42.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:42:14 -0800 (PST)
Message-ID: <5c778045-a41a-49c2-b57d-890e69233d76@linaro.org>
Date: Thu, 17 Dec 2026 02:42:09 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] hex queue
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 peter.maydell@linaro.org
References: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62f.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 00:50, Brian Cain wrote:
> The following changes since commit 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746:
> 
>    Update version for v11.2.0-rc4 release (2026-12-11 07:06:08 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/qualcomm/qemu tags/pull-hex-20261211
> 
> for you to fetch changes up to 4e5e5c2ff594b96ea6580e240f828e86929612de:
> 
>    target/hexagon: make SSR.CFI writable from v83 (2026-12-11 05:47:59 -0800)
> 
> ----------------------------------------------------------------
> hexagon: fix for CFI SSR.CFI mask

Applied, thanks.

r~

