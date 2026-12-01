Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D3D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=f/rQzgpj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBNW-0000ms-QM; Mon, 30 Nov 2026 19:05:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMR-0000UW-4M
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:44 -0500
Received: from ci-2006k-snip6-1.eps.apple.com ([2a01:b747:3005:201::68]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMN-0001aO-5T
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:42 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 079B41800D78; Tue, 01 Dec 2026 00:04:36 +0000 (UTC)
X-ICL-RepId: 01a22eea-e9e2-7e5c-a73a-967af69c7bf7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083478; x=1827619478;
 bh=bL+VcXkEwsBtlaJQZhskA34L5KCkw4WkVTLc5fie1/U=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=f/rQzgpjUrfnrca9G5AUYhj2SZkMWiHcj4uXrWC8JV+kr7K7y6v+iFZWt7mUmn/r9+lEVSjeaU6GaEsW3URp9YYLFHEQd4Ep18eBzjfvSvJT5BRRfTNliNhifRr0lJAW9UVMpoEaiPF/7BZmH/IaKJk7yHgHCKZStWk/keRSOQBUk7v/WMuLqWgjoFt5zPJ8hNHBt0NDtAlQv5LB89bqCkWW6Ja4Puhfh+Flf7fhdLWM9JfcmpzjY3RdFB4O2tsXEhmBqYFNvKWwizR+ln7sUTYkpCGvoKMg7jRe5RTsrwyE2XEYTEm4Cm3sHMtVq6Ni7mWcBmPHakH649y++fnc9w==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 5CE1F1800D7A; Tue, 01 Dec 2026 00:04:35 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 05/11] target/arm: translate-a64: determine BTI state
 ahead of time
Date: Tue,  1 Dec 2026 01:04:20 +0100
Message-ID: <20261201000426.84449-6-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX4IbVEyYIMyS1
 kj1LeRu9jMfXcD63vU++KlO6dG/em1rqlmu8gcx8Scj0pxFXEqx0QRCjk+5Ln4oNprA5sT4KOOZ
 bnZ0XF78MtOXMtQlD4gMY1GrgKcDPAk=
X-Authority-Info-Out: v=2.4 cv=WLfqzXsR c=1 sm=1 tr=0 ts=6b0e0f15
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22 a=KKAkSRfTAAAA:8
 a=QFnsHhfdUeqK_NObQQUA:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX5Dz9Fl65BdZn
 7/jyFiv+UHoH9Vdn+6CRjgOK6yOa94awnlBS2JheQBdmWwW6RySn4R1L0KNmvpW1+pQHU6gKyLc
 RNmTtSUMaQtcuG8uNcw/JVqYOPbD4RGcLW0lB+FLdED9ngNkFHSZhpna2GQsDnXDhbIHiFxN0vi
 WGtfehiLMs6SrmFuwvmA+P/XMJPceXtvy6YM0YYbBZ1c3IV6dolc/5FuXwwvSct0KkhjtHWjZZy
 mincrAwVXOrFr/kGhrM4j+haThL7T+9efz65actWxt+W3DIpf2pMqFrOqvBAKaC2vtFrWXayzPp
 Acfhhs8P18qmy8nCg3XC1GBAvAaaPtIJoOTxeNcAXGqI4nb0cCEDbypIKU23Yc=
X-Proofpoint-GUID: R_p0gcaR9p3g-NBR7lTva4YBKP5SqDqB
X-Proofpoint-ORIG-GUID: R_p0gcaR9p3g-NBR7lTva4YBKP5SqDqB
X-JNJ: AAAAAAABI3o1YS0D0wtNWQDXAwWFIwRBFOHUikavROqF8JfNje4OjPathXdmfuXA62Few+
 IYTLYPQCaMvgWAGj0OzkKGk6ZV0TelHxXKfJwyPK8f5YRSvTsV6Zq/5bIr8pnBpzi3vxJH
 62cKdmduVMkav3vs3IaxgF6XccPOf1zKxnYfpnNxXcJYEZ9SDGURy63WxyzlfS1pyitvX4
 /cPYUyPGZe84epALya3q/eQmPdDbVM0mrAe8wgWxlfapFUc02Cyq+Vo2+Qpztu1wH6zdgO
 GQJ4+6zIdLArfUqQOKCwKanLCCLNgmbl6eUE1Zp8xDM3w+KS1f1U38dJi2Tn5ujKQR9fQf
 cYxUDNVMbhJdG09AL14merFbUqYGAMS2gZ+3PbGVfNOHrVH+fRJ/Y41trf8t7jaEiyxPZl
 3k/2MMXVPQ7+HmAoffFCAmoK2VPWbPK7hbkUs60EnXl3y0xn9MrfVq3VBS0LubUOTiieKr
 g6xIf0hK1dow0Bg2ziIDzvwdrZkq5ZOScmIJz92vavsMN3Rg56jNpLqegli5bN8VgyKZgA
 q1YsxCH/WkEVykELftMBxKO1ZdaCQo8WNtL2+BijOz1jre8vAsuBzJaidxtKCt5DreHEhM
 7BM0P5yvdL3w9JbdnN97XZmCyx6ORqVkNgq5jy0SNdbdRWyFDLR5GqnsIRGeT6efA3bgzV
 +xylQdT8Xj56z/miGsatlN86v2h/2sk6KSDIuVOHfdZntpDl9Q9ZjpWFfYV7DjPirk/kLI
 ZUVc1BrqyUQBmE9VIVYYZHV3GGVtdYchyVQ/i6duawIcyPsoQojKaotZXvad4o
Received-SPF: pass client-ip=2a01:b747:3005:201::68;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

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
index 1d2356b281..2a9fa7c198 100644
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
@@ -11195,6 +11197,22 @@ static void aarch64_tr_insn_start(DisasContextBase *dcbase, CPUState *cpu)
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
@@ -11260,6 +11278,8 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     s->fp_access_checked = 0;
     s->sve_access_checked = 0;
+    s->bti = false;
+    s->btie = false;
 
     if (check_il_uinj(s)) {
         return;
@@ -11267,10 +11287,13 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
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
@@ -11284,8 +11307,9 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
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


