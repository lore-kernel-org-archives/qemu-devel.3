Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57359606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c7NxIKc8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavH-0000nQ-Lx; Mon, 07 Dec 2026 10:46:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000f6-6V
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaut-0000IY-SK
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:17 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so275983166b.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658374; x=1797263174; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Acz675/M8eGmk1syLOZqSVo3rdp5Bs4RZDXVaqU4uxM=;
 b=c7NxIKc8ZMUw0VwUlUVDdX3HlN7gD2X+GiIcYIB0nL3Z0jBDDpSCfEb77PzUGCOGpU
 gP1ewJ0vzWg3cmfNNiq/G6EVw+gUCx51SmTEYZNx2M1cbrURRgaGH3loZDWdWvV+WMgK
 gvdDT9LNFEHiYwpORWE8mGxVX0sy31aEm+CC1Cm/sNUz75Zx8hhB4piHC+AhA3/4ZWQs
 EwYRWMpeKD5T8yck3SiKrZLxMQT1Ac33GgxwGy6vmVOZy0mnhlu/bqOShv558oBu3HQc
 Upo9Wkztxsy4mnK+Tx7z8JzDgEPGKciALnEM+L24oUOWBD8ukED/H1yYV1rpXQUhjiXm
 +xvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658374; x=1797263174;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Acz675/M8eGmk1syLOZqSVo3rdp5Bs4RZDXVaqU4uxM=;
 b=lpWgwtQi5ZA5ZtNDX2rkK7OJdOR/kgAyib2gopkVZ5pQk++NThuuWJZ1eRC7HwDeb2
 0fLN/OHqKFr+IrmkjdZVxgmEMBaIsYMYBnEVp/GBa248kRHPGSd2bitfSZeG1gL9pSGW
 a55vxhTQMOUWWBIvuCTKC0XFweLDkdKvEWasC0Rv7Yt+CQSZaLgyvlAJzRmMk59MsvN7
 MY19l4/LehHGX1368T8uTBoq/uFcZkks1qULrGFjqk5xZ/NXefowlNmm8G6MAUzgb4zm
 BExCM7dhzoCRUzAmesSdj+pHd9Ey7QY7Q8a9NWbJhkSnQrG9OuiBuRw0ZRlhz9sc9UGI
 4iBw==
X-Gm-Message-State: APuU4Z930kw21wSAVSKg/rDltMGFvT1y0HViJV8c7t9fNvBMtnZxjX6K
 oxGqFeS14kgMcEeK7O4zRfsWGPARSjqu+JnINXRnLoKROqHAbfcm+5LtblhOEo9Yc4VuYk9a/Kx
 HSHptxo4=
X-Gm-Gg: AZFdTZexy/9nyDjF8diuWyCOlKweOff7EetuNOuVz6fiwQw9x6NDCUoqsrZ2c1Ij2oG
 MGBVvUZeoE4H1nWeUWwWd936BeDwu8oTb1xaJEHGxlSvVwObsYcHGIVVMSAli/xvW2AsR085CUX
 co01TN9bhUCtbCyC5A6KTxBohcWOPKocR3cF/oRPafEH3JIM1bNPmO8orBojIOWHgT5cFYt877Z
 0u07ewNtchS9WqsXOJjhgxOFvxzd2aeBTmQjZ1C8+cPFJJvciy5GgVejvia1f/KqwZiFwiEpdeB
 7olMY959I9GZE+ZkTZ0pP6XKNOzh2mqwz6cZSAJI7cMvz5q2YsWRP7Nrq0tlbYU6M9zqAQIf7Za
 jv8MBWemYXX/kJRqFm7upywAFfpOnm7shfpDS8lf3WmMHLWfFqH1IMhveFY5HDY4XHo8U/wcAiC
 ERyVR35gXmLlRMImtgrdWS5ucWiw1xt7b55CE8MX6aUR0Y/tq72pxJp6ul4IDinsOGSXB47Xjup
 /hPm/G/HQS1FIp1Tclm7WQePZrxHFi6fJmJPganPEMa1ozLmlU9g4eNlK42CEPZyPWeBhCZ2bjf
 IEq5K4GCEEEnLeMcjJLBOAQyCPOqC+EZ3YnddE8RhHiFRw8JxTl52irF39k+6x2IxYotFRIGAgV
 d4A5dhetFvoYgpIrwYHG5SUzoSrM14PdvjnEl2kss0Q3YDw==
