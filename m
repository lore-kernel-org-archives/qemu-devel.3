Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF59606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ez+/c24o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYg-00011h-Re; Thu, 10 Dec 2026 07:47:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXD-0000Wl-5t
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:19 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX7-0001eA-D2
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:06 -0500
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6bc48670259so2633022a12.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906759; x=1797511559; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ERxGPE0tAsUkS/l0SAJi/nKxfcSm1/J8Uxag6D71ER0=;
 b=Ez+/c24o7ZzKBJDjgmd5TYFKJflAlIrBQcpz1u6U2K4B72Chvf6HZEwj73S8BdC1Kx
 HVCen2n2tWpZ8p6Mw+mRYDGTXOqz5gAAueDU5WDdqV1Hyr+xXgGLZDwALqHQDQSjvZcA
 fhqL1/1fDByfTHQq1TDS3SHnGrKzuE389uiT2smu2MxmJkZNuXbgF8gD3M+4y5EjoDr9
 rwR/6Khp9Mk1YweisOHrlNUU4kuUng4wIV4qPqr4oBZMnJgS6NlAi0st1hZCZwrKetTM
 cfJekvgiaOcJC83VheUWEjrhdaV3Kpydw9arX+igY9bme+cFZcHwGI0XkDoxmhXZUpgg
 mJ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906759; x=1797511559;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ERxGPE0tAsUkS/l0SAJi/nKxfcSm1/J8Uxag6D71ER0=;
 b=1vptI3X5kw2adNoQjljAKubyUipvmHMdq0ujeSiA2aS+hgdlhhJ7PVRRL3LO08CMd6
 iPRhjU4NOi4fj/DeNboPfCTC0lrWhLEUKl5upRemYOCgHadm9XYAENG3EZHrWs7Xs2l5
 1R0qzBGAWZ8gJKrKfJc/oz7m/UAEqkbawWgTcdlFx3J+mQ4ot/Q2arFmJYl4aGIIvUyK
 JnwzENFPq9Dtpxj4zbezXW2w1Jp2kF95jVv6lXuwIb7nDaju4NuJAKH8Skytc1p9ioeK
 jxrXGV6XtG9+e4YgbCvyZ4mVmR0DCp/cR2N9gh+yzjeqgQksGc+n9Gl5UBFN+oAgCKXv
 d4Hg==
X-Gm-Message-State: AB4q+uEVCnaDdfLckeyPZ9yq1HOlnJXqgAHEviFFfsqH5Zw4EbigxElB
 EXas1hbFmau0og7B7bhm+qCP72OuJpOHoNIKrU9s7vVYmw7GTJZuwB6y/0xDwgAJWK9UeqXRtGQ
 sQC2qX+I=
X-Gm-Gg: AZFdTZcL6V7+/zT+7BojhsdiDE3Iyr+OjIokn/eeU8aI8V00jyBZr0kbetYR1iDXOgI
 yupA/UlVv9Lpa3+mjpzukun/zK6CRNDjY6he2552Fy5W53LQMYhgeiMnOZBOtf+M/9iDRKNt6IE
 anyTQU1/KIGA2P3pyFWjKldM2dHvWlfzpITTiEVhGproIUhjEyHXbiVwcIcDapXg1qc+mMTLEpR
 GFEwasRTD4OB7rlVQFUGPSxQVjoCkw3ewE3K83jw+BEoB8XOz2OIWp8d+Us/s0PnYONeWLDERzR
 +J8mNK+zCZtkZsta8MIWMKLXMh2687BPKwN6/tC7AWX++EIVMKTcZe9SPs38ZN2YPCqaQXpBZqD
 7srzjPM+dSlQ5bHFPw2dnqwwGECQcVwF6IsICGDypSfnC1NXLdRyvzVq7cQCWPkEFq5KJswhhqd
 nufOceIGdRfq0YTRXe1AcjG1LFbDG+INmf1PSJh869RnXz/0RiLMELw+PWkY89Nvai5wqqpg9cs
 nHpQvRASZyrVfwyRLg9U9pY7wLvkg8cNFEDup0/RRYnU8o5Nw098M0aU/259oMHkD6Qg+02XqPX
 BK07b8V46RB21Wustn0P7AZOFEsEc7ysGfmhUs3r3GnazAkpWvZillYaEny84RR4we+Wx8p1qXz
 6qVzB7Z0xgDFpj+X7BL3bvaBBA4I0Jfop6AWMyQuWvAys
X-Received: by 2002:a05:6402:1d4b:b0:6bc:df72:a4c3 with SMTP id
 4fb4d7f45d1cf-6be65fcee44mr3436708a12.43.1796906758946; 
 Thu, 10 Dec 2026 04:45:58 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:58 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 08/10] target/arm: translate: BTI implementation
