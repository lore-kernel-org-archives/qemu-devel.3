Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E9D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N006Sp6X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo8Y-0004dZ-75; Mon, 21 Dec 2026 19:53:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8J-0004cO-N3
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:41 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8D-0005oC-Tb
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:37 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so246435b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900811; x=1798505611; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=i06ukT3WfFYVHKrce0nEEqXt8L9lUrkNv5r8m+d3LYk=;
 b=N006Sp6XZCdszjZb/KHDfdqCVmYHgrllrT46rqCRqqnRY5/uEGdQinfL3De2Es2NbH
 aUtcWf9Rb2FkyHszs4jDHo/6+cyh4Ow2eIaNX/LWPfrDWenlSrEcnuffllXz2q+W7PW1
 1dZ8wh6KWsoeA7Dff+jzKL9B1M0g8uHaipS78Tzye19NshJDEDj7LvRMlyCey40knXsN
 O81JX674YXh1SYGIgVlAoKrHfa4z3P/TNKMNJG867Xuo/vdiMEVZo0b9Z+Cp+p4X+Vsk
 bgYk80PoJBLJalQ8uZ6L4bOcnYZaFUZk5oJ4JAr6Ml2TbhyX6mTysYgqtAKPXkGHbVRb
 jRiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900811; x=1798505611;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i06ukT3WfFYVHKrce0nEEqXt8L9lUrkNv5r8m+d3LYk=;
 b=lo6mU3e7W1SzOFj7li7sU7RLAlnIzuJb3InamkWvEvvra+XUKXKuCXA2t2PMlUVohS
 yT5r+EFQ4Uwq4xvBb/eHXGU9WM3igZHHvbzZjJJCeaBdC+HDi5RSav63lSGPYywI+jkf
 7uALf5GcvO9rJuSCsRXM19pP2WANoGhifE3zxeStrIVr8x82ehIWMDqNzgIi7cP3FIFS
 OjmS5gaIbaCKXgQRjag8RJcC2TDXKeFuGLU7wPHHxTa3pXFx9hde2quTGsI0lJod67oj
 7TtL0bIcktjs5XRe1Eypcd+8n5hwMU9FNdMsgAI+upQc46kNaP0myP4LeilZLRMddt8S
 ph3w==
X-Gm-Message-State: AB4q+uFwMisA157pnuAMWrhPm1N7+gQCoySFSzOnlP0OLA/TQzZCDk3R
 2CHHMO3rn4+uLR/YL0wfzq5HMUlQhp+YgpgxwgqD4wUsjWjs5M2nsg45fNqWSvBL
X-Gm-Gg: AZFdTZeAjaaQXSGHkDCDezGzJYuojdWh8yGW0/2Zvo/acFbA4jSiI/nXQC7F82uNp2Y
 /kUcEHFXTTWWeMz5ueK0q2U1pelGnIE+nEXQsyMW1DfwAA/X3Ed7WxgWd1EH+Ncd/EjdlbhwcK7
 /sbJlOKnHF28q/ZmzvLRHUWSeFFDSF9WVxTvbHDO0BwNKpI+RweKxNsdUHUo7rDOSLtZwWZyhrc
 eVQX+LXWZx6B94sUo71DMCQfUK9PFmSV5bEtWToPighaf0U+cfhB66jtH7KJ4XxAE+YwRFSCM5A
 q9Zxz+SnbJ47FUxYFLBjZyu/PY34Q/3y2LduUVHJfrl1+IgS9UVYoL0kxfDaHnCbTZCSs307hH7
 sfJM4uPmV9pxsBmQ9CmCHBRuhLW2/WbTXLdTjFX0G5zyIxt64z9kBT2FVzWsgcLgWM+QxVmpAjm
 RbZ6p5SocEZVEYrH8YeVHXH9dgueb13xcxc9S9P74WtVMigQKcOKuPvE6UKogGEhCKa33Nk3k39
 2EzB7XXJ1ivlyEFyFYTt/94LkgR0R8hJrqEFm630FDIxc+K8Axfh0RjGx5Mn1dIzJhrs1EqFZO/
 oGvPLopOkLa1zcnmcVhzRi6Ln2zWLoRtZ4SIu3JOnE6cm5ouNsUNdyWRqrwjlJG4bTy3
X-Received: by 2002:a05:6a00:a8d:b0:8e1:899b:ebf8 with SMTP id
 d2e1a72fcca58-8f274c09de1mr351928b3a.5.1797900810914; 
 Mon, 21 Dec 2026 16:53:30 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:30 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 00/91] riscv-to-apply queue
