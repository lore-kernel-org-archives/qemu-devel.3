Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FB9606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Zr79tkb2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeT42-0004n1-FG; Fri, 18 Dec 2026 03:11:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeT3v-0004mD-RB; Fri, 18 Dec 2026 03:11:36 -0500
Received: from out203-205-221-164.mail.qq.com ([203.205.221.164])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xeT3n-0001j0-Kr; Fri, 18 Dec 2026 03:11:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797581463; bh=cpCE1QoV9xRgUljLspyQ5q+m3BBlL5FCJeL2VtYQwb0=;
 h=From:To:Cc:Subject:Date;
 b=Zr79tkb2Q/mkzguw+JGOOvHbHPjttL+SWof4zXFhBPVNCnc+GynEwvGZtdVWECz8p
 bNPLf55n/1uk1lKBOn7qAwWk7gtYP4bnecvTm0uAeVOzH//PR6VN4u/PUZ9asMx9fn
 HZqXUfZxaINNp/2QoBfVMw2ZSyzXc2TtwwNMNBQI=
Received: from localhost.localdomain ([240e:325:6ab:c700:d301:cc60:482b:270a])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 2ADB18C8; Fri, 18 Dec 2026 16:10:45 +0800
X-QQ-mid: xmsmtpt1797581445tcwxhyjx8
Message-ID: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
X-QQ-XMAILINFO: NQR8mRxMnur9MMLMmvyVmMZ1lcL0ECY8ATNF1O7cRgV2GLjKn/kOxhjT3pDlD+
 Dd0mK3vT9DOhoxlF6LT45BLJxrJlSNLtQUE8pRXCjViu/kx440rMJJB4Dvc+5Rx56qd/a2JGGQK6
 Ck8ta8rjBY2AILK0d9L70QuYj03UuSGeIcUnwFngx2d/ZfWO/N3FLZOSCbi0TNL6gNIUH6ev3tAk
 YLesMD3FfDRRKzEF1ghk7FMQaFXm1l89CJhq0GGljvWKfqI2qPW4Zdz/gpFXJkTvceQSGLlDzFRG
 3R4GMYyTSsWfiSuPE2o63zc+JhevcLR4XUD5xpVAS151kM5emcikGqCoIkKqAz+tJ/wYMzhPLmA5
 Kbmr9iVU+Ofb1WZy2XxxKP7u0B3G8RrKZfe7EWSlal2FqtH8h/EVzUOQZoMFHAohhfZNF4CwbyZS
 TCYFOHc0W/EsXMpN4O1U9ZBnF5x2oaeNsJDN+qrc0XDw4JpkewYyd3MHXLLPUE1VjfstcYCO1LVv
 XLgmbLwK7j94a1LaO/GIbCzs8GDnWgPFzaooVc+fEw/3dseIYfHzrB395s1by6B6rK5lAHuPv83H
 bbyQ9OHCVAkgDPTH5L6qbiBDl30Tn0LnCXuCnFGveeZnPyzSiBSUhEazhu3dU017la4CPAM+V/Wp
 oqqeCfCdpBbkEpxydkk7q4FClfSjU0xtfD90eO/6535tiCMLRt5YYsh5OSmWWI6G4ZO6rDkonBhJ
 1qwx7WD0h93dgX4ROS/sSJW0hYxYLhy/pDt/yUiFgpFm8Wm4FOfWWcwZiWkxFWbwF8+qWcR73jsC
 inHEvN5wIX2Mveo3qCh5F/Whq12KeJ7vETih0Jt1TzzSE8+QWnUKVZ45+DhqVSpxlweVZs6qM1a4
 3BAZFluAdUsUQaOjMsMo70LzzPwoSi2tM3ZRId55KqIy2oMjHLG2snYUhUEB4i0L87/bblpuZ1ai
 BbnGp8v5XeK2SOHdokyx5O0N6uEexgLao0XQOWdMZmGkshxg+x9ANolKr9vTbbumO/FU8nBoMnb7
 RZYw+Ugr7W9OB4urSswVPKMtj91NmNmcap7Dv+W4G/geyKRYwWxsJFEURQGEqphLUds9OBtlJ79v
 oZ0oQTeanvtRrnMMn3UGNDGQIZ3PgqvrK/Wwzx
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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
Subject: [PATCH RESEND 0/4] hw/riscv: Add support for the SpacemiT MusePi Pro
 board
Date: Fri, 18 Dec 2026 16:10:39 +0800
X-OQ-MSGID: <20261218081039.3052113-1-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.164; envelope-from=2799485837@qq.com;
 helo=out203-205-221-164.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I am resending this series because my mail provider rewrote the
Message-ID of the original cover letter, breaking the thread.
The four patches are unchanged.

Original cover letter:
https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg04040.html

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


