Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25340606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AdK7wgY2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWKV-0003Qi-Gq; Tue, 01 Dec 2026 17:28:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJX-0002h0-BX
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:10 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0001uQ-OP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:06 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so7178557f8f.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164020; x=1796768820; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fBButJ+znmj3ahflg7CgD5qja6PDGFGm4xUqW3epVWw=;
 b=AdK7wgY2L94Y5GK6GsZnXNrt3ibS+/DhoykpNHqEbNv8O58Q8gdAQZpFrNFGTvxetv
 EjlikRNfwvkQRut5OGZh9MB2X0gX0ueBIxl++h+TzuziJgih5AbKzd74nGNMGfGyNdY/
 bMypGNP2JUYiEnY/Y6LMwQfdm4H0kSO414pjzgTa1vsH3+ZtZI8RkyxQIq3aPtW6cIqp
 IaUfzvBtNNx/Ymj2OOPs+1yQR2AjpxYVGBTj//GafvIQdpqv2PWu6MP2CqJCDPXycO7k
 gmMLa6AXoTUgMRkTSdSPNPjfXNS3KkFZOTFcysyDi79sXc1svNYvK+A/Oxi7lU2n0zy5
 P+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164020; x=1796768820;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fBButJ+znmj3ahflg7CgD5qja6PDGFGm4xUqW3epVWw=;
 b=gTaixcihxF6b3bw+DOafpm72oPjey/5HAbC+n8yXqzR7dp+pqJ6HcXZx9bWawzKd3E
 l8/STFcFVVtNs9Z3izMaVwOMCF4noL1Jvj1//HBPuExL5ev5ogXvOqwROKEm6xW0LKdh
 j2GsxbSg1vDW06TY8HPhMID2JKsFqYW/IgdrxsFVX1UP/ZdWEUts40XQPaMm009/4HdF
 PDOUXaXjas5xPJaHTgg2Wvsur8GkmmPrrrZ5x3IMKc75gj9cRF30mtudO5H9LRjWyrz9
 Z1MZv6optlq7midtYGRAb//N3S9Z3YbZYBQPPd0cjv9cWulPG9UVa5bogTTl/gKfWQlC
 ozuA==
X-Gm-Message-State: APuU4Z8AS+xRx13fLsx1EIPYTMRTtKYVjI1f/C4cDCSSLz/2jRdOUabZ
 RQ1gcHMeQlxJPkHafxP7kVfR43diH+BSb46cfrpcaWWnzvgqDUJzTPyas7UEFu8fjzpMFXxJxOm
 GkPLVGgI=
X-Gm-Gg: AZFdTZcA2jRwADdNBYxZYIzwF4aqu4xXsfz9Ofn/dA25S8rzawYZ6izeseeT7xWUsio
 Dri2Od1HSMzKRQsiPsnYa5jFtVSiMb1xKhbzHgTQzzeI0gjO8s6x1a0npbDHshx4jzxhYRQ3Fu9
 0ekQc6jF+H9jS1bhIAADtfVix2hMVYnMK83TobuBABIckrj71na7DdNdWgHcUiTesszVdKMOuNt
 WVykM94Wo/LVU1rreq9E+kR79PQuhF6m4VdaqUTTPKofFQ0BrEfTYOBkgqAvBQEPoWXKKiGAfR3
 sXiF6OC9an2RGbwNL66JPXS2uK3T4VpJ4+AS2TClaXaTguS4B2o8LxnlZu49V3ZE46afHVIIOwX
 gd3dLAw3u5O/HbMU+7iWdFo4TgJ31BhKCkDn1BpYqK8xyfU8j5dEX3NqvVaHhDCQEA4zo2cGUPf
 5aAG/JrWndTv63yfBE7effcUIDeT0gvVp1510JtZmAAbDPEla5hCbxrh0j2Miv8QghJdpEIMLod
 vQz9l4aCNnkAmDiK4DvkVEJBXy1xQDAct8T+4OtnO9u9WFPYYGNbXrETa8kbhPzMytHRiDw5h3q
 yiIwRGrxT+iSRijFG0JpoJk9SZEcTijfWaZLx78hqTxc1gKIAoV6uw5BWqqg3gwKys2+RxvJVq8
 UIzhVPZhCFNFDZ3fCTmOvQN94bI38fskjVG/VX4iZhnaG4zy/90nsC06xOenWRNt4ug==
X-Received: by 2002:a05:6000:4b1e:b0:48e:7e1f:8cee with SMTP id
 ffacd0b85a97d-4abb0f3c23bmr71645642f8f.12.1796164020160; 
 Tue, 01 Dec 2026 14:27:00 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:59 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 10/11] target/arm: translate-a64: rework BTI for BR
Date: Tue,  1 Dec 2026 23:25:42 +0100
Message-ID: <20261201222543.49402-11-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
index c1959d055b..649bbf6c3d 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -2013,14 +2013,12 @@ static void set_btype_for_br(DisasContext *s, int rn)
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


