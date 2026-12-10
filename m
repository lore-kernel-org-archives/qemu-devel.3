Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62595606A682
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HJK9Ka6T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkRz-000402-QN; Thu, 10 Dec 2026 15:09:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbkRb-0003zT-QN
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:08:49 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbkRZ-00083f-M6
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:08:47 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-ce18a820a28so149588a12.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 12:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796933322; x=1797538122; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2nuTLCfzJO7jVNsPFvMRZnbotV2zf7WScqGxe7ZIY8I=;
 b=HJK9Ka6T/pHhiWAoM9mHXIuuciEh/AANFmW7FWYE6CX9x/Djw+TR9kBE21PiaLlW8f
 dolnuuVXVgy1FeQKCB6aZt+3SNVgKu2AwTga8CJiNBq5AyIF+o7UslBBDgzy27F+S7No
 J4ilQMCmoQANdjkTB3L4Nj3PRwxVXdOfCNPj7JN66vM/l+2jctg7IIh8GKEUa8r0LAX0
 BXzR0G9e7jrWgbolnOLEOzPC0eAsVT3mb7jOyHvHMpqyzDXRGpaQktJVzAGPWRFISgjK
 lvW3OJ3uzEbpxWH1x5B7x3dgBdCeSBXi8N+7up5Te1JmnFWGtQAC9Xy8B85ZPAtAsFO1
 f/eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933322; x=1797538122;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2nuTLCfzJO7jVNsPFvMRZnbotV2zf7WScqGxe7ZIY8I=;
 b=ox3P6M8gjGFZbrqg7YE0gAweb2ibMH5s+noWSZRTWc9CEAXl75P0D1wSsFNjOWSqWy
 mtSCMopPOz3hZMKhSByPwxYtN3YRtzCGB7OW0Qw1QwCmax8LUE+ksKTGa0YfMmGnSkM6
 6J4N7wRNawIXMH0/BiPijpt/AVQW/trwQbDZk8LWX58U1IK1QNAM1w9f7sFFUxPpIp+K
 3HLYE65DSg9wvX5YsaUie/6nOQ/qteWVm+/SiqP9LQqnq48rgYQExHwk9wXe5p7/oPMA
 PF13M02C5Janphv4PeWXq7V6gODwJAuyR2+yW13iMQ33wE1mY39x9k0DvAhmCXzTvpzm
 1iYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWpTvoc5m8m0U0eUfQLbCZQN7V+pI+WB+EuKBppZev50zrC0NVkxAgCKDCS9WQbgM1p5I850oTt/sx@nongnu.org
X-Gm-Message-State: AB4q+uGKZaQMbqm33YlnzklLeedLYZpmQPkJbqlEpXubcqL7Cnk0HM7V
 hvdlKo/6Ww5QA+e9ybWerfDZTAkm9AEArM28pzbLHb5QPaV2rVf3He5kC1a07dZ1JvQ=
X-Gm-Gg: AZFdTZdW+AHcw8ncRaGLgVcSAmZgFEkfA6l4GdlMclOsnnx54uCF23EM0qFecbMEO/P
 SeV9++OAv8oB0W857E7hjtDThRRbaCxC73fzR0g0pkPqwCX8sz5kH/UnhyAv2U5ifHrRWTqWlz0
 6xXlCxdH0wb4ymdCfVlQVrAYG+oKBNslmUoEHxZqLrVUZ8UL6laOzvnmFiO4gdT/PUJUUKVg3mY
 r4mqTZNJRWfvbabs+UMWSoFDi+mHXEhhqZ6HgzRuyghvBT0h1sxspt9c2VNqVCearaIdmYxCjnD
 qtr8aRNhZF6P2/VkhIHLiMWxnGcYhDSzigoT94Bv3HAUxIYYnjakBF4lC9yDMbOBVmIVL6N3ezw
 z+be8zy6pao86fI1EL5wzSSffw8cCvwZg6cGF8TOBIbnw+xtNF6Ucx9FMX6AXBhFqEnkE+5/oBk
 ZgwrCooyRJGJijF5eUvGMmwHkNDBKJw6LYaAkkvUiirzTl5TCBroxrJFpj0NfiH3qkHjc0M+FpR
 aN6AHB6Iw/zEnjoGaqFyQI1T60WymdLM7ZKQElhxOYOo1Fi2G388OtNb8LGk1+ShmoiKRSLsonr
 NqvVArJTl7bovdR3fJnlg7E/86LxoKk7unNoioZCr+QEjAWa6CNIktAGE8m1MyP/RWH45xLTXpm
 ooYXwyowp
X-Received: by 2002:a17:90b:4c0b:b0:3b5:32db:11c with SMTP id
 98e67ed59e1d1-3b8ba6d6803mr141941a91.12.1796933321964; 
 Thu, 10 Dec 2026 12:08:41 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bc3cf6f5sm36409a91.2.2026.12.10.12.08.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 12:08:41 -0800 (PST)
Message-ID: <99d03dd7-0bb1-4f31-ad2f-809aa76ec455@linaro.org>
Date: Fri, 11 Dec 2026 07:08:36 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/7] Hardening and security patches
To: Thomas Huth <thuth@redhat.com>, qemu-devel@nongnu.org
References: <20261210141454.310269-1-thuth@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261210141454.310269-1-thuth@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52b.google.com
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

On 12/11/26 01:14, Thomas Huth wrote:
>   Hi Richard!
> 
> It's likely too late for 11.2, but if you haven't tagged rc4 yet,
> here are some more fixes that could still go into the release.
> Otherwise, I think this can also wait for v12.0 and then go via
> the stable tree instead. Anyway:
> 
> The following changes since commit 7223ad1c9ba358d5ead37c5b536061dfe2b3257c:
> 
>    Merge tag 'pull-ppc-for-11.2-rc4-20261208' ofhttps://gitlab.com/harshpb/qemu into staging (2026-12-08 07:28:48 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/thuth/qemu.git tags/pull-request-2026-12-10
> 
> for you to fetch changes up to ac332a3c25cfccf858577f7b5a1d13e6a2b48265:
> 
>    hw/uefi: Fix double-free in build_trust_list_authvar() (CVE-2026-149289) (2026-12-10 15:06:09 +0100)
> 
> ----------------------------------------------------------------
> * Various hardening and security-related fixes
> * Switch to a new asset location for the broken URL in the 40p test

Just made it.  Applied, thanks.

r~

