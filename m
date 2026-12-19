Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37DE606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=h/C1KX7x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xerRW-0005vs-W4; Sat, 19 Dec 2026 05:13:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerRF-0005k1-CH; Sat, 19 Dec 2026 05:13:18 -0500
Received: from [115.124.30.131] (helo=out30-131.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerR6-0006UO-Tx; Sat, 19 Dec 2026 05:13:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797675173; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
 bh=kckvB8qxELnGqUsQj/VEm4GUsyiLRT7UoLgAWV86IaQ=;
 b=h/C1KX7xNKv/+D6R7lRHzu5v2inaikPaghiyIgbaeBD6DbPVr9jg1zUbABrYgsO2zmV2nYw1NvkOcCaiDoQMnn+qOsRQHI6wQ5mGk88+wSJYSWOJdDoKusBAl30mqDDgELGNBhjLLLLK8cVUfyvH9wiexO29fhU4O0yClPDpcPU=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R141e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037009110;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=9; SR=0;
 TI=SMTPD_---0XHgY9aS_1797675171; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgY9aS_1797675171 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 18:12:51 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Date: Sat, 19 Dec 2026 18:12:43 +0800
Subject: [PATCH RFC v2 2/9] target/riscv: Prepare Zl instruction alignment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-zl-master-v2-2-691207cdf9c6@linux.alibaba.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675170; l=7424;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=JcojPWJyJ8is7jbnYxqhcA7bh0bQL9rFRW2Jl10dOJc=;
 b=7m3ZpxKAW86rYGzPutm70bJkoFCBvMSGcVIuUqNqpHYW/AIdPRU6Fpzrl5aqOX9xB6Kp01s7V
 4RzhNR8NU8VDkLjPn5puNuJYSJus4MCUigNc1P7m99GLTZVedrzP2y8
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.131 (deferred)
Received-SPF: pass client-ip=115.124.30.131;
 envelope-from=lyndra@linux.alibaba.com;
 helo=out30-131.freemail.mail.aliyun.com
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zl requires IALIGN=16 even when compressed instructions are disabled.
Add an internal ext_zl flag and apply it to jumps, EPC/DPC masking, trap
returns and misa.C writes. Keep compressed instruction decoding under
its existing extension checks.

Signed-off-by: TANG Tiancheng <lyndra@linux.alibaba.com>
---
 target/riscv/cpu.h                          | 10 +++++++---
 target/riscv/cpu_cfg_fields.h.inc           |  1 +
 target/riscv/internals.h                    |  4 ++--
 target/riscv/tcg/csr.c                      |  7 +++++--
 target/riscv/tcg/insn_trans/trans_rvi.c.inc |  8 ++------
 target/riscv/tcg/op_helper.c                | 10 ++++------
 target/riscv/tcg/translate.c                |  4 +---
 7 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 49a1186bdbb2b9b56f3d9ad1e8ba18ae2010c7cb..d815083364f7b54365bd6075916cd20ce4006d98 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -921,10 +921,14 @@ bool riscv_cpu_eff_priv(CPURISCVState *env, privilege_mode_t *priv, bool *virt)
     return mode_modified;
 }
 
