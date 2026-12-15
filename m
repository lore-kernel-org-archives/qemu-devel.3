Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAAB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 03:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=UM0RtbGh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=R2JRWJ+N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdJcb-0006rl-J2; Mon, 14 Dec 2026 22:54:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdJcZ-0006qF-5q
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 22:54:35 -0500
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdJcV-0005Yr-Kb
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 22:54:34 -0500
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
 by mailfout.stl.internal (Postfix) with ESMTP id 8C2961D000E7
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 22:54:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-08.internal (MEProxy); Mon, 14 Dec 2026 22:54:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797306869; x=1797393269; bh=hEYhPWTpjYmha6BBQi8l9p2CpQcFAyeC
 1pBADYlQs+c=; b=UM0RtbGh7VF6xU/pRMo04mtlJWgb3r8I6b3rVol57kvfiWU6
 U2xZIbApdmwQPH9Mb2dLAxb07w4EjLkKRLuCs9SMjjeF3jft0pliq19ci+x8jDQs
 1XGTmCpZEZkn7diYiWabowVgg6zYa6SI3WAsGv26GF5t80ZjX89kWQ5Lje3v+aYb
 H1MVt0azZrmkk7H9UwhuNAR/2/eQGLqI+aSethLS92Q+48BA/9Ce8uxjkKCYJVeF
 p1s72u3nVZHvuGRzWZV/qDwSsxtZrODTiVgQ0BMG72HJqHk9Yuq/+BKxrxfASe8o
 caxrbwfW28AJlpT0uC1tVRV3pkTpz/MSdO5J5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797306869; x=
 1797393269; bh=hEYhPWTpjYmha6BBQi8l9p2CpQcFAyeC1pBADYlQs+c=; b=R
 2JRWJ+N1X5kJAQrH5vWT6JsrvxKVmfuUU42R1OwrFyl4tKVtM53PBaUkf83OHvaw
 /QnnAllvaR/PgjJzEOzSveDD2BGhp9UIgJzkDd4nTtYJe8OC9P33h9OwKuG5pfTq
 jNZ6MwzGG8Y9t1U75h9rpTqqLR+2PfWhC5W3+1pb/K9QBwRmelz6cE70Hi6LR10G
 pKVb7jvuph7u4lU25GW7pCA/RF1qMsVnpqTSgTSPxmjGVpDgzgysQtL4+SmSMHq1
 o5m/1CeA5wmVuwO6p4dXDg1kiS4xdQaRzDkuwBfeR9iDf5Wn3LcQP0OzDLzJ3JMH
 WV2U+GQ+k7I3AfpwpXh+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797306869; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:KTnkfupzuNJ5rc2AB8PnTvwJK57GfOkxyuKJnBp3POnCMgq
 cg7QDYQczJjsrvuIU8h+tL4U2UC0zNvIdx8+c/xy0Vg1NFQzxMRPczP2km7P1eyv
 BLRtGgCsbnbv90JZydd4Syt5VfLZau3Ckt+qeivradAZ2cc5nfQppDiiopU151d/
 OqAVlwOl/LklvYPHX958d4FBeoqAurX1+Jhvo9yso5NbRYMNzXwC5Tqe/0yo6MmD
 nLtQxdIDlfwdcUdNLtchFAftz41h8XMrRmBC4uxRD2UtQPAR/w5VwG3o+ITUKhrH
 4oF5t+qeP+1e0q2zs3gvF8OOp6ec5la5ib6GedA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:qN/HmbbrspkRuw4n/HHXFiG3zM8vq9rmL05UdN3qZPA=:hEYhPWTpjYmha6BBQi8l9p2CpQcFAyeC1pBADYlQs+c=;
X-ME-Sender: <xms:9Lkga_VHhrJpHpqMaFkCF722JcZVq7JUb52e6aIM1tq_FkizA7A-Rg>
 <xme:9Lkgaw8NFUXX39RUrCYDS7xyMeQ7XNcvKg1wOIn0WmC3jR4FZQctYLi3a_LErD8d8
 9ib1djm-Ovo4qAcT8lQ4pZ3bvirl96PAa54u7xuoV2LrcTSft8D9Zufwg>
