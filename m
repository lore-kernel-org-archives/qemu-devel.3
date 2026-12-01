Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9038C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kUzNc6yv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWJe-0002h3-3J; Tue, 01 Dec 2026 17:27:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0002d7-GV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:01 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJD-0001qP-HC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:49 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so10352776f8f.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164005; x=1796768805; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Oen4BkP50VfsHZgER5DZEyI8vxUIz7NKE79hVctqLK8=;
 b=kUzNc6yvbNStQOoL0JmMnXKZnORqqt19xaaqR14mhFEASInPS4ruL89eHwb4WhW+L+
 dcA/EbaMXdBor0up1MfdyHg4fGp+KM1eCTf0YJI6sXnhHJmcF3Y7iRJbtxCDIb8WYFp6
 jssrLyo+oKIsSttqpk8hM28M29fDh3PwX7nRJUFJWmIn/UgLZ1A7X4vx4jj5Gr0IoS/G
 dhHBYsyHHRoLhRVMfibb6VRfYyoeqALwS/nvH4MZD0pUUO0c9wLY1YUmigxkPwo78DOX
 W15TGZyYbe1EkW0noZmVi31fnIHMoLTHLk0BkBS8jjbN1kzRclm6bmNfksxfpJCcH2nv
 e0qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164005; x=1796768805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Oen4BkP50VfsHZgER5DZEyI8vxUIz7NKE79hVctqLK8=;
 b=UHdE3W1pvm+BYmsHGWepdc3nYj8CM5msVhkoRWKHGwTuPmh5vtks0PgqzDEB+oC5tu
 l7qn+HXJub2KAZ74qTxiJGN8YDww8NWfIUJcSk13jbbMDLpmMXZl2DHtQa2tYZ7nhbcu
 Z86oEf3xLRTZfhYiyI7bJXFrTXXv+uG0PsLevA7tSCd/EJlzISoSxAcvusi5DA0DeOEv
 2v4PFldG0EwgkJU1OGfS5filR0RULRWtCLlSr/MZzd6cKLT6S4kxluLamBnCgHvRUiEd
 xSr9xkE9gVMGXCxsdDeQDcZnIMgt5CLfUcsXAYBgrGua5A6RFBFnqj6vVeKtTwgtUlKw
 99ZQ==
X-Gm-Message-State: APuU4Z/61BpdvI+49Izy6BHKR3l2ZoZr7y5fh2pQEq9gvBadJwxSuxJg
 5BwFK5m00cQgHtJ0Hv4dpIeHKeMi2Pgn594VCi+7sF7smVZvWMiZ3e4d+BfqgkP3fCZjFpLpHAn
 S9pANl5I=
X-Gm-Gg: AZFdTZfZ1DtCfMr0qp166G0nuA0msU14b53KagixqX+oG+UH8gM6icM6W0DXNhyiOd+
 vujY5gty5NBgf5DCs5qUTvd/BiPx4GUhkD1O99qTphtgfqrU9lrzL+O9nGAzOkTcH/kIw6r7J5f
 FyvTfk/o6TfhYFOrfYoWaROUJ/gqs4Lp/T4ncz7pfBQIuqbWiRGPhkY2BP/4DjtS78M0Ae5/YvE
 oxCK2bt1bBx4tTZQMEKwnEg/GgJAYF9IR0pVld3hmTH6oqv+hX4PsHCv+7UdsmC5n6NnkF+ZMMP
 +ObUAafDcom/vkW0LxN+fnTvWe9ZWwzhzTlbrXnLD0Obh4JXhJ4qZ3Ba+67yoUn++obY/e5mZri
 58zWZEpNHgDNRn4Fr6tpJZOT6o6F3qyPEXCCyRLvUMNNd/DwghKlBpzqE9EpZ/wZidZvWeRJL3f
 F67sW0lXRz3EB3PgzHBlA6F2eIYHLCOnq6UHG9nTA9+N/fl3uMjpxI83ZltxKPz0usm1FhraQ85
 5HmzsOn2mlFhhzn8FAp6ltikbK5licvAWYywYQWQynihX5PduU3qOG5d7pZnilGeMBXhQ7VtUaw
 IQGld7jkgA9eucVKBztGafl2+0WNPXKJAhSzWxkC8QWwhuYkFGGko/oyR6Mqo51EbpZsDEONAFY
 Xzt7B23bfII8/gSiDa5mc0yF83BYU4kykZzv8JSUmvwdb
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id
 ffacd0b85a97d-4abb18cbe21mr74440557f8f.26.1796164004941; 
 Tue, 01 Dec 2026 14:26:44 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:43 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 03/11] target/arm: translate-a64: query whether the page is
 an EGP
Date: Tue,  1 Dec 2026 23:25:35 +0100
Message-ID: <20261201222543.49402-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42b.google.com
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

The set of allowed BTYPEs depends on whether
code is running on an enhanced guarded page.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 79e10bec28..d5e4b3a8fa 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -29,6 +29,10 @@
 #include "qemu/log.h"
 #include "semihosting/semihost.h"
 #include "cpregs.h"
+#include "accel/tcg/cpu-mmu-index.h"
+#include "accel/tcg/probe.h"
+#include "exec/tlb-flags.h"
+
 
 static TCGv_i64 cpu_X[32];
 static TCGv_i64 cpu_gcspr[4];
@@ -10988,6 +10992,7 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
  * @insn: The instruction at the branch destination
  * @bt: SCTLR_ELx.BT
  * @btype: PSTATE.BTYPE, and is non-zero
+ * @btie: Whether the instruction is in an enhanced guarded page
  *
  * On a guarded page, there are a limited number of insns
  * that may be present at the branch target:
@@ -10999,7 +11004,7 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
  *
  * Return true if the branch is compatible, false to raise BTITRAP.
  */
-static bool btype_destination_ok(uint32_t insn, bool bt, int btype)
+static bool btype_destination_ok(uint32_t insn, bool bt, int btype, bool btie)
 {
     if ((insn & 0xfffff01fu) == 0xd503201fu) {
         /* HINT space */
@@ -11163,6 +11168,23 @@ static void aarch64_tr_insn_start(DisasContextBase *dcbase, CPUState *cpu)
     dc->insn_start_updated = false;
 }
 
+/* Disambiguating between EGP and GP, for FEAT_BTIE */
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
 static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 {
     DisasContext *s = container_of(dcbase, DisasContext, base);
@@ -11218,6 +11240,12 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     if (dc_isar_feature(aa64_bti, s)) {
         int btype = EX_TBFLAG_A64(s->tbflags, BTYPE);
+        bool btie = false;
+
+        if (dc_isar_feature(aa64_btie, s)) {
+            btie = is_enhanced_guarded_page(env, pc, 0);
+        }
+
         tcg_debug_assert(!s->btype_set);
         if (s->base.num_insns == 1) {
             /*
@@ -11229,7 +11257,7 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
              * We can check all but the guarded page check here;
              * defer the latter to a helper.
              */
-            if (btype && !btype_destination_ok(insn, s->bt, btype)) {
+            if (btype && !btype_destination_ok(insn, s->bt, btype, btie)) {
                 gen_helper_guarded_page_check(tcg_env);
             }
         } else {
-- 
2.54.0 (Apple Git-157)


