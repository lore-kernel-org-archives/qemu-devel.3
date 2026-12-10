Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63CC606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=BUM7YPcD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hpOErBol
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbVUh-0007FV-5l; Wed, 09 Dec 2026 23:11:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVU2-00078J-JM
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:10:30 -0500
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVTz-0001l4-9i
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:10:17 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfout.phl.internal (Postfix) with ESMTP id 582D6EC03DF
 for <qemu-devel@nongnu.org>; Wed,  9 Dec 2026 23:10:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 23:10:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796875814; x=1796962214; bh=1i3aDkda8bGy40AA5p+ZW9XUo4tH7bkT
 IzLme83f3Uw=; b=BUM7YPcDIzAmUtwgJN71+k9/Mv/4e7WHaYm/u7mBP19J8RKG
 +f0ASkMuR+rbIDdGSgxKBIUNMQARI0JXILut7PosWw5f9IkfTlMZfyfhG/crQoFQ
 INnwYxSpbi4cd/4Y77o+kbqOVLIIbu7GvwjjfgIQPKr85qeFT2quuohGmhX5CxUA
 oCxONApZI3U2ZRTj7sCIVmmZ/Nm2T7MC2fCkj2vEk20pBYt4jePNTs8kShxzWbej
 TwCMnXMDAc0CtjrKtlSdXtAbPcwNP+IliYHMaqDS1heImUsbpabr+KxylSk521Rl
 tj2uxx/Pc41fteCw166YILBIKGSWNM1aELfJeQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796875814; x=
 1796962214; bh=1i3aDkda8bGy40AA5p+ZW9XUo4tH7bkTIzLme83f3Uw=; b=h
 pOErBoljgi4rTNLCDwednuR+4l/YEsHR5ijVKyaCqGAvvV8jcTBJ7gdU8bXPAqx5
 xbquwIgj6YnLmSUTvFHxWbqjwyoqC+tLoV/brt5k3Quofbt5S2MyNggcQiOiXvb/
 Jzl67DTG2F5JGG3yErPnxi/7ihX/jmCrhPABJ+vyg8OoAUT9/xT8gT1Se1TPkg5e
 FU8TjTuRNYmCBCLTrcU9C6Q8qRUM26bDWMP3eJj3l2Qu3jl5wy6GqBe10+8OF7wF
 +19H4DLeZ8Mu+2BM6mlRQpVclZxa7JcB/4aJe2sq+lKg7krGJxXjvOC98irbDgHZ
 UqPFQjn5JQCi8DUpeaMtw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796875814; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:UFQAnAyND3SOaR7YSpiSbQJu1+NYA/c27o3bDRiZEA0fPtB
 66G9dMkBNYfczIVhqW/OQhoeKMEI6lmPFQPnYEZITueCV3aZwZMr8OfeZwuWi9qz
 90uX5ja31LOf2bTXpOKpGDu+bVz0JLsnAHa61N+Ky+JF7QUfduSKpbu8BHNjTZXg
 Q1aaqBRBlVF9S5qPdJ2crwTRDu3bVENrJYfLBtzi9mXYAUtDRhXEiaU21SsicwzQ
 Z0CvvQgWeQv5+10RgX5DXED3grLkChPOpNmkFtw0/do7js2uGOkvnhcN0fBpgZ82
 aeYM2luf3nuwYyddtAbsIKdT3CrJHueU+1yuY3Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:Pm+8FkqlOVNLJEkH/E2aWFrwIrDkAUpfpijQdr07LFQ=:1i3aDkda8bGy40AA5p+ZW9XUo4tH7bkTIzLme83f3Uw=;
X-ME-Sender: <xms:JiYaa1MmxXHpdexRneFpYxMhsxjXiUQnG__suEVdmeqT1qABDwwZgg>
 <xme:JiYaax8BzVRHKLHq_cdyTlY6npa7cv2UFGJq69MFfZIE_q3S0Ng8_bANkCEdh4Xgy
 V-vkRbKiFSPtq1lNgX1KXb5UzZbJ4X7LZo51J39CFziTfaCCdJWIlgQ>
X-ME-Received: <xmr:JiYaa67iHV2jvtwMqYHEnIQtK_MVyAG9NXWcWjw5YmcwU6AvGD5mjFLC7qcV7MoIGJIRk92aBNt5X2g2SYvuVAkYDdQ>
X-ME-Proxy-Cause: dmFkZTF1RKVVvRlH/zdGjrlXeilYnDiOMhGWTVzWBI3FyndwihNPXf4jpwBN/22m10BhuX
 OfDW+zSIBNicaGQkGUTnmhwStR9SIA8suGPlci8Xp2T2uNnq36axp0msaf3DX5i3XGoECI
 WejS/GZww9ndKjr2akvDU1QDVdEAYoZaId8SQzvNaBVavQUopgwrzQx5JjfLQfU2SiMVaH
 kzt4UnyKkU1VIqahjBH06QOn+xYA0mAs51OEPn58rXwhieUs/JAfYYvdoUKA0hKfp+I1Zh
 9Xt7yKItxhJBkK/1hbdztVtBppGyiJ1OYPBLt8zUwgDuIxLWfkjgb3Nv0uNkpqJNs7Zinv
 BCukGog36H4O8qg1RNQ8ipIHn7hpo9Vg1djXLsirda3j/82QY7tAzshPygqtHPJdvIEvGv
 H+t85B8NmesrdYCy+V4p5U4LsVtjNPgQnXM6wHhWQzxy5RqEy0w+wmA3vzA5e8F1c/MOGS
 GoWiSvxIpELvCWVjZhqKWjHbuCRDQ1HtHcduQQB/A123rJTf9Ab6tnxcu93270Oz6NbVe5
 9j13Trpa/Z+ERQEMhOtdUN29F8Bmc9zq4B9JobzWQY31pjGUddn8uELLh9M7KtoOz8l0hG
 tM1rVxQfS/yE/W1vG0iY5sbt0z5bLKkDI2DCEHcQoOzxzrU4/NJoNACN08pA
