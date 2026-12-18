Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E693E606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j2pSqqsa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaUj-0000s4-Eq; Fri, 18 Dec 2026 11:07:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUg-0000rD-K6
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:42 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUe-00072d-8t
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:42 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so18046425e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610058; x=1798214858; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NJArCAfkb+E0Mo3/xQL7WsS0Q1HJgAAq9dgi08DMup4=;
 b=j2pSqqsahOZKYaQmTeppVYjKUeo87nkvQDGmdA05JnoxEa3ZwY4Lcxc4NFXewGdGM9
 buXtzVM9k29hvb8rsPRysrP+Mnp98pb/qh168T/hdik1doyiQJCCuKHMG3WYim7g1cdf
 QHJTAr2KHv1I67IqFYhC0iJxp6jQglkCLBzikDHy0q9mR0dMiqU2tM3a39O6NSqViYVW
 uSfysjLgjg+CGPinBHLfH/pfdBPT2pUQeM4xt8UCuaAO78UaxoJ82e7+WWK/Ud0xb8de
 CHeUTfhu5vQOAHma0cmKY8g5HZL4YIkBMyodNznpxfV5HbIzZQQmRNv09vrO6dKetrik
 4CiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610058; x=1798214858;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NJArCAfkb+E0Mo3/xQL7WsS0Q1HJgAAq9dgi08DMup4=;
 b=2WruQlm8HZz4Aq1uk1fBkJkuQekk6gWC8Z0RuJ/5Es9pC/nM1Ts7ymr6YrSxjeyWn/
 NBcQNckYjTvgpiFLfOm4ycH5bPRL8NMGE4DhTLZSMNrvwWqGGUBGRgZ0T/wQuiPdtynl
 OYn78X5jeDXr44HRL+Y5jQMeqUN3goAtLwqMmg2O2Adt8fJQE0uray5ewmlrDC23GCjW
 xSF79oqY5VyAQAJMSTzfxrUzX1e2Rbkt8uuPQxmhQ3VIxJ3PbtvWeCWLjPryDFVlcdbx
 1ZfYaEHwWIKXlPFvwPL2plBW8zaUgIbXrVfP900EctsUHizRU2Oi2sfZMwfozkRR1DAB
 I9Yg==
X-Gm-Message-State: AB4q+uHfhEILMWBYF5/Y1iqS9fGPxrqSp8CJyJTTyjNMAJBLjMJwiHNz
 rlV7o972/zfDZ2YsySLjjnuwuFWPy89sRN6L/ydPkHDAcUUMJ8eU81kxWLbZ1fgFOoV4CXOFJyy
 Vt+07aAk=
X-Gm-Gg: AZFdTZfAkGFZFZzRSoZO2do7J53QWouiP2DmsQE94+6GzRc8J1rDl/0ORCJu8km02M0
 7BfJ3KENlNZJSfuRD4zzyZFE570S3/1wXUSYbbGlQ2yNFpbWQxW6BEmt1TqklM2xOHReABOdAPT
 3xJWSsVdjbWNypkk28/9SefSAz6xonJ5Wm4BmNrLf41vvERnATkvHvdKM+FW8IDLU0BNwbo4Q+o
 ENIYc3En17mFmewWy2sc4AXsgYLzk2X8IfOAXgM7rlqmgLgalH+zlqtDHJnhqnAlHXyYxzVpgbq
 i4mviHKBsJQRvzMjhDiuvwwTbv+mhtLurhjB36pg0a++iWxDTO96MkCdKaGayTdkN0KdPQrixuH
 k6eL2CoiRmPwdL47F8vR7czEZaA1GwoJgRjcM/9xg9HQPURmawRCUxHzV5Vsnt7Fz4BsCU9SfyK
 JnYmCg9yBX1bNgBcR6Z4+curfDPiFpV1+UTggAQ02cFg22j/rsUT4Y2KUQYhsHTdajS3c2r8HIn
 2r10Wg1+JIuV8QVYwMSa/Jft5CPWzg47h5NZR59iIVK5vnheo7hbquUmU4R0IsjwMVOEMfRRUnG
 Ej+QaIVQ2C0qvCkP4fZyynvOpZsEKv6xB8ASMUZW8dzQAlZ+vCV+ORuIPVMK3HBm2pFccdzffqh
 8iR8kaqP/YBVmRzbGFcNQlP26/1e1VCKqvnd9HcGU/LX78c4P1JD7Hhs=
X-Received: by 2002:a05:600c:4e90:b0:4bd:940b:dfa0 with SMTP id
 5b1f17b1804b1-4bda5f671femr46089615e9.25.1797610057929; 
 Fri, 18 Dec 2026 08:07:37 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.36
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:37 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 00/42] target-arm queue
Date: Fri, 18 Dec 2026 16:06:54 +0000
Message-ID: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi; here's the first arm pullreq for 12.0. Mostly this is bugfixes of
various kinds. It does include my patches adding MemReentrancyGuard
support to the timer API.

