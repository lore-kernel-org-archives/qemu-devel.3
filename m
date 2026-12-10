Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8B6606A32F
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=aw2+ZtXp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SjPNioCJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbVSo-0006Nn-R2; Wed, 09 Dec 2026 23:09:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVSU-0006L7-N0
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:08:45 -0500
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVSS-0001cI-Lv
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:08:42 -0500
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.phl.internal (Postfix) with ESMTP id 29CE4EC032B
 for <qemu-devel@nongnu.org>; Wed,  9 Dec 2026 23:08:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Wed, 09 Dec 2026 23:08:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796875719; x=1796962119; bh=aKYAEZEuw0YXfZQr1h5swa9KRcmjA3PR
 s953yus0zWI=; b=aw2+ZtXp+BMNpA/KejW21L7+prAg/pt8dWpncZ/S/+EFSThw
 /cF/tf0hB5Zq13moPkFuR9RkmXPeXoAPXC5Hn9IvBjubq488pdgeDhr9chm5R9ny
 t1/1l/+IpcHLWdje2GpbM0PzVK0MXL23wzM/XIZhPZ4r8Mz4e/Bh2DEXmdeNTI+W
 l308YoUF7le0uyqIUKy4+y+eLduL72ROtmurfedeOtnvUCm25+47HuRKqkyj1FXk
 c8UKyK9S6oT8DP9aew5kpXrEqt23Qh8bi2o3tEkqOB6eYzO9fOrdbDRAlluHZu01
 icXwPSxFSM6P8BjAmmlntDPIjDJzcfg4D93efQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796875719; x=
 1796962119; bh=aKYAEZEuw0YXfZQr1h5swa9KRcmjA3PRs953yus0zWI=; b=S
 jPNioCJpmB15jDwUxL2UIWAJkV3Lo5SrivVbYDBTfKBpJLMIsdi64plAB8ObcEQt
 Km3wa40VZT8hCX/wrjj/0L7UBgeHSnKu55h6Ww7v7NHsxpF5LnielxPbOmM1YrOl
 gzrl7SxiTArY4AQdND/8D1WbekrwvBIeYhZSqSgkEpbXgrwwm1UJC7WHMayeLxWF
 IDzIoQZx3N6F5Jc05QlD2Zes0aIzHziStrSNQkK5Myf9KmQas0rp7liATpk4Dhef
 9dinsGvjao8ZQnHr1X2Su7JpDFtd92AiGdDHk2curBz+d4mwjGLmNU+pTQtVFyp9
 d2IA31QQJ1uHh1+lh7Mow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796875719; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:JZy8i+LHl5DFt2XMzjx2n8JX4zhU3/e8dorPbRDk7pPpzJl
 X7y0/ojS7kVwPIlDg7T5Xdyi3CArWyTmTUKA5JQE4KVsw3ag/dyWkDfMJ8Zs/O2S
 aUILJCionSRyCJMeAFzMbXBh1i/VUJgvFfKGMc6wGZrJ6kqS+hUQNWfJRWLeaXwz
 zAHHdwBYKjFV91BNBty3dVRZ+lYGhcqBZmAyjxSsRf8LGLdUKtCdXSkHQltTxiVk
 9motq8b2na0it7LADeFSzTR9WubBpQTgPEWFdKAfG86gTEDzTC6j84nt4VYMelfV
 qdlbElSzAyN3A2kYfagMiAVLDT6FZ10xROW8sng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:uKcTIpFVuZdM3BkVLx2/Si7DnxlPAqDGVLDY5b1hLMY=:aKYAEZEuw0YXfZQr1h5swa9KRcmjA3PRs953yus0zWI=;
X-ME-Sender: <xms:xiUaaw-39rC9N3zSyzxrG776FFd9sIUEuPeVBM8BY_dQThPCnKrQww>
 <xme:xiUaayuJQDooWxy_PlsJSmr_iUIj85CCdQNMn_tZ-_44G96Kwk_ePpdwA8Fjbmp5a
 DZi_N0gAm3vyuY4lYlcwxp6Ewcsi61T9RApsNy8PZ7wDmMz9qn-InA>
