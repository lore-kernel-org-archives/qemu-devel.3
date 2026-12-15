Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D82606A322
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=rF6/cfGs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JQBlMWO9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdI3e-00076r-2o; Mon, 14 Dec 2026 21:14:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdI3b-00076F-23
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:14:23 -0500
Received: from fhigh-b2-smtp.messagingengine.com ([202.12.124.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdI3Y-0003pv-QA
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:14:22 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfhigh.stl.internal (Postfix) with ESMTP id E1C727A04A3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:14:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 21:14:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797300859; x=1797387259; bh=Lle9CHz6J5KAI3za2NdXldxGlgURimRj
 nvS6HTCv9vM=; b=rF6/cfGsoHwuONkibdtAFJ1IJmqKaWdHIJKE29IrIjfjLNcC
 X5bLgSABHLfjNJx0+3QNhInXkBrhh/GVpOAp4ksukDrHelsW2U4Jt/MRBKt7ft/R
 4AzekCm1+20bJm+hVlBG2/wAMqx325ma3SwCKICPVBOByZhLAZrFmBtf+FFoCEzx
 PqyUOiP458yLnxUursyIKyJEf3z1Si+7FbhYsbeMnUF47re+YKMG5/fMmTzn7XFA
 vsiJrCgEmOwZQ8WUr7biv+zrs4rX5m73LprxqfIGRrBWPI6JiZqgpyyAmgtzvAnC
 LDtAUd61xa2HKlTfa6jsKMp6JUvhVK3Ac19Wuw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797300859; x=
 1797387259; bh=Lle9CHz6J5KAI3za2NdXldxGlgURimRjnvS6HTCv9vM=; b=J
 QBlMWO9MKE5u2OpKez5U7M/V/1lDXxCHstfY8fx1PS5RqWOW3Hc5909dJ7dNAvtx
 yeVLlNGykI+uoYnXO2WqzCFwbB7SGKgfX0z/zEa2Mi3y027sjm8DTNOa8vpEz5pG
 7y+WN24q5oRS1RrU84z6d0PQdMVaNBnLaKjWwvFw/4JRSGjBMYpMdnmUxvR7C+72
 PzRn1H1004bRIY7cBM28LvjqM2juYSOI3JMBefmUHGhKbuw4E2dDtot18rC6xcMY
 v3USe7/AyFZXZM3M7SlNMoeMPWl9/Ffzog6c8glewqXfHG8qOE+Z38m8oPnXqb8e
 eJkDCpCXvgLk03i8h9sxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797300859; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:dv418qMhH1gTYcL8Xs+DSuq2VAQ7K/AcPIzhbwiAIrJ/q9K
 U1Fpfp2gS7fMqpVevQn2iMwufVVTruy68ZEp0gGMQiQc2lE6zypLfrFKmD1ihTjq
 m6pDrmXgeuEozy72XeulyAJ0QkdcwrB1EoD1eRYGuEK9v+2livVtMcCh0n303/MT
 4MWmMlAnoq/5x9T/kFLs2h2ubYfPvEjrqj5/69+OJqpEqPCkMsCkPpQ70JZl97Sb
 BbuQt7nQpWhUwUO4e0EbSIxNjB8q9AqlpGtHbIw4aMWgVrMk+pelvZcagVW7JEGU
 Sz7XJ2qA1vy31PGvNfJ+p5mfjFlozxGO+rQMvEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:Kh98gAKheakH7TaPo3Iy3qT5H4CwumxiandGw/rEPXw=:Lle9CHz6J5KAI3za2NdXldxGlgURimRjnvS6HTCv9vM=;
X-ME-Sender: <xms:e6Iga-NJvo1HXQjjQVhpnP9fM3ahO0r6D9-fkeL8zbwkENxATuqRtA>
 <xme:e6Iga2-FlLwA6ogKpJOOFWQFyP7CTdHF3V4DKIYquAXRdcfgSmpteIR9y6m138wxt
 t7lkVXLowHsTH-YTyLmWiPx96tSiMLpTaIDqmPcUmBbGa3Z4ldi6zK5>
X-ME-Received: <xmr:e6Iga74YsSeG1JQcTMapZ4-LoPBqCULT_-C37JfQ72rGb650XiGN_TeqmAViNz47GSQuy3OxASjGWm-hrCZ7ViLiArQ>
X-ME-Proxy-Cause: dmFkZTFGPDg6wQyJH1eJp6EF7AMd6625be6VR+bd0D94q1TCEj6+8uIEJYj/RMBssLlmB4
 yDhpKGSy0weG8HxnlbITYyS6eNdgdPo9y9v1Gk0dPgA/PctkVNmXmq0N6MTffg3vx4EGPy
 wc0sMW/zCUaqWhpOi68yUY0mOnPFCY0CgI70T3WQ0F1G8NrXbtq4O+tw/26z35wLOk3Ngu
 Z4e8jAm6w1Z6NcLIGuqQdzrPoqhZhMenW7IMzz8iXQ2E1EcU2wLVJF7bpdwc0Co45Zo98c
 BbGH1vcxVtu6UnHjNLsoveZ3rfS3FovfsQ89tJ5iqrp2hPsNkaEJMfg1TyoveaiLrXq5B4
 dVtSMyCI7zRu9EaM1aeoduVzrhFs3XSOVf1cCPsu92vtIIuNYzy0RacePFIhtfBzwWPLQp
 INHrRWMUtPAU9ttRzWe6rXwxHtWy0bBSL5QgPTnbgkpfmMcOc5ToTIjFhxNtNTC97SoCMf
 wmQNsxVsBncSD0lY6AvyzLQiYGrrxdMseJyYYni7cTx7GTR3I8djYdsm4vR6SLN7IRzsaK
 DzBTIullZK+DTIwF9rYVtwmzdH43fbvDd+M0+9C4VoC71iO2ZD2OhnwggxD72nuHmBRNfG
 lnkvRKs8nr0l7fnjyhocXUUZVYZ5HG1Bb14LSYesQQ8GchWTNqutGHA2sQIQ
X-ME-Proxy: <xmx:e6Iga846gnYko025lyjkf_M7iw5HiciRuBbihSNM_2BDCWvgRM8ZVA>
 <xmx:e6Iga0pu89JmFIvd6bL47gbcmG4s2khwp362HVdMe34Y6O2YQIbfuA>
 <xmx:e6Iga9NRqJENotBz_kSoaS7U5yzmB7lEkvvdByqaSDCcg4GeS2yL9A>
 <xmx:e6Iga8090C18HcC1hIqMhDa596gANcPNx-bS2HRX3XsnF1d9RDrRuA>
 <xmx:e6Iga_QUQWOk6LBdf3J9eWFgcnL_rNEXUVZ4kFumeYVjhkXDmoTBpylB>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:14:16 -0500 (EST)
Message-ID: <f896f54ef91178d48ece5efdee88fd4d4393a9a7.camel@alistair23.me>
Subject: Re: [PATCH v2 07/11] target/riscv/tcg/cpu_helper.c: set write_gva
 for EXCP_BREAKPOINT
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Tue, 15 Dec 2026 12:14:14 +1000
In-Reply-To: <20261214162923.3653-8-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-8-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.153;
 envelope-from=alistair@alistair23.me; helo=fhigh-b2-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-14 at 13:29 -0300, Daniel Henrique Barboza wrote:
> We need to set hstatus.GVA when setting 'tval' with a guest virtual
> address.
>=20
> Fixes: 0099f6053410 ("target/riscv/debug: set tval=3Dpc in breakpoint
> exceptions")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4813
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/tcg/cpu_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 5 ++
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 |=C2=A0 5 ++
> =C2=A0tests/tcg/riscv64/test-hstatus-gva-ebreak.S | 84
> +++++++++++++++++++++
> =C2=A03 files changed, 94 insertions(+)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
>=20
> diff --git a/target/riscv/tcg/cpu_helper.c
> b/target/riscv/tcg/cpu_helper.c
> index 091cff24ad..0d19579fed 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2273,6 +2273,11 @@ void riscv_cpu_do_interrupt(CPUState *cs)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
tval =3D env->bins;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
break;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 case RISCV_EXCP_BREAKPOI=
NT:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 * tval is a guest virtual address whenever V=3D1 since
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 * no translation stage is involved here.
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 */
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 write=
_gva =3D env->virt_enabled;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
tval =3D env->badaddr;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
if (cs->watchpoint_hit) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 tval =3D cs->watchpoint_hit->hitaddr;
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index ecf518d279..d14a6871c0 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -196,6 +196,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gcvh'],
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-hstatus-gva-ebreak.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gcvh'],
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
> b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
> new file mode 100644
> index 0000000000..69eea6b4ab
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-hstatus-gva-ebreak.S
> @@ -0,0 +1,84 @@
> +/*
> + * Test that a breakpoint taken from VS-mode into HS-mode sets
> hstatus.GVA,
> + * since stval holds a guest virtual address (the ebreak pc).
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define MSTATUS_MPP_S=C2=A0=C2=A0 (1 << 11)
> +#define MSTATUS_MPV=C2=A0=C2=A0=C2=A0=C2=A0 (1 << 39)
> +#define HSTATUS_GVA=C2=A0=C2=A0=C2=A0=C2=A0 (1 << 6)
> +#define CAUSE_BREAKPOINT 3
> +
> +=09.option=09norvc
> +=09.text
> +=09.global=09_start
> +_start:
> +=09/* Allow lower privilege modes to access all memory. */
> +=09li=09t0, -1
> +=09csrw=09pmpaddr0, t0
> +=09li=09t0, 0x1f=09/* NAPOT, RWX */
> +=09csrw=09pmpcfg0, t0
> +
> +=09/* Delegate breakpoints from M-mode to HS-mode; hedeleg
> stays 0. */
> +=09li=09t0, 1 << CAUSE_BREAKPOINT
> +=09csrw=09medeleg, t0
> +=09lla=09t0, hs_trap
> +=09csrw=09stvec, t0
> +
> +=09/* mret into VS-mode (MPP=3DS, MPV=3D1) at vs_code. */
> +=09li=09t0, MSTATUS_MPP_S | MSTATUS_MPV
> +=09csrs=09mstatus, t0
> +=09lla=09t0, vs_code
> +=09csrw=09mepc, t0
> +=09mret
> +
> +vs_code:
> +=09nop
> +vs_ebreak:
> +=09ebreak
> +=09j=09.
> +
> +hs_trap:
> +=09/*
> +=09 * Use a0 to write distinct error codes based on
> +=09 * what went wrong.=C2=A0 Makes for a more pleasant time
> +=09 * trying to find out why the test refuses to pass.
> +=09 */
> +=09csrr=09t0, scause
> +=09li=09t1, CAUSE_BREAKPOINT
> +=09li=09a0, 1
> +=09bne=09t0, t1, _exit
> +
> +=09csrr=09t0, stval
> +=09lla=09t1, vs_ebreak
> +=09li=09a0, 2
> +=09bne=09t0, t1, _exit
> +
> +=09csrr=09t0, hstatus
> +=09andi=09t0, t0, HSTATUS_GVA
> +=09li=09a0, 3
> +=09beqz=09t0, _exit
> +
> +=09li=09a0, 0
> +
> +/* Exit code in a0. */
> +_exit:
> +=09lla=09a1, semiargs
> +=09li=09t0, 0x20026=09/* ADP_Stopped_ApplicationExit */
> +=09sd=09t0, 0(a1)
> +=09sd=09a0, 8(a1)
> +=09li=09a0, 0x20=09/* TARGET_SYS_EXIT_EXTENDED */
> +
> +=09/* Semihosting call sequence. */
> +=09.balign=0916
> +=09slli=09zero, zero, 0x1f
> +=09ebreak
> +=09srai=09zero, zero, 0x7
> +=09j=09.
> +
> +=09.data
> +=09.balign=0916
> +semiargs:
> +=09.space=0916

