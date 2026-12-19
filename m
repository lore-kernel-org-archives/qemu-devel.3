Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1781606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cE8lyln8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xerRX-0005wE-IH; Sat, 19 Dec 2026 05:13:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerRF-0005jz-7v; Sat, 19 Dec 2026 05:13:18 -0500
Received: from [115.124.30.100] (helo=out30-100.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerR6-0006hz-2R; Sat, 19 Dec 2026 05:13:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797675174; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
 bh=5V8BX9noKcjTfsA2IT42PVsKIZs1GrVem2AfM9rIG0I=;
 b=cE8lyln8r1T+jbMiaq7INc+axC1h0oTIeiN1DYKI/s95TRlpDIXbeOXliy3NnxteG+o4ajXxSaWC6kkX6SI42e471t1I1hneir+1HBZKuQmbZ03KVa6EIKH0e51ySgdIQJ1E8l+tB835ZX8Frs89FPTSO1TU8Z6cXuqjDjJ4eXw=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R181e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037026112;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0XHgY9bQ_1797675173; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgY9bQ_1797675173 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 18:12:53 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Date: Sat, 19 Dec 2026 18:12:48 +0800
Subject: [PATCH RFC v2 7/9] target/riscv: Add 48-bit and 64-bit decoder
 dispatch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-zl-master-v2-7-691207cdf9c6@linux.alibaba.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675170; l=7443;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=HtFMM0sIPSGwLWwLY7fveBXXk/wpiho2cwo2EgghXBo=;
 b=cZqwbEQVP9rSMQMvds1+KGMmhowOMFza0E+vZp13QzYvZ5B3kW4hSn3nd8KVcmLoRvpcHHgSg
 4p6rxTRxm1bCYUxISVeoDpgg21P8D1M1qn3lbwRw7EaH/4Xb/otsbfS
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.100 (deferred)
Received-SPF: pass client-ip=115.124.30.100;
 envelope-from=lyndra@linux.alibaba.com;
 helo=out30-100.freemail.mail.aliyun.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dynamic decoder list stores callbacks taking a 32-bit encoding.
Long instructions need callbacks that preserve all 48 or 64 bits.

Store decoder descriptors in the list, with an instruction length and
separate 32-bit and 64-bit callback types. Select entries by length before
calling the matching callback.

Add empty 48-bit and 64-bit decodetree inputs and register their generated
decoders when Zl is enabled.

Signed-off-by: TANG Tiancheng <lyndra@linux.alibaba.com>
---
 target/riscv/cpu.h           |  2 +-
 target/riscv/cpu_cfg.h       |  1 +
 target/riscv/insn48.decode   |  2 ++
 target/riscv/insn64.decode   |  2 ++
 target/riscv/meson.build     |  2 ++
 target/riscv/tcg/tcg-cpu.c   |  2 +-
 target/riscv/tcg/tcg-cpu.h   | 12 +++++++++---
 target/riscv/tcg/translate.c | 34 +++++++++++++++++++++++-----------
 8 files changed, 41 insertions(+), 16 deletions(-)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index d815083364f7b54365bd6075916cd20ce4006d98..e645f9dab5f53e6c16979847d83d8cf7c6fd6f7d 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -592,7 +592,7 @@ struct ArchCPU {
     GHashTable *user_options;
     GHashTable *misa_ext_user_opts;
     GHashTable *multi_ext_user_opts;
-    const GPtrArray *decoders;
+    const GPtrArray *decoders; /* Enabled RISCVDecoder entries. */
 };
 
 typedef struct RISCVCSR RISCVCSR;
diff --git a/target/riscv/cpu_cfg.h b/target/riscv/cpu_cfg.h
index d6db1cfb7cc4828fcb5cc6b4c674ee03148062c5..a35e186c2f1e2909fd31e05d30868c96884430cb 100644
--- a/target/riscv/cpu_cfg.h
+++ b/target/riscv/cpu_cfg.h
@@ -75,5 +75,6 @@ MATERIALISE_EXT_PREDICATE(xtheadmempair)
 MATERIALISE_EXT_PREDICATE(xtheadsync)
 MATERIALISE_EXT_PREDICATE(XVentanaCondOps)
 MATERIALISE_EXT_PREDICATE(xlrbr);
+MATERIALISE_EXT_PREDICATE(zl)
 
 #endif
diff --git a/target/riscv/insn48.decode b/target/riscv/insn48.decode
new file mode 100644
index 0000000000000000000000000000000000000000..6a1917e77157eeadb422ab813c4b123baa6cd584
--- /dev/null
+++ b/target/riscv/insn48.decode
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+# RISC-V 48-bit instructions.
diff --git a/target/riscv/insn64.decode b/target/riscv/insn64.decode
new file mode 100644
index 0000000000000000000000000000000000000000..5f8cbda4d0a1180e2f43e9c9b9196bf6df361ac8
--- /dev/null
+++ b/target/riscv/insn64.decode
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+# RISC-V 64-bit instructions.
diff --git a/target/riscv/meson.build b/target/riscv/meson.build
index da1df1e74e60566e05740e804286aa034c9326e4..d9331d36a02606d99904be7f2d61b58610817ecf 100644
--- a/target/riscv/meson.build
+++ b/target/riscv/meson.build
@@ -2,6 +2,8 @@
 gen = [
   decodetree.process('insn16.decode', extra_args: ['--static-decode=decode_insn16', '--insnwidth=16']),
   decodetree.process('insn32.decode', extra_args: '--static-decode=decode_insn32'),
+  decodetree.process('insn48.decode', extra_args: ['--static-decode=decode_insn48', '--insnwidth=48']),
+  decodetree.process('insn64.decode', extra_args: ['--static-decode=decode_insn64', '--insnwidth=64']),
   decodetree.process('xthead.decode', extra_args: '--static-decode=decode_xthead'),
   decodetree.process('XVentanaCondOps.decode', extra_args: '--static-decode=decode_XVentanaCodeOps'),
   decodetree.process('xmips.decode', extra_args: '--static-decode=decode_xmips'),
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524f1616a8b18a4ce87a46441f8d9a815..35ac9140304c574e9d62b2de7dcd189bdb48980b 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -1264,7 +1264,7 @@ void riscv_tcg_cpu_finalize_dynamic_decoder(RISCVCPU *cpu)
         if (decoder_table[i].guard_func &&
             decoder_table[i].guard_func(&cpu->cfg)) {
             g_ptr_array_add(dynamic_decoders,
-                            (gpointer)decoder_table[i].riscv_cpu_decode_fn);
+                            (gpointer)&decoder_table[i]);
         }
     }
 
