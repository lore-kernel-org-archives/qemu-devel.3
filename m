Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995A5606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qYTOzqya
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWKo-0003ji-A8; Tue, 01 Dec 2026 17:28:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJY-0002hB-JF
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:10 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0001rB-Jy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:08 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so62746515e9.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164008; x=1796768808; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1IfvZN1Oub4t27oFFjKf2iuncWD7296kirW6mUl+K5o=;
 b=qYTOzqyaMfDUlI0EJVPRURV2z3fmJuCmlpeNb7Ssr5+M3uEw2Rz+Vkar+lc14Mf4ar
 RUkuKPK2jbMlAIXkFgGHF1EWBPM9xLhnQAh5uMhN9gWE1YrzcBPXsEA/fLr1EdZGW/Ut
 pyM1buAlnoJip9y9y5jNZYfuY173z37bSRR3AJ/R3N6QEc9Q+6ot7t4NsXZKw4bLKja3
 s0seZf1tOGHdJgbveseULDFFFvyLooJTfrIQ4pX8AiCbXiadqbBlyVfXHxppNHnCTWCv
 KJfFyrfIP20F+Yaqj1jR4bKC6tsqYOeKR33MLG0KnXbXxnGPMT5La77jg3sENrDyPZch
 EMPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164008; x=1796768808;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1IfvZN1Oub4t27oFFjKf2iuncWD7296kirW6mUl+K5o=;
 b=EdYHer31iXftZKharTwtpX6VlMuU9e52UsmpVMeSUa66YNJHyKY5BLDm2bIUpB14et
 8P9yWbxNuJuC5uf2hLmeCLIwyDL/gDf2X4dqfBhGdFlOWvA8qgyOj5NlF74CB7NxJCDh
 2qwRNXDaBPlCGHS+q8oMoXTP59lYDqcGsXOsXQfazfJBrSavz7ijpQcUFxPI3Ck4o3X0
 NaQFzng72omL+pFnp/DYl7VJwXnOxE5unUuas5zVKL+zaCvA4EXrgWhCCbcwmvfbzE7Z
 /eeP8i8uTlFCLalixRfyoLT5u6r9iXjC0GoePm1pQQLhK5xxZijglB7lYbWmYjwtAOcz
 fxAw==
X-Gm-Message-State: APuU4Z8kjPHGF7S1Yl70EzRekW0toYXmGoPOLEyFigtzccpG7R+qHZAz
 75Qf06jCtWjlk94HAzpCEKen4i4pORKbEr+OFlrPDmjCUAlMXu5axVhBj+hC2pAStVOEP2Spmr9
 z8WWJDBM=
X-Gm-Gg: AZFdTZemPbTiBlhk6ljFWgLXFAOioLzmUa49HiPymOyoTU7j2L7zjE+iDoM52IZTwQD
 ZGuTm5vjw9OlBXHi+tC7bmAlPOBZ0W7qJxLg7pcO1FvX5ceNgFjvD5xtlOlCcmI4+f8Voxp9Ac5
 nC/7BTEV1KIPXtHgpBC3Sp87MyH4RYQW4bgHv1W6lHuWHIam/9ve/Ubw0HqKPs/AJq44uOy7GcI
 xgMa0llVCedGAr9qwZhWrIp7V6uHNyDPE95jd8jrAYqPPNpCWbBv4qcGpDCrsR3PdNdfAQmFRQg
 HoEL0fMtjjfR21twHAucLeqXG8gZ7YNE/clOT1G5gRW5cjfsKH2IjlFRRCC2efkgPj6zIiNXijH
 ZEFbjRadogdNugW/gtkDDRK7RCdu7jZVxHq7MOdreEm8bNHZ7afF2RfPAK8b2mzHJ7QTKVHPNVs
 r0uf/pvN9JenL8h1LIVEIJkldqdBhRUE5278EN5qUbucLEerw9mdmMC2i1suvbmeQ+nDGqXUrYF
 moe5Hu+Mvz0gYE0oPs0uK4yYf4zH5J02e/8iP6owBiJdVCHqTWppmIDT1pRuFvnyj/n48xSJpjS
 8U8suyCEEOywnp2VBqpQw74n5aczyonLQOKHvbHNaZXe8d3ACfC8NeJ5O2GBu0TIAi6bPFMWa9H
 dBKPjLQFloZWlXFhnqpL0QnbxvU7kRurwPte8azu59T/J
X-Received: by 2002:a05:600c:8888:b0:4bb:aa4f:c022 with SMTP id
 5b1f17b1804b1-4bbaa4fc136mr325443305e9.2.1796164008363; 
 Tue, 01 Dec 2026 14:26:48 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.46
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:47 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 05/11] target/arm: translate-a64: determine BTI state ahead
 of time