Date: Tue, 22 Dec 2026 10:49:51 +1000
Message-ID: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

The following changes since commit 7126e448b1f46beb74021aae970cb4244a546b65:

  Merge tag 'pull-nbd-2026-12-21' of https://gitlab.com/ebblake/qemu into staging (2026-12-22 07:24:58 +1100)

are available in the Git repository at:

  https://github.com/alistair23/qemu.git tags/pull-riscv-to-apply-20261222

for you to fetch changes up to 3ebfe6033b333b0c118fb7d3658748d1df189fa6:

  target/riscv: fix exception handling for SIREG2-SIREG6 accesses (2026-12-22 10:48:23 +1000)

----------------------------------------------------------------
RISC-V PR for 12

* Honor MSI vector masksin IOMMU
* Use improve performance of vsetivli exits
* Handle SBI console backend failures
* Fix Xilinx AXI DMA and Ethernet
* Add SBI STA register sync and migration support
* Describe only the PLIC contexts that exist
* Add in-kernel irqchips save and restore function support
* Boot the K230 from qemu-machine-images
* Translate MSI addresses through the IOMMU
* Save ELP in MPELP for NMIE=0 exceptions
* Apply pointer masking to SSPUSH/SSPOPCHK
* Report WRS.NTO opcode in tval on illegal instruction
* AIA mode is an uint32_t
* riscv-server-ref refinements
* Make mstatush.MPELP writable
* Change mstatus bits to read-only based on modes
* Fix hideleg write masks
* Raise access fault for Zicbom MMIO-like accesses
* Fix msicfgaddrH in split mode
* Keep cycle overflow deadlines in virtual nanoseconds
* A large collection of Gitlab issue fixes
* Add the RCPU to Tenstorrent Atlantis
* Limit SBI DBCN transfers to 4 KiB
* Only save vmstate_debug when TCG is enabled
* Preserve interrupt-pending state under qtest
* Add SiFive S7-AD CPU model
* Add K230 DWC SSI Standard PIO support
* Reject shadow-stack accesses in Bare mode
* Improve performance of vsetvli
* Generate access fault if sc comparison fails
* Fix WPRI handling in mhpmevent CSRs
* Fix exception handling for SIREG2-SIREG6 accesses

----------------------------------------------------------------
Alistair Francis (2):
      target/riscv: Generate access fault if sc comparison fails
      tests/tcg/riscv64: Add a sc.w and lr.w test case

BillXiang (1):
      hw/intc/aplic: Fix msicfgaddrH in split mode

Chao Liu (2):
      tests/functional/riscv64: boot K230 from qemu-machine-images
      docs/system/riscv: simplify the K230 U-Boot boot flow

Christian S. Lima (2):
      target/riscv: change mstatus bits for read-only if S or U unsupported
      target/riscv: make mstatus.SPELP read-only when S-mode is not present

Daniel Henrique Barboza (35):
      hw/riscv: allow machines to set 'hpm-counters' for riscv-iommu-sys
      hw/riscv: make UART FDT helper consider baud rate
      hw/riscv/server_platform_ref: fix UART baud rate
      hw/riscv/virt.c: fix base baud in serial_mm_init()
      MAINTAINERS: add contact for the RISC-V server-ref machine
      target/riscv: make mstatush.MPELP writable
      target/riscv: fix hideleg write masks
      target/riscv: make pmpcfg R=0|W=1 bit combo reserved
      target/riscv/tcg/op_helper: avoid env_archcpu() to access cbom_blocksize
      target/riscv: do not write SXL < UXL
      target/riscv: avoid amocas.* x0 clobbering
      target/riscv/tcg/csr: filter bits when r/w HVIP(H)
      target/riscv: fix hedeleg writable mask
      target/riscv: clear hgatp bits from write mask
      target/riscv: allow hvip.VSTIP writes when (m|h)envcfg.STCE is set
      target/riscv: allow zicbo insns to run without RVS
      target/riscv: filter out reserved (m|h)envcfg.CBIE value
      target/riscv: sanitize mnstatus.MNPP field
      target/riscv: do not write RVG in misa CSR
      target/riscv: do not clear mstatush after mstatus write
      target/riscv: clear mstatus.MIE if mstatush.MDT is set
      target/riscv/tcg/pmp.c: remove no-op in mseccfg_csr_write()
      target/riscv/tcg: refactor mseccfg_csr_write()
      target/riscv/tcg/csr.c: add mseccfgh CSR
      target/riscv/csr.c: make htinst writable
      target/riscv: do not write hstatus WPRI bits
      target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
      target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
      target/riscv: remove fault_pte_addr from get_physical_address()
      target/riscv: check excp_cause before using env->guest_phys_fault_addr
      target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
      target/riscv/tcg: use 'write_gva' to write mstatus.GVA
      target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode traps
      target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
      target/riscv: accept zfh and zvfh for fli.h