X-Received: by 2002:a17:906:794f:b0:c42:e6c8:e494 with SMTP id
 a640c23a62f3a-c52624ab0d6mr597975966b.37.1796658373680; 
 Mon, 07 Dec 2026 07:46:13 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.13
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:13 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 04/10] target/arm: helper,
 translate-a64: BTYPE check for BTIE
Date: Mon,  7 Dec 2026 16:46:01 +0100
Message-ID: <20261207154607.18329-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62d.google.com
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

Implement a runtime check that incorporates
enhanced guarded pages.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/helper-a64-defs.h |  2 +-
 target/arm/tcg/helper-a64.c      | 30 +++++++++++++++++++++++++++---
 target/arm/tcg/translate-a64.c   | 13 +++++++++++--
 3 files changed, 39 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
index c1e5d86b27..a64bb67d00 100644
--- a/target/arm/tcg/helper-a64-defs.h
+++ b/target/arm/tcg/helper-a64-defs.h
@@ -129,7 +129,7 @@ DEF_HELPER_4(cpyfp, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfm, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
 
-DEF_HELPER_FLAGS_1(guarded_page_check, TCG_CALL_NO_WG, void, env)
+DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
 DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
 
 DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
index fdfa220574..7e96f25033 100644
--- a/target/arm/tcg/helper-a64.c
+++ b/target/arm/tcg/helper-a64.c
@@ -1750,7 +1750,24 @@ static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
 #endif
 }
 
-void HELPER(guarded_page_check)(CPUARMState *env)
+static bool is_enhanced_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
+{
+#ifdef CONFIG_USER_ONLY
+    return false;
+#else
+    CPUTLBEntryFull *full;
+    void *host;
+    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
+    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
+                                  false, &host, &full, ra);
+
+    assert(!(flags & TLB_INVALID_MASK));
+    return full->extra.arm.enhanced_guarded;
+#endif
+}
+
+void HELPER(guarded_page_check)(CPUARMState *env,
+    uint32_t btype_ok_bti, uint32_t btype_ok_btie)
 {
     /*
      * We have already verified that bti is enabled, and that the
@@ -1758,9 +1775,16 @@ void HELPER(guarded_page_check)(CPUARMState *env)
      * the beginning of a block, so PC is always up-to-date and
      * no unwind is required.
      */
-    if (is_guarded_page(env, env->pc, 0)) {
-        raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
+    if (is_enhanced_guarded_page(env, env->pc, 0)) {
+        if (!btype_ok_btie) {
+            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
+                        exception_target_el(env));
+        }
+    } else if (is_guarded_page(env, env->pc, 0)) {
+        if (!btype_ok_bti) {
+            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
                         exception_target_el(env));
+        }
     }
 }
 
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 851dbb7817..4c222e4128 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -11257,8 +11257,17 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
              * We can check all but the guarded page check here;
              * defer the latter to a helper.
              */
-            if (btype && !btype_destination_ok(insn, s->bt, btype)) {
-                gen_helper_guarded_page_check(tcg_env);
+            int32_t btype_ok_bti = btype_destination_ok(insn, s->bt, btype);
+            int32_t btype_ok_btie = true;
+
+            if (dc_isar_feature(aa64_btie, s)) {
+                btype_ok_btie = btype_destination_ok_btie(insn, btype);
+            }
+
+            if (btype && (!btype_ok_bti || !btype_ok_btie)) {
+                gen_helper_guarded_page_check(tcg_env,
+                    tcg_constant_i32(btype_ok_bti),
+                    tcg_constant_i32(btype_ok_btie));
             }
         } else {
             /* Not the first insn: btype must be 0.  */
-- 
2.54.0 (Apple Git-157)


