Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83B1606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=o1Hv0uYd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIWe-00042C-Gk; Thu, 17 Dec 2026 15:56:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeE2T-0000jY-1K; Thu, 17 Dec 2026 11:09:06 -0500
Received: from xmbgsz5.mail.qq.com ([113.108.92.46])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeE2N-0003Rm-9k; Thu, 17 Dec 2026 11:09:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797523728; bh=CdGjJ0d44lSRUG9s21Ptj+iqVwiiKNoocOcdMw0UcOE=;
 h=From:To:Cc:Subject:Date;
 b=o1Hv0uYdSdNHOnb0kirrVPHys/4+FPciQPz2IzDcbaUKP5Xp4FWfBopROTRoJMn9Q
 qt97iXDxvwORLk0RPBVu5Q/abwhljJN+nm+T0KBHlecKaJHQg9wVDzCgumaDeuLq7G
 PtRJvfO0wIWR9AL/ieo7YQ2SclNiBITVrZq5kw3w=
Received: from localhost.localdomain ([240e:325:6ab:c700:97a1:c6cb:d1e3:4d5f])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 8D82844F; Thu, 17 Dec 2026 23:35:24 +0800
X-QQ-mid: xmsmtpt1797521724tegkl4f83
Message-ID: <tencent_D3FA530704CE742591D8636AF8B69FA04F0A@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLeQYJefWyZVIooZP6YbRMO5xCJSZ1/mGyfdKzPzsnu8eFEp3ENC
 JgWpOv9IJS9ixbbO/eemEuMhESY5opFbx9cBhJ0pQIx7e9vZg0/S13gqpcnfVaQA4pyDM8J3JUqR
 cFanqSk0mQYzSijPvqUqsuhCy1kZQlyPKDuVPIJsQ8w9W9Ve+NIOKOhcTc3n+kTKL3ezfu8igQKy
 KjjbDWn/FNw3QbaWetIceAfIZwesyeRijGrfeou8o43BfpM6O3cREzLqR/OsGBFcEjTt0lVPGZAu
 r91/8f67rH0pLwdRhgNUvKvEPHGl9YH03nb0pbbI5GUnaCo4zPBqtVQ5C6ilZ1ISpQo/LVNHEWZx
 6KaWK9TRyibFMx5gK/kHeZVdLKwVAKPxD8Tt2NLErxW0zfyCYG5KNwC8eZfR69jRGGhaIelP2Mzw
 U28eIkA57fX8H/P3et+u9R3ETDpqxYoEjdTPao+NmBfbENn/oO3/8GdhngjPqcEQyuDhWF4GbvtW
 LJo/f5QlEi5ECTIRt7ahvmJ2iPb+ipzbFMt3eN2vD+FNdO0KUYpFqnXZT6cs2I/ZGPF5Af99AK5r
 hH9GO1PrqWvV10yPsM8lBEa42bC8oc0F5a5zKPfCiYYIgucUKcPlIO1iWc03bwORlAEVKz6l/OVb
 RxdG9yppvHKTHPdtGMpdtvsa6ErFGlMXHTCSNwJnEvOVI2uCdkG5vWNTddwfFhuVVlF+vAtH+siy
 9ZGPx5p+e7Ruphk03Ixr5bUjPygS+6tnmgB6RdbbXbpbS7ILtRD6KOKiWQjreK7HaNtrBkJlOOoQ
 JpyC5c+FcV4rcWcTsmKngg1s/qXbhJYuUmns6R/FBtH4+zDGUEz19org6d6pFZdXsuCt88GefuAd
 SRF0y70qUnE24pgEL1d2ihN2nCUQe3A07LnFL1j0YlytS+0gl/RrlJ3zZc4Qu9dRAZgghRcmA5xn
 bBDcouWgHa3Fq164e/7F5h8Hlnm77Rm4e7inkc00xLGvqWe8H4fDlflcwrBWLv0TAiySfevdFgAC
 FiQ7GFEAgjKB3qMBHnKIW/iQTFhdiGCC8La63EjRDc37f+8BQcFmbvu9FJQ6g3/gxT5+TXWKwt76
 inYXiJnu424sRpD6ooyEIeaHUX2H8Kt4QdfdXGmqPaw2gFxLebG630Eh+aWtRGVWSAC4OeTP4TOQ
 OyD28=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>
Subject: [PATCH 0/4] hw/riscv: Add support for the SpacemiT MusePi Pro board
Date: Thu, 17 Dec 2026 23:35:16 +0800
X-OQ-MSGID: <20261217153520.3034154-1-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=113.108.92.46; envelope-from=2799485837@qq.com;
 helo=xmbgsz5.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:28:54 -0500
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

While working on the MusePi Pro, I noticed that rising hardware
costs have made development boards increasingly expensive. Many
small fixes and experimental projects, such as bringing up Zephyr,
could benefit from an emulated platform without requiring access
to physical hardware.

I initially developed the MusePi Pro machine in a downstream QEMU
repository and would now like to contribute it upstream.

This series adds support for the MusePi Pro board based on the
SpacemiT K1 SoC. It models eight generic RV64 harts arranged in
two clusters of four, along with the memory layout, PLIC, ACLINT
and UART0.

The machine can boot Linux with a suitably configured OpenSBI
firmware and bring all eight CPUs online.

The initial goal is to boot Linux, so the machine uses the
generic RV64 CPU model. X60-specific ISA extensions and the
remaining SoC peripherals are not yet implemented.

Booting currently requires an external device tree tailored
to the QEMU machine.

Testing:
- Built riscv64-softmmu with --enable-werror after each patch.
- All six qtests passed.
- Booted Linux 7.3.7 with OpenSBI and all eight CPUs online.
- Verified interactive shell access over the serial console
  by running uname -a.

I plan to extend support for K1 peripherals, starting with
SDHCI and eMMC. I am also willing to maintain the MusePi Pro
machine in the long term.

Thanks,
Chunyao Li

Chunyao Li (4):
  docs/system/riscv: Document the SpacemiT MusePi Pro board
  hw/riscv: Add the SpacemiT MusePi Pro machine
  tests/qtest: Add tests for the SpacemiT K1 machine
  tests/functional: Test Linux boot on MusePi Pro

 MAINTAINERS                                  |  10 +
 docs/system/riscv/spacemit-k1.rst            |  84 +++
 docs/system/target-riscv.rst                 |   1 +
 hw/riscv/Kconfig                             |  10 +
 hw/riscv/meson.build                         |   1 +
 hw/riscv/spacemit-k1.c                       | 643 +++++++++++++++++++
 include/hw/riscv/spacemit-k1.h               |  52 ++
 tests/functional/riscv64/meson.build         |   2 +
 tests/functional/riscv64/test_spacemit_k1.py |  58 ++
 tests/qtest/meson.build                      |   3 +
 tests/qtest/spacemit-k1-test.c               | 462 +++++++++++++
 11 files changed, 1326 insertions(+)
 create mode 100644 docs/system/riscv/spacemit-k1.rst
 create mode 100644 hw/riscv/spacemit-k1.c
 create mode 100644 include/hw/riscv/spacemit-k1.h
 create mode 100644 tests/functional/riscv64/test_spacemit_k1.py
 create mode 100644 tests/qtest/spacemit-k1-test.c


base-commit: 6138b8cfc6ac981daf750add0df09f933259186b
-- 
2.34.1