X-ME-Received: <xmr:9Lkgaz5HhS9gr96z0UQEcD7BiYpIOJpVvgYCFsbU-Zhp52i2CUrdSPmcdIFAGSoe8BdAsKML6zq2WpWujmvmPXoJFjg>
X-ME-Proxy-Cause: dmFkZTFzRSnAkRi6tCcm1F1qthBGqAkMqH0fjvOB04pkK0qvPQRHIZ9sIHvgUK83yLSgX/
 7Bh2mjJiUqwSxswWX5qDQPGQ4K74yFJEq4LDa/Plulgnh9VtGO6qLbCXtOaJe5SOLIMLAb
 SJ88itwYWUHFpjfbkOICJa9tr/G+b7tg6YDekCeOpGpmQwEaQYtU0KwuQCu88OJ+WJyED2
 6VQBIZlxRV60Tc9zTJtkbovCeKM5CLld7V89S+rf6om5611yOV0b1TU0GNpaMI4z6xcAku
 6qDYqVWBRAt9EgfLdgChpLW7jXPuFpwxgcIRrXsI/9iV5Ux9Yy3EZtPDTQ1mVEGdBrfRWZ
 PQcEDKM86q9tjocL6AkH/33s4/ficiQXwED+7Sy/EeisIiuIMQvdR+Z9eHjlbqRWIr93L4
 3Bi5kvf66y849FQkJOT/WVWQ0FpzRuvmynDjaCwBYWY17h6lVqlqxXJTe41//0Nl3bdKzW
 2C84vAoLPxT9ead9BMhTlEOV/RtyM/a0KP500W5cnNuR9sRsPNvTJGqndCznHF89+nxIVS
 K2jeZo0ESXMDUZOBv3lF043ho+1HZppFieKTUIXN6Oy1xktTnhqcI9MSFT+RwlPwk5Binu
 It1HPXIK/9+UP8KMZIq1+/0n44kxwvxv2BPbK97d3Oy8g9sfVd8BtlL1TY7g
X-ME-Proxy: <xmx:9Lkga52HIafi58hOKEv33MuBQ44ekuTbpGkrWEjUDZefXXYkypq6aQ>
 <xmx:9Lkga6zRhlJkayVQYANQvMY0AmEpnA_fslKXBSLZJ7EyLk4UHY9GiQ>
 <xmx:9LkgaymY2WN-wIKWd2F3CNFdszjEXN7w0amp1UKStYnfffquioIrxQ>
 <xmx:9Lkga99BHJDizyljVNpXvT7lLmjnD5HWkeOQQ7-iNFzo1-lGJc7XeQ>
 <xmx:9bkgaxU30fvgIA1WvgHkhNvQ4Y-WEIqRu_LTV7tC6D9Hn5hHN0v2siDG>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 22:54:23 -0500 (EST)
Message-ID: <40f4821e64b7a9791eea8e0e394ad837817b7a52.camel@alistair23.me>
Subject: Re: [PATCH v4 0/3] hw/riscv: Add K230 DWC SSI Standard PIO support
From: Alistair <alistair@alistair23.me>
To: Kangjie Huang <flamboyant.h.01@gmail.com>, qemu-devel@nongnu.org, 
 qemu-riscv@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>, Bin Meng
 <bmeng.cn@gmail.com>,  Chao Liu <chao.liu@processmission.com>, Alistair
 Francis <alistair.francis@wdc.com>, Palmer Dabbelt	 <palmer@dabbelt.com>,
 Weiwei Li <liwei1518@gmail.com>, Daniel Henrique Barboza	
 <daniel.barboza@oss.qualcomm.com>, Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  Pierrick Bouvier
 <pierrick.bouvier@oss.qualcomm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Fabiano Rosas	 <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Anirudh Srinivasan	 <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:54:21 +1000
In-Reply-To: <20260831-t_v4_spi_patch-v4-0-370d416f26b5@gmail.com>
References: <20260831-t_v4_spi_patch-v4-0-370d416f26b5@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.145;
 envelope-from=alistair@alistair23.me; helo=fout-b2-smtp.messagingengine.com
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