X-ME-Received: <xmr:xiUaa8qXma53QFXFT_x5pXbn5xFMSxntOQK_H-1ETR2s9Mr9pMK1uMB060OaI3SrbOrQk6lKI36HWvvBfsepCFUcP_Q>
X-ME-Proxy-Cause: dmFkZTEZ0170TBRQCYiDJk9e7otknWfOA2tmN7XQJSyEZ8kthNZU5gZwGgKTqZ5glDIDAS
 zqSC5o+smn0eYpnK26klhoBfDlO/fGiEkEPEdka0ixgE0Ifze62SLnTzMnIo72M/2Z2zuB
 5ujqNhjvw02f010ouJVh9WjUO8KafNIssbGrM/qOPKjryFvU1sGBysUNOTZ06LG/r4gqwI
 Cr4yjGe90HW0BHCKk2kjeYyLmH5485mXdDmzNCS+k8SGn4WHZYDVeu0SppoOTssvtC+R0F
 DJMNxd4cX3ztVywFqNC7wuGBU8vKwmBXqu57TyX2pYhqw0RrOpOUNBFZP/FWFfKbqWfXbk
 LsiyrtWsClyCxIfv16qDv3p2TEAcSN5BTSwNllmOOEBa7AMGLdZ9Hi9zvkHpHxFm+N14RY
 UOnZ9PXFjjYLb1oX1Xn4+rXb50RAXMDLo7l6fWl5rmLrpaXDt54Rnw0z32YIdpTmJhbhlY
 548Ey5kIdKMHyZC8+ZaM1vJGRBZIzSDPqzYkp9JyIXff43cWgBDYBE8RLVbMjc7plBAQsO
 8Cfedawt5ovBtSeOjxFfaXRxrGYrDzP5WFdaDnwIYtQz26DbT6/d0S6JvyCICvqU+a5BNO
 xzfneVoNUOpSLRGA+YM5dYUnO9osVSglCMipywPMLxD+IcrLJwBS7l+A1YfA
X-ME-Proxy: <xmx:xiUaa-oatVDmZHwEalgD-TjE68eCsAErcGHga0cb0-697_7FZ_qeOg>
 <xmx:xiUaazYCxlGQJaWmhP54PBG8lp1lq3Q36r1XMCOtrBbnGW4i5cgjyQ>
 <xmx:xiUaa09Vx8eCBV8RckZms74wWP5tgd_Zixi0eOACcKPemzQxHAfilA>
 <xmx:xiUaa5khdtR4ml6bWLkJLw_krBoIeSH7ppp2u_-PgBog2VnY8AKfzA>
 <xmx:xyUaa2wG0QcmGIyjA-NWcUlAGWBc8KEkCvvn-4KiwxFB1JJln0DD9eY->
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:08:35 -0500 (EST)
Message-ID: <95e4c21894fe24d5ae7f79a9f9b5df1c8fe64a5b.camel@alistair23.me>
Subject: Re: [PATCH 01/12] target/riscv/csr.c: make htinst writable
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Thu, 10 Dec 2026 14:08:33 +1000
In-Reply-To: <20261210000118.1212-2-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-2-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.148;
 envelope-from=alistair@alistair23.me; helo=fout-a5-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-09 at 21:01 -0300, Daniel Henrique Barboza wrote:
> HTINST is a WARL CSR and we can't just ignore writes to it.=C2=A0 We can
> either zero it or accept the written val at face value.
>=20
> htval and others accept the written val as is, thus we're doing the
> same.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4953
> Fixes: e2eb5ca8f66c ("target/riscv: Don't allow guest to write to
> htinst")
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/tcg/csr.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0tests/tcg/riscv64/system/meson.build |=C2=A0 5 +++
> =C2=A0tests/tcg/riscv64/test-htinst-w.S=C2=A0=C2=A0=C2=A0 | 54
> ++++++++++++++++++++++++++++
> =C2=A03 files changed, 60 insertions(+)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-htinst-w.S
>=20
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index b4288b5576..ea093606a6 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5403,6 +5403,7 @@ static RISCVException read_htinst(CPURISCVState
> *env, int csrno,
> =C2=A0static RISCVException write_htinst(CPURISCVState *env, int csrno,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target_ulon=
g val, uintptr_t ra)
> =C2=A0{
> +=C2=A0=C2=A0=C2=A0 env->htinst =3D val;
> =C2=A0=C2=A0=C2=A0=C2=A0 return RISCV_EXCP_NONE;
> =C2=A0}
> =C2=A0
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index c6968dc37a..ad12c770f9 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -176,6 +176,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-htinst-w.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-htinst-w.S
> b/tests/tcg/riscv64/test-htinst-w.S
> new file mode 100644
> index 0000000000..c7eb64d0dc
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-htinst-w.S
> @@ -0,0 +1,54 @@
> +/*
> + * Test if htinst is writable.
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
> +=09li=09t0, 0x8000
> +=09csrw=09htinst, t0
> +=09csrr=09t1, htinst
> +=09bne=09t0, t1, _fail
> +
> +=09csrw=09htinst, x0
> +=09csrr=09t1, htinst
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
> +.balign=0916
> +=09slli=09zero, zero, 0x1f
> +=09ebreak
> +=09srai=09zero, zero, 0x7
> +=09j=09.
> +
> +=09.data
> +=09.balign=0916
> +semiargs:
> +=09.space=0916

