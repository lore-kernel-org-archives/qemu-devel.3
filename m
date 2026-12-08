Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDB4606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=aFr866DS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3zSgNmA7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb4qp-0000Ey-D9; Tue, 08 Dec 2026 18:44:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb4qk-00008C-1W
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 18:43:59 -0500
Received: from fout-b3-smtp.messagingengine.com ([202.12.124.146])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb4qh-000315-KW
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 18:43:57 -0500
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfout.stl.internal (Postfix) with ESMTP id A82C41D001B7
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 18:43:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-09.internal (MEProxy); Tue, 08 Dec 2026 18:43:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796773429; x=1796859829; bh=Dn12upVqPoZ6AYsYnXR0YfKp1XOjsqay
 o5NgHGY+g6M=; b=aFr866DS2GUENwvuK3Lff5nw6H6iwuXeyTY2a2tVHOS5p2De
 FcM0Zqq6TbcGbo/GArzB5xkDeO03pWD+z+CnlRkkIqJA7pvrvq3ot0PDbrY8lS97
 P4uXDbp80/zzOhabhzpwbQIW4Cho0lU7+fh/tHF+vQtpScv0Z0JHZ5uXYHlyQ1Eq
 hb3Hw7bcAQb5FqPmcISTldfcK/FikcZmnQrWIuQdIUPkjSK+AlFQhTHaS9cQCVIG
 5LG83bvKD212ucZJv//Rgxa0NxA79tpLyFV/myfwylQPSy0lLzyDt0XN2CX3aSpQ
 JDJ2EK2Ew59NXdp89S4qrpfTa+7EVaHYg7EWbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796773429; x=
 1796859829; bh=Dn12upVqPoZ6AYsYnXR0YfKp1XOjsqayo5NgHGY+g6M=; b=3
 zSgNmA7Ep5fWdWbmhe2VGGf9HwZ4/aaQ10s69MTJ6TJU+Np5mKQfwTxmqMcwxwTx
 QY2/1rESGIJMRwdL2n1CpAvvtFE+g2D+uMhi4QgOVofn1rIlyhD6lMwV9CE63Lm4
 riwXIovhOh3gCWvAXKmCfrI7IA4dl+JHMyDBEh8xkMm8vwVaU3QTMLGUJf7p9uUX
 xCZ6uITELTepH8OgO/YNk16QFjAZz3csed7pE5gcXeqeE3ZK4eCkla2zrqBITO4t
 o11L3h6Yzxok36cd5c1qdFWix551/H+6A7UjLvGX8AD/IQKp6mmmUnYr6iKwwLML
 ypHaCh4Mp3lOOFLBPAnEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796773429; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:IFDivDvHpnPmOmfblP7OiW488GjFfjFv9G1tr0ppStdZ6i7
 LBxTTP7i8JoQpqPk+fl47cMXxbID1pPqxCalU4x149e6VVw6ZGBz26+63HYDINSE
 CL6xsRzmKO9Rs1wCRmFZ3teHG/Thd873zcxvLS8fxnlZ7TSlpue42PvhYU2qdwSy
 gK4BatbQSpkg1WoGLbqXgb3S1SpiqrvRLkT8vzHn3Zfy7bY1SoIbjZWY5IYV7IHr
 EVeEBoBh14hgP4rP1NEed/6tOqT24n7flH26MHlbTPoSWvPicur9XpaOP+/H9H+J
 kQIgXRE6jA0P8denrYYrVNxOA76w3OTS5BBy/Jg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:OvjuO/ClF8X6csNeHFoNuvbVCZu7ZMEzzHv8pW3CPJc=:Dn12upVqPoZ6AYsYnXR0YfKp1XOjsqayo5NgHGY+g6M=;
X-ME-Sender: <xms:NJYYa4XAI-53dxNgyfMQFUQqwnoV90UGBOXHZsach3M3M-Ei4nrrqQ>
 <xme:NJYYa2mUtcmn71skdWe1SS8hZIfv1agzCEdGfYEGQF-wtwkxNWODAaamekdwb0Znz
 02MhZ9ZRUbOfvEetMe3NeHm5CQfoClQjDitFfpwqpAvZIpMYjEoqDNz>
