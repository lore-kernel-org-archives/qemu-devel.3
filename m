Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6765606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=DxyqKev6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xflZx-0000cn-24; Mon, 21 Dec 2026 17:10:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZv-0000c1-3K
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:09:59 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZs-00009q-RA
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:09:58 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b8dd58ed59so1954817b3.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797890995; x=1798495795; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=spiA2XIiFKoSXah3nTDFmwfNrkRTmitjnXO4gg0ZB6M=;
 b=DxyqKev6MbmLZMemiMLThDjejBlQXpWGTiPK3C0Wx+fQ9NgyLXFf9loa4btUfr3DlY
 Wf19cuLlX4Z/YRBd31c3/SyCS/6NNie3UxR7999U+8nFoPsoIDHuezfb3VNHfhmv0Voa
 ESi7SmaK/yogna5gl+eAxuVHqhtIKiln6diPtAMdxGG9eyWbPZRCcTvscWMTJONM+Uv5
 mCYdsssqwx2+HbcYopnUCYIECyQMWPfUYx2Grmx3CAOW3yozJaaUU+enxRf0yngftjKT
 VBa6gwecWzu72fsXphRo2L/xG+NtriQK+mnSuyPVSaLX5gMTsbbMRvpIy6f0ClO+F1S3
 0iXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797890995; x=1798495795;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=spiA2XIiFKoSXah3nTDFmwfNrkRTmitjnXO4gg0ZB6M=;
 b=M14hk++xzYONgfTPG2gkxd+An4gAaTvlJl3NoS7iZnA2xOR/dFj8kPtIn2iza+lBT3
 JSrsJfNmTYkknL2ydgRJpMyrq22FXblsxVBmdypCFfkXjPfXiiHVSRdDFa65CK352Inz
 aQmyUj0IhTgLYl+eAkoMX/yzSY6VKrghQHgNJXQ4ozVJZ3YLw7OSxEm0NFxdkHEYaLAN
 g0h7tkm9w2+yYLQNX8aVLLiMGWdGwCqDv8pFIry1uoahd7wBHorebntwtmOP2BXyWqYw
 nTxcveGZO/CLnFIQqPQil9tm2ZCMCQJ/L3JUWrNuELAebF0Bvl8W2ENe9+V7SVSq8xca
 Z0Rg==
X-Gm-Message-State: AB4q+uGMIuHUC/WGayyJeG+qrxvHZaYv0QxvEGx1ekWAOMClPXSLggqL
 j9Cfk7qHeIxkOUW9sNrLAe58XmM9AEb/4zGAhsUYT7Ltx5QQcrtRY7AvPpjaWgcSyjY=
X-Gm-Gg: AZFdTZcHHFnQspT71mzljyn12/q3CCo/B02lbJax6NgYG9tlvqXvNYdcFkXGG5qAbE9
 T+8+nwPNwIoz7y265Vg9QMo2QP5GZdDV4t9cEtqsvDeQQxswQDsF9BRkj5g23f2uoKa5BxRLeTN
 oX52Hp3SiyDqnLRf8g/XWftb6GmvMX6rXIR5x66CadcdxrjU7lq9jMd2niFXfPg4gsCcQIW1+cc
 7sBxbyU6uqQvnatoZojWXtER387mxGtjwfqEUSrwbR5rGIB0bDR34OM9+Uh3FKav6r7FycqxIjF
 ZJjVjmrLPRewiqOSMR2dilrf7p7ECAkUiaf6Um6vp1xVT3nUVubEdutAh9WBuqf1zGVhE0IPkmu
 IYCB20JLwpQTQumq1It0wbyhWneHNbqB8Sf0WyqWaNRfdOSg6P+8w2+f3yrhGtPy/rT95BhUK9U
 WCJIMZGfpGlK5BeB6jcCgokaWyboxECGRimmYwyKCyXKtCaUfxKmsz3d1xuUCVTiqs2PoFPpO7I
 oRPwTpUIZCfhHVj7CX2lxTBgikH8UznA98upXc+Mc2MJ77pcT1Qfq1Zn19vuYCNdumiLmkRog3k
 GTBbmYPnPAIn1w5pxt8mXy9Wj0qrbMYkEsnYq6hwWrVqcOA71iigqr3SR+lTpR2NsttpJqh7ym0
 gkaOcBplbjEVnCGepEmDDvq1W34dOKw==
X-Received: by 2002:a05:690c:4ca5:b0:8b8:f6eb:4f86 with SMTP id
 00721157ae682-8b8f6eb50cemr17157337b3.62.1797890995473; 
 Mon, 21 Dec 2026 14:09:55 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:ab11:99cd:85e4:d8b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm26919177b3.8.2026.12.21.14.09.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:09:55 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH v3 0/9] Add Spacemit K3 Machine
Date: Mon, 21 Dec 2026 16:09:32 -0600
Message-Id: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJyjKWsC/1WOQQ6CMBBFr0K6tqTTlgKuuIcxBnCARmlJ26CGc
 HcLxkSX70/++7MQj06jJ8dkIQ5n7bU1EcQhIe1Qmx6pvkYmnHEFwDn1U93iqMPlJqjqStEgNgC
 yJrExOez0c7edzpEH7YN1r10+w5Z+PYpxkTFIpWKFLCjQB4gsk1keL1U/1vqetnYkm2Tmv8Xy7
 4GZU0al4i3LC6kElpX1Pg1otl2HJnws67q+AVlTvpDpAAAA
