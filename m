Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F60606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NjBsw637
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xetKg-0004fY-Uj; Sat, 19 Dec 2026 07:14:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xetKe-0004d6-J4
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 07:14:36 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xetKc-0006Sn-Ru
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 07:14:36 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f01f296937so24773685ad.3
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 04:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797682473; x=1798287273; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FEhJkpGi2abB796i47ZiNYVOuB9+1kZLseSssrux530=;
 b=NjBsw637ZTvRFovTLcrLxG5tS4Kb9968zk0cora8JzUJcVvXMWQfRUf703Nn8TxPuw
 0/KeqaE+EP0D+AL8xuxcVEp0fHiYOp+9uVoYKJFrqNZNeSyRf3WoYJA1/svjvMBmDD9V
 nvuzkeJtYcXIvJKdYLP3/t6VFjUYe5eI0n2dmhr6CmmMahLAvLkYzFQgO61rFNH1GZ9A
 hmLdG9jvuxTzLzfg4sMS8WKpbCa/ehQ9Z6dv+3YtRsdMnCKnrdWleVMWDvWnH8maKuKS
 nyOvvdxY4OWa79kmBJHh9swCoFn4vI1XcNK3O0v9Vt55uIGmu4rX+XT9ZYhASm6smUH0
 Og1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797682473; x=1798287273;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FEhJkpGi2abB796i47ZiNYVOuB9+1kZLseSssrux530=;
 b=hWD4xk9CHDxoJlZudXDEHD8VwKoi46q5Nn3AUAchJaqiOhucWRZsU+liKyM+rypW2p
 Dr0yxd1yMkZN03bclshc/mjrRpfIFR44aRaBV9DXvnku2AG0Pazs+qk1cqjynO8rt6g8
 BuF1Non0ONrTk/008C9J2iX6gjvPorjBGvpjsGTPs6btY/IK1J8UVxeVQYa4Zhq82ZgU
 9cCWuvdR7jKLlVD2q2WMjrWy8TEhUi696CJeOzg6uYnP6yR7IsxohKsZaH4JquLanpRg
 cpMUhk4jjSPjJTrFfvj8GgJL3zUiBdPiCxpFuJiLTN/96EugwVy9ITM2tIroAF3i/QtL
 arWw==
X-Forwarded-Encrypted: i=1;
 AL+hErENR8GfjshwP9nk6IKL7ZeVqIDwJQPHvZF26ikwJWoOeUsRlOXKWl+zAaCxX0iJvLmtGFOxDkq/7ZpT@nongnu.org
X-Gm-Message-State: AB4q+uH6NYZf44dZCg9eKJFdyOt03Zns1hgixZ87idy5RPe6eJrUlyne
 lw5/y17dM9DPkRFiBf1zK3p3bdhyaoV38eXcaYas/C2y8HQu1c5SYfz/k3z0k5rc9cg=
X-Gm-Gg: AZFdTZewoyVP7fnqLUzn/VWmcCL/Jr4f/Bt/yt+TU4YmaKvxOMAJHSMsJ/cLAt5iaba
 mqvcbn3JpKtBHvwU8kjFAbCT4l/SdckK2wlRp26drrGCAUSMN5P7hy+G8tso/SNO2OJYl6RiK8i
 gjazkVPQR0fS6MxIEZf0WzzQjf6WMFolKPOswtdPwZDQfJosNjcw51OcOxG+/6FZTy1NoMjHkA/
 VqBGmnVAGaq8Nyyj+M4NBCMoc7R0uqILiLdtRnneNutYgKLmtznYXoebuWRaU/WQ8L8TF58qzc3
 WM2kjD531we2ynTyxVOAbkNZpwHKq8qbwC2d97TscisaJEKbNOglxX9fmdiLiaUiy9LAOCoMUj7
 0p499NfF7fl88KNzn5KJbjaGtigxnZO8Ky767ccKYFt8jAHxQEAnzSB/22i3XBnayg4D5ght2RE
 3lfJRmvQ26aYGhhOVOXjeFmcQTbhnEjcny8UwwYXBzlU2yN4pXBqaRTBh7G3GEBnC1w25HGUBFh
 YaDf682Gxj30lZP+IcWbPr4pZpmQIG4ZUZsUjts+VydrZR6e62gFHzcVPt0zuoMsYIlOhMZ4jP7
 Z0mmeks4l93+7BwXT3Vv0xv0mlnj2v9FYKhj95KNUVYDPg6HPIPVjz0riuG0OgA4G2lsWQ==