-static inline bool riscv_cpu_allow_16bit_insn(const RISCVCPUConfig *cfg,
-                                              uint32_t priv_ver,
-                                              uint32_t misa_ext)
+/* Instruction alignment is independent of compressed instruction decoding. */
+static inline bool riscv_cpu_ialign16(const RISCVCPUConfig *cfg,
+                                      uint32_t priv_ver, uint32_t misa_ext)
 {
+    if (cfg->ext_zl) {
+        return true;
+    }
+
     /* In priv spec version 1.12 or newer, C always implies Zca */
     if (priv_ver >= PRIV_VERSION_1_12_0) {
         return cfg->ext_zca;
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 85fc3ad8bb8ca059b4c391afde2ab14c95018145..30a8d21b7553b7d22b1ca2647dc00789330657f5 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -30,6 +30,7 @@ BOOL_FIELD(ext_zks)
 BOOL_FIELD(ext_zksed)
 BOOL_FIELD(ext_zksh)
 BOOL_FIELD(ext_zkt)
+BOOL_FIELD(ext_zl)
 BOOL_FIELD(ext_zifencei)
 BOOL_FIELD(ext_zicntr)
 BOOL_FIELD(ext_zicsr)
diff --git a/target/riscv/internals.h b/target/riscv/internals.h
index 2d48abeef5dea2cb9d0e97852495fed75d670ae1..4e11888b03e0dcb050426892e1758d733273bf99 100644
--- a/target/riscv/internals.h
+++ b/target/riscv/internals.h
@@ -191,9 +191,9 @@ static inline target_ulong get_xepc_mask(CPURISCVState *env)
 
     /*
      * When IALIGN=32, both low bits must be zero.
-     * When IALIGN=16 (has C or Zc* extensions), only bit 0 must be zero.
+     * When IALIGN=16 (C, Zc* or Zl fetch), only bit 0 must be zero.
      */
-    if (riscv_has_ext(env, RVC) || cpu->cfg.ext_zca ||
+    if (cpu->cfg.ext_zl || riscv_has_ext(env, RVC) || cpu->cfg.ext_zca ||
         cpu->cfg.ext_zcb || cpu->cfg.ext_zcd || cpu->cfg.ext_zce ||
         cpu->cfg.ext_zcf || cpu->cfg.ext_zcmp || cpu->cfg.ext_zcmt) {
         return ~(target_ulong)1;
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 3a7c1e054ee24df3224f33179f8c7e62270f431b..c902a2fbe741807afc2f071c0c88df30393d4fb8 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2231,8 +2231,11 @@ static RISCVException write_misa(CPURISCVState *env, int csrno,
     /* Mask extensions that are not supported by this hart */
     val &= env->misa_ext_mask;
 
-    /* drop write if RVC is cleared and next instruction is not aligned */
-    if ((env->misa_ext & RVC) && !(val & RVC) &&
+    /*
+     * Ignore writes that clear C if the next instruction is not 4-byte aligned.
+     * With Zl, IALIGN remains 16 and the write need not be suppressed.
+     */
+    if (!cpu->cfg.ext_zl && (env->misa_ext & RVC) && !(val & RVC) &&
          (get_next_pc(env, ra) & 3) != 0) {
         qemu_log_mask(LOG_GUEST_ERROR, "Unable to write MISA ext value "
                       "0x%x, MISA.C disable failed\n", env->misa_ext);
diff --git a/target/riscv/tcg/insn_trans/trans_rvi.c.inc b/target/riscv/tcg/insn_trans/trans_rvi.c.inc
index 4784ea1607e74eb5b0076425a732b5d3817b3482..ba5e274da3b778d564930386471387a36ddd63ce 100644
--- a/target/riscv/tcg/insn_trans/trans_rvi.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvi.c.inc
@@ -151,9 +151,7 @@ static bool trans_jalr(DisasContext *ctx, arg_jalr *a)
         tcg_gen_ext32s_tl(target_pc, target_pc);
     }
 
-    if (!riscv_cpu_allow_16bit_insn(ctx->cfg_ptr,
-                                    ctx->priv_ver,
-                                    ctx->misa_ext)) {
+    if (!riscv_cpu_ialign16(ctx->cfg_ptr, ctx->priv_ver, ctx->misa_ext)) {
         TCGv t0 = tcg_temp_new();
 
         misaligned = gen_new_label();
@@ -302,9 +300,7 @@ static bool gen_branch(DisasContext *ctx, arg_b *a, TCGCond cond)
 
     gen_set_label(l); /* branch taken */
 
-    if (!riscv_cpu_allow_16bit_insn(ctx->cfg_ptr,
-                                    ctx->priv_ver,
-                                    ctx->misa_ext) &&
+    if (!riscv_cpu_ialign16(ctx->cfg_ptr, ctx->priv_ver, ctx->misa_ext) &&
         (a->imm & 0x3)) {
         /* misaligned */
         TCGv target_pc = tcg_temp_new();
diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b9006c7667acfda4865ca59fbb970d5d..c7eb62fcac72a3781418b89c2392ac893ab5509a 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -318,9 +318,8 @@ target_ulong HELPER(sret)(CPURISCVState *env)
     }
 
     target_ulong retpc = env->sepc & get_xepc_mask(env);
-    if (!riscv_cpu_allow_16bit_insn(&env_archcpu(env)->cfg,
-                                    env->priv_ver,
-                                    env->misa_ext) && (retpc & 0x3)) {
+    if (!riscv_cpu_ialign16(&env_archcpu(env)->cfg, env->priv_ver,
+                            env->misa_ext) && (retpc & 0x3)) {
         riscv_raise_exception(env, RISCV_EXCP_INST_ADDR_MIS, GETPC());
     }
 
@@ -395,9 +394,8 @@ static void check_ret_from_m_mode(CPURISCVState *env, target_ulong retpc,
         riscv_raise_exception(env, RISCV_EXCP_ILLEGAL_INST, ra);
     }
 
-    if (!riscv_cpu_allow_16bit_insn(&env_archcpu(env)->cfg,
-                                    env->priv_ver,
-                                    env->misa_ext) && (retpc & 0x3)) {
+    if (!riscv_cpu_ialign16(&env_archcpu(env)->cfg, env->priv_ver,
+                            env->misa_ext) && (retpc & 0x3)) {
         riscv_raise_exception(env, RISCV_EXCP_INST_ADDR_MIS, ra);
     }
 
diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
index 3472a70ca0a486e1bbe7d7bdbacd7c88f651e63d..d018f2f2625db906cde5a2461b79fca446de0a40 100644
--- a/target/riscv/tcg/translate.c
+++ b/target/riscv/tcg/translate.c
@@ -630,9 +630,7 @@ static void gen_jal(DisasContext *ctx, int rd, target_ulong imm)
     TCGv succ_pc = dest_gpr(ctx, rd);
 
     /* check misaligned: */
-    if (!riscv_cpu_allow_16bit_insn(ctx->cfg_ptr,
-                                    ctx->priv_ver,
-                                    ctx->misa_ext)) {
+    if (!riscv_cpu_ialign16(ctx->cfg_ptr, ctx->priv_ver, ctx->misa_ext)) {
         if ((imm & 0x3) != 0) {
             TCGv target_pc = tcg_temp_new();
             gen_pc_plus_diff(target_pc, ctx, imm);

-- 
2.43.0