diff --git a/target/riscv/tcg/tcg-cpu.h b/target/riscv/tcg/tcg-cpu.h
index a23716a5acf08070b63c3a0123c7dbba317ee5c0..5ec527df735a7e6f7cd4a07bcc2567eb4422aff4 100644
--- a/target/riscv/tcg/tcg-cpu.h
+++ b/target/riscv/tcg/tcg-cpu.h
@@ -30,13 +30,19 @@ extern const TCGCPUOps riscv_tcg_ops;
 
 struct DisasContext;
 struct RISCVCPUConfig;
+typedef bool (*riscv_cpu_decode32_fn)(struct DisasContext *, uint32_t);
+typedef bool (*riscv_cpu_decode64_fn)(struct DisasContext *, uint64_t);
+
 typedef struct RISCVDecoder {
     bool (*guard_func)(const struct RISCVCPUConfig *);
-    bool (*riscv_cpu_decode_fn)(struct DisasContext *, uint32_t);
+    unsigned insn_len; /* Instruction length in bytes. */
+    union {
+        riscv_cpu_decode32_fn decode32;
+        /* Both 48-bit and 64-bit encodings use a uint64_t argument. */
+        riscv_cpu_decode64_fn decode64;
+    };
 } RISCVDecoder;
 
-typedef bool (*riscv_cpu_decode_fn)(struct DisasContext *, uint32_t);
-
 extern const size_t decoder_table_size;
 
 extern const RISCVDecoder decoder_table[];
diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
index 81be16646606946fab3e38d45364eddd0c45e608..1ddf17ab48fb6ab9c0802061f200a6bff71fda06 100644
--- a/target/riscv/tcg/translate.c
+++ b/target/riscv/tcg/translate.c
@@ -1241,15 +1241,20 @@ static uint32_t opcode_at(DisasContextBase *dcbase, target_ulong pc)
 /* Include decoders for factored-out extensions */
 #include "decode-XVentanaCondOps.c.inc"
 
+#include "decode-insn48.c.inc"
+#include "decode-insn64.c.inc"
+
 #define MAX_INSN_LEN  8
 
 const RISCVDecoder decoder_table[] = {
-    { always_true_p, decode_insn32 },
-    { has_xmips_p, decode_xmips},
-    { has_xthead_p, decode_xthead},
-    { has_XVentanaCondOps_p, decode_XVentanaCodeOps},
-    { has_xlrbr_p, decode_xlrbr},
-    { has_xsf_p, decode_xsf },
+    { always_true_p, 4, { .decode32 = decode_insn32 } },
+    { has_xmips_p, 4, { .decode32 = decode_xmips } },
+    { has_xthead_p, 4, { .decode32 = decode_xthead } },
+    { has_XVentanaCondOps_p, 4, { .decode32 = decode_XVentanaCodeOps } },
+    { has_xlrbr_p, 4, { .decode32 = decode_xlrbr } },
+    { has_xsf_p, 4, { .decode32 = decode_xsf } },
+    { has_zl_p, 6, { .decode64 = decode_insn48 } },
+    { has_zl_p, 8, { .decode64 = decode_insn64 } },
 };
 
 const size_t decoder_table_size = ARRAY_SIZE(decoder_table);
@@ -1328,16 +1333,23 @@ static void decode_opc(CPURISCVState *env, DisasContext *ctx)
         }
         break;
     case 4:
+    case 6:
+    case 8:
         for (guint i = 0; i < ctx->decoders->len; ++i) {
-            riscv_cpu_decode_fn func = g_ptr_array_index(ctx->decoders, i);
-            if (func(ctx, (uint32_t)ctx->opcode)) {
+            const RISCVDecoder *decoder = g_ptr_array_index(ctx->decoders, i);
+            bool decoded;
+
+            if (decoder->insn_len != ctx->cur_insn_len) {
+                continue;
+            }
+            decoded = ctx->cur_insn_len == 4 ?
+                      decoder->decode32(ctx, (uint32_t)ctx->opcode) :
+                      decoder->decode64(ctx, ctx->opcode);
+            if (decoded) {
                 return;
             }
         }
         break;
-    case 6:
-    case 8:
-        break;
     default:
         g_assert_not_reached();
     }

-- 
2.43.0


