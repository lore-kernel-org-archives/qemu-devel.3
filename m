Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F0E606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CgroWzvp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegfX-000491-5T; Fri, 18 Dec 2026 17:43:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xegfV-00047v-2Q
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:43:17 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xegfS-0000zd-BM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:43:16 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so846048f8f.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797633792; x=1798238592; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=z6i05au7LmBEtnfEPSAK/3RvTeBOJylq5FiT7SMHPjE=;
 b=CgroWzvp8l6/yW0NOAm3/7dqDue6319n3wUR5bdw00y1hxG4SFpy0bnb7u1QZIYnJ0
 eInfKbgWsamJ8W9XfJVM1iawrjtUDUgx++7I/0SifyaXzLyD6B7vwh2WtB3zXStfCdZo
 Y8QkbBbtSPGsU7SMjfOKVcwdD3heN0xKL0Ko5LSdTyQrNlRXkN9F/U9pdQ5cBe5Oo/8+
 5HpmXEW/XrMPUqNoxDb/1W/tPQ508fXoNoQ6Nv/E0z3V0Qp+NPiUXPbFhtR+uPL5TzWj
 6SVrSm0ovGXpchbPo50tdONgep2GqVdGCFbAChJ0G7Xh3RZ8TWAbDMt2okd63E2SCbwI
 9U3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797633792; x=1798238592;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z6i05au7LmBEtnfEPSAK/3RvTeBOJylq5FiT7SMHPjE=;
 b=KI7lJmVy+/AMQTE4SstRljT87WPnu4uHuxUm7D//9K2FETLgSOmnCBhesxEuYarSmt
 C3FMCzUwT57IMfmNI8BxOTJK1se43t9dsRCuSUBmVUpi79u+fB7yVKjuAMiIA5sHNBKf
 JEV3fqxBof/LS5JJzPxEggH1P37wrdxTMpiQeCa0pnrfumJQVabgNI1icAW6I7194nll
 TK9kTzGjnSlDZhVnREKrjpeiuLPKYSGMUT/RkEPyvxUDEs09aZDgHz7wqo8uqBlu11pl
 CiYLHb3RpGUONN4Y3BEHyShfp2Uwq076dcPKOENwWNnB4yrCJuwL4TppHnracj8FyVbv
 VEYw==
X-Forwarded-Encrypted: i=1;
 AL+hErHavo2jSTNPXM+XU5ipMjKhdKm7GyOkV7p0KsQcXClxAMNbok/OkIOYw2jq0Zyg7mVcTW5yjabQrfEG@nongnu.org
X-Gm-Message-State: AB4q+uGu8Lc66hMhYdREQ7DbFqOf+mNQKDPeuwIp2GZi8lR9T9qWZUyy
 x9QkutRDOr16AMrTema1YhgYFNa0tAzvHZTa2tXlo4jv7dNbo/7IOE498jWXrkKX1j4=
X-Gm-Gg: AZFdTZdwnA8khqI7Nc7IvusFfBWlhY8GPHZSczaySNCc3U4YUbbxoUVJjSlcKSQci5j
 q2y/rRjuFcE1SympPQkS3W+Ri8urH7LrHnd3RMb/mRk1fSyZMwjGofRQ9pA6JPcdr80/gaVtlc6
 0KiALI9O/wzKG7hn1hxh3T6wPm7qf0ErrWu6+1egg9Is8MNZVlbRoLveUeZZJzm9fX2AsFQAUaa
 KTMPhl0OijXvr4q5+aJH83ifKqzaoMU1iN82IOPLTFYNWb46JIqzCN49wXajNq6pM9OfxHcBmMR
 MBJA3TRDD/QdLO4U+saLM2w0PTmZkov18g3M46iqeO+vgtRsI5Chj36XAmxpoDMx+Bk1wvAX9uM
 Xw76qqZkxebJaJylB1PRS1V/CxKlhdnlSyz6VOA3QN1U7Imqg3jlLjVXXlug8Y3A9hFCOj1yaDE
 Cf4PHaM/ZyYjqYM67P5WlgRHBSDhpW/OsGO60AlxBSNCg6Jm5JSGez6zM3VgJyNLivxK9/rFXKT
 0jGmACKQSlMqwv+B87PTSYVmzgU4oFpFNhWv0nsy2ryFfofxe6ReUFXL4+IIG6I0ys6eaGE9a0c
 oVBpyR0iQqsvWGRrPHsa6Viz+Vg6fqNi0UTcty14yuAsTO1AAQ==
X-Received: by 2002:a05:6000:26ce:b0:491:fd47:5df3 with SMTP id
 ffacd0b85a97d-4ec1b219a6bmr11833669f8f.7.1797633792311; 
 Fri, 18 Dec 2026 14:43:12 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c573sm22644626f8f.22.2026.12.18.14.43.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 14:43:10 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 6CCD05F7F1;
 Fri, 18 Dec 2026 22:43:09 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Richard Henderson <richard.henderson@linaro.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,  qemu-devel@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,  Peter Maydell
 <peter.maydell@linaro.org>,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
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
Subject: Re: [PATCH 5/9] accel/tcg: introduce STORE_GUARD and use in cputlb
In-Reply-To: <3827b0aa-f058-418d-a28c-fe29983acfbb@linaro.org> (Richard
 Henderson's message of "Sat, 19 Dec 2026 08:34:58 +1100")
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-6-alex.bennee@linaro.org>
 <20261218025650.52198-1-kmehltretter@gmail.com>
 <87cxqy9xg9.fsf@draig.linaro.org>
 <3827b0aa-f058-418d-a28c-fe29983acfbb@linaro.org>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 18 Dec 2026 22:43:09 +0000
Message-ID: <87h5gap5vm.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x436.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Richard Henderson <richard.henderson@linaro.org> writes:

> On 12/19/26 06:54, Alex Benn=C3=A9e wrote:
>> Karl Mehltretter <kmehltretter@gmail.com> writes:
>>=20
>>> On Thu, 17 Dec 2026 at 23:21, Alex Benn=C3=A9e <alex.bennee@linaro.org>=
 wrote:
>>>> + * Mark the scope of a helper which stores to guest memory, whether v=
ia
>>>> + * cpu_st*, atomics, or through a host address from a probe for
>>>> + * MMU_DATA_STORE. Any code pages invalidated by those stores stay
>>>> + * locked against new translations until the guard goes out of scope,
>>>> + * so a stale TB can't be generated before the stores have landed.
>>>
>>> The guard in this patch can deadlock QEMU because the page lock and
>>> the BQL can be taken in opposite orders:
>>>
>>> - On a vCPU: a store crosses from a RAM page with TBs into MMIO. The
>>>    guard keeps the page lock from the RAM part, then do_st_mmio_leN()
>>>    takes the BQL for the MMIO part.
>>> - On a device: its I/O handler holds the BQL and does DMA into the
>>>    same RAM page. tb_invalidate_phys_range() then waits for the page
>>>    lock.
>> When it gets hard to handle these weird cases we can always use step
>> atomic:
>
> These weird cases do not require atomicity.  Atomicity is only ever
> architecturally guaranteed at the cacheline level, never across pages.
>
> We could perform the stores to the RAM pages first, unlock the page
> locks, then perform the stores to MMIO with the BQL.  There is no race
> here because we never cache TBs that come from MMIO, nor consider them
> for clean/dirty.

I did some experimenting with using WITH_STORE_GUARD () and splitting up
the cross-page accesses but that broke the other tests and I wasn't sure
why. It didn't seem to me the would be triggering cross-page things
anyway.

>
>
> r~

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

