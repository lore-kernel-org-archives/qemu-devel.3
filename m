Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62300606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=2s5mL5qT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mayhmXos
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd4s-0005Tx-Ql; Tue, 15 Dec 2026 19:41:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdd4j-0005EJ-Qa
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:41:00 -0500
Received: from fout-b5-smtp.messagingengine.com ([202.12.124.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdd4h-0004C7-4K
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:40:57 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.stl.internal (Postfix) with ESMTP id DE9431D00120
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 19:40:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 19:40:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797381653; x=1797468053; bh=olE1Ss6mGxbWnsebyGld4MUAcdJqy/bx
 icA0CL0hIzo=; b=2s5mL5qTHaY9mputPzQI1zaY+RnVJWNBC6TJyw6UulcsiEng
 rA8Tr1fry10spAXHOMft7pk6tmxLGEroptUiY/bMH85ewc4dxhSqwyMNCz3+/oKl
 NrQGRvsLegOnpp4CVewQgrpdHMfCX9Y5oR5URZ3eadQVvw46E0oMX8wUeMaruvYK
 M0PxoiC957iLnoQa4m9coZEVkMwdwEMMMSX9mreBDtgstUiw/qWJGb4xI7qbV2RR
 oHetQuKNv6EbWZlpNJhFOh2h2Vt5TN9kQSs7aZjHhqTGDZ1waUUUVNyaph0UapeR
 wq0BzEvLPxCQI06DsM/SzvSL2VOOFOc/R/6w5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797381653; x=
 1797468053; bh=olE1Ss6mGxbWnsebyGld4MUAcdJqy/bxicA0CL0hIzo=; b=m
 ayhmXosGTrjELdRcb6JhfGSZbz/h5UgQU1ZVFmvWiN2+fCG6aIo0kvGd70751ymq
 tkEzJ0q642BGk90UpVLwZh++IbsTC+9uRII3ZZs+q3+lCcvuitq3XURNPAbSssIO
 z6X62y0wffHSjaUw4zxvTv5oRZ2pBU1hMUf8I1OpkqCGaCoYJrgma474b9R3Mlh/
 3Lqb4wOWQZUzx97ACcirwkc4FVUfOSsyYQBIm30D4G6zEJq4Ltjqxm617esQ8AGo
 RRKykTbKyl+dq/3o6m5LjtWdaQovn6kkWXzg/FiCPKicDi9KeKBuaTcbXKAAbLGD
 FVKDP5wi0Jhl34s729jOQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797381653; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:LSVxXDKOyUjqGlyqAUNV43U7wH28x1B2uY0klklzlA20U4m
 gj3Om/00pUWH0iKhnnCcn7NBd8yWFo+TZ8Y2cGP1Az+iGE4xrxjQXIcrZZ2by0i4
 5h5NqdDm1qERVF1nritFGfFiK//mINE4hIj8F2lDTNNy2hJa9HDxbEU2MEDGzEzo
 jRrtjMW0keojRWVCexkp1JoAbUwzag0mU+c92SwTKnGAxLUVO6wJA0yorTXnpLc+
 2ZS0lDbLuyM7eqORTozMQ5ijUyXZWfp1o7eO5w6BxH5Ko/R2M+tBNa8HksAbEU1q
 sPVy1cMLHh6agrMP9oNi+y7CUSFicIsbINhparQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:A0XADuLJWp4MULlvHzHq3xPAO+i2TUytVZ8XwSsGqeg=:olE1Ss6mGxbWnsebyGld4MUAcdJqy/bxicA0CL0hIzo=;
X-ME-Sender: <xms:Fd4ha7XKqNZiDHZxK3YcjIHnEL_ZMLwk_X5PjGRDGUohEAEXrrCQUw>
 <xme:Fd4ha4iiZe4cSjFHLibkBYS0a30oahA7ORE4XEuH_5YU7REfIkm_vmmB7hCtKlS2q
 3YuL3xWrZXU-u2L1rL90QrSTKBqG-Gd32N5Sh10UykCQhi1C-4t18FL>
X-ME-Received: <xmr:Fd4ha7qTLBgQcw5wB2FdCf8FxnQSAjt-DveD8uHAJWQJgAZYN7eoKWEa6U7NGkpA-uqQIiOLY-AONLFryhMxPJ-X6yw>
X-ME-Proxy-Cause: dmFkZTGGiq4gxGdvFCO0BWRQsYLpM7/mSBer6+ihpqEVlf69ikN+SS+S4r+wAtRRBH0Vh6
 vB6oPh2fdt/uzYOIFpdHcYoXoDPwgcyWi+U7dR2SBs9j9TsFQGkLqjqmFM6KDYQyVsp9WX
 W92GedXappnevIa/MToMJLf24UoqXbkxYBoFKFW7oUjMHqHFLQI5o9BMNlgax4ZV3rZ4eR
 cPssMrOe9QBddNaIAsJKIMU4WLBcjIVhCGBpHFwBrmVFUxT22vWzIiDyuzYjahK6cMuBWU
 zu+2RxuP5Qmd/nMSNtsq2CY3fs6IgF56W5OlzneURDn8TRAJZm00uAvbpQzVqMok9KKrMw
 t2aRkI+7cVrTIs12IF5R72yQ2s1YXbQmBQdNCVsI3eXQqgHbpau97QJnKN+mMaEmxv5a9W
 YYK9ijM6AYdDHyeiJ6demmanKmTWkwQglNwjnHp6zvzWCf8Ibk4wl8Ag9eLF+gyfBh9g2t
 omXWgOkqbsBFxkUgOK/aHPGxP5Cn+UjmUBYyiedAui9prd8c1u8pP41tkjXBNv23QC3wYN
 MIvRtpZsHTcUz1GwNEU+tQuqBM8oADwDoMutOF/efPsngTrHQFy0AWHn+AInkQuPPKanPI
 pm6zNtRXa77JTDFDP7ipW2QU4HNmEDHdJSOOb20wPf2dkElwAAOYoZ+57cHQ
X-ME-Proxy: <xmx:Fd4ha2G4zeQVFGwEo9OgmPKs_yE7S4wFtD6sGdh85McKlvBl1mSIzQ>
 <xmx:Fd4ha46jsR9ZLkAFzbhWVSFldy0Y8sJRkPik6hlWws3vMySM2VihoQ>
 <xmx:Fd4ha2ceSHpgBOP_qFqySfFXiXByVG-c29oCJRmTLur82n3OoxELew>
 <xmx:Fd4ha760n6jWwKErJii9Mvbd5otuGJH6A9X5HOpbVUki1n-KpFJs_A>
 <xmx:Fd4hayrRaA5AgzXisP4rnKTZc5oJdiOC2UOcdjcT5wGLWz3Gw1Wa-XVG>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 19:40:49 -0500 (EST)
Message-ID: <7bc1f82c0df0f35852a653b4ab00fabf239931a5.camel@alistair23.me>
Subject: Re: [PATCH] target/riscv: Reject shadow-stack accesses in Bare mode
From: Alistair <alistair@alistair23.me>
To: Zephyr Li <fritchleybohrer@gmail.com>, qemu-devel@nongnu.org
Cc: palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com, 
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com, 
 chao.liu@processmission.com, qemu-riscv@nongnu.org
Date: Wed, 16 Dec 2026 10:40:47 +1000
In-Reply-To: <20261118063027.33313-1-fritchleybohrer@gmail.com>
References: <20261118063027.33313-1-fritchleybohrer@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.148;
 envelope-from=alistair@alistair23.me; helo=fout-b5-smtp.messagingengine.com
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-11-18 at 14:30 +0800, Zephyr Li wrote:
> Zicfiss requires shadow-stack memory accesses to raise a store/AMO
> access fault when the effective privilege is below M and satp.MODE
> (or vsatp.MODE when virtualized) is Bare.
>=20
> get_physical_address() currently returns an identity mapping with
> full
> permissions for Bare before applying any shadow-stack checks. A
> shadow-stack instruction can therefore access ordinary memory instead
> of taking the required exception.
>=20
> Reject shadow-stack accesses in the first-stage Bare path using
> TRANSLATE_PMP_FAIL, so the existing exception handling reports an
> access fault. SSPOPCHK's existing unwind metadata promotes its load
> fault to the required store/AMO fault.
>=20
> Apply the same restriction to the MMU-disabled identity-mapping path,
> while preserving the M-mode fast path.
>=20
> Restrict the check to the first stage so a valid VS-stage shadow-
> stack
> mapping can still be used with G-stage Bare, subject to the usual
> PMP/PMA checks.
>=20
> Fixes: 669b4867495c ("target/riscv: mmu changes for zicfiss shadow
> stack protection")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4432
> Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>

Thanks!

Applied to riscv-to-apply.next

Alistair

> ---
> =C2=A0target/riscv/tcg/cpu_helper.c | 6 ++++++
> =C2=A01 file changed, 6 insertions(+)
>=20
> diff --git a/target/riscv/tcg/cpu_helper.c
> b/target/riscv/tcg/cpu_helper.c
> index 58e98e975c..8f6f980ecf 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1131,6 +1131,9 @@ static int get_physical_address(CPURISCVState
> *env, hwaddr *physical,
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0 if (mode =3D=3D PRV_M || !riscv_cpu_cfg(env)->mm=
u) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (mode !=3D PRV_M && first_=
stage && is_sstack_idx) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 retur=
n TRANSLATE_PMP_FAIL;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *physical =3D addr;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *ret_prot =3D PAGE_READ =
| PAGE_WRITE | PAGE_EXEC;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return TRANSLATE_SUCCESS=
;
> @@ -1181,6 +1184,9 @@ static int get_physical_address(CPURISCVState
> *env, hwaddr *physical,
> =C2=A0=C2=A0=C2=A0=C2=A0 case VM_1_10_SV57:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 levels =3D 5; ptidxbits =3D 9; ptesi=
ze =3D 8; break;
> =C2=A0=C2=A0=C2=A0=C2=A0 case VM_1_10_MBARE:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (first_stage && is_sstack_=
idx) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 retur=
n TRANSLATE_PMP_FAIL;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *physical =3D addr;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *ret_prot =3D PAGE_READ =
| PAGE_WRITE | PAGE_EXEC;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return TRANSLATE_SUCCESS=
;