Date: Thu, 10 Dec 2026 13:45:43 +0100
Message-ID: <20261210124545.79727-9-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52a.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following the btype design for Armv8-A here, with the nuance that
we don't have to track per page.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate.c | 120 +++++++++++++++++++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index aa1723d350..a945a46a84 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -261,6 +261,45 @@ static int64_t jmp_diff(DisasContext *s, int64_t diff)
     return diff + (s->thumb ? 4 : 8);
 }
 
+static void set_btype_raw(int val)
+{
+    tcg_gen_st_i32(tcg_constant_i32(val), tcg_env,
+                   offsetof(CPUARMState, btype));
+}
+
+static void set_btype(DisasContext *s)
+{
+    if (!arm_dc_feature(s, ARM_FEATURE_M)) {
+        return;
+    }
+
+    if (dc_isar_feature(aa32_m_pacbti, s)) {
+        set_btype_raw(1);
+        DP_TBFLAG_M32(s->tbflags, B, 1);
+        s->btype_set = true;
+        if (s->condexec_mask) {
+            s->tbflags_invalid = 1;
+        }
+    }
+}
+
+static void reset_btype(DisasContext *s)
+{
+    if (!arm_dc_feature(s, ARM_FEATURE_M)) {
+        return;
+    }
+
+    if (dc_isar_feature(aa32_m_pacbti, s)) {
+        if (EX_TBFLAG_M32(s->tbflags, B) != 0) {
+            set_btype_raw(0);
+            DP_TBFLAG_M32(s->tbflags, B, 0);
+            if (s->condexec_mask) {
+                s->tbflags_invalid = 1;
+            }
+        }
+    }
+}
+
 static void gen_pc_plus_diff(DisasContext *s, TCGv_i32 var, int64_t diff)
 {
     assert(s->pc_save != -1);
@@ -3564,6 +3603,8 @@ static bool trans_BLX_r(DisasContext *s, arg_BLX_r *a)
     if (!ENABLE_ARCH_5) {
         return false;
     }
+
+    set_btype(s);
     tmp = load_reg(s, a->rm);
     gen_pc_plus_diff(s, cpu_R[14], curr_insn_len(s) | s->thumb);
     gen_bx(s, tmp);
@@ -3581,6 +3622,7 @@ static bool trans_BXNS(DisasContext *s, arg_BXNS *a)
     if (!s->v8m_secure || IS_USER_ONLY) {
         unallocated_encoding(s);
     } else {
+        set_btype(s);
         gen_bxns(s, a->rm);
     }
     return true;
@@ -3591,6 +3633,7 @@ static bool trans_BLXNS(DisasContext *s, arg_BLXNS *a)
     if (!s->v8m_secure || IS_USER_ONLY) {
         unallocated_encoding(s);
     } else {
+        set_btype(s);
         gen_blxns(s, a->rm);
     }
     return true;
@@ -3650,6 +3693,8 @@ static bool trans_BKPT(DisasContext *s, arg_BKPT *a)
     } else {
         gen_exception_bkpt_insn(s, syn_aa32_bkpt(a->imm, curr_insn_len(s) == 2));
     }
+    /* BKPT doesn't clear BTI */
+    s->btype_set = 1;
     return true;
 }
 
@@ -3699,6 +3744,7 @@ static bool trans_SG(DisasContext *s, arg_SG *a)
      * in must match the current CPU state, because otherwise
      * get_phys_addr_pmsav8 would have generated an exception.
      */
