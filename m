Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9A9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=LsVkgALt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3FrH76tp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe2Qt-0005DG-2r; Wed, 16 Dec 2026 22:45:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xe2Qk-00057h-JQ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:45:28 -0500
Received: from fhigh-a5-smtp.messagingengine.com ([103.168.172.156])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xe2Qi-0001w7-FR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:45:22 -0500
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 2F14F14001AA
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 22:45:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 22:45:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1797479118;
 x=1797565518; bh=q/4UQG8NByRR6fNBEwV6vDekMWKOFY5yY20tMUl9Sxo=; b=
 LsVkgALtXqbpHpyS6OKt7CgNTou5olll9t7PGDCkFucFapMtU2Ev/Eq7LnzS+31C
 MbbcNkzBNVPWFDv5rg/Xa0ppVxrUZVbt7S9k/oZRNsCl1EWDsVlJbxKc5KiB4pPL
 6BqqD7YnapMIRwW+B6FEJG+D1s9aNI+jMoHk4GiS4E0ybOQl5JV/hhJcGBJeC6CP
 FGVWWAZZYGvFo70FRlJz+e6mS6KqMVwG58FedGIjzn49HsWznQWWE9Cma61k3hq8
 H0dknThcuraiuyIHtLsZvQpaTvOO2cWM8Gt4E4ODqpUE6nswl6SZUSeF9KmPmn0R
 nB+wrfYkHbuDAovC9GZgjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:content-type
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797479118; x=1797565518; bh=q
 /4UQG8NByRR6fNBEwV6vDekMWKOFY5yY20tMUl9Sxo=; b=3FrH76tpYCOZpfZ7q
 5lgQZsIJBRoCH4e6FxzTFOpINVVEJ4w3iRZ696dzi4vgWN/SjHUOblX6j0AvfuAK
 D2WGraHY3zomJ1W9hO7dxEAzp8S4/3uiVilDV1UIiqcKkYYqZorG8dcRNGn7amih
 swinoI/icl6HlvLiDQVk69ftfAMFzV1QnvxS6E2HQyq0IyXksZKogGpMWF0wSDSH
 azt3dTvq4ywkbVCb2+bYM+hyeLhlUolHrgSueTbCLx4IyFR7chLnM8MCoVIxEFbl
 rmmSZbr4A68HIxzQGWl6xPtpoq0WzWz7xazyf7XlbvtGf7rjE4U2vyDauI0z3vef
 cQThw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797479118; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:cL5byQoBeh/grWsUa3OAxqWdVslsNnNyWXi1D5qUcfjuFxQ
 qB1CUhjL2kpIA5rIA9hAw/+1S439v30vmcIQn3gX/KROZ9h25As+MHO9uC/AKwW4
 DXM6cikQClRDQY0UGRObCa2aPAqG2utiShVfQ+NlZ1ZlGiDzGHkxBDoFMamnk0N+
 k5BWsN7OTDLvBxlTpateA9cqBif+37ysNmjP7qebDDuW9k7Q/Ap1RcROzlat6aO/
 kc4hbK4Qx7eoe/iHiSxUMQ/nRajubg2d7wtL9YDDsXEQGFyzOIwD6lQv/nBjzHhL
 QeV4BkZsfN3BoMlxVK3uw4q3m0YsdADSc/BAggw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=content-transfer-encoding,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:cQPZczBVXTPnludQ2JZmTa9Phee+yb5Fu0OY+gXoFmU=:q/4UQG8NByRR6fNBEwV6vDekMWKOFY5yY20tMUl9Sxo=;
X-ME-Sender: <xms:zVoja56k0B_APCKlBfV77f5UFeMPp0xx7IVTPgn3YEl7CUB_YYM3Fw>
 <xme:zVoja73A8NJhCay3JzBPMxZLbnGRqvmXopz8I2Bs89Yw8qVOWeB10BqBUFDzrH8uD
 pxTnqIq0l3MyA-iTxg97aqJohdWKYmaYZiGA2PEAy_qCgIZGEdXrxPT>