X-Received: by 2002:a17:903:181:b0:2f5:3e3f:1e8d with SMTP id
 d9443c01a7336-2f58d218015mr14136515ad.57.1797682472820; 
 Sat, 19 Dec 2026 04:14:32 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a4ff7bfsm10442565ad.37.2026.12.19.04.14.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 04:14:31 -0800 (PST)
Message-ID: <40a90f15-6071-4db0-ab87-fb9ad72c4455@linaro.org>
Date: Sat, 19 Dec 2026 23:14:27 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/42] target-arm queue
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
References: <20261218160736.656188-1-peter.maydell@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62a.google.com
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

On 12/19/26 03:06, Peter Maydell wrote:
> Hi; here's the first arm pullreq for 12.0. Mostly this is bugfixes of
> various kinds. It does include my patches adding MemReentrancyGuard
> support to the timer API.
> 
> (My CI testing pre-pull shows a failure on the build-docs-and-tools-debian
> job, but that appears to be a pre-existing problem on master: 9p tests
> related compile failure.)
> 
> thanks
> -- PMM
> 
> The following changes since commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f:
> 
>    Merge tag 'misc-next-pull-request' ofhttps://gitlab.com/berrange/qemu into staging (2026-12-18 08:36:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/pm215/qemu.git tags/pull-target-arm-20261218
> 
> for you to fetch changes up to 925a80318cd95cc95f61e4499bfaa657350d1b0a:
> 
>    target/arm: Check element alignment for MVE VLD2/VLD4/VST2/VST4 (2026-12-18 16:02:12 +0000)
> 
> ----------------------------------------------------------------
> target-arm queue:
>   * target/arm: Clear elements of vertical element load first
>   * target/arm: Move TLBI RIPAS2{, L}E1OS to tlbirange_reginfo[]
>   * target/arm: Implement Outer-Shareable Stage-2 IPA TLBI instructions
>   * target/arm: Implement FEAT_HAFT
>   * docs/devel/testing: iotests check script should be run via 'run'
>   * tests/functional: Allow Asset() to work with non-HTTP URLs
>   * qtest: Support attrs on memory accesses
>   * qtest/arm-cpu-features: Replace __builtin_clzll with clz64
>   * target/arm: Make FMAXP, FMINP UNDEF when SVE2 is not implemented
>   * hw/intc: gicv2m: disable KVM integration when not using KVM
>   * hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure GICR_WAKER accesses when DS=0
>   * hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR and GICR_INMIR0
>   * hw/arm/armv7m: Register reset handler for all CPUs in armv7m_load_kernel
>   * target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
>   * hw: Remove stray bits of dead OMAP code
>   * hw/arm: Add Space Cubics SC-OBC Module A1 board
>   * hw/intc/arm_gic: Pass physical CPU id in gic_do_hyp_write()
>   * hw/arm/smmuv3: Various minor bugfixes
>   * util/qemu-timer: Add MemReentrancyGuard support
>   * hw/usb/hcd-xhci: Use timer reentrancy-guard API
>   * hw/net/pcnet: Use timer_new_ns_guarded()
>   * target/arm: Avoid 32-bit shift overflow in tlbi_aa64_get_range()
>   * hw/intc/arm_gic: Only clear current CPU's PPI pending bit in GICD_ICPENDR
>   * hw/intc/arm_gic: Filter GICD_SGIR target CPUs by security group
>   * hw/intc/arm_gicv3_redist: Fix LPI bounds check in gicv3_redist_mov_lpi()
>   * hw/intc/arm_gicv3: Don't let NS Group 1 NMI override higher-priority Secure interrupts
>   * target/arm: Check element alignment for MVE VLD2/VLD4/VST2/VST4

Applied, thanks.

r~

