Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59738606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=2fHyZjbA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1zd4TS7c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdIRB-0005Bk-Lf; Mon, 14 Dec 2026 21:38:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdIR3-00059a-6d
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:38:38 -0500
Received: from fout-b1-smtp.messagingengine.com ([202.12.124.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdIQw-00025V-Jc
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:38:36 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.stl.internal (Postfix) with ESMTP id B5FBA1D00115
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:38:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 21:38:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797302309; x=1797388709; bh=QmwIEhNNkWJs77tdLon8m8Az3G0D/PXJ
 vhnUWImOokc=; b=2fHyZjbAcTOh/7amgnFCDlp8e/8x2LtpE32c2KFgcF7fQM7p
 GB3ExS51Gz7iW5Pw1LjgOhOstgus/86viraLKYyJMOlezT1zM5fftrQ6MPuUo6N1
 QMSUSN6EePxmyiW7r8TbXVJaJMh4bZEnxt9XT4sgR4egJojYOFQOJ70vUKgw5QW6
 FWV+KlExLyhyCkLXQdJC/+2OT2mkNelk/U7Y8yUl2puPWLn7LdHuMrBLW+WmrdKS
 5KUul33jGmY57Xp3fEvfWK/UbUvwadscUrYv3wL6ClpkYOWvaYEByACaMzJQKIcJ
 TFkpieBjFBkFF3rIU4cpl4SFYjeIhiypxQNwaA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797302309; x=
 1797388709; bh=QmwIEhNNkWJs77tdLon8m8Az3G0D/PXJvhnUWImOokc=; b=1
 zd4TS7cjZw/Cism+QAJITbjVUP8hLOyaWGHKR2FW3v6Y+fSX/6e8vmlB61aJ3ndg
 aJHIUa918yM+P14WcFzfyi5oi/KcJHqP07Zx06EGC9Yhl4kPDHx3K+ND6mI3iefu
 GcicqzbgckkE/7ctM16+ehfyJkToGomCjt1CvRgg8RRxxrovHWOrtoVzc5qoaFAi
 Vwf5r9/HgR6k32cuoRPtuvOBwF51KsLnFzjglxoPA+8KKmMo1cH9Y7NBVpjz667P
 6YKAUH34AMKoOfYgKq0fa8+TD1shCLUPlNTY4VUAxx4J+KoBEZ+6ffPnb/x6kZER
 gLPAZm1KTlYLC+PYnM3Cg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797302309; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:wBMIEklutT0Cup1idcai9knqrls36yJiJBsIPVF+NhnjYkT
 Y+SR29u9YsSGIwvdr8EAf5qStiLuPIXem8Dlq8nA92AXbPb4ItPRKQaclMrz+Bwa
 8mr5OuawAIR39Etu7SoSZW8mZonagUtWar+SuHKdrPMtWrQgbk6eV3gbtFY3Ycva
 joRiG1W5sZQrEznYed9f4uCqqlwOath5g8wiz7HXBlpwZ/wuSAhgFaILpZa3aKnP
 R7eAq459jnOxVEQM4hEHpTf/WeS9kgEGE1M62BFkzboRdim0jFnvFD0UVscM0hUj
 ho2G01XNVdCJB7PlQS+C0HgUVIv6GWb39cqiKSA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:bix2DUwFqW1zbiNDFF4dj3gM8vA3Ug1l7OEl74QHDDU=:QmwIEhNNkWJs77tdLon8m8Az3G0D/PXJvhnUWImOokc=;
X-ME-Sender: <xms:Jagga0YxdjJI8G1zQuXVyirFkn3l2fccM5XDCRhIMU3Ri8tK06bvcQ>
 <xme:Jagga5b8CEJxAq4i10__iYxVDK9UO6BienJPbdUyc-blfxNnydEy1LlG8Xr7rv-O6
 YmjjTXvjb9tCmrhpu0W0mlYn0RU5oi-19Hsp4ksyOpb3HK98lR7BB5b>
X-ME-Received: <xmr:Jagga1neSEcEuY-VONqWfEkCxGTy-S56T6j5znmVoDV3GrdhFRZRHoDn4Dsa8c0T2JIe6wf2Vs1CGS6Lx8lNepmIIck>
X-ME-Proxy-Cause: dmFkZTFWJEFWd6mhLFeHZoQVhf6uUhWT5dClxRMpvHfKdEXalsxnVpnkfGR3L2zw//nuIw
 7zfCrRDOoBkp4BTdiS8yOulUF19T7PHt4CLLE1A8tPDQGVaE3TWgPeejm2PJapbk9yy29n
 UYZqMb67VWoCb7C6Hcch9mypBI2WrkqjcPfQSTO5YcYxalwO9n4nFewq2P3JwbJZIA1pIM
 Dbpc8KK1b9Hu/7B/CMa1ibGXxUVASxmaJe58BtXDGFbihNn2vlObW6G9f0U4kwptAP2iQp
 Psfo4nhxS9SV9qaWkKBACZKtgA+PFWQEVaR+/v3Ic22xBWaUt/EZpnBLwYTkWvl1oV/tVJ
 5SNpPHE3xcUwm0nBAQb2FoZpUVndEyXILaos8YGVnXlXDF2FNKUs4ozTAh8s/sGuuO8XjY
 +MWwPZXD2rAe/vbKViNhrBnN+fJMh7X6mQJuUuzDrqBb8jvSapLXXmHBKwg/PxuvNjTVEG
 5USZteEWqqsgGueTnbMGtATc7oefN4ordt73lmZ7oKmj+qYLzriNgc3f4QXVyktZKveGJK
 qAgwpNUfcLHGf4bu3IjG84QHLU+qZTpeoLGOrOsv6LlV53TLeNQFjKuuYUeSXojJzyV2b6
 T4V7yEvSbH16wrGcqB2zW3mxK0nik5fnLA/RMLXbbx2n1El/RtyZ8CU9L+SA
X-ME-Proxy: <xmx:Jagga82fjtrZArg-kfCAHhhZ8U8SCFabjQxxqpTldbqDqUIaYY5D9Q>
 <xmx:Jagga92IC8xTi0PYyWi5DKQoGne7Wel6dgJKG8ARSHmO2Mpl3Sc_sw>
 <xmx:Jagga2q0T0JB18gJj4pFvtUJ2L7N8bKKNdTivoMR5v9VYH_s7jEhwg>
 <xmx:Jaggaxji3JxZqmAH1vG0dqmduyIgzXaZJSCiy8KZRAHQTEdZDDlNbA>
 <xmx:Jagga8_uUar7RAOdO0eIwLCoOa4nLynhnLBTj9z8QM08FfdJZ8RRXaqw>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:38:26 -0500 (EST)
Message-ID: <6849fa41be641784f3c5eaacad79156ee8634ced.camel@alistair23.me>
Subject: Re: [PATCH v2 10/11] target/riscv/tcg: check HENVCFG_(ADUE|PBMTE)
 for HLV and friends
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Tue, 15 Dec 2026 12:38:24 +1000
In-Reply-To: <20261214162923.3653-11-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-11-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.144;
 envelope-from=alistair@alistair23.me; helo=fout-b1-smtp.messagingengine.com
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
> We're not honoring henvcfg.ADUE and henvcfg.PBMTE when translating
> hlv,
> hlvx and hsv.=C2=A0 This happens because our check is filtering for V=3D1
> and
> these instructions run with V=3D0.
>=20
> Remove the env->virt_enabled flag since, for this case, it will allow
> these insns to be handled accordingly while not adding any unintended
> side effects.
>=20
> As for the testcase, added this is another case where the bug
> reproducer
> [1] was too harsh to reproduce by hand and I used AI to reduce it.
>=20
> [1] https://gitlab.com/qemu-project/qemu/-/work_items/4815
>=20
> AI-used-for: tests
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4815
> Fixes: 7a6613da99cc ("target/riscv: Add *envcfg.PBMTE related check
> in address translation")
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>
> ---
> =C2=A0target/riscv/tcg/cpu_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 9 +-
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0=C2=A0 5 +
> =C2=A0tests/tcg/riscv64/test-hlv-henvcfg-adue.S | 113
> ++++++++++++++++++++++
> =C2=A03 files changed, 126 insertions(+), 1 deletion(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
>=20
> diff --git a/target/riscv/tcg/cpu_helper.c
> b/target/riscv/tcg/cpu_helper.c
> index a3af5ecf4d..12d9835618 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1214,7 +1214,14 @@ static int get_physical_address(CPURISCVState
> *env, hwaddr *physical,
> =C2=A0=C2=A0=C2=A0=C2=A0 bool adue =3D svadu ? env->menvcfg & MENVCFG_ADU=
E : !svade;
> =C2=A0=C2=A0=C2=A0=C2=A0 bool svrsw60t59b =3D riscv_cpu_cfg(env)->ext_svr=
sw60t59b;
> =C2=A0
> -=C2=A0=C2=A0=C2=A0 if (first_stage && two_stage && env->virt_enabled) {
> +=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0 * We were checking for env->virt_enabled here t=
oo but that
> +=C2=A0=C2=A0=C2=A0=C2=A0 * would exclude HLV, HLVX and HSV.=C2=A0 These =
insns run with
> +=C2=A0=C2=A0=C2=A0=C2=A0 * V=3D0 but must go through these checks.=C2=A0=
 Removing the
> +=C2=A0=C2=A0=C2=A0=C2=A0 * virt_enabled check doesn't add any other case=
s aside from
> +=C2=A0=C2=A0=C2=A0=C2=A0 * them so we went for it.
> +=C2=A0=C2=A0=C2=A0=C2=A0 */
> +=C2=A0=C2=A0=C2=A0 if (first_stage && two_stage) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pbmte =3D pbmte && (env-=
>henvcfg & HENVCFG_PBMTE);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 adue =3D adue && (env->h=
envcfg & HENVCFG_ADUE);
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index 0ebd7d6fd3..4570708af4 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -216,6 +216,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-hlv-henvcfg-adue.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gcvh'],
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
> b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
> new file mode 100644
> index 0000000000..14f8b37173
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-hlv-henvcfg-adue.S
> @@ -0,0 +1,113 @@
> +/*
> + * Test that a HLV instruction executed with V=3D0 honors henvcfg.ADUE
> for
> + * its VS-stage translation.
> + *
> + * With menvcfg.ADUE=3D1 and henvcfg.ADUE=3D0, the VS-stage must behave
> as
> + * Svade: a leaf PTE with A=3D0 raises a load page fault instead of
> having
> + * its A bit updated by hardware.
> + *
> + * Reduced using Claude Code from the reproducer attached to
>=20

Same comment here about specific companies

Otherwise:

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> + * https://gitlab.com/qemu-project/qemu/-/work_items/4815.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define MENVCFG_ADUE=C2=A0=C2=A0=C2=A0 (1 << 61)
> +#define HENVCFG_ADUE=C2=A0=C2=A0=C2=A0 (1 << 61)
> +#define HSTATUS_SPVP=C2=A0=C2=A0=C2=A0 (1 << 8)
> +#define SATP_SV39=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (8 << 60)
> +#define CAUSE_LOAD_PAGE_FAULT 13
> +
> +#define CSR_HENVCFG=C2=A0=C2=A0=C2=A0=C2=A0 0x60a
> +
> +/* Sv39 gigapage leaf: V | R | W | X, A =3D D =3D 0, U =3D 0. */
> +#define PTE_VRWX=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0xf
> +
> +#define VA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 0x80000000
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
> +=09lla=09t0, m_trap
> +=09csrw=09mtvec, t0
> +
> +=09/* menvcfg.ADUE=3D1, henvcfg.ADUE=3D0. */
> +=09li=09t0, MENVCFG_ADUE
> +=09csrs=09menvcfg, t0
> +=09li=09a0, 1=09=09/* menvcfg.ADUE not settable: no
> Svadu? */
> +=09csrr=09t1, menvcfg
> +=09and=09t1, t1, t0
> +=09beqz=09t1, _exit
> +=09li=09t0, HENVCFG_ADUE
> +=09csrc=09CSR_HENVCFG, t0
> +=09li=09a0, 2=09=09/* henvcfg.ADUE did not clear */
> +=09csrr=09t1, CSR_HENVCFG
> +=09and=09t1, t1, t0
> +=09bnez=09t1, _exit
> +
> +=09/*
> +=09 * VS-stage: Sv39, root table with a single 1 GiB identity
> leaf
> +=09 * for VA 0x80000000 with A=3D0. hgatp stays Bare.
> +=09 */
> +=09csrw=09hgatp, zero
> +=09lla=09t0, vs_root
> +=09srli=09t0, t0, 12
> +=09li=09t1, SATP_SV39
> +=09or=09t0, t0, t1
> +=09csrw=09vsatp, t0
> +
> +=09li=09t0, (VA >> 12) << 10=09/* PPN of the leaf */
> +=09ori=09t0, t0, PTE_VRWX
> +=09lla=09t1, vs_root
> +=09sd=09t0, 2 * 8(t1)=09=09/* VPN[2] of VA is 2 */
> +
> +=09hfence.gvma
> +=09hfence.vvma
> +
> +=09/* HLV accesses use the VS privilege level. */
> +=09li=09t0, HSTATUS_SPVP
> +=09csrs=09hstatus, t0
> +
> +=09li=09t1, VA
> +=09li=09a0, 3=09=09/* HLV succeeded, expected a page
> fault */
> +=09hlv.w=09t2, (t1)
> +=09j=09_exit
> +
> +m_trap:
> +=09csrr=09t0, mcause
> +=09li=09t1, CAUSE_LOAD_PAGE_FAULT
> +=09li=09a0, 4=09=09/* wrong exception cause */
> +=09bne=09t0, t1, _exit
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
> +
> +=09.balign=094096
> +vs_root:
> +=09.space=094096