+    reset_btype(s);
     if (s->v8m_secure) {
         /* Like the IT insn, we don't need to generate any code */
         s->condexec_cond = 0;
@@ -3808,6 +3854,10 @@ static bool op_load_rr(DisasContext *s, arg_ldst_rr *a,
      */
     op_addr_rr_post(s, a, addr);
     store_reg_from_load(s, a->rt, tmp);
+    if (dc_isar_feature(aa32_m_pacbti, s) && a->rt == 15) {
+        /* setting PC when the base != SP entails setting xPSR.B */
+        set_btype(s);
+    }
     return true;
 }
 
@@ -4013,6 +4063,10 @@ static bool op_load_ri(DisasContext *s, arg_ldst_ri *a,
      */
     op_addr_ri_post(s, a, addr);
     store_reg_from_load(s, a->rt, tmp);
+    if (dc_isar_feature(aa32_m_pacbti, s) && a->rn != 13 && a->rt == 15) {
+        /* setting PC when the base != SP entails setting xPSR.B */
+        set_btype(s);
+    }
     return true;
 }
 
@@ -5376,6 +5430,8 @@ static bool do_ldm(DisasContext *s, arg_ldst_block *a)
     bool loaded_base;
     bool user = a->u;
     bool exc_return = false;
+    bool pc_written = false;
+
     TCGv_i32 addr, tmp, loaded_var;
 
     if (user) {
@@ -5436,6 +5492,10 @@ static bool do_ldm(DisasContext *s, arg_ldst_block *a)
             store_reg_from_load(s, i, tmp);
         }
 
+        if (i == 15) {
+            pc_written = true;
+        }
+
         /* No need to add after the last transfer.  */
         if (++j != n) {
             tcg_gen_addi_i32(addr, addr, 4);
@@ -5449,6 +5509,15 @@ static bool do_ldm(DisasContext *s, arg_ldst_block *a)
         store_reg(s, a->rn, loaded_var);
     }
 
+    if (pc_written) {
+        if (a->rn != 13) {
+            set_btype(s);
+        } else if (a->rn == 13 && !a->w) {
+            /* no write-back, also set B */
+            set_btype(s);
+        }
+    }
+
     if (exc_return) {
         /* Restore CPSR from SPSR.  */
         tmp = load_cpu_field(spsr);
@@ -5576,6 +5645,8 @@ static bool trans_BLX_i(DisasContext *s, arg_BLX_i *a)
     if (s->thumb && (a->imm & 2)) {
         return false;
     }
+
+    set_btype(s);
     gen_pc_plus_diff(s, cpu_R[14], curr_insn_len(s) | s->thumb);
     store_cpu_field_constant(!s->thumb, thumb);
     /* This jump is computed from an aligned PC: subtract off the low bits. */
@@ -5609,6 +5680,7 @@ static bool trans_BLX_suffix(DisasContext *s, arg_BLX_suffix *a)
     if (!ENABLE_ARCH_5) {
         return false;
     }
+    set_btype(s);
     tmp = tcg_temp_new_i32();
     tcg_gen_addi_i32(tmp, cpu_R[14], a->imm << 1);
     tcg_gen_andi_i32(tmp, tmp, 0xfffffffc);
@@ -6751,6 +6823,31 @@ static uint32_t arm_ldl_code(CPUARMState *env, DisasContextBase *s,
     return translator_ldl_end(env, s, addr, sctlr_b ? MO_BE : MO_LE);
 }
 
+static bool bti_destination_ok(uint32_t insn, int btype)
+{
+    if ((insn & 0x000000ffu) == 0b10111110) {
+        /* bkpt */
+        return true;
+    } else if (insn == 0xf3af800f) {
+        /* bti */
+        return true;
+    } else if (insn == 0xf3af800d) {
+        /* pacbti */
+        return true;
+    } else {
+        return false;
+    }
+}
+
+static bool is_bti_enabled(CPUARMState *env, bool secure, bool is_priv)
+{
+    if (is_priv) {
+        return (env->v7m.control[secure] & R_V7M_CONTROL_BTI_EN_MASK) != 0;
+    } else {
+        return (env->v7m.control[secure] & R_V7M_CONTROL_UBTI_EN_MASK) != 0;
+    }
+}
+
 static void arm_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 {
     DisasContext *dc = container_of(dcbase, DisasContext, base);
@@ -6923,6 +7020,25 @@ static void thumb_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
         }
     }
 
+    if (dc_isar_feature(aa32_m_pacbti, dc)) {
+        bool b = EX_TBFLAG_M32(dc->tbflags, B);
+        bool secure = EX_TBFLAG_M32(dc->tbflags, SECURE);
+        bool is_priv = IS_USER(dc);
+
+        tcg_debug_assert(!dc->btype_set);
+        if (dc->base.num_insns == 1) {
+            if (b && !bti_destination_ok(insn, b)) {
+                if (is_bti_enabled(env, secure, is_priv)) {
+                    gen_exception_insn(dc, 0, EXCP_INVSTATE,
+                        syn_uncategorized());
+                }
+            }
+        } else {
+            /* Not the first insn: B must be 0.  */
+            tcg_debug_assert(b == 0);
+        }
+    }
+
     if (is_16bit) {
         disas_thumb_insn(dc, insn);
     } else {
@@ -6952,6 +7068,10 @@ static void thumb_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     arm_post_translate_insn(dc);
 
+    if (!dc->btype_set && dc->base.is_jmp != DISAS_NORETURN) {
+        reset_btype(dc);
+    }
+
     /* Thumb is a variable-length ISA.  Stop translation when the next insn
      * will touch a new page.  This ensures that prefetch aborts occur at
      * the right place.
-- 
2.54.0 (Apple Git-157)


