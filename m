Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B8D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YDKXBp3C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebiu-0005zi-Pu; Fri, 18 Dec 2026 12:26:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xebip-0005uo-6s
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 12:26:24 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xebie-0007K5-Dr
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 12:26:22 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1334239f8f.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 09:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797614765; x=1798219565; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lOnN7ZM6aL9rB+ihdlyI8z/COoANc9x5ISTfukmBBck=;
 b=YDKXBp3CT6hMeHS30Z4W8iagKH+ji82gOnLbkrOLQIFbPmaFWJkb+egrHEX1PfE/Ka
 SSaisvI8ydgHbWZ2SEMs7228dnhQN2WUOVuou7kepMQOmXBP54+NW0lf42Kn3QA30MS4
 yyNyA0adoauy6SlpVyYP6UgkMIcP+sQr4TuI6QtVMdAYwxEll8b0N8PBbORBcfDKS6Q2
 HLi1byTdEkG293IzTE2u/sIBXNMX0SSrukyI6R3xtD+2nMA0dPgP7m/EC5SSvai+hZL3
 3ezbOj1gw5HwfIIUFZtAa62BHa0STnVVaYHxPQ1xTrTgWFSLwOQ6I98BAq3u19X/jRG7
 XgOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797614765; x=1798219565;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lOnN7ZM6aL9rB+ihdlyI8z/COoANc9x5ISTfukmBBck=;
 b=taGNfTWiyrZsckasE+VVpEj2pUNQUhX47I9KzsqmYBOMQS4e1eXspBReEk2VVhkbAW
 jjJMWc/a+w8zQqmAK2csuedxmr5mebMtzbfyYL5pMMQV/a/00Bqvshk1y8lKiw44les1
 IxOmUEwpP43OeGm2HNBDNFyKfGMa/HzI7T76MWwosH0zfjRjSnW0zDQ6YVftLMu7DGsX
 cujvoMvVyk4GLICsA8Za4HpBW03fVqGbKN7s2HDs5RnB2QfCoJ4jx9UMt+nyTcm3RlgA
 vk78Mqw5pnCEFJqsjx7uEgL9z20/KG6Im0fUlbcasZLo/p7Y8lNd1Bv3yYnt+1Chcjpb
 anLg==
X-Gm-Message-State: AB4q+uEIT6PWYf75bUVSc5Z97z1crR6TdZ0BAmAwXdN1Jty9FTiey1hN
 wMQ1xCfza9gbj+qLqSnOUxGuek1HoSr1FYY9H0MTXcJ0yMebMuC6DO6l6xCCKx3vYQM=
X-Gm-Gg: AZFdTZcfrv+UZ+czbZlDx64ydgMdHGpcrPNkMRxfoDoEfNYt8hEttcwmj7Y6v6ZAaQQ
 ALXQvUkUkNd2vvrPIxSFTy0XzZtQZGZextVP2N0g3jJsGbnG94CxmT7y/u4kgpeuE5yulOi54yN
 SFO+x9JgqDLPsD1e7bktNaaXVCIfD1U8ciXMGwp7OUmHhpXZ7GsCeKtvmsfSDVk7PD45l/bMyP3
 bfbHY84sXILajYtWBASw4kTP7IiGzXvgOiXu3oe/jpEiZDZ3V5gpt8RbyFmSPo+yO8u3MSMZFNM
 25nEcnEP8Jz3T15GUhCyHgip5UTqzA6yo+RlRBwsB91FZsKSv6uUhvuuv1TLpJr3ukBCnieZ3Wf
 f4eOd8pCtMWkjctYmN83L4xibCPjMQxKuUPs7CK37SmbHTpoM1jfgCdHHdad0Rmz3iYDwamJi8N
 lCeoubV+l/OPSkL0kAglmgm86OEMuBX89rW4jhcmonGxxO5VHmCCTPdRgfyXjVjX4X1GMikBjaK
 bb5wM8coDZW5eqFO79Mb/r1MUOzmvrYIxjGSVSGi/XMh/sq5KNELax9lh2VXLJJkZ6mPhOLyGph
 5TRzcoD58469fXzc1x08MiPLrPc1ScN4PhDygXrsXjyef8/ocg==
