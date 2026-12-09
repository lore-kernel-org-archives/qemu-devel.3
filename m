Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4468B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=2cRSH1r0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1LE9v63R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5C1-0004xS-PZ; Tue, 08 Dec 2026 19:05:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5Bj-0004lm-NL
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:42 -0500
Received: from fout-a3-smtp.messagingengine.com ([103.168.172.146])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5Bg-0005Vr-3z
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:38 -0500
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfout.phl.internal (Postfix) with ESMTP id 9209FEC0323
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 19:05:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-09.internal (MEProxy); Tue, 08 Dec 2026 19:05:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796774735;
 x=1796861135; bh=srsVPLhDKSEoeAW7FtnzHYzZWCk5M4ZSlaSB39NZ9ds=; b=
 2cRSH1r0CoUgc4RTNOasBNuvo6kiQ+//PvXQoqI3vIox6ESesuOkVdCVVuAdDAEd
 it3fSFYxNc9QxsNXWKCbVKUkdUgi4rPoSUV0/YAjozM/Hp2Sd3sUlzxNrsD+DuQQ
 c8/zItYsIoMOi2NyN0Sl6U+HmaT04kG7TffG2R3yXKmBoCX/XMGBh0NY8VrEHq5F
 H35uqulQUwPSgnpZzed1/8xDACvpQuV7onORvfmbT3wRUoPcpMTJ6anAQ0+ris8A
 ptvmP1UdHPR8yYhcj9O3drGI5TQKB0e5EpV86fRLwndA7jcHPblvmBeSU2BEkD4R
 tCXYUBuhkKsBSb8JT7a00w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:content-type
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1796774735; x=1796861135; bh=s
 rsVPLhDKSEoeAW7FtnzHYzZWCk5M4ZSlaSB39NZ9ds=; b=1LE9v63Rf8we1bPL/
 wsJoAfEwjSacPp8jbC83OtMHzRvaxyfZUzDsJWr1deq73QVuOUwtEAN41pyj3urf
 cpVeHR+Lrj2Sbz8zwoq9OMOkLIC8hDFh3X0V19by/U+p7DaY0ZzfDZfhnDLhkHmg
 2xLHJM/OIwIvBKyBRxK9SOavoNbYJJWSdmQ3DHn5X0aFFJ06t6iH1LPG1W0cfPnv
 Tim01b60T3Fpf+wbtHQEXrBvrGNC15idpIzHnGPiLz/eeL0WU99Xo0k0ciYBuyQT
 UFHX3Pogij5RiygzKQ11e3M+hgf1WkEeIW3WG/i86qMvn8Kcv66FsH3MbReX5lc7
 ZvoOQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796774735; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:GKa2u4tiAFQR+O1AnKDKEfB6I5EKjJ2aruLwTH5MPc6QYWx
 P6nlNIvPqAAA6nJ6Mx9B3q9fYzfmkCntT8fKxWGK0xIa+mB4esX4cf3goacOzFYH
 2FMwiF1A1+xRUHu52ip+XJhan64RfeZ7sHK3Fv6K5NaRYSjSS9n0/A95WoNCe2Ga
 fjXgmU9fQ5Vg4/lLqI4djrI7FmWWovaCC6MmRH+B1su6wXPndTjrkH8wudsWxuvW
 u3QZmx3a/qmIV050COs+Im7I4EeCXUSgiT8DKPRA1Vyaisn64xOBRDdsRg2OoCEg
 d80t5THG8mpvDhZbL9wZ1sFn46/t5EYohqDGQIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=content-transfer-encoding,content-type,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:kAwiiBLvWvYS/ZuuklX7/Oi+CAMFbAaMaJeHdZasDNE=:srsVPLhDKSEoeAW7FtnzHYzZWCk5M4ZSlaSB39NZ9ds=;
X-ME-Sender: <xms:T5sYa7HjgdTbghouHho8n6cIN2JOUcMU_ST7hzQcPHcgCdfbo12FNw>
 <xme:T5sYa0X2wnO3yYgln3V840lKKZJlfmdZrwl2w1GDp9Sx-u0Hks3KHY0AnLtcCIesh
 PgWRlpATcPTgw6u30_g6PgKwJpvLRC54qXKsP1UWC18Ylw17NmiSYf8>
X-ME-Received: <xmr:T5sYa_UppNOTEL3uhCXHB4PvBch7Zyy6RSjzYC73S2PEo31KAn0s9Hr1ElbIeJrs6BpILX8nIL_0TtP52rJ1CPbgPqk>
X-ME-Proxy-Cause: dmFkZTEFhCagjQiJ19zInwnJRp7GxcVSZeUnyRFa3O+h8/lW/RmcMQ1CNQKer9UtZC4RMo
 CHtYdzP9wT2we25uyqZNORV5yr61RKEDiBJtWoy8dKJ8cMb7xyzWqq7YMvG7gXRDMgFyew
 XQWk9WpdI4QfRV4VPfW9hBGHW7Br4CefABRyCVdsp5tp5fu9Lm+tk/yek0Qx2EjPqmuPSW
 gnM+bwLnJzp8Z26exvJ8LRCJb0Fb0Trcdi/odqSF6l9fZhkFN3wcjl7C/t+CpiOsOjPkDI
 JzzSEElL/laqaglGt5WmoGDwMwbbQabpWfDn6omQ61F20Audh3MlAwN1vfpZNXm0hDMqKx
 wam1ZtnkbgbhYK5GEYMSzQjYJKitgnJGTAcEds5tbnmXhj8xLKgnu4yx1MCpCV63xBJEZm
 fvKwRnlq+4m6nyqDcMOZ4GF9KDpNmicPswA2+Zy3PH5/r7G0as/SADXH0rkxEYYVzgqwgt
 bIRXkOZ5EJTJwbSSLbTAVUWlsE9UI30RRMCsfE2JRMWenYGi9Ebjdl9X6lqUv27aUOxS7m
 SotzOq0lySaX2ywSsfRDI3afWVN1iGCOWqy5bU/UGj2qGWE6OYwfxckSG2p0K1IjpSl2bb
 fQXAMT7Msqq/3E79fFPVeNRu042tav1jaDtCk3P1AoLTrg/sRfxzJJbekcFg