Date: Tue,  1 Dec 2026 23:25:37 +0100
Message-ID: <20261201222543.49402-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As disambiguating between BTI and BTIE is necessary, also
determine whether BTI is needed for the page ahead of time.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/helper-a64-defs.h |  2 +-
 target/arm/tcg/helper-a64.c      | 16 +++++++--------
 target/arm/tcg/translate-a64.c   | 34 +++++++++++++++++++++++++++-----
 target/arm/tcg/translate.h       |  2 ++
 4 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
index c1e5d86b27..2bf870619c 100644
--- a/target/arm/tcg/helper-a64-defs.h
+++ b/target/arm/tcg/helper-a64-defs.h
@@ -129,7 +129,7 @@ DEF_HELPER_4(cpyfp, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfm, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
 
-DEF_HELPER_FLAGS_1(guarded_page_check, TCG_CALL_NO_WG, void, env)
+DEF_HELPER_FLAGS_1(bti_trap, TCG_CALL_NO_WG, void, env)
 DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
 
 DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
index fdfa220574..7e3f758613 100644
--- a/target/arm/tcg/helper-a64.c
+++ b/target/arm/tcg/helper-a64.c
@@ -1750,18 +1750,16 @@ static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
 #endif
 }
 
-void HELPER(guarded_page_check)(CPUARMState *env)
+void HELPER(bti_trap)(CPUARMState *env)
 {
     /*
-     * We have already verified that bti is enabled, and that the
-     * instruction at PC is not ok for BTYPE.  This is always at
-     * the beginning of a block, so PC is always up-to-date and
-     * no unwind is required.
+     * We have already verified that bti is enabled for the page,
+     * and that the instruction at PC is not ok for BTYPE.  This is
+     * always at the beginning of a block, so PC is always up-to-date
+     * and no unwind is required.
      */
-    if (is_guarded_page(env, env->pc, 0)) {
-        raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
-                        exception_target_el(env));
-    }
+    raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
+                    exception_target_el(env));
 }
 
 void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index f02c623d94..9d365ad4e6 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -32,7 +32,9 @@
 #include "accel/tcg/cpu-mmu-index.h"
 #include "accel/tcg/probe.h"
 #include "exec/tlb-flags.h"
-
+#ifdef CONFIG_USER_ONLY
+#include "user/page-protection.h"
+#endif
 
 static TCGv_i64 cpu_X[32];
 static TCGv_i64 cpu_gcspr[4];
@@ -11200,6 +11202,22 @@ static void aarch64_tr_insn_start(DisasContextBase *dcbase, CPUState *cpu)
     dc->insn_start_updated = false;
 }
 
+static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
+{
+#ifdef CONFIG_USER_ONLY
+    return page_get_flags(addr) & PAGE_BTI;
+#else
+    CPUTLBEntryFull *full;
+    void *host;
+    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
+    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
+                                  false, &host, &full, ra);
+
+    assert(!(flags & TLB_INVALID_MASK));
+    return full->extra.arm.guarded;
+#endif
+}
+
 /* Disambiguating between EGP and GP, for FEAT_BTIE */
 static bool is_enhanced_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
 {
@@ -11265,6 +11283,8 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     s->fp_access_checked = 0;
     s->sve_access_checked = 0;
+    s->bti = false;
+    s->btie = false;
 
     if (check_il_uinj(s)) {
         return;
@@ -11272,10 +11292,13 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     if (dc_isar_feature(aa64_bti, s)) {
         int btype = EX_TBFLAG_A64(s->tbflags, BTYPE);
-        bool btie = false;
+
+        if (dc_isar_feature(aa64_bti, s)) {
+            s->bti = is_guarded_page(env, pc, 0);
+        }
 
         if (dc_isar_feature(aa64_btie, s)) {
-            btie = is_enhanced_guarded_page(env, pc, 0);
+            s->btie = is_enhanced_guarded_page(env, pc, 0);
         }
 
         tcg_debug_assert(!s->btype_set);
@@ -11289,8 +11312,9 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
              * We can check all but the guarded page check here;
              * defer the latter to a helper.
              */
-            if (btype && !btype_destination_ok(insn, s->bt, btype, btie)) {
-                gen_helper_guarded_page_check(tcg_env);
+            if (s->bti && btype &&
+                !btype_destination_ok(insn, s->bt, btype, s->btie)) {
+                gen_helper_bti_trap(tcg_env);
             }
         } else {
             /* Not the first insn: btype must be 0.  */
diff --git a/target/arm/tcg/translate.h b/target/arm/tcg/translate.h
index 029107f4c0..96fb1f3d48 100644
--- a/target/arm/tcg/translate.h
+++ b/target/arm/tcg/translate.h
@@ -218,6 +218,8 @@ typedef struct DisasContext {
     uint8_t fpmr_el;
     /* Offset from VNCR_EL2 when FEAT_NV2 redirects this reg to memory */
     uint32_t nv2_redirect_offset;
+    /* If the instruction is in a guarded or enhanced guarded page */
+    bool bti, btie;
 } DisasContext;
 
 typedef struct DisasCompare {
-- 
2.54.0 (Apple Git-157)


