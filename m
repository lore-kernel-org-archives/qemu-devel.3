Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBDC606A31C
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 19:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utexas.edu header.i=@utexas.edu header.a=rsa-sha256 header.s=google header.b=kF6az+SV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXNy3-0002rT-3Q; Sat, 28 Nov 2026 14:20:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <samarthsarda@utexas.edu>)
 id 1xXNy1-0002qe-1v
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 14:20:13 -0500
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <samarthsarda@utexas.edu>)
 id 1xXNxz-00066O-5I
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 14:20:12 -0500
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-4a85c656c58so5541377fac.3
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 11:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=utexas.edu; s=google; t=1795893608; x=1796498408; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=a5Z6/aG4JIuCE/TBqWYQjputc4kTQODYAxHhGhnW2U0=;
 b=kF6az+SV4mTzR+Ke2ol9gFk202z2T6YfirxklwhqGTA6ZTbFKVBVd0kCuLoOHcs8tV
 cNEYrlJKzb2UWkKIaO+CH8dfz6jxX6/eQ6mRWK4LxQKAhuVPQaewENTstKHogkdjnAuC
 CpBkYq/LmY6nk6r4S1q97tHRuNLNyOl9LB9jUzV5KnHE++5dU+Komr9ciNoLBQIJcLLw
 mJ7ve+TM8wfsW3zrTMHdYmEGhKyCRBiaghz7KkKy3yWsciovZUqAc0SFGQV+cP9sVnUA
 T/1EmI5MXx9cBUUs92p0X2eUpbR1Iec9twbRTblzzoSu3ouIEFBgUsd8pfJHqd6bGHGc
 cDFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795893608; x=1796498408;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a5Z6/aG4JIuCE/TBqWYQjputc4kTQODYAxHhGhnW2U0=;
 b=yzUw/ZK0fFl3yO7pDHx1U2XzK6EqMaSODpwLsZNFmmiFLLEPlte6a5c4YKwlGMWkvt
 PslsTW0Q3Swf41dTqsqCIJ4RKjygUKUgQSKPLgRHicm61FO8VeYhi4U9j104KLztbmEc
 zBO8ceOwB5dO2jgUChrm2p2xEo3PvlpHg17J+BnaXT/Nw13hCN2T19Q8IJ1ZYe1DgcWp
 b/gGjszfgGyOZCrCJQM538oljsbUVNpTNXMn4eZ3fGtybLybw97MyHpMpC2M7JOc18TS
 63KAoWjwY1ugTUx+b3XfNMc1lPynV5XuEyxeSYsi4wtMTgb9uL82a7zVaN6OYKgmfF7n
 uOhw==
X-Gm-Message-State: APuU4Z86itj753NG8g3gEfWqsgmp/YkAW8+8a6kf8oXea9TcxqPkznG/
 X+5jicfC+14sNuGoGMIZrTx2feTfjPGbQPgrSbyUT3j3kDfTKfo5E6fzT0AIPBhv5+iqnVaBl6U
 5DjfIKupaAKnE8PFSyViyDX9P06a1qPvmalXbbiRyyxevYkcFTNDwODGSoHFeCXoNJVd58Qfb+Q
 vElFVTNOeiqsJ6DGRGW8AGeQsrFFHyCvI83kxSKjX3UAnjcHGm
