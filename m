Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5131D606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=o4eSKrsv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Svw126cO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd2o-0003oF-8v; Tue, 15 Dec 2026 19:38:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdd2m-0003nm-HL
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:38:56 -0500
Received: from fout-b5-smtp.messagingengine.com ([202.12.124.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdd2k-0003Ia-OF
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:38:56 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id E468D1D000A8
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 19:38:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 19:38:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797381532; x=1797467932; bh=vgx5GZkaaFdpKx0k4OrxbUrBTdTtCC4l
 glZHKk5mQIk=; b=o4eSKrsvBMXxpYTyrDacOmXvZjFZAYrXsE9HrbXbziPkWMH4
 EOby4scb/ugI3XXjbJPnDTyFbp+hqKUhjDWAJI2ZhZUiGNk9NAJ6XHlWYHRnK7fV
 grS1mYtqXmmN7w7WPSNFsOlp0aE8UPa4Crga9Ge9EEj44fF1xQsdPJ54L+LpzI3l
 yHcwP9pxBmvY7LpQbWhcns6cMF5QA7ZrEHXxyGImvgF6e3WuoIGAaoIIO1ALOekp
 CiSHt4oOJZrDBwauQTxvN0QNhFbhDE1sw1i5uxsdrW+FE7c8aPq5aycYFrPi9HbE
 L5hsEC2937lObFPw4nB/m4lsLB0FXh2YQhKOIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797381532; x=
 1797467932; bh=vgx5GZkaaFdpKx0k4OrxbUrBTdTtCC4lglZHKk5mQIk=; b=S
 vw126cOWuZQF5nqu4TjnR8jVfFGiDWr165hdXsSgXnmbZCPpJkwISyH3ObpBAcdb
 MUWuSsiKzFNHiNhxJvS32Brd+k2rvnzHHX/GxtXGslq2gSutkoDdVqp2Hn5BPWGJ
 FYiBBWUrbcyM3F7QHjo59HsNUzkjQ3G1SHaWkPFsmz4HASa8OSZ2lt1dbRP0HnYb
 2V77p0DoWXr3ZbPHfBWufa/UQY4t2qDKfvih0uSttuoFFTUgW3l4J3jk/b6jtiUs
 /16V+LnurztkaM2frvf6d0ScWN+5fl+nqNINT6jQB00gzFBDiHQGQFmaY53pl1cH
 ozsugXKX0A3WNfl3fCaXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797381532; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:II/O4aHGuH+SveFYl8+LR/OsyTUTFPv9+I4uBQPDdSTCzHG
 PmjMN7DKGwtgVLfUg444sRObHNNTFJIeEUS7w0kgiR7VwWizoqFr4wQogMqLun2S
 oEbkQ16NixxpETHePJEQ0Xro6/+27S1MyZV6HBJTWHPLCLIGsMzqiKqyu8+4t5Xn
 sYqY08hSRU3emqm3URfSSDO6NuaUVawBUyImfV34fChRmK65spzyEGNqPvdoFfwm
 suMfx2Btlx9rSUcwQDkHJtpTv/A5c6wdR2biTGDU5unwEH+0g17BF0sVY2QfS6Lo
 lvRdphl4Yi2wVKEMUGqIAYAAGfPgzGRyuQC4sSw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:4Td0HVmVXA+fhlUefq/zgNbZ5+SUkWDr8kSf0n+JoVI=:vgx5GZkaaFdpKx0k4OrxbUrBTdTtCC4lglZHKk5mQIk=;
X-ME-Sender: <xms:m90ha-mm8rmjRxn4jQkx7Kd67VHZZeHbv5hADwXXjWVFwvnZaU-RVQ>
 <xme:m90ha6wcnyiELGGi8c1dlNdWLPvk2VxZ9UlKWtfQqUxQIKtW_D3rvp7yYOvygxpXI
 eG9JOctlI-ZNHL1w1Z8isPFpnqrRniDrYW1BpQovnL1iX7nbvAwP7p7>
X-ME-Received: <xmr:m90haw7tkVeDo3obVwcJAs-rOxDKpKm4S7tSQw-O9Re-AAlhzlNuZKwK5pYvxAbEYlgbHgOhMty7qlLLdxFbFxc08mQ>
X-ME-Proxy-Cause: dmFkZTGGiq4gxGdvFCO0BWRQsYLpM7/mSBer6+ihpqEVlf69ikN+SS+S4r+wAtRRBH0Vh6
 vB6oPh2fdt/uzYOIFpdHcYoXoDPwgcyWi+U7dR2SBs9j9TsFQGkLqjqmFM6KDYQyVsp9WX
 W92GedXappnevIa/MToMJLf24UoqXbkxYBoFKFW7oUjMHqHFLQI5o9BMNlgax4ZV3rZ4eR
 cPssMrOe9QBddNaIAsJKIMU4WLBcjIVhCGBpHFwBrmVFUxT22vWzIiDyuzYjahK6cMuBWU
 zu+2RxuP5Qmd/nMSNtsq2CY3fs6IgF56W5OlzneURDn8TRAJZm00uAvbpQzVqMok9KKrJl
 vA3yKo/EnYnlId59WX2rLmACosd/KTVwQYd/slc3rPNhB26COv9eokzo/8zqX4/nKXxuA+
 tjU/AxH3v68JmuPrQzJBlLImkCc22t6+2rA5yAwbKYPpzt/9O49Vughl2JjuyTBk6E+EOu
 KX3P/w8Hru/ofPOr790wtfekmDJWVgLinJ7pSht1X3xcGNiXKUITiAOsIyvShQ+YwLlZ5P
 ZCE0ApKJO4fSjc7heSLUX2BXZHpeljgjv4IWorgPImY2WMvTdYWGRj4NJ8PNdavUDchQW+
 8oGZqGgVsmpQagsXZyDAi4hSNFtBGJEGVUfILAjjcdUkpmRILW3NRmnI/FaQ
X-ME-Proxy: <xmx:m90hayU5piL0A9_I-aX4yBu8AgDZDIeSP1YQ2cvT082PGQFm-1AXhQ>
 <xmx:m90hawKPQKUfEd-BpbBupbVq4NRjmOjtxFWNNjrZDuDYyt56w641Uw>
 <xmx:m90ha8uWnGbLxNWVMwBchQDxpcIE6jx5bdazdVbwHh3IFsbpC2iTsQ>
 <xmx:m90ha1LP8OAjVo_cT4h-ajIlcog-lui03N5u6tJn2pz73eA9QxiY4Q>
 <xmx:nN0ha-7LnTUT03VXeDyMVevjhJDTTu7kyqwE_DfNaxd-8nzi3NTAHpmb>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 19:38:47 -0500 (EST)
Message-ID: <71de1986f40700358bda7480bcd516879c567b59.camel@alistair23.me>
Subject: Re: [PATCH] target/riscv: Reject shadow-stack accesses in Bare mode
From: Alistair <alistair@alistair23.me>
To: Zephyr Li <fritchleybohrer@gmail.com>, qemu-devel@nongnu.org
Cc: palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com, 
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com, 
 chao.liu@processmission.com, qemu-riscv@nongnu.org
Date: Wed, 16 Dec 2026 10:38:45 +1000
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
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

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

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