X-Received: by 2002:a05:6000:2c05:b0:48f:bf71:2ad9 with SMTP id
 ffacd0b85a97d-4ec1d6a63damr11903056f8f.41.1797614765371; 
 Fri, 18 Dec 2026 09:26:05 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm20049341f8f.41.2026.12.18.09.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:26:04 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9313E5F7F1;
 Fri, 18 Dec 2026 17:26:03 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: qemu-devel@nongnu.org,  Richard Henderson
 <richard.henderson@linaro.org>,  Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,  Philippe =?utf-8?Q?Mathieu-Da?=
 =?utf-8?Q?ud=C3=A9?=
 <philmd@oss.qualcomm.com>,  David Hildenbrand <david@kernel.org>,  Eric
 Farman <farman@linux.ibm.com>,  LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Bibo Mao <maobibo@loongson.cn>,  Palmer Dabbelt <palmer@dabbelt.com>,
 Cornelia Huck <cohuck@redhat.com>,  Weiwei Li <liwei1518@gmail.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,  Chao Liu
 <chao.liu@processmission.com>,  qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org,  Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>,  qemu-arm@nongnu.org,  Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>,  Xudong Zhang
 <boxzxd@gmail.com>,  Ole =?utf-8?Q?Andr=C3=A9?= Vadla =?utf-8?Q?Ravn?=
 =?utf-8?Q?=C3=A5s?= <oleavr@frida.re>,  Song Gao
 <17746591750@163.com>,  Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 0/9] accel/tcg: attempt to fix TB invalidation for #4669
In-Reply-To: <20261218144613.4022-1-kmehltretter@gmail.com> (Karl
 Mehltretter's message of "Fri, 18 Dec 2026 15:46:13 +0100")
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261218144613.4022-1-kmehltretter@gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 18 Dec 2026 17:26:03 +0000
Message-ID: <87ik0qa4b8.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x430.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Karl Mehltretter <kmehltretter@gmail.com> writes:

> On Thu, 17 Dec 2026 at 23:21, Alex Benn=C3=A9e <alex.bennee@linaro.org> w=
rote:
> [...]
>>   accel/tcg: introduce STORE_GUARD and use in cputlb
>>   accel/tcg: always protect code pages before we translate
> [...]
>>   tests/tcg: add testcases for bug #4669
>
> With this series (tip fba0e962f1a1), a two-writer variant of the
> riscv64 smc-cross-modify test from patch 9 still executes stale code,
> in about 1% of runs on an arm64 host (also seen on x86_64).
>
> Diagnostic builds and a TLA+ model (not traced in QEMU) point to a
> store that checks the code protection without the page lock and lands
> after another vCPU has protected and translated the page. There are two
> ways in:



>
> 1. The TLB fast path: this is what fails with the series as posted.
>    With every RAM store forced through notdirty_write() and the
>    DIRTY_MEMORY_CODE test done under the page lock, 0 of 1200 runs went
>    stale, against 16 of 1200 with only the locked test.
> 2. The DIRTY_MEMORY_CODE test in notdirty_write() runs without the page
>    lock: when it says "not code", STORE_GUARD has nothing to hold. It
>    fails in 179 of 400 runs once every store goes through
>    notdirty_write().
>
> Daniil Shushkov's skip-unprotect-code.patch from #4669 also removes the
> failures in this test (0 of 400 vs 9 of 400 with the flag off), at
> nearly twice the median run time here.

Hmm so I guess this is another tlb_protect race - just on the other
side. However it's quite expensive to keep a no longer code page to
continue to force the slow path just on the off-chance.

When running a full-system emulation it's quite likely a lot of pages
will have had code in them at some point.

>
> The test, the diagnostic diffs, the run data and the details:
>
> https://github.com/kmehltretter82/qemu-formal/tree/4669-store-guard-h4-x8=
6/4669-store-guard
>
> Regards,
> Karl

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

