Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2862606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=MX0CyiSv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mJ6WdWBQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdHtg-00044b-5p; Mon, 14 Dec 2026 21:04:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdHta-000441-Ch
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:04:03 -0500
Received: from fhigh-b2-smtp.messagingengine.com ([202.12.124.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdHtY-00026O-3C
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:04:02 -0500
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 0751B7A00E8
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:03:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Mon, 14 Dec 2026 21:03:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797300237; x=1797386637; bh=5lMp+SOy5UZx59PTqZ0UhblbJB3801GF
 Sw8WWgpKv+k=; b=MX0CyiSvwCgEcfWJs5xxhtqXnJ7TBrYLK/gzExchqNHIeG93
 /zykDKir82jP5i1iYD4SI6sdnbJBlt1K6+xn448/nqL9NDfzhdtak5SOljQThXoQ
 83+FkxoRMGHz0454pKHuwEpfEiTFCmd6TXSdGMXO9yk1AqI63Wh2J4Dsx/21gxYZ
 WTPx9hiP2PrJ6kg/oNM9rC9Ss4XvVWwuixzQUbAU9JliAiZMb5UXIdHwV0iS8HvG
 m9Mu4Z8HJK56IT/XwXygsQrX7tDxX4Z7USt494IY/+hmf+FLNtLID0j9NnKVdi+1
 Cb1ozxsxwzugGmP8BAA42dDR3QqOP582LTrvMA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797300237; x=
 1797386637; bh=5lMp+SOy5UZx59PTqZ0UhblbJB3801GFSw8WWgpKv+k=; b=m
 J6WdWBQXSJDqkYBnJfRuW6nWr/C0yAceuIciQhJflfDkWjAMoai0fDwiFjJw7etO
 KN6tAewTzAErnN2Pv/WwG54afdD4iAZEFlXmJIaii/RPLuZuE3SsDKX42oJDoRaL
 6gbvJszqswwVVBpD5pZXs9nVpWA/arXGi+QUVRi+kNo7+G65WJ8mixtpT1M+nMak
 gtQmoh3ebNtHqsq67TDbF6u5Q9PFleOnVFTabOdHcM1JeeAjUNDrA6o142qRRgXc
 pQaJMdDuyEJEZFPAfcuoT9KL0q2lpQ/j4Xo9MNCkXqYu9W1IpZ3huWBJGYP6jyH3
 uzjo9/45qHbSVwuBjPuZg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797300237; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:G6pfFRYKWg0Qiex1Rq6AGSpbDUACE8EnyFRFsCZ2g3WWjTm
 TuHUQjfdUvB7syBvvFvjCCmRj+gfYPDsi1vWQgClQvRqvs16/AIlv4srcw5iVFG4
 zVzNZlnTlGlW3FN1zVVa2v9MsO1GnqMfH7lXAxfxmbpgiAZ1vP65hoF3IA4xBA2P
 NokRWNUlNT6Sx88kCc+zul9/6MzGdVHvoXwZerNMpnWqhPRa8ANLtqn1OnhL8hLN
 H0/G4Wt564UnuSQ1cZGekRV9WZ2LS2gWvTFCBpoXdjo1Y21HrTIUr/yHvb/XIMvh
 kbf4ZtHz9jirfjbeLvS4wvmJt5cT7tgoPK3nIxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:OF4QZi1dUGRGyeMAT8pQ/zIdBDTTvVW/hDj4gZcKLpM=:5lMp+SOy5UZx59PTqZ0UhblbJB3801GFSw8WWgpKv+k=;
X-ME-Sender: <xms:DaAga8uxzD-yHSilWwbIig6hqdgeiw7Ac_hrSi3dBbrl8dOb9KzYeg>
 <xme:DaAgazcz8XdZM8hp6ByRnNq9YUYk6F0UniDQikHmkjsg8GgAfJibaxaMg2p5pC72K
 Bl1AjEvI5M3crqeF7V8x0VxLMzbJPcbT3TNlq2BTZX-CJHRlMS0v2CS>
X-ME-Received: <xmr:DaAga-bGqNa6USYEgQt1rY8-gaFXS_LqNLfhaD49_b-b8rrEsb_jTm5kFmZyIR-3tbKX4YWhkpigOY0Rw8mqSZisHiM>
X-ME-Proxy-Cause: dmFkZTEq16PLmcSFMHhIRNUMYyoVJjEhximf+KPHQKkFDKMWGkI1T3bOYiBVJ4BPumGuGg
 mojpxQFbOIxO9oKuUclYhUxTk7Bbfk3YJWoclXM+wSaSZKaAwPZocmJ99fbuySWaoc0EFD
 euY1zc/UBMKIC6vSzaKQ/Pwz8s3UprzBjGfZuD1K32N41bKfETOmGck33aB51uJaqPnNWm
 VFaAQS47OuIHqb0JwSpT0b6EiAo+/BE9EHIWNIVEHQXXemdeVitEsnQD9f5wvcwNrWzC8o
 s8GxeZAM0RATpPupKFTDyZbQD+qP+z1Gmz9aDJu07CTd5Xi0oLaDj43z7oLU/oAj35yGPG
 GwyqUJTBhxL2z+UbjIahh2tSQnjVjx7y9lYFlXG20zUast5WKcgnkF8JrmzXIlu7F03izq
 nvYMM8cUTbgB/NPXg/EdrF3chfXYITMDxUaCDdjGKf42JoLqm0JPkuzka/r/jVjZqY2oF1
 +usKkIbV+YFP4jsJb3vmIfdCEMXpkn370xlSF7GBK82+tlIvROz7/E0lnz5fjMXAMF2oLb
 KLuhi8Mcn3R7mOuy09s2grgrfeLcjNgJEwutFiZoEI0RgBYxW61vfYYiOkrEIXtT52lQV1
 RPdbgiDnwr9GLNusqc0nIfUxbtyRqHHxuFgTJg9qZ8C1etDdvZ/cHXrR6Olg
X-ME-Proxy: <xmx:DaAga9ZRT7l8XwsCJWMrNdLUilJpdoRDRGgMIQeYcXJ1RSEDy18mcw>
 <xmx:DaAga7JsV7K6ShrRfEPBEWblbHwPapl2jtsGjtVEfD3u0HYomIvK9w>
 <xmx:DaAgaxsUrT3aq0CDvhMsYqSktePFMTd30GiXPzwo9Wul9BPW-6UWAw>
 <xmx:DaAga3WmwzzAlqhEpV4tXaJc4ysY4W4FjA15ArbTa_F0bj07dVblYw>
 <xmx:DaAgaxzHP5qvzX-QVlbHKN3MlNpYEtfdO_v_3Cp6KoaIvyiX_16YTRlg>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:03:54 -0500 (EST)
Message-ID: <87a1579f5526bc26803e2fde27731c96e6a66d95.camel@alistair23.me>
Subject: Re: [PATCH v2 04/11] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Tue, 15 Dec 2026 12:03:51 +1000
In-Reply-To: <20261214162923.3653-5-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-5-daniel.barboza@oss.qualcomm.com>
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
> We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
> Filter them out right at the start of the function to avoid using
> these
> bits in the address calculation algorithm later on.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
> Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>
> Reviewed-by: Chao Liu <chao.liu@processmission.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/tcg/pmp.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 15 =
+++++
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 5 ++
> =C2=A0tests/tcg/riscv64/test-pmpaddr-reserved.S | 72
> +++++++++++++++++++++++
> =C2=A03 files changed, 92 insertions(+)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S
>=20
> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
> index cdcdea64d8..79332e5503 100644
> --- a/target/riscv/tcg/pmp.c
> +++ b/target/riscv/tcg/pmp.c
> @@ -603,6 +603,21 @@ void pmpaddr_csr_write(CPURISCVState *env,
> uint32_t addr_index,
> =C2=A0=C2=A0=C2=A0=C2=A0 bool is_next_cfg_tor =3D false;
> =C2=A0=C2=A0=C2=A0=C2=A0 uint8_t pmp_regions =3D riscv_cpu_cfg(env)->pmp_=
regions;
> =C2=A0
> +=C2=A0=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * For RV64, bits 54-63 of the address reg=
isters
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * PMPAADDR(0-63) is a WARL zero field (pr=
iv spec,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * section "Physical Memory Protection CSR=
s").
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Similar to what we're doing in pmpaddr_=
csr_read() we need to
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * check for TARGET_RISCV64 to avoid compi=
ler warnings with
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * the target_ulong 'val' being a 32 bit v=
ariable.
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> +#ifdef TARGET_RISCV64
> +=C2=A0=C2=A0=C2=A0 if (riscv_cpu_mxl(env) =3D=3D MXL_RV64) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 val &=3D PMPADDR_RV64_RWMASK;
> +=C2=A0=C2=A0=C2=A0 }
> +#endif
> +
> =C2=A0=C2=A0=C2=A0=C2=A0 if (addr_index < pmp_regions) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (env->pmp_state.pmp[a=
ddr_index].addr_reg =3D=3D val) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
/* no change */
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index 44b6994281..3eec2cc6d0 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -186,6 +186,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-pmpaddr-reserved.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-pmpaddr-reserved.S
> b/tests/tcg/riscv64/test-pmpaddr-reserved.S
> new file mode 100644
> index 0000000000..d71ec95f4d
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-pmpaddr-reserved.S
> @@ -0,0 +1,72 @@
> +/*
> + * Test if reserved pmpaddr bits are zero on read and write.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +.option norvc
> +=09.text
> +=09.global _start
> +
> +_start:
> +=09lla=09t0, trap
> +=09csrw=09mtvec, t0
> +
> +=09la=09x8, dpage
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* A=3DTOR, RWX */
> +=09li=09t0, 0x0f
> +=09csrw=09pmpcfg0, t0
> +=09srli=09x9, x8, 2
> +
> +=09/* Reserved bits [63:54].=C2=A0 */
> +=09li=09t0, 0xffc0000000000000
> +=09or=09x9, x9, t0
> +=09csrw=09pmpaddr0, x9
> +
> +=09csrr=09t1, pmpaddr0
> +=09and=09t1, t1, t0
> +=09bnez=09t1, _fail
> +
> +=09li=09a0, 0
> +=09j=09_exit
> +
> +_fail:
> +=09li=09a0, 1
> +=09j=09_exit
> +
> +trap:
> +=09# Any trap is a fail code 1
> +=09li=09a0, 1
> +
> +# Exit code in a0
> +_exit:
> +=09lla=09a1, semiargs
> +=09li=09t0, 0x20026=09# ADP_Stopped_ApplicationExit
> +=09sd=09t0, 0(a1)
> +=09sd=09a0, 8(a1)
> +=09li=09a0, 0x20=09# TARGET_SYS_EXIT_EXTENDED
> +
> +=09# Semihosting call sequence
> +=09.balign=0916
> +=09slli=09zero, zero, 0x1f
> +=09ebreak
> +=09srai=09zero, zero, 0x7
> +=09j=09.
> +
> +=09.data
> +
> +=09.balign=0964
> +cbo_step:
> +=09.word 0
> +buffer:
> +=09.fill 64, 1, 0xa5
> +
> +=09.balign=0916
> +semiargs:
> +=09.space=0916
> +
> +=09.p2align 12
> +dpage:
> +=09.fill 4096, 1, 0x5a