On Mon, 2026-08-31 at 19:11 +0800, Kangjie Huang wrote:
> Hi,
>=20
> This series adds a reusable Standard PIO model for the Synopsys DWC
> SSI
> controller. The K230 machine has three of these controllers; the
> later
> patches wire them into the machine.
>=20
> The first patch implements the Standard SPI register subset,
> configurable
> cs and FIFOs, the four Standard PIO transfer modes, interrupts,
> reset and migration, and RAZ/WI for the unsupported enhanced SPI, DMA
> and
> XIP registers. The model follows the DWC CTRLR0 layout where TMOD is
> at
> bits [11:10]; the DW APB SSI variant (TMOD at bits [9:8]) is not
> supported. The second patch instantiates the three K230 DWC SSI
> controllers and connects their nine interrupt outputs to the PLIC.
> The
> third patch attaches a standard SPI NOR flash to spi0 cs 0.
>=20
> Changes since v3:
>=20
> * Squashed the patches: interrupt support into the model patch, PLIC
> =C2=A0 routing into the instantiation patch, so each patch has one clear
> job.
> * Added the REGISTER Kconfig dependency for DWC_SSI.
> * Listed the DWC SSI files explicitly in MAINTAINERS.
> * Made the MWCR MHS bit writable so guest writes are no longer
> silently
> =C2=A0 dropped, with a matching qtest.
> * Added DWC_SSI_PHASE_COUNT; the migration check now uses >=3D COUNT.
> * Replaced imr-reset with the master-mode property, which derives the
> IMR
> =C2=A0 reset value per instance; serial-slave is not modelled.
> * Removed the redundant SPI_FRF clearing and added an unimplemented
> warning.
> * Documented=C2=A0 the frame-width constraint: the m25p80 family is an 8-
> bit
> =C2=A0 byte-protocol device and needs DFS=3D7 (the reset default selects =
an
> =C2=A0 8-bit frame); frames wider than 8 bits are logged with a warning.
> * TX-only now drains the FIFO synchronously on DR writes: no more 64-
> frame
> =C2=A0 batching, no more reads of TXFLR/SR to make progress, and no
> asymmetry
> =C2=A0 with the TR path.
>=20
> Enhanced SPI, internal IDMA, HI_SYS and XIP remain separate follow-up
> series. The DW APB SSI TMOD encoding is outside the scope of this
> series.
>=20
> Testing:
>=20
> * Built qemu-system-riscv64 and the K230 DWC SSI qtest target.
> * Ran the K230 DWC SSI qtests, covering all Standard PIO modes,
> register
> =C2=A0 contracts, interrupt and PLIC routing, TX-only synchronous drainin=
g
> and
> =C2=A0 standard SPI NOR reads.
> * checkpatch.pl: 0 errors, 0 warnings.
> * U-Boot read/write against the attached flash via sf
> probe/read/write.
> * U-Boot loaded Linux from SPI flash and booted it to the command
> line.
> * Linux spi-mem polling-path read/write with the vendor driver.
> * Linux spi-mem reads, and writes whose total frame count does not
> exceed
> =C2=A0 the FIFO depth.
>=20
> Note:=20
> =09a spi-mem write larger than the FIFO depth fails with
> "CS de-assertion on Tx" (-EIO) in the K230 SDK driver's native-CS
> path.
> The model sends the whole FIFO at once when SER is enabled, so the
> driver's refill loop sees TXFLR=3D0 and mistakes that for a dropped CS.
> In
> this model, an empty FIFO simply means the transfer is done.
> https://github.com/kendryte/k230_sdk/blob/v2.0/src/little/linux/drivers/s=
pi/spi-dw-core-k230.c#L733-L742
>=20
> References:
>=20
> K230 Technical Reference Manual:
>=20
> https://github.com/revyos/external-docs/blob/79b3a79072412ead81427e6755b4=
d9e6d9ded8d8/K230/en-us/K230_Technical_Reference_Manual_V0.3.1_20241118.pdf
>=20
> Linux DWC SSI driver and binding:
>=20
> https://github.com/torvalds/linux/blob/f9a2394a23482bfd330911e9c8295b7172=
4feacd/drivers/spi/spi-dw-core.c
> https://github.com/torvalds/linux/blob/f9a2394a23482bfd330911e9c8295b7172=
4feacd/drivers/spi/spi-dw.h
> https://github.com/torvalds/linux/blob/f9a2394a23482bfd330911e9c8295b7172=
4feacd/Documentation/devicetree/bindings/spi/snps,dw-apb-ssi.yaml
>=20
> This series supersedes the previous v3 series:
>=20
> https://lore.kernel.org/qemu-devel/20260808182956.290561-1-flamboyant.h.0=
1@gmail.com/T/
>=20
> Signed-off-by: Kangjie Huang <flamboyant.h.01@gmail.com>
> ---
> Kangjie Huang (3):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/ssi: Add Synopsys DWC SSI standard PIO =
controller
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/k230: Instantiate DWC SSI control=
lers and route IRQs
> to PLIC
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hw/riscv/k230: Attach a standard SPI NOR f=
lash
>=20
> =C2=A0MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=
=C2=A0=C2=A0 2 +
> =C2=A0docs/system/riscv/k230.rst=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=
=A0=C2=A0 2 +
> =C2=A0hw/riscv/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 2 +
> =C2=A0hw/riscv/k230.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 165 +++++-
> =C2=A0hw/ssi/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 5 +
> =C2=A0hw/ssi/dwc_ssi.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 1108
> +++++++++++++++++++++++++++++++++++++++
> =C2=A0hw/ssi/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0=C2=A0 1 +
> =C2=A0include/hw/riscv/k230.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0=C2=A0=C2=A0 7 +
> =C2=A0include/hw/ssi/dwc_ssi.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0=C2=A0 80 +++
> =C2=A0tests/qtest/k230-dwc-ssi-test.c |=C2=A0 720 +++++++++++++++++++++++=
++
> =C2=A0tests/qtest/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0=C2=A0=C2=A0 3 +-
> =C2=A011 files changed, 2085 insertions(+), 10 deletions(-)

Thanks!

Applied to riscv-to-apply.next

Alistair

> ---
> base-commit: 562bae590f194fb590beb5c65da44fc35ab9f64a
> change-id: 20260831-t_v4_spi_patch-d674c144222e
>=20
> Best regards,