X-ME-Proxy: <xmx:JiYaa_7VgTxdXLyOmEpebJBEp79Qg0rCRi7RrwEmqpz6ez62fMsjxg>
 <xmx:JiYaa7qhdXYnE1GR0k6a_ZOCJYmoMpouepaJovZU-TFfAIBYoDg2kA>
 <xmx:JiYaa4PYjrV7trqyUxo3YxAZMEmKqE3t8O_fRRKcx7RwLazFtwMrGA>
 <xmx:JiYaa722OV4eHT3bhAmIQOMei8ugGG-Kj3ZETLgdXI4bsSLh3hVmhw>
 <xmx:JiYaa-R20DWrY-iDCJJl6eO7amQidS-z6ViwwwUiH-gA-pn2evIMfIXp>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:10:11 -0500 (EST)
Message-ID: <a5e5e8743ab5707e51eddc110afbdfccfc554da6.camel@alistair23.me>
Subject: Re: [PATCH 02/12] target/riscv: do not write hstatus WPRI bits
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Thu, 10 Dec 2026 14:10:09 +1000
In-Reply-To: <20261210000118.1212-3-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-3-daniel.barboza@oss.qualcomm.com>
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

On Wed, 2026-12-09 at 21:01 -0300, Daniel Henrique Barboza wrote:
> write_hstatus() is using a write mask that is initialized with 1s,
> i.e.
> all bits are supposed writable, and we're supposed to clear the
> non-writable bits.
>=20
> This means that WPRI bits need to be cleared from it explicitly.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4954
> Fixes: 33ca99a111b4 ("target/riscv: Add new CSR fields for S{sn, mn,
> m}pm extensions as part of Zjpm v1.0")
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/cpu_bits.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 ++++-
> =C2=A0target/riscv/tcg/csr.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 12 ++++++
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0 |=C2=A0 5 +++
> =C2=A0tests/tcg/riscv64/test-hstatus-wpri.S | 53
> +++++++++++++++++++++++++++
> =C2=A04 files changed, 77 insertions(+), 2 deletions(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
>=20
> diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
> index dcd3f239fe..cdb6ebe032 100644
> --- a/target/riscv/cpu_bits.h
> +++ b/target/riscv/cpu_bits.h
> @@ -717,8 +717,13 @@ typedef enum {
> =C2=A0#define HSTATUS_VSXL=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 0x300000000
> =C2=A0#define HSTATUS_HUPMM=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x3=
000000000000
> =C2=A0
> -#define HSTATUS32_WPRI=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0xFF8FF87E
> -#define HSTATUS64_WPRI=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0xFFFFFFFFFF8=
FF87EULL
> +#define HSTATUS32_WPRI=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (MAKE_64BIT_M=
ASK(0, 5) \
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | MAKE_64BIT_MASK(10, 2) \
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | MAKE_64BIT_MASK(18, 2) \
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | MAKE_64BIT_MASK(23, 9))
> +#define HSTATUS64_WPRI=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (HSTATUS32_WP=
RI \
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | MAKE_64BIT_MASK(34, 14) \
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | MAKE_64BIT_MASK(50, 14))
> =C2=A0
> =C2=A0#define COUNTEREN_CY=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 (1 << 0)
> =C2=A0#define COUNTEREN_TM=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 (1 << 1)
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index ea093606a6..20eab5dc33 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -4987,6 +4987,18 @@ static RISCVException
> write_hstatus(CPURISCVState *env, int csrno,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 targe=
t_ulong val, uintptr_t ra)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 uint64_t mask =3D (target_ulong)-1;
> +
> +=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0 * 'mask' is being initialized with 1s instead o=
f 0 like
> +=C2=A0=C2=A0=C2=A0=C2=A0 * other places.=C2=A0 This is fine, as long as =
we exclude the
> +=C2=A0=C2=A0=C2=A0=C2=A0 * WPRI bits.
> +=C2=A0=C2=A0=C2=A0=C2=A0 */
> +=C2=A0=C2=A0=C2=A0 if (riscv_cpu_mxl(env) =3D=3D MXL_RV32) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mask &=3D ~HSTATUS32_WPRI;
> +=C2=A0=C2=A0=C2=A0 } else {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mask &=3D ~HSTATUS64_WPRI;
> +=C2=A0=C2=A0=C2=A0 }
> +
> =C2=A0=C2=A0=C2=A0=C2=A0 if (!env_archcpu(env)->cfg.ext_svukte) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mask &=3D ~HSTATUS_HUKTE=
;
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index ad12c770f9..44b6994281 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -181,6 +181,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-hstatus-wpri.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-hstatus-wpri.S
> b/tests/tcg/riscv64/test-hstatus-wpri.S
> new file mode 100644
> index 0000000000..3cad84c8eb
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-hstatus-wpri.S
> @@ -0,0 +1,53 @@
> +/*
> + * Test hstatus WPRI bits.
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
> +=09/* hstatus WPRI bits.=C2=A0 */
> +=09li=09t0, 0xFFFCFFFCFF8C0C1F
> +
> +=09csrs=09hstatus, t0
> +=09csrr=09t1, hstatus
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