X-Gm-Gg: AZFdTZcb/Z3cv+h1a/LIlIWvjp1lSi6kFdI0QUK+37MaWdkDDAt605pU9SJnWBpMdK5
 aYdSNsuU0w9aL40B43bc3Wchov8JSSdg/hskNTC7v5o5CEXdqGYQoD8T7kPSC+U35CqoYQLGpV4
 LWrPH/Ti/T/ZGMjIaElREm3gVA1rYpPpdD7LU2BP/wD+mYDvJ30woY5Wsyyt/06xz18z3BseF8T
 6q9V1dLQHeGN4myltBV2XEBN56VJwYomW28kRXA0WzQ6OOH4KN2NTNhCpdN7MV6Y3pxbil2LLVq
 sYRfNFweuXYmVnw/jvnUFP82Vj2PkYgcVO6CeYtN1wc1CMyi2THr6C8u1CqM5PSrGa46fwA/FJH
 CqVQ5floMwfd7jIPy77uWkQ30P1dupG63AlI5mQmb0WaxksBN/4eTtdUNmEsve9rhyOnVwjJ5W7
 UQjMekv5u+iyJ7NoZE5pC9UsPnylnHt9q7P8ktr0aHJgahxCU/nRpbhRivmJGLfZI7SOJ2vERek
 KnvNh+lOtHjqSK+59zSQ375+X+3GSqGkj/GYmqpbSvW2pQg3JeIYAbxkEFV4V+tiM8sQtIgvMve
 If+F1sKeC1gqWHhIligw/7Ya6QPpdEp8WKcnrYTe
X-Received: by 2002:a05:6808:2389:b0:4d6:9355:7547 with SMTP id
 5614622812f47-57a0c0a2226mr28497154b6e.66.1795893607603; 
 Sat, 28 Nov 2026 11:20:07 -0800 (PST)
Received: from ubuntu.. ([172.56.23.167]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a34252251sm21933082b6e.6.2026.11.28.11.20.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 11:20:07 -0800 (PST)
From: Samarth Sarda <samarthsarda@utexas.edu>
To: qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, qemu-riscv@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
Subject: [PATCH v2] target/riscv: Fix mnepc alignment for Smrnmi
Date: Sat, 28 Nov 2026 19:19:46 +0000
Message-ID: <20261128191946.5054-1-samarthsarda@utexas.edu>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:4860:4864:20::2f;
 envelope-from=samarthsarda@utexas.edu; helo=mail-oa1-x2f.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the RISC-V C extension is enabled, instructions may only need
to be 16-bit aligned. Some RISC-V implementations allow software to
dynamically enable/disable the extension through misa.C. That means
IALIGN can change while the CPU is running. When switching between
IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
when IALIGN=32. However, bit 1 must appear as zero when read under
IALIGN=32. The same masking applies to the implicit read performed
by MNRET.

Bit 1 of mnepc is being cleared permanently when IALIGN=32.

Our fix preserves bit 1 of mnepc if IALIGN is switchable
regardless of the current IALIGN value.

Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
Signed-off-by: Dana Coates <elladana.coates@gmail.com>
Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
---
 Changes since v1: Added a Resolves tag in the commit message in 
 place of our incomplete Reported-by tag line

 target/riscv/tcg/csr.c       | 11 +++++++++--
 target/riscv/tcg/op_helper.c |  2 +-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index af444e3e6f..bd395a129d 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5752,14 +5752,21 @@ static RISCVException write_mnscratch(CPURISCVState *env, int csrno,
 static RISCVException read_mnepc(CPURISCVState *env, int csrno,
                                  target_ulong *val)
 {
-    *val = env->mnepc;
+    *val = env->mnepc & get_xepc_mask(env);
     return RISCV_EXCP_NONE;
 }
 
 static RISCVException write_mnepc(CPURISCVState *env, int csrno,
                                   target_ulong val, uintptr_t ra)
 {
-    env->mnepc = val;
+    target_ulong mask = get_xepc_mask(env);
+
+    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
+    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
+        mask = ~(target_ulong)1;
+    }
+
+    env->mnepc = val & mask;
     return RISCV_EXCP_NONE;
 }
 
diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b9..001241cea1 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -543,7 +543,7 @@ void HELPER(sdext_ebreak)(CPURISCVState *env, target_ulong pc)
 
 target_ulong HELPER(mnret)(CPURISCVState *env)
 {
-    target_ulong retpc = env->mnepc;
+    target_ulong retpc = env->mnepc & get_xepc_mask(env);
     privilege_mode_t prev_priv = get_field(env->mnstatus, MNSTATUS_MNPP);
     bool prev_virt;
     uintptr_t ra = GETPC();
-- 
2.43.0