X-ME-Received: <xmr:NJYYazAVsQw-70qRof6P1c1FwlFpJIQZN0nJrrVBioQGeI-Vt4zOGwmbTy8MhA7hvlfeY0_pVcQiZr-DufeMUCwnsXE>
X-ME-Proxy-Cause: dmFkZTGg3ZB69vk/jVre36z3ImqKDI79xK6W5yDkDUrOsUGd1nCdoIW8tCwXyfcKS1u0bA
 YB+4HRR7QWciSBbswUXUse11kyV4GgSUTtSuzpDxYdWHsaFEV/cXnCHQi7KjNenIBxC2Bd
 1EFklDUxzsrXRXPQgO7dfYGuA1hQCJTZGbQSr5RzqywI+G4wyoe7pkBWG9gy/FIWzCe/yU
 MH3xQ4dtkDFTgxB5mOEUZc4A/DGvofgi8lU60lgsUjJiYG7QMcDy9Uu4pVvZs/K3kNJDiX
 DS6D7uwXeGmTTtPtFk9SJV7nhPfB6Wl1JAQC8b/sRB8U0fajQxCosui2rs90ecZwq4dNC4
 wwzqleaYT2i/lblXwx+kE2EX7O1iEgJAFkUYmYAAFc1jTw9an4s0DR+U6jJ5/BTZXoysfy
 uHBkbyY49nuAbGkRrfTgJkosGyyC51Bot3tSidqoPUvvEyaBJCfq9baJEUxpKXhuEC3CYZ
 XvBaSQ+DSax3EKq5dgjjDQ7IBEkGC4OZ7eKliBTblV8rVPmy79GWXT7mu/eyW16ZwWQzJv
 CcCRpp3i1/19f3nZ7n0OxRC0Df5GghagYYMl1k/VOO0xCOhNfIq7crkgZK3NVTKsZo84d+
 K5Wovge9pdgk45wsf9aifAH5/tH2tVDt3FRLPBCE/tnWssD8xImUyWnx9Lyw
X-ME-Proxy: <xmx:NJYYa1gjZ4mfqxal1F-Y8K1wD9EblMQdf2d9ktYr-fX-QODK6uxZkg>
 <xmx:NJYYawxtjpIuH1qR33-Cznmm9HfozF3CPgCdTlr1oKbBZRbmTLQPVw>
 <xmx:NJYYa20WYX4BlkjyECUzbcL_S5pJU_HZUnMWxExef1veeAQwsxmSiw>
 <xmx:NJYYa19PFsO2kMowVnmg5KW_J-sax8EvDNmmMgIuBk1G6ND5CaJBfw>
 <xmx:NZYYawkNJdziCH07BhZBpSJ2fqZgUjdeL6WNvg-nfPapiB218mBuSQHK>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 18:43:45 -0500 (EST)
Message-ID: <67453712122e4272de1e46b38ab9c2324655c296.camel@alistair23.me>
Subject: Re: [PATCH 0/2] target/riscv: preserve interrupt-pending state
 under qtest
From: Alistair <alistair@alistair23.me>
To: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org
Cc: palmer@dabbelt.com, daniel.barboza@oss.qualcomm.com,
 liwei1518@gmail.com, 	zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
Date: Wed, 09 Dec 2026 09:43:43 +1000
In-Reply-To: <20261123104909.197758-1-w1355457260@gmail.com>
References: <20261123104909.197758-1-w1355457260@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.146;
 envelope-from=alistair@alistair23.me; helo=fout-b3-smtp.messagingengine.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-23 at 10:49 +0000, Zixin Wang wrote:
