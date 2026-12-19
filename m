Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45549606A331
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fibU3MD5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xerRV-0005uX-6o; Sat, 19 Dec 2026 05:13:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerRG-0005k3-AH; Sat, 19 Dec 2026 05:13:18 -0500
Received: from [115.124.30.130] (helo=out30-130.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerR6-0006CR-0P; Sat, 19 Dec 2026 05:13:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797675171; h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To;
 bh=RfD2rkLQi5ewuhPws78cN2xyvuJNL61AF3qXtJlSwjs=;
 b=fibU3MD5RLUKK4t4KUDCtWyI2h0zdNPk9YTD/LCr6RVeYeDvgZmBv+0KGsldIHJIT9TMa0f1OobLx1VHFzF4DlunW/QEgKpOisruxbmXzVHuwC13K7xCBESnv5UOAlQ0edw1wwcNxSwHcOanhePmgj0vUBM2jISbVh++6+aijxk=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R611e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033071064103;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=10; SR=0;
 TI=SMTPD_---0XHgY9Ze_1797675169; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgY9Ze_1797675169 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 18:12:50 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Subject: [PATCH RFC v2 0/9] RISC-V: Experimental fetch support for 48-bit
 and 64-bit instructions
Date: Sat, 19 Dec 2026 18:12:41 +0800
Message-Id: <20261219-zl-master-v2-0-691207cdf9c6@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJlYJmsC/02OwQ6CMBBEf4Xs2SLFIMWTiYkf4NVw2NatbFLAt
 EhQwr8L6MHjTGbezAiBPFOAQzSCp54Dt80s0k0EpsLmToJvs4Y0SfdSyly8nagxdOSFIm0QKSm
 ynYU5//BkeVhZV7icT1DOpsZAQntsTLVgWmvZMLrtl7HUKg5d61/rg16u5d+Y+hvrpUiETAurM
 kqsUvnRcfMcYnSsUWNs2hrKaZo+xF7wcNEAAAA=
X-Change-ID: 20261117-zl-master-8ebcaae0953f
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-riscv@nongnu.org, Weiwei Li <liwei1518@gmail.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 TANG Tiancheng <lyndra@linux.alibaba.com>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675170; l=4906;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=CKMY7Lyy4riQZd6PM+QD7I8zcYlc56NN04PuBWGwavw=;
 b=WWw3G5eQ+WmPg5mGkXe6PxqIAIbbVbuNn8rUbZi50Yl08HVOWHnDNwIm4Hfmjj0hVPwv5tcX7
 f1whscyNUuHDEOm+r3rNetczIe4oC2knqNs5x3AI+KbPARwb6RQLweZ
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.130 (deferred)
Received-SPF: pass client-ip=115.124.30.130;
 envelope-from=lyndra@linux.alibaba.com;
 helo=out30-130.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU's RISC-V TCG implementation currently supports only 16-bit
compressed instructions and 32-bit instructions. This series adds
experimental support for fetching 48-bit and 64-bit instructions and
for halfword alignment, following Zl draft 65c377a [1].

This work is motivated in part by an AME proposal that encodes operand
datatypes in instructions and is still under evaluation [3]. Larger
immediates and longer-range direct calls are other uses under discussion
[1,2]. This series provides instruction-fetch, alignment and trap-reporting
support for long instructions, without implementing individual instruction
semantics.

The x-zl CPU property is disabled by default and supported only under
TCG. When enabled, the translator and built-in disassembler share the
length rules, and halfword alignment does not require C/Zca. Compressed
decoding remains disabled if C/Zca are disabled. Complete 48/64-bit
encodings still raise illegal-instruction exceptions, and the
disassembler prints "unknown".

For reserved lengths, the translator and disassembler read eight
bytes. If the fourth parcel cannot be fetched, the translator raises
an instruction fetch fault. Otherwise, the illegal-instruction trap
reports the instruction bits up to the width of the trap value CSR.

RV32/RV64 bare-metal tests check instruction fetches across page and PMP
boundaries, trap values, jumps and returns to halfword-aligned
addresses, and rejection of compressed instructions with C/Zca
disabled. The Zl tests and the existing mepc masking test passed
with Capstone enabled and disabled.

[1] https://github.com/riscv/riscv-long-instruction/blob/65c377a665feb29a4848384ad566a9873c5fd423/src/unpriv/zl.adoc
[2] https://github.com/riscv/riscv-isa-manual/pull/3269#issuecomment-5328426143
[3] https://riscv.atlassian.net/wiki/spaces/AMEX/pages/2445836308/2026-11-09+AME+Meeting+Notes

---
Changes in v2:
- Sent the disassembler fix from v1 (1/8) separately:
  https://lore.kernel.org/qemu-devel/20261219-b4-riscv-disas-read-fix-v1-1-6a9381355334@linux.alibaba.com/
- Rename the shared helper to riscv_insn_len() and fix continuation
  line indentation.
- Fetch eight bytes for reserved lengths in both TCG and the
  disassembler. Keep the fetched bits for illegal instruction traps
  instead of clearing them.
- Avoid splitting a TB when the next instruction fits on the page.
  Stop reading ahead at the TB instruction limit to avoid premature
  instruction access faults at PMP boundaries.
- Add separate 48-bit and 64-bit decodetree entries and select
  decoders by instruction length.
- Replace the end-of-RAM tests with PMP tests and check the
  instruction bits reported to S-mode for a reserved length.

Link to v1: https://lore.kernel.org/qemu-devel/20261118-zl-master-v1-0-129f85e0f887@linux.alibaba.com/

---
TANG Tiancheng (9):
      target/riscv: Share instruction length helper
      target/riscv: Prepare Zl instruction alignment
      disas/riscv: Decode Zl instruction lengths
      target/riscv: Limit instruction bits to the trap CSR width
      target/riscv: Avoid premature instruction access faults at PMP boundaries
      target/riscv: Fetch 48-bit and 64-bit instructions
      target/riscv: Add 48-bit and 64-bit decoder dispatch
      target/riscv: Enable experimental Zl fetch support
      tests/tcg/riscv: Check Zl instruction fetches and halfword alignment

 MAINTAINERS                                 |   1 +
 disas/riscv.c                               |  36 +++--
 disas/riscv.h                               |   4 +-
 target/riscv/cpu.c                          |   6 +
 target/riscv/cpu.h                          |  12 +-
 target/riscv/cpu_cfg.h                      |   1 +
 target/riscv/cpu_cfg_fields.h.inc           |   1 +
 target/riscv/insn48.decode                  |   2 +
 target/riscv/insn64.decode                  |   2 +
 target/riscv/insn_length.h                  |  23 +++
 target/riscv/internals.h                    |  10 +-
 target/riscv/meson.build                    |   2 +
 target/riscv/tcg/cpu_helper.c               |   7 +-
 target/riscv/tcg/csr.c                      |   9 +-
 target/riscv/tcg/insn_trans/trans_rvi.c.inc |   8 +-
 target/riscv/tcg/op_helper.c                |  10 +-
 target/riscv/tcg/tcg-cpu.c                  |   2 +-
 target/riscv/tcg/tcg-cpu.h                  |  12 +-
 target/riscv/tcg/translate.c                | 130 +++++++++++-----
 tests/tcg/riscv/test-zl.S                   | 221 ++++++++++++++++++++++++++++
 tests/tcg/riscv32/system/meson.build        |   7 +
 tests/tcg/riscv64/system/meson.build        |   7 +
 22 files changed, 430 insertions(+), 83 deletions(-)
---
base-commit: 14d577f8c9854463f166f37e17fd11a216b26b8b
change-id: 20261117-zl-master-8ebcaae0953f

Best regards,
-- 
TANG Tiancheng <lyndra@linux.alibaba.com>


