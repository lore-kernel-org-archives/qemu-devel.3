Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4919F606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tdVoAVB6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xerRP-0005mJ-Iq; Sat, 19 Dec 2026 05:13:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerRB-0005jE-Mj; Sat, 19 Dec 2026 05:13:14 -0500
Received: from [115.124.30.119] (helo=out30-119.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerR6-0006Yn-5T; Sat, 19 Dec 2026 05:13:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797675173; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
 bh=HstUHAd4/knhd5JmtK1dSDMQRVsrTNd1d3rJgmMerPs=;
 b=tdVoAVB6gr8Grx+y8sUYy+/1Kg0Rt9P1Bh/xGkFFfBcgO36DbSW3HjD5b0K9jfSg4CJVCnSTrRmWKIwW3N3jgF9lPsOZYWmExuIDXvLB4TUwOgVj2Zm1Pan2eZQz8FHURZykvorYty4j7cW0Ij/9y5TB7+5dAEjYou9AJLEaksY=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R111e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037026112;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0XHgY9aJ_1797675170; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgY9aJ_1797675170 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 18:12:50 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Date: Sat, 19 Dec 2026 18:12:42 +0800
Subject: [PATCH RFC v2 1/9] target/riscv: Share instruction length helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-zl-master-v2-1-691207cdf9c6@linux.alibaba.com>
References: <20261219-zl-master-v2-0-691207cdf9c6@linux.alibaba.com>
In-Reply-To: <20261219-zl-master-v2-0-691207cdf9c6@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-riscv@nongnu.org, Weiwei Li <liwei1518@gmail.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 TANG Tiancheng <lyndra@linux.alibaba.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675170; l=4536;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=APwEOPSNhlpyEUZUpQoQRMPMJIpadGBoFdmZ+oWWSi4=;
 b=ZwFvu/ukPxNfOg+AefEEOlinGPbm28tH+k9hw55Fi7sVSqpS0d5LOHBeq7iscii2NdvD7tEl4
 A+q91gEvtukBlwwR6RcoQzfLzVahtz1q4WxofK9X9uIQ8kjoTCLvR7I
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.119 (deferred)
Received-SPF: pass client-ip=115.124.30.119;
 envelope-from=lyndra@linux.alibaba.com;
 helo=out30-119.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The translator and built-in disassembler duplicate the 16/32-bit length
rule. Move it into a shared header.

Signed-off-by: TANG Tiancheng <lyndra@linux.alibaba.com>
---
 disas/riscv.c                |  9 ++-------
 target/riscv/insn_length.h   | 12 ++++++++++++
 target/riscv/internals.h     |  6 +-----
 target/riscv/tcg/csr.c       |  2 +-
 target/riscv/tcg/translate.c |  4 ++--
 5 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/disas/riscv.c b/disas/riscv.c
index ca0d6e90b37321e8c2b7ec07f3ae51f0797585cc..5d65505deaa14bfd25887bddeff0098687b6621f 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -21,6 +21,7 @@
 #include "qemu/bitops.h"
 #include "disas/dis-asm.h"
 #include "target/riscv/cpu_cfg.h"
+#include "target/riscv/insn_length.h"
 #include "disas/riscv.h"
 
 /* Vendor extensions */
@@ -3170,12 +3171,6 @@ static bool check_constraints(rv_decode *dec, const rvc_constraint *c)
     return true;
 }
 
-/* Same as insn_len() from target/riscv/internals.h */
-static size_t inst_length(rv_inst inst)
-{
-    return (inst & 3) == 3 ? 4 : 2;
-}
-
 /* format instruction */
 
 static GString *format_inst(size_t tab, rv_decode *dec,
@@ -3519,7 +3514,7 @@ print_insn_riscv(bfd_vma memaddr, struct disassemble_info *info, rv_isa isa)
         }
         inst |= ((rv_inst) bfd_getl16(packet)) << (8 * n);
         if (n == 0) {
-            len = inst_length(inst);
+            len = riscv_insn_len(inst);
         }
     }
 
diff --git a/target/riscv/insn_length.h b/target/riscv/insn_length.h
new file mode 100644
index 0000000000000000000000000000000000000000..3b0b6e74b20804a50431d7b4db9487a3bb4c33a7
--- /dev/null
+++ b/target/riscv/insn_length.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* RISC-V instruction length classification. */
+
+#ifndef TARGET_RISCV_INSN_LENGTH_H
+#define TARGET_RISCV_INSN_LENGTH_H
+
+static inline int riscv_insn_len(uint16_t first_word)
+{
+    return (first_word & 3) == 3 ? 4 : 2;
+}
+
+#endif
diff --git a/target/riscv/internals.h b/target/riscv/internals.h
index 5466879a4aa541db8d6753c7e1eec8f3128a99c8..2d48abeef5dea2cb9d0e97852495fed75d670ae1 100644
--- a/target/riscv/internals.h
+++ b/target/riscv/internals.h
@@ -23,6 +23,7 @@
 #include "hw/core/registerfields.h"
 #include "fpu/softfloat-types.h"
 #include "target/riscv/cpu_bits.h"
+#include "target/riscv/insn_length.h"
 
 /*
  * The current MMU Modes are:
@@ -259,11 +260,6 @@ static inline target_ulong adjust_addr_virt(CPURISCVState *env,
     return adjust_addr_body(env, addr, true);
 }
 
-static inline int insn_len(uint16_t first_word)
-{
-    return (first_word & 3) == 3 ? 4 : 2;
-}
-
 int riscv_monitor_get_register_legacy(CPUState *cs, const char *name,
                                       int64_t *pval);
 
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index af444e3e6f32f5d0b6cc86eeb530705a8bcad0e6..3a7c1e054ee24df3224f33179f8c7e62270f431b 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2213,7 +2213,7 @@ static target_ulong get_next_pc(CPURISCVState *env, uintptr_t ra)
     }
 
     /* Within unwind data, [0] is pc and [1] is the opcode. */
-    return data[0] + insn_len(data[1]);
+    return data[0] + riscv_insn_len(data[1]);
 }
 
 static RISCVException write_misa(CPURISCVState *env, int csrno,
diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
index 79b0f444efbd954c48c14812b0f566ace7830245..3472a70ca0a486e1bbe7d7bdbacd7c88f651e63d 100644
--- a/target/riscv/tcg/translate.c
+++ b/target/riscv/tcg/translate.c
@@ -1284,7 +1284,7 @@ static void decode_opc(CPURISCVState *env, DisasContext *ctx)
     }
     ctx->ol = ctx->xl;
 
-    ctx->cur_insn_len = insn_len((uint16_t)opcode);
+    ctx->cur_insn_len = riscv_insn_len((uint16_t)opcode);
     /* Check for compressed insn */
     if (ctx->cur_insn_len == 2) {
         ctx->opcode = (uint16_t)opcode;
@@ -1425,7 +1425,7 @@ static void riscv_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
                 uint16_t next_insn =
                     translator_lduw_end(env, &ctx->base, ctx->base.pc_next,
                                         MO_LE);
-                int len = insn_len(next_insn);
+                int len = riscv_insn_len(next_insn);
 
                 if (!translator_is_same_page(&ctx->base, ctx->base.pc_next + len - 1)) {
                     ctx->base.is_jmp = DISAS_TOO_MANY;

-- 
2.43.0


