Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B18606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=M28t0kBB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBOW-0002Pf-7L; Mon, 30 Nov 2026 19:06:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMY-0000Wg-CA
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:50 -0500
Received: from ci-2006j-snip6-7.eps.apple.com ([2a01:b747:3005:201::64]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMU-00020h-Ep
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:49 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 8AB141800D4B; Tue, 01 Dec 2026 00:04:42 +0000 (UTC)
X-ICL-RepId: 01a22eea-ff5e-7db9-9cfc-26efa64bde7e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083485; x=1827619485;
 bh=3mJnE5hOS50gU7mxCJ5/e0+7HYFTeKqi15neo9V8eG0=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=M28t0kBBs+2P/slEtcZ6O/UNqL4sYYTFbiNzY6qnC383S+0binqt7ejjbJeaFHde/CWbzaCASkk1lg4StKVavYl7YgqquQKN0Z2Kig1Pppgzp/dbAWc0A4A9tz2w8eRBPcYLcBq5Epo0R6kzz7WHda/mOkTcw+N/hzdM6eMu9zdidw5sqy0Yhh6RgzXVrc2RIFZRisGnH35cJIJ5b43L99in6p0oT2A6v8OabzaIhPcHSEEt4UWHiZ0FaOEGRAXnxcVNays7jrWarF4tytvryk/VVkk3kbHJyRhUbeRoCcGz9ZL5zQbKm0o8TeaUIY8GoaUtXmdN2qbPHObVyN0Edg==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 D42521800114; Tue, 01 Dec 2026 00:04:40 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 10/11] target/arm: translate-a64: rework BTI for BR
Date: Tue,  1 Dec 2026 01:04:25 +0100
Message-ID: <20261201000426.84449-11-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfXy5sheghMq34G
 ul7WBnfohXGWULQvwJkOfK6xQa++c3HCdLb/G81ljHB9OfgImctGKMYjSVJiTuAoZttk7wUz+PT
 akRrI3WXlErZ6IAqDMGCsUB/hTS7hfg=
X-Authority-Info-Out: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0e0f1b
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=yaxh6YJ_awPas7vOTcGR:22 a=KKAkSRfTAAAA:8
 a=_8gUzt2YGb8YjARNcq0A:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: vtfPO5SCGip1gS5sbLNc8G521aGxulWO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfXz1JWAAFBk4AV
 h04dxTzJFkIZ0+bmSTa1ehIWRdU3xr3PEUX0fTO55Etw5OH7hAYywWthiwGys73+V/4i945giGt
 +G/+WRIWXmTQF3mUIhj26f1BB3Ols/NNyenqtEuAQxCSz4Cl6lO2e/Kari4g5wh1us3fkf37zr9
 kxCE+l+GTM3aWeBmoPqGJ5z8OF8Ul1VvjwJ3Vvu5SzKbh5fxVozuYr+Cyk82wCUmorM4rdS8Rto
 6YnADsEm+HaaUJJh+iRepU2ihf/z14mnXbBGptaH+2ff5zdHxH+EMvTPgA4H6Wh6CyttL4kd2Wi
 dwG1jfJulSUTikwuAg7ADeJz+3CJTTR2o3R3O1/xyIB8mUw/pw9LBD4e8GrfE8=