Dmitry Kokorev (2):
      target/riscv: fix WPRI handling in mhpmevent CSRs
      target/riscv: fix exception handling for SIREG2-SIREG6 accesses

Gary Zancanelli (1):
      target/riscv: Add SiFive S7-AD CPU model

Heinrich Schuchardt (1):
      target/riscv/kvm: aia mode is an uint32_t

Jay Chang (6):
      hw/dma/xilinx_axidma: Support 64-bit descriptor addressing in stream processing
      hw/dma/xilinx_axidma: Add 64-bit MMIO access support
      hw/dma/xilinx_axidma: Fix DMASR register handling
      hw/dma/xilinx_axidma: Reset both channels on DMACR_RESET
      hw/dma/xilinx_axidma: Don't start transfer on TAILDESC write when halted
      hw/net/xilinx_axienet: Fix packet double-buffering issue

Kangjie Huang (3):
      hw/ssi: Add Synopsys DWC SSI standard PIO controller
      hw/riscv/k230: Instantiate DWC SSI controllers and route IRQs to PLIC
      hw/riscv/k230: Attach a standard SPI NOR flash

Philippe Mathieu-Daudé (1):
      target/riscv: Keep cycle overflow deadlines in virtual nanoseconds

Portia Stephens (8):
      hw/riscv/atlantis: Update fdt functions to take generic parameters
      hw/riscv/atlantis: Move Ascalon into cluster struct
      hw/riscv/atlantis: Store Ascalon memory in cluster struct
      hw/riscv/atlantis: Create CPU cluster for Atlantis cpus
      target/riscv: Add Tenstorrent Real-time CPU
      hw/riscv/atlantis: Add the RCPU to the Atlantis SoC
      tests/functional/riscv64: Add RCPU to tt-atlantis tests
      docs/atlantis: Update Atlantis documentation to include the RCPU

Ralf Ramsauer (4):
      target/riscv: add riscv_cpu_has_supervisor_mode()
      hw/riscv/virt: only describe PLIC contexts that exist
      hw/riscv/sifive_u: derive PLIC contexts from the harts
      hw/riscv: share the PLIC interrupt cells between boards

Rishab Pradeep (2):
      target/riscv: Factor out pointer-masking address adjustment
      target/riscv: Apply pointer masking to SSPUSH/SSPOPCHK addresses

Tan Chi (1):
      target/riscv/kvm: Translate MSI addresses through the IOMMU

WX Chen (2):
      target/riscv: Use gen_goto_tb() for vsetivli exits
      target/riscv: use gen_goto_tb for vsetvli

Wang Yechao (6):
      target/riscv/kvm: Detect SBI STA extension support
      target/riscv/kvm: Sync SBI STA shmem registers with KVM
      target/riscv: Add SBI STA state to vmstate
      target/riscv: Fix incorrect MMU_USER_IDX value
      include/qemu/bitops: Move BITS_TO_U64S to bitops.h
      target/riscv: Only save vmstate_debug when TCG is enabled

Xuemei Liu (3):
      target/riscv/kvm: create kvm_riscv_aia_access_reg
      hw/intc/riscv_aplic: Add in-kernel aplic save and restore function
      hw/intc/imsic: Add in-kernel imsic save and restore function

Zephyr Li (6):
      hw/riscv/iommu-sys: honor MSI vector masks
      target/riscv/kvm: Handle SBI console backend failures
      target/riscv: save ELP in MPELP for NMIE=0 exceptions
      target/riscv: report WRS.NTO opcode in tval on illegal instruction
      target/riscv/kvm: Limit SBI DBCN transfers to 4 KiB
      target/riscv: Reject shadow-stack accesses in Bare mode

ZhengXiang Qin (1):
      target/riscv: raise access fault for Zicbom MMIO-like accesses