X-ME-Proxy: <xmx:T5sYa6LbJ_HVgzRzLrMN9tCiqqW5UNmem1qUhp4TLKW1vL6iELDfzA>
 <xmx:T5sYa_DkwfkEZuCndRDOmAe6fNwrsWTQq5RUENM0_-SHx1GxH0j4Iw>
 <xmx:T5sYa6fPCsZCkdfbjnyQb53QwI0vBqbeMZJ5jEwDXsnYanydCwfJ_A>
 <xmx:T5sYa-2jnspk-KytWnbhvbh-3cQHEO4bovO2hnOefXVER7KJvWfTTw>
 <xmx:T5sYawcqkYvzA_eBozVHMsPfvTxKBLMyp5HYbuIrV88IQQVzksEj2Top>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:05:32 -0500 (EST)
Message-ID: <1e781561344eba60dbc66d21307d6d8a4a54d45f.camel@alistair23.me>
Subject: Re: [PATCH v3 0/2] target/riscv: Fix icount trigger exception PC
From: Alistair <alistair@alistair23.me>
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, 
 qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li	
 <liwei1518@gmail.com>, Daniel Henrique Barboza
 <daniel.barboza@oss.qualcomm.com>,  Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>, Chao Liu <chao.liu@processmission.com>, 
 qemu-riscv@nongnu.org
Date: Wed, 09 Dec 2026 10:05:31 +1000
In-Reply-To: <20261113084622.738278-1-himanshu.chauhan@oss.qualcomm.com>
References: <20261113084622.738278-1-himanshu.chauhan@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.146;
 envelope-from=alistair@alistair23.me; helo=fout-a3-smtp.messagingengine.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-13 at 14:16 +0530, Himanshu Chauhan wrote:
> Changes in v3:
> =C2=A0- Split in two commits
> =C2=A0=C2=A0 - guest-visible tdata CSR availability change
> =C2=A0=C2=A0 - icount trigger exception PC
> =C2=A0- reword the commit log to properly phrase the rationale
> =C2=A0- Added fixes to CSR available change
>=20
> Changes in v2:
> =C2=A0- Added fixes tag
> =C2=A0- Always load itrigger_enabled flag in migration load
> =C2=A0- Reload itrigger_enabled flag after tdata3 write
> =C2=A0- Refresh stale itrigger_enabled after mcontext writes
>=20
> Changes in v1:
> Per the Sdtrig specification, on a breakpoint exception with icount,
> the
> xepc must contain the virtual address of the next instruction that
> must
> be executed to preserve the program flow. So for a one-instruction
> trigger must fire only after the counted instruction retires. The
> xepc
> must contains the architectural successor PC which for a taken branch
> should be the branch target and the fallthrough otherwise.
>=20
> QEMU previously disabled the translated-block trigger flag when
> icount was
> enabled and relied on timer and privilege-change callbacks to update
> the
> count, so the trigger could fire outside instruction retirement
> before the
> guest PC advanced, causing Linux to observe the old PC and re-enter
> the same
> breakpoint while single-stepping with icount.
>=20
> Fix this by
> =C2=A0 - publishing the icount trigger flag in translated blocks even wit=
h
> =C2=A0=C2=A0=C2=A0 icount enabled
> =C2=A0 - making the helper decrement the trigger count after the
> =C2=A0=C2=A0=C2=A0 instruction has committed its successor PC and raise t=
he trigger
> =C2=A0=C2=A0=C2=A0 action only then
> =C2=A0 - privilege-change callbacks refresh cached enabled state because
> itriggers
> =C2=A0=C2=A0=C2=A0 tied to privilege mode.
>=20
> Also make trigger data CSR availability depend on an implemented
> trigger slot
> rather than the currently selected trigger type, so software can
> disable a
> trigger with type zero and still write the rest of the slot state
> before
> selecting another supported type.
>=20
> itrigger timers are completely removed as they are not required now.
>=20
> Himanshu Chauhan (2):
> =C2=A0 target/riscv: Keep tdata CSRs available for disabled slots
> =C2=A0 target/riscv: Fix icount trigger exception PC

Thanks!

Applied to riscv-to-apply.next

Alistair

>=20
> =C2=A0target/riscv/cpu.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 5 +-
> =C2=A0target/riscv/machine.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 5 +-
> =C2=A0target/riscv/tcg/cpu_helper.c |=C2=A0 10 +-
> =C2=A0target/riscv/tcg/csr.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 3 +
> =C2=A0target/riscv/tcg/debug.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 171 ++++++=
++++----------------------
> --
> =C2=A0target/riscv/tcg/tcg-cpu.c=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 7 +-
> =C2=A06 files changed, 66 insertions(+), 135 deletions(-)

