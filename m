Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BCC606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=etPrEyC/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yseKX8YG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbVZ5-0000U5-DG; Wed, 09 Dec 2026 23:15:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVYm-0000Qs-V0
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:15:17 -0500
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVYk-0007H8-8i
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:15:12 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfout.phl.internal (Postfix) with ESMTP id 62B8DEC040C
 for <qemu-devel@nongnu.org>; Wed,  9 Dec 2026 23:15:09 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 23:15:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796876109; x=1796962509; bh=+/6JEfI99Wmjsg8XH5/NUbQX4WutsnJq
 VG2nxVRzSyo=; b=etPrEyC/sN0KOMi83TEYx9z+6x8EMLTSS1dXI7rSbRCmRhx5
 eyNzX2kUbqgaC3s80Umya43uu8/TXDWH+NhaLim15gHbratayg0UxCdes/CpA7G1
 rnJKVDDY6HOnIt81W8iP1vtdBWLKo50gF4QYcD0JVKOrfEWc+xlznV+q0iZqDaW3
 WIcP0sO4VOFcxC9ala2kStFWpbxMsIhj5y188BoSfOM4RUkxk7HNNV7zKq1CKcDW
 t/yvHLwszn9LowfGbtus0K+JnjMFm/HuLYbLCkIj+yoBh7Qjq2ufCoWZJjXQcNI8
 cL65vb5iaFWyJkWxFAoxBkFrDykeC55lAGz2+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796876109; x=
 1796962509; bh=+/6JEfI99Wmjsg8XH5/NUbQX4WutsnJqVG2nxVRzSyo=; b=y
 seKX8YGoCMNJ10Su2ckLcbwjp2iL/z3szT8AyNg3DYXeIjSexPB+W/zMdI+galwi
 Tr6dg0UXitO6leh/1FwHei2/T4BmUAeWJ9nzxcTLgH9QIyfl943DSQnGrAkLkgG9
 AA88zOGHXSfLbaAFnSfSjpeyNSMdoLiqJoGaEnxbDGVIXIe2lBP9TpD8JLxBEQMv
 cwNh5yJGo+1LQqsT7nIPX6EAFelj9Se1K6Ph1L3ming0iXCFjOhk80dNhEFXJ1se
 v3dYgKSpiuSQ7baaMBNm9jsWmZW/ry9VCWT1c3Sq2F8SBjWlPpVaZ2vTNeWmLqTL
 XZE6hwkTmSKn98yvkU/WQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796876109; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:rdOk7XgCxCrN2mKfkNkII+VkPgXyLUA93nbkjT3EIrQ2tlp
 PPNetsNl3dzYiNnX3O2IkYxsgmc6Bd5flpJ7ZY17Yn9rqvj+Mi/0eT099OzuXXc1
 OaUf28xyTPMrjkrbzsZmyvWS8duHsDYN7gE+csqjgZuNIhmeWtGW8Jimh/Iq4efF
 CDL8b0W4/3IzjbfB4bTtxwP39p8kFi1Y5zvNaPbXqFMWwlHukgOCokUcRfDemxg/
 h3UosWmR4afLr2d2L5wqGl+/id8bPnKIkaeUGhbI0D15Inx4US/w06u1+3ZuYEQE
 ZxNdQbggvvMXHVJxyVNyxQPmbgIdTBtljF7D7Fw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:ua8gnC/dXAosAC2XIx30peeLYIcIN3kOGCAEaGywHvg=:+/6JEfI99Wmjsg8XH5/NUbQX4WutsnJqVG2nxVRzSyo=;
X-ME-Sender: <xms:TCcaa9UstP5SDZYfMzJPMjOEDrsynWGVVyn9GfzYWYKyvVJ54UDBDA>
 <xme:TCcaa3mSQ9JZkr9v4o22jE3qGd9VGiuxHqqoYmAIAtrJTc7rlj7vc-7UBGPRXIAxr
 HAE5dA_sWdh2eRRyI39_eLyHAkTgyNyMmYnPwut-lF3I57rRgIkMANt>