Zixin Wang (2):
      target/riscv: preserve interrupt-pending state under qtest
      tests/qtest: add a RISC-V mip regression test

 MAINTAINERS                                       |   11 +
 docs/system/gdb.rst                               |    2 +
 docs/system/riscv/k230.rst                        |   62 +-
 docs/system/riscv/tt_atlantis.rst                 |   65 +-
 hw/riscv/riscv-iommu.h                            |    4 +
 include/hw/intc/riscv_aplic.h                     |    7 +-
 include/hw/intc/riscv_imsic.h                     |    3 +
 include/hw/riscv/fdt-common.h                     |    4 +
 include/hw/riscv/k230.h                           |    7 +
 include/hw/riscv/tt_atlantis.h                    |   72 +-
 include/hw/riscv/virt.h                           |    2 +
 include/hw/ssi/dwc_ssi.h                          |   80 ++
 include/qemu/bitops.h                             |    1 +
 target/riscv/cpu-qom.h                            |    2 +
 target/riscv/cpu.h                                |    9 +-
 target/riscv/cpu_bits.h                           |   22 +-
 target/riscv/kvm/kvm_riscv.h                      |    2 +
 target/riscv/tcg/csr.h                            |    3 +
 hw/dma/xilinx_axidma.c                            |  249 +++--
 hw/intc/riscv_aplic.c                             |  217 +++-
 hw/intc/riscv_imsic.c                             |  180 +++-
 hw/net/xilinx_axienet.c                           |   12 +
 hw/riscv/aia.c                                    |    6 +-
 hw/riscv/fdt-common.c                             |   37 +-
 hw/riscv/k230.c                                   |  165 ++-
 hw/riscv/riscv-iommu-sys.c                        |   87 +-
 hw/riscv/riscv-iommu.c                            |   12 +
 hw/riscv/server_platform_ref.c                    |    9 +-
 hw/riscv/sifive_u.c                               |   19 +-
 hw/riscv/tt_atlantis.c                            |  574 ++++++++---
 hw/riscv/virt.c                                   |   43 +-
 hw/ssi/dwc_ssi.c                                  | 1108 +++++++++++++++++++++
 migration/vmstate-types.c                         |    3 +-
 target/riscv/cpu.c                                |   93 +-
 target/riscv/kvm/kvm-cpu.c                        |  248 ++++-
 target/riscv/machine.c                            |   20 +-
 target/riscv/tcg/cpu_helper.c                     |  108 +-
 target/riscv/tcg/csr.c                            |  281 +++++-
 target/riscv/tcg/op_helper.c                      |   26 +-
 target/riscv/tcg/pmp.c                            |  101 +-
 target/riscv/tcg/pmu.c                            |   12 +-
 target/riscv/tcg/translate.c                      |   26 +-
 target/riscv/tcg/tt_csr.c                         |   63 ++
 target/riscv/time_helper.c                        |    5 +-
 tests/qtest/iommu-riscv-test.c                    |  469 +++++++++
 tests/qtest/k230-dwc-ssi-test.c                   |  720 +++++++++++++
 tests/qtest/riscv-mip-test.c                      |   71 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc       |   33 +-
 target/riscv/tcg/insn_trans/trans_rvzacas.c.inc   |   15 +-
 target/riscv/tcg/insn_trans/trans_rvzawrs.c.inc   |    2 +
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc     |    6 +-
 target/riscv/tcg/insn_trans/trans_rvzicfiss.c.inc |    8 +-
 hw/riscv/Kconfig                                  |    4 +
 hw/ssi/Kconfig                                    |    5 +
 hw/ssi/meson.build                                |    1 +
 target/riscv/Kconfig                              |    2 +
 target/riscv/tcg/meson.build                      |    1 +
 target/riscv/trace-events                         |    4 +
 tests/functional/riscv64/test_k230.py             |   90 +-
 tests/functional/riscv64/test_server_ref.py       |    3 +
 tests/functional/riscv64/test_tt_atlantis.py      |   36 +-
 tests/qtest/meson.build                           |    4 +-
 tests/tcg/riscv32/system/meson.build              |   37 +
 tests/tcg/riscv32/test-mseccfg-bits-1.S           |   69 ++
 tests/tcg/riscv32/test-mseccfg-bits-2.S           |   56 ++
 tests/tcg/riscv32/test-mseccfg-bits-3.S           |   56 ++
 tests/tcg/riscv32/test-mseccfg-bits-4.S           |   55 +
 tests/tcg/riscv32/test-mstatush-clear.S           |   57 ++
 tests/tcg/riscv32/test-mstatush-mdt-mie.S         |   55 +
 tests/tcg/riscv32/test-mstatush-mpelp.S           |   42 +
 tests/tcg/riscv64/system/meson.build              |  145 +++
 tests/tcg/riscv64/test-amocas-x0.S                |   49 +
 tests/tcg/riscv64/test-fli.S                      |   89 ++
 tests/tcg/riscv64/test-hedeleg-write.S            |   57 ++
 tests/tcg/riscv64/test-hgatp-rw.S                 |   61 ++
 tests/tcg/riscv64/test-hideleg.S                  |   64 ++
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S         |  113 +++
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S          |  129 +++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S       |   84 ++
 tests/tcg/riscv64/test-hstatus-wpri.S             |   53 +
 tests/tcg/riscv64/test-htinst-w.S                 |   54 +
 tests/tcg/riscv64/test-htval-zero-access-fault.S  |  143 +++
 tests/tcg/riscv64/test-hvip-read.S                |   41 +
 tests/tcg/riscv64/test-hvip-vstip.S               |   65 ++
 tests/tcg/riscv64/test-menvcfg-cbie.S             |   82 ++
 tests/tcg/riscv64/test-misa-G.S                   |   51 +
 tests/tcg/riscv64/test-mseccfg-pmm-clear.S        |   63 ++
 tests/tcg/riscv64/test-mseccfg-pmm-reserved.S     |   63 ++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S          |   91 ++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S      |  113 +++
 tests/tcg/riscv64/test-mstatus-mnstatus-mpp.S     |   75 ++
 tests/tcg/riscv64/test-pmpaddr-reserved.S         |   72 ++
 tests/tcg/riscv64/test-pmpcfg-rw-reserved.S       |   96 ++
 tests/tcg/riscv64/test-sc-w-traps.S               |   80 ++
 tests/tcg/riscv64/test-uxl-sxl.S                  |   59 ++
 tests/tcg/riscv64/test-zawrs-stval.S              |   87 ++
 tests/tcg/riscv64/test-zicbo-umode.S              |   98 ++
 tests/tcg/riscv64/test-zicfilp-smrnmi.S           |  117 +++
 98 files changed, 7673 insertions(+), 584 deletions(-)
 create mode 100644 include/hw/ssi/dwc_ssi.h
 create mode 100644 hw/ssi/dwc_ssi.c
 create mode 100644 target/riscv/tcg/tt_csr.c
 create mode 100644 tests/qtest/k230-dwc-ssi-test.c
 create mode 100644 tests/qtest/riscv-mip-test.c
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-1.S
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-2.S
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-3.S
 create mode 100644 tests/tcg/riscv32/test-mseccfg-bits-4.S
 create mode 100644 tests/tcg/riscv32/test-mstatush-clear.S
 create mode 100644 tests/tcg/riscv32/test-mstatush-mdt-mie.S
 create mode 100644 tests/tcg/riscv32/test-mstatush-mpelp.S
 create mode 100644 tests/tcg/riscv64/test-amocas-x0.S
 create mode 100644 tests/tcg/riscv64/test-fli.S
 create mode 100644 tests/tcg/riscv64/test-hedeleg-write.S
 create mode 100644 tests/tcg/riscv64/test-hgatp-rw.S
 create mode 100644 tests/tcg/riscv64/test-hideleg.S
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S
 create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S
 create mode 100644 tests/tcg/riscv64/test-hvip-read.S
 create mode 100644 tests/tcg/riscv64/test-hvip-vstip.S
 create mode 100644 tests/tcg/riscv64/test-menvcfg-cbie.S
 create mode 100644 tests/tcg/riscv64/test-misa-G.S
 create mode 100644 tests/tcg/riscv64/test-mseccfg-pmm-clear.S
 create mode 100644 tests/tcg/riscv64/test-mseccfg-pmm-reserved.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-mnstatus-mpp.S
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S
 create mode 100644 tests/tcg/riscv64/test-pmpcfg-rw-reserved.S
 create mode 100644 tests/tcg/riscv64/test-sc-w-traps.S
 create mode 100644 tests/tcg/riscv64/test-uxl-sxl.S
 create mode 100644 tests/tcg/riscv64/test-zawrs-stval.S
 create mode 100644 tests/tcg/riscv64/test-zicbo-umode.S
 create mode 100644 tests/tcg/riscv64/test-zicfilp-smrnmi.S

