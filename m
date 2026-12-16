Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD072606A32A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bAbjr3fA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdwrb-0004Dk-R9; Wed, 16 Dec 2026 16:48:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdwrT-0004C6-KE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:39 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdwrR-0005c1-RV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:35 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so12283a91.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797457712; x=1798062512; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4JdS26yLtzaaN9YIzputGI5mfMNh8YsIoGCrJ/ReiRc=;
 b=bAbjr3fAIro6vuHJRIzOEn5o/NlOAc6XR+06A5G59Sx0plbZCVCliTdxtuR8UtYVT0
 63pWTk6I4p2r1//7w+MfGDkkg2THbPmXInzBUJ8yrLSkrfR8BmaZxZ4If99c85mXlzub
 afG1PayW0DpjY6IpOJNOCuW9Y8kri3qMvt0DhtI1LyAneS+/bucHcowkpMFmF6kF0Jb7
 xrTDKUo/9/ELiQUd2h37ZMfwMi9FUIqjM1LupB3buY4ufoxjt78PeNoV6LgJpfA4rsvn
 aWxj7M5VtJmKSJ1lTEPk6LNlNdPlMc4TKGRSOe4kxRcgzw8R7YmH4xK5zLj3G51xGlQD
 cTJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797457712; x=1798062512;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4JdS26yLtzaaN9YIzputGI5mfMNh8YsIoGCrJ/ReiRc=;
 b=hiiAenUVkr1HZvczsj8++zSRoJSiI8014+pzz4lsvxtSyA14G+OKYoojkOt76e5m0u
 ASSyFBV/zblq/E0prQHTj+KKmle2dlDGadH0aA6F5wMrXzFVGFcAg87hYCIY8Xzi1lac
 cuMMMu+C8J1on9aDivsTVhTIkSALg7BzgmSRnkApLxTZnCJ/90OFQh4vMmDZkXG3Xdep
 gvEgZ2XKlyfmnf/T0cE5zW+Odhc5+cHaCGnBJ/IiLhMHMfyd1MDj4RLhwTWfC+J2w5nw
 Og88/K/jearo5ZQ/MGvM1ZAtwkTsB1EMf6SZz78plJ/0N602wY13s5wesChTqdn0ngmV
 8KMg==
X-Forwarded-Encrypted: i=1;
 AL+hErGjNnkEdMPGMm1qydDt0YUMr2+esUgIlsJP3nmG1n1EXT26ugUgFZ4cDZERUj42hF6ExLn9vjuywT4J@nongnu.org
X-Gm-Message-State: AB4q+uEIAJbMIjxgstAhwYjzMQseTKItpdlxbhNM3dncqcywqPVrH/x8
 9vmMPYsDtnmN7q0HgDPMzVFWnmi1UpwCrkyOOU2O4wjNyu4cz0sVJE011T85nVJ+txk=
X-Gm-Gg: AZFdTZdv9md4e1qXFL1vGUPi5n2xffYcNqSJXX41y0UdrtitFeled+q5zWP8UX0mswX
 1l7YcObnAjgj3ZpQsMrl9NctMlpYqSNvc+tpgM0XBdqWrvt4Ho6NQcy4UudILrIunQPQRBpbbIv
 Q3nL3snuNt+6lcjLHTIuyFJ4It2Y6+A/yS3R0P50A+YSydSzJHQ6Wx50W9wHqOAu6DKxy/EndfR
 ZrMDYtgRSgljozD6uU+bMaJcGDZHui+fsSxqKuwEp1/IMZ0vbX45aK3VTO+eYiOMZdUcgz3JTFP
 EdaBwTdfg5w3aUyhn9FjBTOF4AH7PfKn1Ax3VUakMPYAOmZHRNQ8+I5YdtAexbdN1vMuQja61SX
 sdPCOI79L3QySQq4ik6sDX/c8NMyXjFgtrGzpiRAxteKbhcv6K2OnqtKV2RUUmjiQdUDELqolsu
 bnZuuXVKdjb91uF8wnIf9iK+AdgRDOzya4bEst2EwopUUmGUjXmmHYyaSQLtrAxjF8i43kdONgc
 Q6/hxj9/ytFmPZ0xqNllU0ipAZbOnXqLeXvkeL+Q37EvINDWFVqwEwxluHeEKQQsWnk41yk2dyT
 S1M1DxjLuszByQ/Mr/ngm2lqNizFzelHZO0YEii2PGKXPlntjkit26pdAdTaYgBxMEtFEcvCIlH
 gc9bntOuOeRhGtf4nknY=
X-Received: by 2002:a17:90b:4fcd:b0:3b3:a1fc:136e with SMTP id
 98e67ed59e1d1-3b94619665emr3449755a91.58.1797457711844; 
 Wed, 16 Dec 2026 13:48:31 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7608c012sm6224545b3a.2.2026.12.16.13.48.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 13:48:31 -0800 (PST)
Message-ID: <0b019158-1e6d-468c-8547-e9391eeee801@linaro.org>
Date: Thu, 17 Dec 2026 08:48:26 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/16] aspeed queue
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
References: <20261216104744.4051142-1-clg@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261216104744.4051142-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1031.google.com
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

On 12/16/26 21:47, Cédric Le Goater wrote:
> The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:
> 
>    Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/legoater/qemu/ tags/pull-aspeed-20261216
> 
> for you to fetch changes up to 2c57048a3a09f70f9c6a02a62cfa5276e6f8300c:
> 
>    tests/functional/arm/aspeed: Update buildroot images to 2026.11 (2026-12-16 10:00:44 +0100)
> 
> ----------------------------------------------------------------
> aspeed queue:
> 
> * Fix the AST1700 SCU device to be the SCUIO variant
> * Add SSP/TSP power control and SDRAM remap support
> * Fix lost INTx interrupts in the ASPEED PCIe host
> * Add AST2700 PCIe EHCI support
> * Update the functional test eMMC image for the rainier machine
> * Update the functional test buildroot images to 2026.11

Applied, thanks.

r~

