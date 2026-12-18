Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A43606A32C
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SLk34fZv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQpO-0003l5-ID; Fri, 18 Dec 2026 00:48:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeQpM-0003ks-UV
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:48:24 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeQpL-0004j2-5n
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:48:24 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so697510b3a.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797572901; x=1798177701; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+2wh0+wJIf87xp+Cs6RvkD5tJlzGYxN/wiETtGikh70=;
 b=SLk34fZvsCUiU8HPoZrydqzuMhbifgoBIoiEY26IFhnZCU8MEnlOztX1DXCWMX9pnl
 SQ59P0XXOvH+W7uLP3hObfHCokyM0RCrmqiHDfTsRDv2acOQqKOXSYqVvJDjjgE+Kh5B
 5yNmkzdOxict11zxAh7BKlT5iFuQPWKDvNWXfAdRpHVvMA5zASxm8DKYgvSuXYY+SRPF
 fkKSVJyaLR5d5ARZBTDf0ayTb6wbVN1i8/rYm6L3KKnLdMnDYvurb0VtMiVz8+f2tO+U
 iGa+gQnj1kKqFmVSvU6StahpBjnBvRRtzTGy0c+mIbnC2dvht9A9XqIbzeYF2o3S1e4L
 dKhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797572901; x=1798177701;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+2wh0+wJIf87xp+Cs6RvkD5tJlzGYxN/wiETtGikh70=;
 b=ADeERXDOpTGyHiiSnBikzdB59ecYlN9GZkcvWjbYo4JlnGL+/Osf5vxuv2umc6PYqd
 v+qnCZVSmQQ+yEYIq1Kds8RlOv5dFfFkeAmIq37M+CntI+Lxt6fNfRbqyTVFyNemRyau
 VOwPUXs+m5sy84BMplL1h658aCX1nhaI44iO6I8clJsJbNkIN3FPEqpA85rEJxxK67IK
 MVZmCyZNYn+nZcmQRIY1sCqohavX/weCgpg97NAMnsDEihlWPa1CpazssZ5355Pjr3WC
 jI0mYa0VjkQcCiHhwoBGGsHd3aE/8K0hp3ipEB43uinP2GGhXQw8oX4iGAwknCbxfnCT
 +ugQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFW+QVVkKcXz8XzIIwoiCsmQKmobzqoqgD2ATezhwKKqqNwcZ998vTYEi8NMlNqhYO0KUJUG4/GZNjR@nongnu.org
X-Gm-Message-State: AB4q+uHyPS5KjtQ+j03NvaGUvL+2CP3kEqAlaGZNOtbLPWgZ/3LpvFy/
 hP3p5kn/x8Y2DYT70pv/xA0Y3raYujxM8bJRa1Eu8uaeyp78oPxLPCpAeIBuZHBD2BQ=
X-Gm-Gg: AZFdTZf8jToiGOT15B8wEZigLwLjTrJDAVG5p8o1c/+GyKQVGj8hpgty/4DYkLxCrni
 64i+3QnwWgv+sLi/BM4r885uM8TPmF3CEywyRlG7fnhHc/seQAEQCHliEL44/OaIt3aBLUAfqEm
 u5LfTRbXqF3bYnTwAxvBwlnFrtPpTEZIDpogrdWRsSaA8UtG3u0lMCgCjK3pVh+SsBIapdACnK+
 A1zbnPAb7Ub9iBV+HDXIytaJQXFgY8+vj1TI4GLogAYA1ihyx/SUnzuX2JbUnBePEA3bwp1yELv
 4dJby0R66xg69VfiX8Z0PXYbZ54nxkYbJ05jYY0q+olEWn/Hs3/TmxI+JwLRQqASgoHcw05U3zj
 w15WhLWjV9mnvOLJsvnFj3gQM0vM1fkCa8qOJ2g0iT5tct+SgWo/mV2uLl6HAsj4qyl7bMMM9Yn
 XJ+fuUTTIDYyAM//PDDKPn7t2WywxG5u+fhLk9UCekFFeIcGriWVU3gK7Gkxwhg8bQUOcxldhOr
 qUsWAWyaEUoLBAoOLWxoAQHdjU9l4WsEJBKIgjy69bxpKNlre6o4sjEh5yIaer5N23r57DptT4Q
 g+y5TSeAVCY/sTLrxttKEUk/8S9ZbxnKpWMANwic9RidMIk/CgLf3KDONxuQYfEcLgoL6BduHay
 W1Fuppg+1rARWIOr64g==
X-Received: by 2002:a17:90b:3986:b0:3b1:b66a:c05 with SMTP id
 98e67ed59e1d1-3b9701ce7aamr3241550a91.14.1797572901232; 
 Thu, 17 Dec 2026 21:48:21 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b9a35csm18786224a91.0.2026.12.17.21.48.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 21:48:20 -0800 (PST)
Message-ID: <f21264aa-b7fc-4a51-a47f-3f48a2accb5e@linaro.org>
Date: Fri, 18 Dec 2026 16:48:16 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/15] vfio queue
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
References: <20261217152241.75079-1-clg@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261217152241.75079-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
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

On 12/18/26 02:22, Cédric Le Goater wrote:
> The following changes since commit 7d4a0db378a08964c9926612835471bc32e33b29:
> 
>    Merge tag 'pull-hex-20261216' ofhttps://github.com/qualcomm/qemu into staging (2026-12-17 13:17:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/legoater/qemu/ tags/pull-vfio-20261217
> 
> for you to fetch changes up to 29d3cd8f8e63ccae96603d4401076f91bfb31c1a:
> 
>    vfio-user.rst: clarify handling of VFIO_USER_VERSION capabilities (2026-12-17 09:26:04 +0100)
> 
> ----------------------------------------------------------------
> vfio queue:
> 
> * Extract interrupt handling, PCI caps and ROM handling into separate files
> * Rename IRQ, capability and BAR-mapping functions for consistency
> * Replace deprecated g_memdup() with g_memdup2()
> * Use qemu_put_buffer_async() in vfio_save_block() to avoid an extra copy
> * Convert vfio-pci to the Resettable interface
> * Wait for NVIDIA GB202 FSP readiness after reset
> * Fix an assert with vfio-user and legacy vfio-pci devices
> * Fix memory leaks of MemoryRegions when vfio-pci realize() fails
> * Update vfio-user documentation (VFIO_USER_VERSION capabilities)

Applied, thanks.

r~

