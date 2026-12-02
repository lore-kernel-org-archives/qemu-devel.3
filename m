Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8380C606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZJx40MCa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqm7-0004LR-0R; Wed, 02 Dec 2026 15:17:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYqm0-0004L8-BQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:17:53 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYqly-0002ly-Ax
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:17:52 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so3866056a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796242668; x=1796847468; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HsslcPZkoD1w/rt+dJlANTNGAXvamxH8oE5C40gP2AQ=;
 b=ZJx40MCaSbe3g8yUNjQRgcqGDn7yqb97nQAXPYPrxrtyT2XzW1jbsUEdH1lHwJ5PaN
 iBgcl365PeaQIvaN5o34R+by8GxY+K+4PckDG9FW3JGPr4bQlkFCWDrC52y/ikwMu8gx
 ZAZ/1ngg6u4Akf5V0Ce2uIriS3cL4xWsR3ILxNkqKJNKlUjdbaTAsw3udWzBVkbVnSpw
 etEX0ntBXjFR3DTVnU1OyUNkpOiIhkyippqa1Ntz0xGBKE1b++a9t4PcbHSFkK22ChnR
 SmMujMXS3BKxwvsW0NNKLGRYytAwr74jV/K3St7rlS4gcYXRCujXrI0BWzyY4JGZU23h
 ITfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796242668; x=1796847468;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HsslcPZkoD1w/rt+dJlANTNGAXvamxH8oE5C40gP2AQ=;
 b=xnQ8DsTu6oWoYTH8gGTlMmLMcU2ygMSoMSF4xUNA2S8HAMRtm03SP4BEQ3RbeAEzuP
 eifiGvEibGSc9Sq9E8U4WDCupwyVUGs3W5QItI/x6T2dYWm5wi3NeDyx024h+Jly4GZi
 cz7ZzpWrCB8aYEKbskSt0z2qi5/ZhHzfHF2g0oymSc1fJq5/PsqgQ4ALT9yz5D6Ftjr8
 Hupg42x/OV7QQ1RX3v8F47yfsO+O7oWIUidqp3iKwUJJZxsOmUyFCRSk8DI121TMcQRL
 4fJQfmJRj+bYhgwr+tVahdDS0cLHJqI7w96peSHHEsgrqIkUYUaQu2naU4FSNu8YlmKf
 WBdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF81pcqLDYI2TXLlHBsMsas47Ot7YW3fRrcCx1SIZaOxgNB6vgQdGY2wa3ABj/Mu57/lCtPQYRQWIZK@nongnu.org
X-Gm-Message-State: APuU4Z/IaLmRzCkqtnrnMPRnK2EQn/XmOjOxzBgSTCxE/WZIaY/fOweg
 bOeWDqIsD4U+nfJ4H3K/3K/vn1eeXGmTGfPka4FaNUvjMpEhM1Q4PiGnZmEBsNydMGs=
X-Gm-Gg: AZFdTZfz83Hu6m9r8ow0461TKaZZb6wSvt9IKfTc4EYF1fTgDBMuNYEIttSva0pYug7
 Ynw7dV5QTp+ITUvC+XkmFgF1o5wso6VYWkZNpPvl87q5iLAuwXxR2XfYZpBWJ37qYElbOWnT41X
 kYUd2d6wHwWSbI8EIB5NGOiekrzF4UaDlt720wAVQrjxjUZmNQcDJHBzjRpxo/WrOlXr++99nKd
 A41JWsOjhCkWBmP0EdZyOl0hlMrzYAOfJZmNaABHnhcfaZJiXidysDcW8hEmYdsG3pYl2v3Jn0C
 rz8Ebn8a/0z5+xG5hgalnmTQu0cJMP7M58oxj4CQ6BN05SoUmQWHeCa5JEa8vs3Tzcvv04gSwZC
 hHp6bX1c8buXwP5sJ7Ychlzo5LM2W+sjAnYt0qjTRt6cZnhZwhST9RiX4V6DyupPqJiMop7gl0j
 JiDSMxILD3JEqr7P5x4FAvoZaJM8obd+NEWaPjy7NFbEqfYtsni4FLaqPgE+FCgTSYjo5Lc6wsJ
 2AiycyevGXGUty2EOGX1y7+xxzH6MUA/neyjDO8cxz1gE8nA89fjp9tUbmBVVdAjtf5baXtxfzK
 Sg6GtTcAELkFKQnje7SuuhDvqxw3riuM/zQ49iTQycDI7n3UmPJkLR0mPzb2ZErJiGodBg==
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id
 98e67ed59e1d1-3b41c9d3111mr36507383a91.34.1796242668343; 
 Wed, 02 Dec 2026 12:17:48 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c78821a4sm698675a91.12.2026.12.02.12.17.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:17:47 -0800 (PST)
Message-ID: <956092b9-f784-4591-b238-6d90eddac15f@linaro.org>
Date: Wed, 2 Dec 2026 12:17:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org
References: <20261130143619.219423-1-dwmw2@infradead.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1035.google.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 06:35, David Woodhouse wrote:
> From: David Woodhouse<dwmw@amazon.co.uk>
> 
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' ofhttps://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    git://git.infradead.org/users/dwmw2/qemu.git tags/pull-xen-20261130-1
> 
> for you to fetch changes up to 48dd923e01abb4afd56dda31596455df5c5888a6:
> 
>    hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ (2026-11-30 13:50:20 +0000)
> 
> ----------------------------------------------------------------
> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in
> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written*before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.

Applied, thanks.

r~