X-Proofpoint-ORIG-GUID: vtfPO5SCGip1gS5sbLNc8G521aGxulWO
X-JNJ: AAAAAAABdwqArKCZn7NHtyaHC93Wc2voN0zOOtajjU76UZ2kxLm90FnIn83r9OzlUSHlze
 PiEeKqq/4oBn4u8sNTmc+RqKjvmUc4joV9oK2onjZ/KM4SyxqP4K8IQysf+g0qKHJrAiXE
 cV8p1AE4tEktv5ZnuYF00bQ84YWEypjaSGlFOk1dtm+SwgPnxbz0jekzDYoZSrR1rxLLG3
 tIXIlBAgBd3u8PSH1wnrvhC3k4ysE5Xo2Ti1jL72p6NEqHbM6QHwld8NLDgZ/8aXHuSEyn
 EApa2t5zprjSynfL2T0n8GaU+YyzxIDl3To7TRDPHRxp9pKiTnqrHVTpXEiP9LVvb6hm+M
 hRK+TtyXSIYrLaaJK+rpneM2pKrSwac4DA0c2fBrFFXlDy9oxa/bnq6RvLIhcOImnMse2I
 pTHzsJdLKkbIgOibBKTh0kW8CDEojXlC4WENwOLAesOSKIO+o6C6We/LztGTEIDGMNd1wc
 CO23v/GPuqwg5Fof3bcU/RIsBCRiXrOo/D9XUfzdfai0lM0wDSVY0XyfEmeMDy1A9XBEhl
 uYKqLY18yAfTlzuNulEc4f+n2kU8Nq7hjlJzmFMdOXtgxN+God2uyo3kCHU4qiKcTsLT7I
 ClL/4qqK9eQmBnBCYyXF0HTORGGR5OgVBuZvpFMdhxjXy7OYFSF7Xg5gGMOGf8CCfA2+Cx
 1xSIuczaM7c1VWVQ2bnSwXUxWPx1a+NdaoFPl2QnpHeuv/QDDJ/Xj02YBsk2C3WYUKjGZD
 F6nrsjbOqtWiqfaeNBVxBxsMyx/QGBPd1WwcxPT+n05EOVS9nd5ngQVa0uUwCiV9bGA3CI
 6lLIZtcu
Received-SPF: pass client-ip=2a01:b747:3005:201::64;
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Switch to the pre-determined BTI state instead of calling
a helper during block execution.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/helper-a64-defs.h |  1 -
 target/arm/tcg/helper-a64.c      | 25 -------------------------
 target/arm/tcg/translate-a64.c   | 10 ++++------
 3 files changed, 4 insertions(+), 32 deletions(-)

diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
index 2bf870619c..786f842cf9 100644
--- a/target/arm/tcg/helper-a64-defs.h
+++ b/target/arm/tcg/helper-a64-defs.h
@@ -130,7 +130,6 @@ DEF_HELPER_4(cpyfm, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
 
 DEF_HELPER_FLAGS_1(bti_trap, TCG_CALL_NO_WG, void, env)
-DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
 
 DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
 DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
index 7e3f758613..d253ea26fa 100644
--- a/target/arm/tcg/helper-a64.c
+++ b/target/arm/tcg/helper-a64.c
@@ -1734,22 +1734,6 @@ void HELPER(cpyfe)(CPUARMState *env, uint32_t syndrome, uint32_t wdesc,
     do_cpye(env, syndrome, wdesc, rdesc, false, GETPC());
 }
 
-static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
-{
-#ifdef CONFIG_USER_ONLY
-    return page_get_flags(addr) & PAGE_BTI;
-#else
-    CPUTLBEntryFull *full;
-    void *host;
-    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
-    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
-                                  false, &host, &full, ra);
-
-    assert(!(flags & TLB_INVALID_MASK));
-    return full->extra.arm.guarded;
-#endif
-}
-
 void HELPER(bti_trap)(CPUARMState *env)
 {
     /*
@@ -1761,12 +1745,3 @@ void HELPER(bti_trap)(CPUARMState *env)
     raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
                     exception_target_el(env));
 }
-
-void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
-{
-    /*
-     * We have already checked for branch via x16 and x17.
-     * What remains for choosing BTYPE is checking for a guarded page.
-     */
-    env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
-}
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index d9c0ae489d..bcca320742 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -2008,14 +2008,12 @@ static void set_btype_for_br(DisasContext *s, int rn)
 {
     if (dc_isar_feature(aa64_bti, s)) {
         /* BR to {x16,x17} or !guard -> 1, else 3.  */
-        if (rn == 16 || rn == 17) {
+        if (!s->bti) {
+            set_btype(s, 1);
+        } else if (rn == 16 || rn == 17) {
             set_btype(s, 1);
         } else {
-            TCGv_i64 pc = tcg_temp_new_i64();
-            gen_pc_plus_diff(s, pc, 0);
-            gen_helper_guarded_page_br(tcg_env, pc);
-            s->btype_set = true;
-            s->tbflags_invalid = true;
+            set_btype(s, 3);
         }
     }
 }
-- 
2.54.0 (Apple Git-157)


