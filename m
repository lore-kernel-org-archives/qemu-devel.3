Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E55606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:18:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQYe-0003RT-Pn; Tue, 01 Dec 2026 11:18:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xYQWV-0002Pz-K3; Tue, 01 Dec 2026 11:16:13 -0500
Received: from mail-a.sr.ht ([46.23.81.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <outgoing@sr.ht>)
 id 1xYQWR-0004nF-J3; Tue, 01 Dec 2026 11:16:06 -0500
DKIM-Signature: a=rsa-sha256; bh=BeGgjRsmKLrlrDzezNsiPrFtds1EO749bSqD49JJ3aA=; 
 c=simple/simple; d=git.sr.ht;
 h=From:Date:Subject:Reply-to:To:Cc; 
 q=dns/txt; s=20240113; t=1796141760; v=1;
 b=F451tGdrfXDe5MnbnCfaEoZWR/zoSNpQrwTv4LIFFoSagipbirK/ErOgczQBnIxJPKAS1V1p
 oa4Mf5w36WxJULHzaAwOY9qBAXnBAwF2UvTE/Bk8URpMqSp4R4atuW9lM/njL6+B5GRIYiKJY/9
 GBTPW93JXxl7dTds/oQ/LXYlyIzT5WNucbeKvnCfNyB0u15u293OjA7ZTGrA3ErvqeRK7ek8zpv
 /RNCL14avCVhHY+BJ1tMHTwDZ+RqHD9eiZoBgAqxX+RcELoSkkWqlnzJNkXv451PvomeR0y/zwW
 klvubzon+UA7+54/0HrYdE5xFUt7IO2f5/xIMpKkBJGnQ==
Received: from git.sr.ht (unknown [46.23.81.155])
 by mail-a.sr.ht (Postfix) with ESMTPSA id 8FEFA23124;
 Tue, 01 Dec 2026 16:16:00 +0000 (UTC)
From: ~mohammadodeh <mohammadodeh@git.sr.ht>
Date: Tue, 01 Dec 2026 16:16:00 +0000
Subject: [PATCH qemu v2 0/7] hw/arm: Add STM32L496G-DISCO QuadSPI support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <179614176044.3824.11954491795752883939-0@git.sr.ht>
X-Mailer: git.sr.ht
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>,
 Alexandre Iooss <erdnaxe@crans.org>, Fabiano Rosas <farosas@suse.de>,
 Hanna Reitz <hreitz@redhat.com>, Kevin Wolf <kwolf@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Samuel Tardieu <sam@rfc1149.net>, Mohammad Odeh <mohammad.odeh@exalt.ps>,
 Ramzi Qaabar <ramzi.qaabar@exalt.ps>, Sara Touqan <sara.touqan@exalt.ps>,
 Sarah Younis <sarah.younis@exalt.ps>, qemu-arm@nongnu.org,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=46.23.81.152; envelope-from=outgoing@sr.ht;
 helo=mail-a.sr.ht
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: ~mohammadodeh <Mohammad.Odeh@exalt.ps>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resending v2 to correct the CC list. No changes have been made to the
patches since the previous submission.

Add initial QEMU support for the STM32L496G-DISCO Discovery kit and its
MX25R6435F QuadSPI flash.

The series adds the flash model, the shared STM32L4x5 QuadSPI
controller, and the STM32L496xG SoC and board definitions.

The controller supports indirect reads and writes with a 16-byte FIFO,
abort handling, address bounds checks, undefined-length transfers,
partial register accesses, and migration state restoration.

Changes since v1 :
- Use the full mx25r6435f device name and attach the flash to the
B-L475E-IOT01A as well
- Add the STM32L496 SRAM2 alias at 0x20040000, immediately after SRAM1
- Add GPIOI and its RCC and SYSCFG wiring. Expose EXTI line 40 on the
L496 and route it to NVIC IRQ 83
- Split the board qtests into a separate patch and add tests for 1-4-4
page programming, the SRAM2 alias, GPIOI, and EXTI40
- Link to v1: https://lore.kernel.org/qemu-
devel/179449578952.8382.2790865629085512841-0@git.sr.ht/

Testing:
- Built each commit independently and checked that the machines
available at each step initialized
- Passed six STM32 qtest suites, including 25 STM32L496G-DISCO cases
- Passed the Zephyr SPI flash sample under Twister

Transfer timing, automatic polling, memory-mapped mode, DMA, DDR, SIOO,
and dual-flash operation are not implemented.

Mohammad Odeh (7):
  hw/block: Add Macronix MX25R6435F flash
  hw/ssi: Add STM32L4x5 QuadSPI controller
  hw/arm: Add STM32L496G-DISCO machine
  hw/arm: Attach QuadSPI flash to B-L475E-IOT01A
  hw/arm: Add GPIOI to the STM32L496 SoC
  hw/arm: Configure STM32L4 EXTI lines per SoC
  tests/qtest: Cover STM32L496G-DISCO hardware

 MAINTAINERS                               |   9 +
 docs/system/arm/b-l475e-iot01a.rst        |   1 +
 docs/system/arm/stm32.rst                 |   1 +
 docs/system/arm/stm32l496g-disco.rst      |  44 ++
 docs/system/target-arm.rst                |   1 +
 hw/arm/Kconfig                            |   9 +
 hw/arm/b-l475e-iot01a.c                   |  21 +
 hw/arm/meson.build                        |   1 +
 hw/arm/stm32l496g-disco.c                 |  95 +++
 hw/arm/stm32l4x5_soc.c                    |  87 ++-
 hw/block/m25p80.c                         |   5 +
 hw/block/m25p80_sfdp.c                    |  20 +
 hw/block/m25p80_sfdp.h                    |   1 +
 hw/misc/stm32l4x5_exti.c                  |  68 +-
 hw/misc/stm32l4x5_rcc.c                   |  40 +-
 hw/misc/stm32l4x5_syscfg.c                |  19 +-
 hw/ssi/Kconfig                            |   4 +
 hw/ssi/meson.build                        |   1 +
 hw/ssi/stm32l4x5_quadspi.c                | 680 ++++++++++++++++++
 include/hw/arm/stm32l4x5_soc.h            |  13 +-
 include/hw/gpio/stm32l4x5_gpio.h          |   3 +-
 include/hw/misc/stm32l4x5_exti.h          |   6 +-
 include/hw/misc/stm32l4x5_rcc.h           |   4 +
 include/hw/misc/stm32l4x5_rcc_internals.h |   9 +-
 include/hw/misc/stm32l4x5_syscfg.h        |   1 +
 include/hw/ssi/stm32l4x5_quadspi.h        |  51 ++
 tests/qtest/meson.build                   |   1 +
 tests/qtest/stm32l496g-disco-test.c       | 814 ++++++++++++++++++++++
 28 files changed, 1944 insertions(+), 65 deletions(-)
 create mode 100644 docs/system/arm/stm32l496g-disco.rst
 create mode 100644 hw/arm/stm32l496g-disco.c
 create mode 100644 hw/ssi/stm32l4x5_quadspi.c
 create mode 100644 include/hw/ssi/stm32l4x5_quadspi.h
 create mode 100644 tests/qtest/stm32l496g-disco-test.c

-- 
2.49.1