X-ME-Received: <xmr:TCcaawCiKFpqMzIWWaBsvEZfOmvPkso28qp2IHEHyVGULvYRyXcImzNW3Sr3516OhjqBD5OTS6g82axHUAI9UBdhUeA>
X-ME-Proxy-Cause: dmFkZTEktV9KNu1yd5uKB5RjkPnLldxrUscIkfsM1+fHyNxJ4gc4tM45oRGGPZ7iT9D5UU
 SJUcPcZN94wTGi7bFQ7JLjzTwuyklgK1bDY/PtYi0YrZHc8/Z1F0ALCdptV51sz6n8QD12
 6r88fvEUY735Zbkyg9H7+A3ASniLJzaTa7BmMwL8O6hPoZ24pl1dst/Lp+L86VAZFeRT52
 hIJaJYpQIUqMxyK+QHAMx3g5MRwatzhfhGvtvTOf7g+kDYI7nTSphCdreaQq3usXljGti8
 hpJlVfLnL0iISw7N7bmpUXEDi2+qYfwBASgN3wSv0dPqm21J0nY3DRoY264A1qUl5jQgKF
 7mBACYCSvKu6Bz7gUfCkLNZ8CyGwgCZoVHGjySod0EKlTY9919rPeA0+K7qK9iODcdvvaY
 BHbmvs0r/rK9tFJy1/c3zWVhl8g6hiLvMYc8Uds2+81r+eCvINBxlbVscRWhL4NOnRZ9GU
 XQFSetpTrwERHNtr1SFpVmaNcEg9xo5dali4Rgi1M23EurfIwEXdr4F4zGWeKNMW5fAUyl
 o/DiDYK2QcFBeX00QwX88c2uBrai2nu0R/HOOaP0sZI8zTZQCpPdDk0ixq0D6CfJ1kqcSf
 PDi+evQs9AsyfmY42Tht4rjoN+xCwCAwGtByKvgSyNCQz+Pwt4ulAXqFLkYw
X-ME-Proxy: <xmx:TCcaa-j3kB1YQLJ8dl5BOjoYy884KbjrXHo1hp2nzn8kGV-XRUlKeg>
 <xmx:TCcaa1xOFxIJ-lxFUbvAAERy6DkZG_xTQxojNe2BQaEzVMy3pJLxxA>
 <xmx:TCcaa33l1tvLOreHXvFR-rdI11mcUHstwnnLmAzUupbourXYb9zqYw>
 <xmx:TCcaay_ZBym040Z9cn1NH4iAPWTORa-H7E1cOIR7nXHZnkSn3hARuw>
 <xmx:TScaazaLJE0_RL6xYXprbuuavVSFvAfU1PRR9w97vrUweAw2GDk0TgEK>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:15:05 -0500 (EST)