X-ME-Received: <xmr:zVoja0sOaDObDaCjxkQhTByE3ZAE3bYpmmEcEPGnD5GxP80vw9DuaKrGrRK12AeU12kfwg0IPvU9mOjMANHLLRbIzIM>
X-ME-Proxy-Cause: dmFkZTEdCW/lX99ror2c3gBHT92LUTOCwHo+yzukIpsB5ayekUMHleo8ja2hne63GYUeMR
 yv++GRYHqFpRhqjmYxfboxDXQE+S64ZbsJEZ4RW/ySR+boxNjSfNKe1mxOf9iElCJdOAh9
 tfzBSjG6n4o4Ks63Zv/Wu7F9cAp+zJo3MacduTmalmJJBKLXK/WVpOOAkTZ/cY1FqfHEEq
 raRqfdztTH5SVR/h2+jVamC6FrX05C1dkEXMQR2Eg/kc7N0Gmh7mqNUOjiKNI5aRAazO1r
 Pkam3gPvU4p+olj7UZd4f7y7mkXOqo0WcAdRBaNyPF2XdSWnl10G78Q4Nx52Kab+VycrjF
 v1OByAyCZ+d4I+M9bKAybjOYops09taHGStQd+qvKg7snZHJ0jCKPQyoGzperVCuq8jGxn
 8PPnkO1EQniWi5zsRZiGETU8g42r0X+5RgtaJhbRJM4P4vVnCQv1tTfJrPMpETPGRVdoiL
 G0ityNFnte0IlqrWwSyxQ3LjuIw0Kz4v1vGtz+uLAhJxPt3+fGRlUj3hlReA4VCz3ctbac
 7W28DJvmxvzDWewD6vfZU/gKGck6PhlxtWt42YAxI44CgCEhD7YeG4B/xzRW85M55BvtLw
 tXqnK1hCcf0Om+7MCBZu2nAYbqYOGairEvNAzXtaDogn8ZJqgNIKHTGlKOSQ
X-ME-Proxy: <xmx:zVojax4u66iwqWhCXMXMY1HlZ0VxU5Vi9VpP5jCTalo0UO_4C9C97w>
 <xmx:zVojaweTQIj7JOWsDWORXOoIsbImnvb7oLhWWSoFfJhkXnuQH3kfQQ>
 <xmx:zVoja-zK1hsNJv7zh_nC7TEWU5akyDRKovTOIJTFFM31k8izlIe9nA>
 <xmx:zVoja1-n-gHWfLxG8g-dOycrt95K9Zw3lbP2BJ7m00aKfJvYXtSTTQ>
 <xmx:zloja2fzZwemi2JlUNode3Zey-p40nX-V9cAIC5JuNmhzf-oV0xme5jS>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 22:45:14 -0500 (EST)
Message-ID: <cd024a872b7bcc1fcd36fafcbd7238e4b322fc50.camel@alistair23.me>
Subject: Re: [PATCH 0/2] target/riscv: Generate access fault if sc
 comparison fails
From: Alistair <alistair@alistair23.me>
To: alistair23@gmail.com, palmer@dabbelt.com, alistair.francis@wdc.com, 
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 qemu-devel@nongnu.org, 	qemu-riscv@nongnu.org
Date: Thu, 17 Dec 2026 13:45:12 +1000
In-Reply-To: <20261216052759.902340-1-alistair.francis@wdc.com>
References: <20261216052759.902340-1-alistair.francis@wdc.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.156;
 envelope-from=alistair@alistair23.me; helo=fhigh-a5-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-16 at 15:27 +1000, alistair23@gmail.com wrote:
> From: Alistair Francis <alistair.francis@wdc.com>
>=20
> This is the second attempt at fixing this. The previous commit tried
> to
> generate access faults, but didn't correctly handle TLB_MMIO. As
> pretty
> much the entire empty address space is system memory we didn't
> generate
> a fault if trying to access that, when we should be.
>=20
> This second attempt fixes that by using probe_access_flags() and
> checking the return flags.
>=20
> While fixing it the second time let's also add a test case.
>=20
> Alistair Francis (2):
> =C2=A0 target/riscv: Generate access fault if sc comparison fails
> =C2=A0 tests/tcg/riscv64: Add a sc.w and lr.w test case

Thanks!

Applied to riscv-to-apply.next

Alistair

>=20
> =C2=A0target/riscv/tcg/op_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 12 ++++-
> =C2=A0tests/tcg/riscv64/system/meson.build |=C2=A0 5 ++
> =C2=A0tests/tcg/riscv64/test-sc-w-traps.S=C2=A0 | 80
> ++++++++++++++++++++++++++++
> =C2=A03 files changed, 96 insertions(+), 1 deletion(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-sc-w-traps.S

