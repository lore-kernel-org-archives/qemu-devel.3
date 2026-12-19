Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF4D606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=HwIGfWHa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xerRV-0005tM-BM; Sat, 19 Dec 2026 05:13:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerRJ-0005l9-RJ; Sat, 19 Dec 2026 05:13:22 -0500
Received: from [115.124.30.112] (helo=out30-112.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerR6-0006gp-Oq; Sat, 19 Dec 2026 05:13:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797675174; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
 bh=eiASIxRVkwa/f4VkmHEylMEyC+UeDVGxKN1GnZxBgNI=;
 b=HwIGfWHapEox/EqrKHyaWeCDZQVXFT3sLlALs7zTHGvAjhgAA30KX1RNzNFFaIur42nJZ0YTGcDvy1eHtggG5UH3MdUL+4tyzyjMCZa540rK7i9rf4w+U9vO0dYmuZzVKuNCmQ3KWPQIoIN7o9WyyeEkWBVzeYeeapEHXg5jIuU=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R171e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037033178;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0XHgY9bF_1797675173; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgY9bF_1797675173 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 18:12:53 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Date: Sat, 19 Dec 2026 18:12:47 +0800
Subject: [PATCH RFC v2 6/9] target/riscv: Fetch 48-bit and 64-bit instructions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-zl-master-v2-6-691207cdf9c6@linux.alibaba.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675170; l=7437;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=TLL59XbXtKtRT8v1H2HpaExVZgLrsRSNOffM3JJ2qbA=;
 b=9ziH+MLcYcri4U/Kaw6jGwvpgjl1arqoJUqxWdp0iPJVv1Ga7rG4EkexrnPi5Rnrq6xXvqUMA
 FXnh7q9sqw8Awl8Qg5FmVQ1hCLS72V1iEZH3ileVTNWGNs4xnxp9OUt
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.112 (deferred)
Received-SPF: pass client-ip=115.124.30.112;
 envelope-from=lyndra@linux.alibaba.com;
 helo=out30-112.freemail.mail.aliyun.com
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
X-Spam-Status: No, score=-31.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Preserve the existing aligned word fetch and halfword fetch sequence.
When Zl is enabled, use parcels A and C to select a six- or eight-byte
fetch. Keep all fetched bits in ctx->opcode for reporting through
env->bins.

Fetch parcel D even for reserved lengths so that the complete
instruction bits are available for illegal instruction reporting.
If fetching parcel D fails, the instruction fetch fault takes
precedence over the illegal instruction exception.

Near a page end, use the next instruction's length to decide whether it
must start a new TB. If six bytes remain for a long encoding, read parcel C
within the page to distinguish six and eight bytes.

Link: https://github.com/riscv/riscv-long-instruction/blob/65c377a665feb29a4848384ad566a9873c5fd423/src/unpriv/zl.adoc

Signed-off-by: TANG Tiancheng <lyndra@linux.alibaba.com>
---
 target/riscv/tcg/translate.c | 95 ++++++++++++++++++++++++++++++++------------
 1 file changed, 69 insertions(+), 26 deletions(-)

diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
index 1c63ef5ef1c56ecf00fd763d706d402240a656e5..81be16646606946fab3e38d45364eddd0c45e608 100644
--- a/target/riscv/tcg/translate.c
+++ b/target/riscv/tcg/translate.c
@@ -30,6 +30,7 @@
 #include "semihosting/semihost.h"
 
 #include "internals.h"
+#include "insn_length.h"
 
 #define HELPER_H "helper.h"
 #include "exec/helper-info.c.inc"
@@ -64,7 +65,7 @@ typedef struct DisasContext {
     RISCVMXL xl;
     RISCVMXL address_xl;
     uint32_t misa_ext;
-    uint32_t opcode;
+    uint64_t opcode;
     RISCVExtStatus mstatus_fs;
     RISCVExtStatus mstatus_vs;
     uint32_t mem_idx;
@@ -1240,8 +1241,7 @@ static uint32_t opcode_at(DisasContextBase *dcbase, target_ulong pc)
 /* Include decoders for factored-out extensions */
 #include "decode-XVentanaCondOps.c.inc"
 
-/* The specification allows for longer insns, but not supported by qemu. */
-#define MAX_INSN_LEN  4
+#define MAX_INSN_LEN  8
 
 const RISCVDecoder decoder_table[] = {
     { always_true_p, decode_insn32 },
@@ -1254,12 +1254,11 @@ const RISCVDecoder decoder_table[] = {
 
 const size_t decoder_table_size = ARRAY_SIZE(decoder_table);
 
-static void decode_opc(CPURISCVState *env, DisasContext *ctx)
+static void fetch_insn(CPURISCVState *env, DisasContext *ctx)
 {
-    uint32_t opcode;
+    uint64_t opcode;
     bool pc_is_4byte_align = ((ctx->base.pc_next % 4) == 0);
 
-    ctx->virt_inst_excp = false;
     if (pc_is_4byte_align) {
         /*
          * Load 4 bytes at once to make instruction fetch atomically.
@@ -1276,40 +1275,71 @@ static void decode_opc(CPURISCVState *env, DisasContext *ctx)
          * For unaligned pc, instruction preload may trigger additional
          * page fault so we only load 2 bytes here.
          */
-        opcode = (uint32_t) translator_lduw_end(env, &ctx->base,
-                                                ctx->base.pc_next,
-                                                MO_LE);
+        opcode = translator_lduw_end(env, &ctx->base, ctx->base.pc_next, MO_LE);
     }
-    ctx->ol = ctx->xl;
 
     ctx->cur_insn_len = riscv_insn_len((uint16_t)opcode);
     /* Check for compressed insn */
     if (ctx->cur_insn_len == 2) {
         ctx->opcode = (uint16_t)opcode;
+        return;
+    }
+
+    if (!pc_is_4byte_align) {
+        /* Load last 2 bytes of instruction here */
+        opcode = deposit64(opcode, 16, 16,
+                           translator_lduw_end(env, &ctx->base,
+                                               ctx->base.pc_next + 2, MO_LE));
+    }
+    ctx->opcode = opcode;
+
+    if (ctx->cfg_ptr->ext_zl && riscv_insn_is_long(opcode)) {
+        uint16_t third_parcel =
+            translator_lduw_end(env, &ctx->base, ctx->base.pc_next + 4, MO_LE);
+        unsigned len = riscv_zl_insn_length(third_parcel);
+
+        ctx->opcode = deposit64(ctx->opcode, 32, 16, third_parcel);
+        if (len == 8) {
+            uint16_t fourth_parcel =
+                translator_lduw_end(env, &ctx->base, ctx->base.pc_next + 6,
+                                    MO_LE);
+
+            ctx->opcode = deposit64(ctx->opcode, 48, 16, fourth_parcel);
+        }
+        ctx->cur_insn_len = len;
+    }
+}
+
+static void decode_opc(CPURISCVState *env, DisasContext *ctx)
+{
+    ctx->virt_inst_excp = false;
+    ctx->ol = ctx->xl;
+    fetch_insn(env, ctx);
+
+    switch (ctx->cur_insn_len) {
+    case 2:
         /*
          * The Zca extension is added as way to refer to instructions in the C
-         * extension that do not include the floating-point loads and stores
+         * extension that do not include the floating-point loads and stores.
          */
         if ((has_ext(ctx, RVC) || ctx->cfg_ptr->ext_zca) &&
-            decode_insn16(ctx, opcode)) {
+            decode_insn16(ctx, (uint16_t)ctx->opcode)) {
             return;
         }
-    } else {
-        if (!pc_is_4byte_align) {
-            /* Load last 2 bytes of instruction here */
-            opcode = deposit32(opcode, 16, 16,
-                               translator_lduw_end(env, &ctx->base,
-                                                   ctx->base.pc_next + 2,
-                                                   MO_LE));
-        }
-        ctx->opcode = opcode;
-
+        break;
+    case 4:
         for (guint i = 0; i < ctx->decoders->len; ++i) {
             riscv_cpu_decode_fn func = g_ptr_array_index(ctx->decoders, i);
-            if (func(ctx, opcode)) {
+            if (func(ctx, (uint32_t)ctx->opcode)) {
                 return;
             }
         }
+        break;
+    case 6:
+    case 8:
+        break;
+    default:
+        g_assert_not_reached();
     }
 
     gen_exception_illegal(ctx);
@@ -1419,14 +1449,27 @@ static void riscv_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
             ctx->base.is_jmp = DISAS_TOO_MANY;
         } else {
             unsigned page_ofs = ctx->base.pc_next & ~TARGET_PAGE_MASK;
+            unsigned max_len = ctx->cfg_ptr->ext_zl ? MAX_INSN_LEN : 4;
 
-            if (page_ofs > TARGET_PAGE_SIZE - MAX_INSN_LEN) {
+            if (page_ofs > TARGET_PAGE_SIZE - max_len) {
                 uint16_t next_insn =
                     translator_lduw_end(env, &ctx->base, ctx->base.pc_next,
                                         MO_LE);
-                int len = riscv_insn_len(next_insn);
+                int len = ctx->cfg_ptr->ext_zl &&
+                          riscv_insn_is_long(next_insn) ? MAX_INSN_LEN :
+                          riscv_insn_len(next_insn);
+
+                if (len == MAX_INSN_LEN &&
+                    page_ofs == TARGET_PAGE_SIZE - 6) {
+                    uint16_t third_parcel =
+                        translator_lduw_end(env, &ctx->base,
+                                            ctx->base.pc_next + 4, MO_LE);
+
+                    len = riscv_zl_insn_length(third_parcel);
+                }
 
-                if (!translator_is_same_page(&ctx->base, ctx->base.pc_next + len - 1)) {
+                if (!translator_is_same_page(&ctx->base,
+                                             ctx->base.pc_next + len - 1)) {
                     ctx->base.is_jmp = DISAS_TOO_MANY;
                 }
             }

-- 
2.43.0