Message-ID: <e125e0f6e155f4a21d66dcb6d0933ad89924a481.camel@alistair23.me>
Subject: Re: [PATCH 03/12] target/riscv/pmp.c: move pmpaddr read masking to
 pmpaddr_csr_read()
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Thu, 10 Dec 2026 14:15:03 +1000
In-Reply-To: <20261210000118.1212-4-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-4-daniel.barboza@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-09 at 21:01 -0300, Daniel Henrique Barboza wrote:
> Commit ..... added the masking of the WARL zero bits 63:54 in
> csr.c:read_pmpaddr().
>=20
> This works, but it works better if we move it to pmpaddr_csr_read().
> We'll avoid doing masking for read values that are being ignored and
> throwing GUEST_ERROR, something we can't figure out easily in csr.c,
> and
> we'll clean up csr.c a bit by throwing PMP bits in the pmp.c file.
>=20
> While we're at it, add a macro for the rv64 pmpaddr valid bits.=C2=A0 Nex=
t
> patch will use it as well.
>=20
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/cpu_bits.h |=C2=A0 2 ++
> =C2=A0target/riscv/tcg/csr.c=C2=A0 | 17 -----------------
> =C2=A0target/riscv/tcg/pmp.c=C2=A0 | 16 ++++++++++++++++
> =C2=A03 files changed, 18 insertions(+), 17 deletions(-)
>=20
> diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
> index cdb6ebe032..e063eb0ddf 100644
> --- a/target/riscv/cpu_bits.h
> +++ b/target/riscv/cpu_bits.h
> @@ -449,6 +449,8 @@
> =C2=A0#define CSR_PMPADDR62=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x3ee
> =C2=A0#define CSR_PMPADDR63=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x3ef
> =C2=A0
> +#define PMPADDR_RV64_RWMASK=C2=A0=C2=A0=C2=A0 MAKE_64BIT_MASK(0, 54);
> +
> =C2=A0/* RNMI */
> =C2=A0#define CSR_MNSCRATCH=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x740
> =C2=A0#define CSR_MNEPC=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 0x741
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index 20eab5dc33..b62f063126 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5826,23 +5826,6 @@ static RISCVException
> read_pmpaddr(CPURISCVState *env, int csrno,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target_ulon=
g *val)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 *val =3D pmpaddr_csr_read(env, csrno - CSR_PMPAD=
DR0);
> -
> -=C2=A0=C2=A0=C2=A0 /*
> -=C2=A0=C2=A0=C2=A0=C2=A0 * For RV64, bits 54-63 of the address registers
> -=C2=A0=C2=A0=C2=A0=C2=A0 * PMPAADDR(0-63) is a WARL zero field (priv spe=
c,
> -=C2=A0=C2=A0=C2=A0=C2=A0 * section "Physical Memory Protection CSRs").
> -=C2=A0=C2=A0=C2=A0=C2=A0 *
> -=C2=A0=C2=A0=C2=A0=C2=A0 * We'll have to add an annoying TARGET_RISCV64 =
gate
> -=C2=A0=C2=A0=C2=A0=C2=A0 * here to avoid complaints about masking bits 0=
-53
> -=C2=A0=C2=A0=C2=A0=C2=A0 * of a potential 32 bit target_ulong '*var'.
> -=C2=A0=C2=A0=C2=A0=C2=A0 */
> -#ifdef TARGET_RISCV64
> -=C2=A0=C2=A0=C2=A0 if (env->misa_mxl =3D=3D MXL_RV64
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 && csrno >=3D CSR_PMPADDR0 &&=
 csrno <=3D CSR_PMPADDR63) {
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target_ulong read_mask =3D MA=
KE_64BIT_MASK(0, 54);
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *val &=3D read_mask;
> -=C2=A0=C2=A0=C2=A0 }
> -#endif
> =C2=A0=C2=A0=C2=A0=C2=A0 return RISCV_EXCP_NONE;
> =C2=A0}
> =C2=A0
> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
> index 5ea52d55a8..cdcdea64d8 100644
> --- a/target/riscv/tcg/pmp.c
> +++ b/target/riscv/tcg/pmp.c
> @@ -673,6 +673,22 @@ target_ulong pmpaddr_csr_read(CPURISCVState
> *env, uint32_t addr_index)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 default:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
break;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * For RV64, bits 54-63 =
of the address registers
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * PMPAADDR(0-63) is a W=
ARL zero field (priv spec,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * section "Physical Mem=
ory Protection CSRs").
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * We'll have to add an =
annoying TARGET_RISCV64 gate
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * here to avoid complai=
nts about masking bits 0-53
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * of a potential 32 bit=
 target_ulong '*var'.
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> +#ifdef TARGET_RISCV64
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (env->misa_mxl =3D=3D MXL_=
RV64) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 val &=
=3D PMPADDR_RV64_RWMASK;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> +#endif
> +
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 trace_pmpaddr_csr_read(e=
nv->mhartid, addr_index, val);
> =C2=A0=C2=A0=C2=A0=C2=A0 } else {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 qemu_log_mask(LOG_GUEST_=
ERROR,