X-Change-ID: 20261122-spacemit_k3-6f93beeb114a
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1132.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a spacemit-k3 machine to QEMU. The main intended usage
of this machine is for firmware develeopment. This series models 8 X100
harts, has SMP support, uart output, minimal implementation of syscons/
clock controllers needed to boot, 4 types of boot media (SPI NOR, SD
EMMC, UFS) and boot mode selection.

The machine allows the user to boot with the bootrom dumped from real
spacemit k3 hardware. If the user doesn't supply this, QEMU emulates the
bootrom and loads the next stage from boot media in the same manner in
which the bootrom would.

SMP support was somewhat complicated to implement because the K3 doesn't
have one clear way to do so. A single hart is released at reset, and the
remaining can be woken up by M-mode IPIs or writes to a wakeup register.
One of the syscons applies an overlay over the M-IMSIC to intercept IPIs
while in reset and wake up the non-boot harts.

If there are better ways to implement the bootrom emultion/boot media
loading and the SMP support patch, please let me know.

The model does not implement the 8 A100 harts, I2C, PCIe, networking.

UFS doesn't work properly in linux yet, and requires some fixes to
QEMU's UFS implementation, which will be sent separately.

This series[1] is needed for the SPI controller to work in EDK2
properly.

A sample boot log is here[2].

[1] https://lore.kernel.org/qemu-devel/20261123-m25p80_write_enable_fix-v2-0-0ac94f99e91f@oss.tenstorrent.com/
[2] https://gist.github.com/asrinivasanTT/77e692e00d305051533c828fbb2d1ecc

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Changes in v3:
- Added missing CPU extensions to x100 cpu definition
- Updated SPDX copyright header for all files to have TT copyright
- Renamed spacemit_k3_spi controller -> fsl_qspi controller. The linux/u-boot driver is called that
- Fixed AHB reads in QSPI controller in linux/upstream u-boot (and implemented additional LUT15 needed for that)
- Updated syscon model to return early on log unimp
- Remove short lived contexts/moved variable declarations to top in spacemit_k3_machine_init()
- Added read op for mimsic_overlay region to match imsic's implementation
- Moved boot mode/boot dev register selection to machine code. syscon code only handles setting the register.
- Rebase on master latest master (that has incorporated UFS fixes to enable num-lanes=2 in k3 UFS controller)
- Set num-lanes=2 in UFS controller
- Link to v2: https://lore.kernel.org/qemu-devel/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com

Changes in v2:
- Fixed a bug where BOOT_DEV_FLAG_REG wasn't set properly, resulting in boot not working when bootrom wasn't supplied
- Improved SPI controller to support interrupts for transfer completion
- Add docs on how to boot linux and a linux boot test
- Limit memory selection to 16G as boot fw defaults to that without an EEPROM to read DDR info from
- Added sdtrig ext to cpu definition
- Link to v1: https://lore.kernel.org/qemu-devel/20261126023501.460848-1-w1355457260@gmail.com

---
Anirudh Srinivasan (9):
      target/riscv: Add Spacemit X100 CPU type
      hw/ufs: Add Spacemit K3 UFS controller
      hw/ssi: Add Freescale QSPI controller
      hw/misc: Add a model for Spacemit K3 syscons
      riscv: Add Spacemit K3 machine
      hw/riscv/spacemit-k3: Load next stage from boot media if bootrom is not supplied
      hw/riscv/spacemit-k3: SMP support for Spacemit K3 machine
      docs: Document spacemit-k3 machine
      tests/functional/riscv64: Add spacemit-k3 tests

 MAINTAINERS                                  |  15 +
 docs/system/riscv/spacemit_k3.rst            | 283 ++++++++++
 docs/system/target-riscv.rst                 |   1 +
 hw/misc/meson.build                          |   1 +
 hw/misc/spacemit_k3_syscon.c                 | 499 ++++++++++++++++
 hw/misc/trace-events                         |  11 +
 hw/riscv/Kconfig                             |  16 +
 hw/riscv/meson.build                         |   1 +
 hw/riscv/spacemit_k3.c                       | 817 +++++++++++++++++++++++++++
 hw/ssi/Kconfig                               |   4 +
 hw/ssi/fsl_qspi.c                            | 339 +++++++++++
 hw/ssi/meson.build                           |   1 +
 hw/ssi/trace-events                          |   5 +
 hw/ufs/meson.build                           |   1 +
 hw/ufs/spacemit_k3_ufs.c                     | 114 ++++
 hw/ufs/spacemit_k3_ufs.h                     |  28 +
 hw/ufs/trace-events                          |   4 +
 include/hw/misc/spacemit_k3_syscon.h         |  86 +++
 include/hw/riscv/spacemit_k3.h               | 121 ++++
 include/hw/ssi/fsl_qspi.h                    |  56 ++
 target/riscv/cpu-qom.h                       |   1 +
 target/riscv/cpu.c                           |  92 +++
 target/riscv/cpu_vendorid.h                  |   4 +
 target/riscv/tcg/csr.h                       |   3 +
 target/riscv/tcg/meson.build                 |   1 +
 target/riscv/tcg/spacemit_csr.c              |  83 +++
 tests/functional/riscv64/meson.build         |   1 +
 tests/functional/riscv64/test_spacemit_k3.py | 140 +++++
 28 files changed, 2728 insertions(+)
---
base-commit: a9b089acb7d35d7966896e3ce227a8213b9c48d0
change-id: 20261122-spacemit_k3-6f93beeb114a

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