(My CI testing pre-pull shows a failure on the build-docs-and-tools-debian
job, but that appears to be a pre-existing problem on master: 9p tests
related compile failure.)

thanks
-- PMM

The following changes since commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f:

  Merge tag 'misc-next-pull-request' of https://gitlab.com/berrange/qemu into staging (2026-12-18 08:36:06 +1100)

are available in the Git repository at:

  https://gitlab.com/pm215/qemu.git tags/pull-target-arm-20261218

for you to fetch changes up to 925a80318cd95cc95f61e4499bfaa657350d1b0a:

  target/arm: Check element alignment for MVE VLD2/VLD4/VST2/VST4 (2026-12-18 16:02:12 +0000)

----------------------------------------------------------------
target-arm queue:
 * target/arm: Clear elements of vertical element load first
 * target/arm: Move TLBI RIPAS2{, L}E1OS to tlbirange_reginfo[]
 * target/arm: Implement Outer-Shareable Stage-2 IPA TLBI instructions
 * target/arm: Implement FEAT_HAFT
 * docs/devel/testing: iotests check script should be run via 'run'
 * tests/functional: Allow Asset() to work with non-HTTP URLs
 * qtest: Support attrs on memory accesses
 * qtest/arm-cpu-features: Replace __builtin_clzll with clz64
 * target/arm: Make FMAXP, FMINP UNDEF when SVE2 is not implemented
 * hw/intc: gicv2m: disable KVM integration when not using KVM
 * hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure GICR_WAKER accesses when DS=0
 * hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR and GICR_INMIR0
 * hw/arm/armv7m: Register reset handler for all CPUs in armv7m_load_kernel
 * target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
 * hw: Remove stray bits of dead OMAP code
 * hw/arm: Add Space Cubics SC-OBC Module A1 board
 * hw/intc/arm_gic: Pass physical CPU id in gic_do_hyp_write()
 * hw/arm/smmuv3: Various minor bugfixes
 * util/qemu-timer: Add MemReentrancyGuard support
 * hw/usb/hcd-xhci: Use timer reentrancy-guard API
 * hw/net/pcnet: Use timer_new_ns_guarded()
 * target/arm: Avoid 32-bit shift overflow in tlbi_aa64_get_range()
 * hw/intc/arm_gic: Only clear current CPU's PPI pending bit in GICD_ICPENDR
 * hw/intc/arm_gic: Filter GICD_SGIR target CPUs by security group
 * hw/intc/arm_gicv3_redist: Fix LPI bounds check in gicv3_redist_mov_lpi()
 * hw/intc/arm_gicv3: Don't let NS Group 1 NMI override higher-priority Secure interrupts
 * target/arm: Check element alignment for MVE VLD2/VLD4/VST2/VST4

----------------------------------------------------------------
Dominic P (1):
      target/arm: Check element alignment for MVE VLD2/VLD4/VST2/VST4

Khushit Shah (1):
      qtest/arm-cpu-features: Replace __builtin_clzll with clz64

Manos Pitsidianakis (1):
      target/arm: Implement FEAT_HAFT

Maximilian Zimmermann (3):
      hw/arm: Add Space Cubics SC-OBC Module A1 board
      hw/arm/scobc_a1: Add mission bus UARTs
      tests/functional/arm: Add SC-OBC Module A1 test

Mohamed Mediouni (1):
      hw/intc: gicv2m: disable KVM integration when not using KVM

Peter Maydell (8):
      docs/devel/testing: iotests check script should be run via 'run'
      tests/functional: Allow Asset() to work with non-HTTP URLs
      util/qemu-timer: Make timerlist_run_timers() file local
      util/qemu-timer: Add optional reentrancy guard to the timer API
      util/qemu-timer: Add MemReentrancyGuard to timer_{init, new}_full()
      util/qemu_timer: Add timer_new_ns_guarded()
      hw/usb/hcd-xhci: Use timer reentrancy-guard API
      hw/net/pcnet: Use timer_new_ns_guarded()

Philippe Mathieu-Daudé (3):
      hw/sd/omap_mmc: Remove omap_mmc_init() prototype leftover
      hw/i2c/omap_i2c: Remove omap_i2c_bus() helper
      hw/arm/omap1: Remove McBSP I2S codec support

Richard Henderson (1):
      target/arm: Clear elements of vertical element load first

Solomon Tan (1):
      target/arm: Make FMAXP, FMINP UNDEF when SVE2 is not implemented