> Commit 6c91b423a9a4 ("target/riscv: gate riscv_cpu_update_mip with
> tcg_enabled()") gated the architectural mip updates with
> tcg_enabled().
> The qtest accelerator is neither TCG nor KVM, so device models still
> inject interrupts but mip is never updated.=C2=A0 qtests that drive
> ACLINT,
> APLIC or IMSIC inputs therefore observe stale mip values.
>=20
> Patch 1/2 updates the call sites in riscv_cpu_set_irq() and
> riscv_accel_set_irq() to use "tcg_enabled() || qtest_enabled()",
> matching
> the existing virt_aclint_allowed() logic.=C2=A0 The update blocks are
> wrapped
> in "#ifdef CONFIG_TCG" because riscv_cpu_update_mip() is only built
> with
> TCG; without this compile-time guard, the new qtest_enabled() runtime
> check keeps the call in the link and breaks --disable-tcg builds.=C2=A0 I=
n
> --disable-tcg builds the update remains compiled out; the qtest "csr"
> command is unavailable there as well, so those builds keep their
> previous behavior.
>=20
> Patch 2/2 adds a qtest regression that drives the ACLINT MSIP and
> MTIMER
> inputs and checks mip through the qtest "csr" command.=C2=A0 It fails wit=
h
> mip =3D=3D 0 without patch 1/2 and passes with it.=C2=A0 The "csr" comman=
d is
> only
> registered in TCG-enabled builds, so the test is only registered when
> TCG is enabled.
>=20
> Validation on 08c9bbb825 (v11.2.0-rc1):
>=20
> - TCG build, qtest reproducers from the report:
> =C2=A0 MSIP: OK / OK / OK 0 8
> =C2=A0 MTIP: OK / OK 1000000 / OK 0 80
> =C2=A0 (both read mip as 0 without patch 1/2)
>=20
> - TCG build, new regression test:
> =C2=A0 /riscv64/riscv/mip/msip and /riscv64/riscv/mip/mtip pass with
> =C2=A0 patch 1/2; without it, the MSIP assertion fails with mip =3D=3D 0.
>=20
> - Full riscv64 qtest suite:
> =C2=A0 18 tests passed, 1 skipped (cdrom-test, registers no subtests in
> this
> =C2=A0 configuration), 0 failed; 375 subtests passed in total.=C2=A0 This
> includes
> =C2=A0 the K230, MilkV Duo, IOMMU, riscv-csr, ACPI and virt device tests.
>=20
> - --disable-tcg build:
> =C2=A0 without the CONFIG_TCG guard, the link fails with undefined
> references
> =C2=A0 to riscv_cpu_update_mip from target/riscv/cpu.c and
> =C2=A0 target/riscv/time_helper.c;
> =C2=A0 with the guard, qemu-system-riscv64 links successfully.
>=20
> =C2=A0 The test host is x86_64, where KVM cannot be enabled for riscv64,
> so
> =C2=A0 the link test used a local no-accelerator configure; the compile-
> time
> =C2=A0 condition (CONFIG_TCG undefined, target/riscv/tcg/ excluded) is th=
e
> =C2=A0 same as in a RISC-V KVM-only build.=C2=A0 I can re-test on a RISC-=
V host
> if
> =C2=A0 that is preferred.
>=20
> Reported as: https://gitlab.com/qemu-project/qemu/-/issues/4929
>=20
> Zixin Wang (2):
> =C2=A0 target/riscv: preserve interrupt-pending state under qtest
> =C2=A0 tests/qtest: add a RISC-V mip regression test

Thanks!

Applied to riscv-to-apply.next

Alistair

>=20
> =C2=A0target/riscv/cpu.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 13 +++++--
> =C2=A0target/riscv/time_helper.c=C2=A0=C2=A0 |=C2=A0 5 ++-
> =C2=A0tests/qtest/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0tests/qtest/riscv-mip-test.c | 71
> ++++++++++++++++++++++++++++++++++++
> =C2=A04 files changed, 86 insertions(+), 4 deletions(-)
> =C2=A0create mode 100644 tests/qtest/riscv-mip-test.c

