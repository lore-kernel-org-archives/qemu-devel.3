Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A11606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=EiqjH4Wf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBOR-00021t-Kj; Mon, 30 Nov 2026 19:06:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMW-0000Vz-U7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:49 -0500
Received: from ci-2006i-snip6-1.eps.apple.com ([2a01:b747:3005:201::54]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMS-0001yC-Js
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:47 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 3D51F18004FF; Tue, 01 Dec 2026 00:04:40 +0000 (UTC)
X-ICL-RepId: 01a22eea-f65a-7f4b-a37b-d0569f79818a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083483; x=1827619483;
 bh=3DNQD34OS4X31i8/hk185qvFGNy/BlSngG8IMqtoSss=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=EiqjH4Wf8v/mVXnUHy/uCbtLNS4Eh1awCq1StaphCzllmOM+6I9/x9y7Oz7jT83DsRyf/JCmkA26POZSIklrM4c0uoyC3+3jGn57vTLzQ9fcUx5BWCmGO+ai0VV5F+qFybzlBkX4Yg/YHEtnEt5QRM7/3a8vw8x1V29OojSCTdnK+GtCsq5ZoZrjad5yituZtWg2xsOtVT/IdKh2inT7CGpirbQzRDSslLT7mIVj/ZFdmyG6TlcO6LYi1IKLv4cVYzxNeBZWJGBx3pi79s06L2s1NlhkfzjvY0OF8q3FSs+6vS6kCqJxdu8DsDmwYlurMg1S9hMeXfGzHx0YpvJ5QA==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 AF6B418004FE; Tue, 01 Dec 2026 00:04:38 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 08/11] target/arm: translate-a64: set BTYPE on conditional
 branches
Date: Tue,  1 Dec 2026 01:04:23 +0100
Message-ID: <20261201000426.84449-9-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX81/Wkg/17XA9
 wD61RKpaKg5mG32S8qvidb9Rbh60Yy1Qsf08PWqdL0NmkA7ZciTmW6S0phoCKba8RbB8Jz1UdtF
 cyEpnD1kgT1pfRb6mJG3iXSlPabKfjE=
X-Proofpoint-GUID: _l44RPcM9wWgVdNmPgtP2Vy5yTSBkXIt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX3eweISXVMZ3I
 J9cIN2asffbexhwStrJ/yvvM62S31h78LEllfCbeaDlThIXAOl7jca7Jxe+2KenB8czjDiY/aWW
 y5+NojXlf9G0d/GV7gb48bdeIt1537UNvC0/gcMoMOPkVMIyYvJZuy71g2R4r5unUH+8hH6OC12
 xji0JFtRgYPSxUpXcCZ6Xkh48f+UGVnY40EidsmpHxWkpziylXUJcetLJEXX0Pdp/792IG4T0yW
 +oNv3SmJemye4ARwdRKk+sH5kTeKXN7Qtc4xf4slqHXt1/HW21Xtu1Sa3bm4/acbWwi/ZQEuZFF
 AoTSja5fD4k4mJlNmN/NDg3LByxc/bJrwf7CnawSu2AspmzC1dgzR/bZBZV1M0=
X-Proofpoint-ORIG-GUID: _l44RPcM9wWgVdNmPgtP2Vy5yTSBkXIt
X-Authority-Info-Out: v=2.4 cv=ZeqIpcVA c=1 sm=1 tr=0 ts=6b0e0f1a
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=D0kUTowvKtqSzddxsic5:22 a=KKAkSRfTAAAA:8
 a=Faeu7GUHqI_exLMHVg0A:9 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAABNpWKaUYLz5EU21oeKLfO2/VFwZFoo4uVVp2OdzbgvdPmWFMh2zqunDGIFQU3lv
 4EbI5z6UlnS7IBQmTo9iV//mjBV9jFjgQ/Xm1Lzn3rMAx9coL1D8BjBTK/Hsv9c004CSRH
 D0rns0KYF8gTCe3fjeRaG8GSbaylKpSTW5YgE5JQoB7vkshiz/B639qMN3zddltQKTb077
 lnhJvywlNK4YQOSMlynT3ZNQ9k/PXbrqKD2CYihoxCZZqPoTBkCrE1x8cWZl7iLL2jITPq
 of1jW6/k0vklDcSaXyQGePviINPEc6J3BvVR/pYA4sfbLKjA6gIt2VC7FWRgpc5usMtpSR
 tfgfshLaWshGW5KTRshHpZsqp2N2S4sCGiyxfxyrGqctIbRxoNajTquJJ8EVa3jeykoiTC
 oFc6j52eyZHQWPCQNkrlWJw1SToywjLKlh3VKiAuYRxBN9G28vocSYEM90tB6Cceco56p3
 mstiYLayCX7QCN8vz/qmKM2zRmW2H3TFFJfVcV6ZAgk5FrEjq1y7z1bctwdoJZW8k0CnTi
 fmhgxGYfVSA4cQ3+L3MdgxQAyxCnANkaNJWnj76nCJiWafrcssQ09lEQGE/xwo6yDwgOeq
 x450qlXbae9AVLxt7C3iXuIdxzK/607NX7shk8zJNHxj5yKeikZ2LQiAcpVvfdMHQmbf3H
 G00PC5xk0IFPdMGiijFv+vXrrud/uZ76JfVi6CN3BDTgPgdi6Eneyf273wf90Ebwfr7G2q
 wb9Kog73pezDBuMQbV+7OT1ZSsrlx/tVhXVpwi3jc0ZKhdcdCCrJ9olkgG1Ks/h5//izPO
 +9lsdqA=
