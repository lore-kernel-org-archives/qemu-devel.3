Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1623A606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Xt3RoEk4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfob0-0004w5-9e; Mon, 21 Dec 2026 20:23:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfoay-0004uu-BX
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:16 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfoaw-0006JQ-Gq
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:16 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f75588e101so261485ad.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902592; x=1798507392; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wGaq5yOykgnEkfanjf0dPUb5oXiYpc5nqrLoxRUXOys=;
 b=Xt3RoEk4/L7/xneESZoO3WXM3/1M9RbsP07PcRu85eVGindZRDZZG7alsu0qwCnQbx
 m7v8DWHdnLzKS1vIH8oNWlQpPqUHzggJlDBqUrre6A9azEw8LTey2Gsw8voLgcZiCc95
 JoXpH02yNLvNVdoC9evfmAKK7GYM4fMpuCSc6nKdmWCqWTZP0oXykEfyJSKkXuYUk8wv
 ecNpxHm04TcoZ6hZq7E9fo5+3iJheFp6CfhoswbbQ9MtfGpvgtHcFxXHOz3L9YhC3PMW
 +FmRAaCzksCFtc8yz5VxQeWoylSjfnK77x9TrbNYwAbDmk9R7uEdXiJ0PuphkfPwvWpH
 PbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902592; x=1798507392;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wGaq5yOykgnEkfanjf0dPUb5oXiYpc5nqrLoxRUXOys=;
 b=mK7PhDu7Pbk7Z8kSJ8bMobzWJQLIz48bfwQ8ynI0UQVHxJ1MpQLcjRJzqxYunVar/l
 YjVui0TCc/ycpxwiNrjogVySBQfF7idDW8E5kFN2SX9ngu1Qlz09CQ0hm0my4A+mrEdf
 MTj0bcWiRN7A+mMHqbpdMyfzQFsAQJOhl5B80HdAAjRJXHxrbg+MNzphn1UOEUr9Ee3g
 6NU2dC7dlPuKGpMjWNRaif8BnnRAW+JhZXRDs0uXYvxMlCNSrh3onCAPPb+fdKSPb7sG
 DhfjBe7gewrhm13Hd39B25v63gxvpZR9Fw3BsNP1pSLH+yVOBsiME0ZTJUxWVuLqua/V
 fxtQ==
X-Gm-Message-State: AB4q+uEgA1UF6naVAvU1esvfUFkPwJk3+r45+janJNEcdcQkKF3FgQk/
 VLBcCZYYpJBBCi/+EYyq2yiXsRZRX5MFBrEPgmafRuB52pCg9CiaXxDhYluH0FV3CYkP24dkHRb
 JiaLB2/M=
X-Gm-Gg: AZFdTZdEoq6GUQAYBHLy8PqUDSA3ElN1nuLEAdvPGWpX3XEji6TZcfcLF1V83V6SJfl
 yC7/PVMjpjzVSlciPPEV3n2J2AncpYEoiTzxopFbntfUpRPfnnhOxYlhJgIAY4/IBJGlkP7K4rS
 SUtc04AMjSz9FzVs8vjafg4HrjzJ0zHTsCfq8U5OsfRDFrLSy32PHp31QevAJd0WtNRLqw75N4+
 ZEpY7KPqokmCN4qJZh/qM53Qs7047cTLy/WYML6GZDRoXpFPp+bqTz35l0IrafMAdezcqQ92/eR
 kcqQsmzyLNFUoMW6zsMkq5lI3FbFGTxNK8AWibJEItHxg+EU7sGnO/v0IkCv5EvTf9iBSkkY62u
 4U2FXU79x14kejZOK1W1FGh5X10EVg3O/k+u18XVsVGRipFBBUZ2yBEtWZchhpfFRpm7NgohcmF
 bKCCRy+uaeIReC+ztA9HGdSNunSklpSJp2285MkKtvfNRm5gvKzjAym0SBecne5N0r+1qWza+tr
 UnT/fWo++LEK9TPAmPPzeUDTN4YvXMHq/EYR7sk/6MUnGe+G4JSQRJ9Ox/gaxB25EatyuAFjTVG
 /13nnGWBUHFz7pl+zvJF0FW5c9Y3S7gqj+yhHSgqKEtkiYj+GmZyIlny6+/ZlPMM+PTlRbOgW68
 OsF4BlYOTjZA=
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id
 98e67ed59e1d1-3bbbb7dc6b1mr827329a91.4.1797902592404; 
 Mon, 21 Dec 2026 17:23:12 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:12 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 0/9] Add QSPI NOR boot to Atlantis machine
Date: Tue, 22 Dec 2026 11:22:52 +1000
Message-ID: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=portias@tenstorrent.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Atlantis SoC supports booting firmware from SD, NOR flash, or Ymodem
over UART. The Atlantis machine has two CPU clusters, the RCPU and 8
Ascalon harts. The RCPU loads the firmware from the boot media into
DDR or SRAM and starts the process to release the Ascalon cluster from
reset. These changes add the modeling required for the RCPU to load the
firmware from NOR flash. It does not cover releasing the Ascalon cluster
from reset. The Ascalon cluster will continue to execute firmware provided
from the -kernel and -bios options.

This adds features to the DesignWare SSI QSPI controller that are required
to match the Atlantis hardware.

The DesignWare SSI QSPI controller is added to the Atlantis model and
a flash backed mtd drive is added. The mtd drive can be used to provide
firmware images for the RCPU bootrom to load but the Ascalon cores will
not execute this firmware yet.

The boot media that the bootrom loads images from is determined from
the boot mode MMR in the PRCM. An Atlantis machine property is added to
allow setting the boot mode. NOR and UART are supported in the model,
the SD controller is not modeled yet. The default value of the boot mode
register changes from SD to NOR but it is not being used yet so there
should be no impact on users.

These changes do not update the QEMU device tree generation to include
the NOR flash. Once firmware is loaded from the boot media, instead of
via -kernel and -bios options, the device tree will be provided in the
NOR/SD/UART images.

The test updates only check that the bootrom image detects the correct boot
mode. It does not provide an image with firmware to back the flash. This
is not available in the firmware release yet. It will be added once it is.

Portia Stephens (9):
  hw/ssi/dwc_ssi: Add support for varying frame width
  hw/ssi/dwc_ssi: Add support for inst and addr commands in Standard SPI
  hw/ssi/dwc_ssi: Accept default register values for SSIC_EN and SER
  hw/block/m25p80: Add Macronix MX25L12833F flash
  hw/riscv/atlantis: Add the QSPI controller and NOR flash
  hw/misc/atlantis_prcm: Add boot mode property
  hw/riscv/atlantis: Add boot mode machine property
  docs/atlantis: Update documentation to include flash boot
  tests/functional/riscv64: Check Atlantis boot mode

 docs/system/riscv/tt_atlantis.rst            | 15 ++++
 hw/block/m25p80.c                            |  1 +
 hw/misc/tt_atlantis_prcm.c                   | 23 +++--
 hw/riscv/Kconfig                             |  2 +
 hw/riscv/tt_atlantis.c                       | 93 ++++++++++++++++++++
 hw/ssi/dwc_ssi.c                             | 86 ++++++++++++++----
 include/hw/misc/tt_atlantis_prcm.h           |  3 +
 include/hw/riscv/tt_atlantis.h               |  3 +
 include/hw/ssi/dwc_ssi.h                     |  2 +
 tests/functional/riscv64/test_tt_atlantis.py |  2 +-
 10 files changed, 209 insertions(+), 21 deletions(-)

-- 
2.43.0