Tao Tang (10):
      tests/qtest: Add attrs support to qtest server memory commands
      tests/qtest: Add raw command response helper
      tests/qtest: Add libqtest attrs helpers for memory accesses
      tests/qtest: Add qtest-attrs-test for memory access attrs
      hw/arm/smmuv3: Fix ATC invalidation command checks
      hw/arm/smmuv3: Make GERROR_IRQ_CFG registers RES0 without MSI
      hw/arm/smmuv3: Ignore CR2 writes while the SMMU is enabled
      hw/arm/smmuv3: Guard stream table register writes
      hw/arm/smmuv3: Guard command queue register writes
      hw/arm/smmuv3: Guard event queue register writes

Wei Zhang (3):
      target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
      hw/intc/arm_gic: Pass physical CPU id in gic_do_hyp_write()
      hw/intc/arm_gicv3_redist: Fix LPI bounds check in gicv3_redist_mov_lpi()

Xudong Zhang (9):
      target/arm: Move TLBI RIPAS2{, L}E1OS to tlbirange_reginfo[]
      target/arm: Implement Outer-Shareable Stage-2 IPA TLBI instructions
      hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure GICR_WAKER accesses when DS=0
      hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR and GICR_INMIR0
      hw/arm/armv7m: Register reset handler for all CPUs in armv7m_load_kernel
      target/arm: Avoid 32-bit shift overflow in tlbi_aa64_get_range()
      hw/intc/arm_gic: Only clear current CPU's PPI pending bit in GICD_ICPENDR
      hw/intc/arm_gic: Filter GICD_SGIR target CPUs by security group
      hw/intc/arm_gicv3: Don't let NS Group 1 NMI override higher-priority Secure interrupts

 MAINTAINERS                           |   8 +
 docs/devel/testing/main.rst           |  20 +-
 docs/system/arm/emulation.rst         |   1 +
 docs/system/arm/scobc-a1.rst          |  62 ++++++
 docs/system/target-arm.rst            |   1 +
 include/hw/arm/omap.h                 |  32 ---
 include/hw/arm/smmuv3-common.h        |   3 +
 include/qemu/aio.h                    |   8 +-
 include/qemu/timer.h                  |  57 +++--
 include/qemu/typedefs.h               |   1 -
 target/arm/cpu-features.h             |   5 +
 target/arm/internals.h                |   2 +
 tests/qtest/libqtest-single.h         | 156 +++++++++++++
 tests/qtest/libqtest.h                | 288 ++++++++++++++++++++++++
 hw/arm/armv7m.c                       |   4 +-
 hw/arm/omap1.c                        |  76 +------
 hw/arm/scobc_a1.c                     | 151 +++++++++++++
 hw/arm/smmuv3.c                       | 151 ++++++++++---
 hw/i2c/omap_i2c.c                     |   6 -
 hw/intc/arm_gic.c                     |  35 ++-
 hw/intc/arm_gicv2m.c                  |   6 +-
 hw/intc/arm_gicv3_cpuif.c             |  52 +++--
 hw/intc/arm_gicv3_dist.c              |   7 +-
 hw/intc/arm_gicv3_redist.c            |  15 +-
 hw/net/pcnet.c                        |   4 +-
 hw/usb/hcd-xhci.c                     |  20 +-
 net/slirp.c                           |   4 +-
 system/qtest.c                        | 349 ++++++++++++++++++++++++-----
 target/arm/cpregs-gcs.c               |   2 +-
 target/arm/helper.c                   |  10 +-
 target/arm/ptw.c                      |  17 ++
 target/arm/tcg/cpu64.c                |   2 +-
 target/arm/tcg/mve_helper.c           |  27 +--
 target/arm/tcg/sme_helper.c           |   8 +-
 target/arm/tcg/tlb-insns.c            |  22 +-
 target/arm/tcg/translate-sve.c        |   4 +-
 tests/qtest/arm-cpu-features.c        |   4 +-
 tests/qtest/libqtest.c                | 402 +++++++++++++++++++++++++++++-----
 tests/qtest/qtest-attrs-test.c        | 310 ++++++++++++++++++++++++++
 tests/unit/ptimer-test-stubs.c        |   4 +-
 ui/input.c                            |   3 +-
 util/qemu-timer.c                     |  44 +++-
 hw/arm/Kconfig                        |   8 +
 hw/arm/meson.build                    |   1 +
 rust/util/src/timer.rs                |   1 +
 tests/functional/arm/meson.build      |   1 +
 tests/functional/arm/test_scobc_a1.py |  30 +++
 tests/functional/qemu_test/asset.py   |   2 +-
 tests/qtest/meson.build               |   7 +-
 util/trace-events                     |   3 +
 50 files changed, 2058 insertions(+), 378 deletions(-)
 create mode 100644 docs/system/arm/scobc-a1.rst
 create mode 100644 hw/arm/scobc_a1.c
 create mode 100644 tests/qtest/qtest-attrs-test.c
 create mode 100755 tests/functional/arm/test_scobc_a1.py