Received-SPF: pass client-ip=2a01:b747:3005:201::54;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Not sure if this design is the right way of doing it though.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 63 +++++++++++++++++++++++++++++++---
 1 file changed, 58 insertions(+), 5 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 19f625f55c..b02a537dd3 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -23,6 +23,7 @@
 #include "helper-sme.h"
 #include "helper-sve.h"
 #include "helper-fp8.h"
+#include "tcg/tcg-op-common.h"
 #include "translate.h"
 #include "translate-a64.h"
 #include "tcg/tcg-op.h"
@@ -593,6 +594,49 @@ static bool gen_direct_branch(DisasContext *s, int64_t diff)
     return gen_indirect_branch(s);
 }
 
+static void set_btype_for_cond_taken(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (s->bti && diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else if (s->bti) {
+            set_btype(s, 5);
+        } else {
+            set_btype(s, 7);
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
+static void set_btype_for_cond_rt(DisasContext *s,
+    const DisasCompare64 *c, int64_t diff)
+{
+    TCGv_i64 btype_var = tcg_temp_new_i64();
+    TCGv_i32 btype_var32 = tcg_temp_new_i32();
+    uint32_t btype_val = 0;
+
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (s->bti && diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else if (s->bti) {
+            btype_val = 5;
+        } else {
+            btype_val = 7;
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+
+    tcg_constant_i32(btype_val);
+    tcg_constant_i32(0);
+    tcg_gen_movcond_i64(c->cond, btype_var, c->v1, c->v2,
+        tcg_constant_i64(btype_val), tcg_constant_i64(0));
+    tcg_gen_trunc_tl_i32(btype_var32, btype_var);
+    tcg_gen_st_i32(btype_var32, tcg_env,
+                   offsetof(CPUARMState, btype));
+}
+
 static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
                         int64_t taken_diff)
 {
@@ -600,6 +644,11 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
     bool may_goto_t = use_goto_tb(s, s->pc_curr + taken_diff);
     bool may_goto_f = use_goto_tb(s, s->pc_curr + not_taken_diff);
 
+    /* in the BTIE case, BTYPE varies on whether the branch is taken */
+    if (dc_isar_feature(aa64_btie, s)) {
+        s->tbflags_invalid = true;
+    }
+
     /*
      * If there is a choice, place a real goto_tb path first.
      * If neither path can use goto_tb, convert to an indirect branch.
@@ -608,6 +657,7 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
         DisasLabel l = gen_disas_label(s);
 
         tcg_gen_brcond_i64(c->cond, c->v1, c->v2, l.label);
+        reset_btype(s);
         gen_goto_tb_int(s, 0, not_taken_diff);
 
         set_disas_label(s, l);
@@ -617,18 +667,25 @@ static bool gen_cbranch(DisasContext *s, const DisasCompare64 *c,
             return true;
         }
         gen_a64_update_pc(s, taken_diff);
+        set_btype_for_cond_taken(s, taken_diff);
     } else if (may_goto_t) {
         DisasLabel l = gen_disas_label(s);
 
         tcg_gen_brcond_i64(tcg_invert_cond(c->cond), c->v1, c->v2, l.label);
+        set_btype_for_cond_taken(s, taken_diff);
         gen_goto_tb_int(s, 1, taken_diff);
 
         set_disas_label(s, l);
         gen_a64_update_pc(s, not_taken_diff);
+        reset_btype(s);
     } else {
         TCGv_i64 pc_t = tcg_temp_new_i64();
         TCGv_i64 pc_f = tcg_temp_new_i64();
 
+        if (dc_isar_feature(aa64_btie, s)) {
+            set_btype_for_cond_rt(s, c, taken_diff);
+        }
+
         gen_pc_plus_diff(s, pc_t, taken_diff);
         gen_pc_plus_diff(s, pc_f, not_taken_diff);
         tcg_gen_movcond_i64(c->cond, cpu_pc, c->v1, c->v2, pc_t, pc_f);
@@ -1845,7 +1902,6 @@ static bool trans_CBZ(DisasContext *s, arg_cbz *a)
         .v2 = tcg_constant_i64(0),
     };
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1857,7 +1913,6 @@ static bool trans_TBZ(DisasContext *s, arg_tbz *a)
         .v2 = tcg_constant_i64(1ULL << a->bitpos),
     };
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1867,7 +1922,7 @@ static bool trans_B_cond(DisasContext *s, arg_B_cond *a)
     if (a->c && !dc_isar_feature(aa64_hbc, s)) {
         return false;
     }
-    reset_btype(s);
+
     if (a->cond < 0x0e) {
         /* genuinely conditional branches */
         DisasCompare64 c;
@@ -1910,7 +1965,6 @@ static bool trans_CB_cond(DisasContext *s, arg_CB_cond *a)
         c.v1 = tm;
     }
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm);
 }
 
@@ -1946,7 +2000,6 @@ static bool trans_CB_cond_imm(DisasContext *s, arg_CB_cond_imm *a)
     }
     c.v2 = tcg_constant_i64(a->imm6);
 
-    reset_btype(s);
     return gen_cbranch(s, &c, a->imm9);
 }
 
-- 
2.54.0 (Apple Git-157)


