Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80A3606A330
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=Fq/Mg214;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f++HxXTu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5Ba-0004eA-MS; Tue, 08 Dec 2026 19:05:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5BR-0004b8-Nr
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:22 -0500
Received: from fhigh-a2-smtp.messagingengine.com ([103.168.172.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5BP-0004r3-PS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:21 -0500
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 6B5D0140016C
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 19:05:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 19:05:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796774718; x=1796861118; bh=6Egv/j8M7WRmM4XEoeKaulcFKeuRPMUR
 7mjjL3BL7+U=; b=Fq/Mg214+QNe9RNJzMhEwQdU3mmTGw6NurZNVD4ljZfgM9l7
 qici/Fu1ypnL0qNy5sC5Lf0Rrw0oTi0k9+/ZX3jZ1jhUHu7NuXwysoYmzOqb/RrO
 DvDxs+j0q58wuQEsfPC+FV6lwglcsAreu30OuRjR+d+MlLuEHUza/dPE9+BIp+Eq
 eVtvp1eilVo2melMw/hNo1xr6ZFQyQhqhcvcT7XVDEe1oC3VgbsY494efNzxq6ao
 SitmfWLz+oecWcP1orlZXCiN7T8Z2vLR8vTtZna9gpKlFX932j7GCS3ylElWbZx2
 1/wngRR3TjAlO5YWSb+e1FVV3kGuj8rHe/9X+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796774718; x=
 1796861118; bh=6Egv/j8M7WRmM4XEoeKaulcFKeuRPMUR7mjjL3BL7+U=; b=f
 ++HxXTukpu0MGBr0wTV9kd1gZVvfBfHlSs+lcG4JtvPlrXcZoEBzZEaoWReVwyLk
 WRkcmYaVoFFSEKZmbDZrnxypPpg3lrW99BTLujzp2oAc0Mf8pFXqyhtGh0J1mS3X
 TcCKUSC4u6hN1/9edLl3Y4dVrexCepKoHD8mHw17LB3Wte6eq97lmZqf0IRj67Yw
 EHgv64HjbRci0H/9mEy0btXhq3JPp6yhz87g781fkuYpV09riWYbV3Pcz6ydF/du
 QPWQPUZWW3DXUXIJ3AOAKZDlH4rdqvGHzMQO2cV4ERIh1JJ2lr/xiWjLbMwYxVih
 ArJftNFJXcjnqpJKgyuow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796774718; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:onNQJt+PphUQE2qShYAGSksYvXuHinvHzgx9b7sd2HmbmId
 Q9zAIOkW7XLTyCHbxlUQQzensmk8JXR2xjEFMtaKXM1rzn0kxqDSWIOTWLY7wYV7
 Ee3P3kfZBGLWqCT1ztU+xFge7pANAUoV+HCpCpTucrF7AfPTD+XOLuNT8MKuWVph
 HYGJHHO8aaVVMhXozlFKn/WUiVKbIORdUNyt4UaLxX3th3OSo9XqfUTpX5i9bW7I
 BTFRRC14i1loqBpqosG9nC/rRhbWqOobGYIQImHJvWfv5KlLDMwTAiY5r8NS0xb5
 ovn1SwU3MCvtNHmxv20MgYf4efilmXiuasDk2rg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:Qo1MiPVHIlH0Pps84QcmXn8Nz9orFquK7C4vz80Y/DM=:6Egv/j8M7WRmM4XEoeKaulcFKeuRPMUR7mjjL3BL7+U=;
X-ME-Sender: <xms:PpsYa-GMioq2bAsL8IPZulkL2Cmb9QJiM7zCv6W7K1m7EAbNhVDacQ>
 <xme:PpsYa0iwOp0d_5OxapNaAHEiwwBfnWzsO5e5mrRJtVY-1yCw98U7dEAzfomIPGtsP
 46wSuaQ3nLyZ9jPcCikR1IPnQDIOor8vOIyCf6urAVrKoF42AE-Eb4>
X-ME-Received: <xmr:PpsYa5C8dX8Had3zX0Oyg_wQQh7xXYIB6Wb5pkd7lvksmH71OCuN0h3aE5jDG3qsksb_fDF-NlGLtOg6x3NXq0V8YW4>
X-ME-Proxy-Cause: dmFkZTFML0Wlpw6tvTbnIdtku543/N5rPOtlovbCSQC4JluN86ki0jwM6STD12iORxkZVy
 6kcJEgF5UP0x4ZYfXx+tcZkN5E1n10++nbxcv5oC3ZKX6Q25PPlxcuyNeguRChlI8SfVX9
 LMGGYFtnY1ZAS6bZVgZ0lTJ4s3hOYk0rlMq9W8nlIqL5KourvHdrwMGSchpTuJhiObhEF8
 82V9vKucIdosg1DLy/DjFp8CDMSc0afegAlIlESOiPi5HIy7FxwhNv0xkEf6Fu+ILVgQW8
 fQ6qr3PcvFQ4bfeOEG84CE66ra7KLAstbLUPjvY8VkCXW+ACK8wNaBZ+hv8p5O94V8pHgy
 3MH7paykIzKo9qcq+g0JEXGr6feN1VNAa6kuoC1Ggwu/aPJtfms0HYmaaIrgud0lb6b+zP
 bWfo4eCxokHVvH+/QQiYRWpHGm6/g6PeD6I1xYwyuko0m2Ia8W88BLvsx8D0xo+qcYIh0h
 MzqSR+4LIsRDigo9ySCmLZhPZBFQ5Wndy3OWghX5/gU+KW5dMLJ13l7yJf1XpgBDxDlFFR
 kXh5Sa0joAzbwUOHQOQEA9XVqScWnL6t/R5p4K3unDpd4yBUa1HlNjjRG7UoYYvTU/uMeI
 9mKF1LnpuNXtReXCx3YNaAAcfGmRDSnBDEhcGGBshAoZkJv+aPbhQrb/lDoA
X-ME-Proxy: <xmx:PpsYa-T5DUSA4E_ni7_rkapf1nySkL14YU7RAL5-H26KDpoVfvDw6A>
 <xmx:PpsYa2UeWtHUDQ_vS54iMpm4HeJD1zTw5M6VuN5_vQoXciKfyNO2sg>
 <xmx:PpsYa_eD5zzv7xE2bOYko6ypEBoYUazu9TS5SSwU8lQefd--ipir2w>
 <xmx:PpsYa6LPY9arAL-7VTgX40InV5emgeB70MzyBecLmEgZJhMuKBm_0Q>
 <xmx:PpsYa4of55mf0AF3uEGwGOqnsfzhgTdPvnVhj-CwTM9reQ6_PcBnMotd>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:05:15 -0500 (EST)
Message-ID: <7e76729ec8eb30ae6586a8c0930f3ec6f7099297.camel@alistair23.me>
Subject: Re: [PATCH 2/2] tests/qtest: add a RISC-V mip regression test
From: Alistair <alistair@alistair23.me>
To: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org
Cc: palmer@dabbelt.com, daniel.barboza@oss.qualcomm.com,
 liwei1518@gmail.com, 	zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
Date: Wed, 09 Dec 2026 10:05:03 +1000
In-Reply-To: <20261123104909.197758-3-w1355457260@gmail.com>
References: <20261123104909.197758-1-w1355457260@gmail.com>
 <20261123104909.197758-3-w1355457260@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.153;
 envelope-from=alistair@alistair23.me; helo=fhigh-a2-smtp.messagingengine.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-23 at 10:49 +0000, Zixin Wang wrote:
> Drive the ACLINT MSIP and MTIMER inputs under the qtest accelerator
> and
> check mip through the qtest "csr" command.=C2=A0 The test fails while the
> architectural pending state is not updated and passes with the
> corresponding fix.
>=20
> The "csr" command is only registered in CONFIG_TCG builds, so
> register
> this test only when TCG is enabled.
>=20
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0tests/qtest/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0tests/qtest/riscv-mip-test.c | 71
> ++++++++++++++++++++++++++++++++++++
> =C2=A02 files changed, 72 insertions(+)
> =C2=A0create mode 100644 tests/qtest/riscv-mip-test.c
>=20
> diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
> index 6e2938d913..c5e2cd6bed 100644
> --- a/tests/qtest/meson.build
> +++ b/tests/qtest/meson.build
> @@ -320,6 +320,7 @@ qtests_riscv32 =3D \
> =C2=A0=C2=A0 (config_all_devices.has_key('CONFIG_SIFIVE_E_AON') ? ['sifiv=
e-e-
> aon-watchdog-test'] : [])
> =C2=A0
> =C2=A0qtests_riscv64 =3D ['riscv-csr-test'] + \
> +=C2=A0 (config_all_accel.has_key('CONFIG_TCG') ? ['riscv-mip-test'] : []=
)
> + \
> =C2=A0=C2=A0 (unpack_edk2_blobs ? ['bios-tables-test'] : []) + \
> =C2=A0=C2=A0 (config_all_devices.has_key('CONFIG_IOMMU_TESTDEV') and
> =C2=A0=C2=A0=C2=A0 config_all_devices.has_key('CONFIG_RISCV_IOMMU') ?
> diff --git a/tests/qtest/riscv-mip-test.c b/tests/qtest/riscv-mip-
> test.c
> new file mode 100644
> index 0000000000..0ecfaaedc9
> --- /dev/null
> +++ b/tests/qtest/riscv-mip-test.c
> @@ -0,0 +1,71 @@
> +/*
> + * QTest testcase for RISC-V interrupt-pending state under qtest
> + *
> + * Copyright (c) 2026 Zixin Wang <w1355457260@gmail.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "libqtest.h"
> +
> +#define ACLINT_MSWI_BASE=C2=A0=C2=A0=C2=A0=C2=A0 0x2000000
> +#define ACLINT_MTIMECMP_BASE 0x2004000
> +#define CSR_MIP=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 0x344
> +#define MIP_MSIP=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 (1ULL << 3)
> +#define MIP_MTIP=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 (1ULL << 7)
> +#define NS_PER_MS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 1000000
> +
> +#define QEMU_ARGS "-M virt,aia=3Dnone,aclint=3Don -cpu rv64 -smp 1 -bios
> none"
> +
> +static uint64_t read_mip(QTestState *qts)
> +{
> +=C2=A0=C2=A0=C2=A0 uint64_t val =3D 0;
> +
> +=C2=A0=C2=A0=C2=A0 qtest_csr_call(qts, "get_csr", 0, CSR_MIP, &val);
> +=C2=A0=C2=A0=C2=A0 return val;
> +}
> +
> +static void test_msip(void)
> +{
> +=C2=A0=C2=A0=C2=A0 QTestState *qts =3D qtest_init(QEMU_ARGS);
> +
> +=C2=A0=C2=A0=C2=A0 /* Program a far-future MTIMECMP so MTIP stays clear.=
 */
> +=C2=A0=C2=A0=C2=A0 qtest_writeq(qts, ACLINT_MTIMECMP_BASE, UINT64_MAX);
> +=C2=A0=C2=A0=C2=A0 g_assert_cmphex(read_mip(qts), =3D=3D, 0);
> +
> +=C2=A0=C2=A0=C2=A0 qtest_writel(qts, ACLINT_MSWI_BASE, 1);
> +=C2=A0=C2=A0=C2=A0 g_assert_cmphex(read_mip(qts), =3D=3D, MIP_MSIP);
> +
> +=C2=A0=C2=A0=C2=A0 qtest_writel(qts, ACLINT_MSWI_BASE, 0);
> +=C2=A0=C2=A0=C2=A0 g_assert_cmphex(read_mip(qts), =3D=3D, 0);
> +
> +=C2=A0=C2=A0=C2=A0 qtest_quit(qts);
> +}
> +
> +static void test_mtip(void)
> +{
> +=C2=A0=C2=A0=C2=A0 QTestState *qts =3D qtest_init(QEMU_ARGS);
> +
> +=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0 * MTIMECMP=3D1 is in the future at reset (MTIME=
 is 0), so MTIP is
> +=C2=A0=C2=A0=C2=A0=C2=A0 * raised by the timer callback once the clock s=
teps past it.
> +=C2=A0=C2=A0=C2=A0=C2=A0 */
> +=C2=A0=C2=A0=C2=A0 qtest_writeq(qts, ACLINT_MTIMECMP_BASE, 1);
> +=C2=A0=C2=A0=C2=A0 qtest_clock_step(qts, NS_PER_MS);
> +=C2=A0=C2=A0=C2=A0 g_assert_cmphex(read_mip(qts), =3D=3D, MIP_MTIP);
> +
> +=C2=A0=C2=A0=C2=A0 qtest_quit(qts);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +=C2=A0=C2=A0=C2=A0 g_test_init(&argc, &argv, NULL);
> +
> +=C2=A0=C2=A0=C2=A0 if (qtest_has_machine("virt")) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 qtest_add_func("/riscv/mip/ms=
ip", test_msip);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 qtest_add_func("/riscv/mip/mt=
ip", test_mtip);
> +=C2=A0=C2=A0=C2=A0 }
> +
> +=C2=A0=C2=A0=C2=A0 return g_test_run();
> +}

