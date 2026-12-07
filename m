Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6110D606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l2CEUZp4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaav6-0000iQ-Gi; Mon, 07 Dec 2026 10:46:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000f4-5d
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaus-0000Aq-4y
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:17 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c5273da69b9so430144166b.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658372; x=1797263172; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CWNUkIxQIAPNjxp/vErbthZuXja+VwlhTxp4zcn01uA=;
 b=l2CEUZp4hb2hH0n9zWfoybJmV9+k+K9NOc7Xl2PlCErTcofTelFEOqMyCB67G5PYwV
 P2EFPloWijRylMJqvuP/R+fmFFZdilLzx8FL5jVGdv5hg6tH2CfbVIXMbJo91iY6QQdG
 /LfixmGQIjckyXivQm1XcHmcjR/sWjqIZWWkJ50FlyyPEPCVR2H2DzNF/3GyEJYIr+gv
 aVyPnq0s4MxgZtpSdu3ewZZ0HnJctCuWnN2SYz+vKQS8Pk2p/4xgI1xZ1pl8JJgjLWwm
 unvCVMfNZ4nSv1DGOLNs0byUPFm5lRstED75b9iBqNUyKjy8uaioxtEsEx7uBZjyeLOj
 WOZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658372; x=1797263172;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CWNUkIxQIAPNjxp/vErbthZuXja+VwlhTxp4zcn01uA=;
 b=z9fIYtIuTj1IQCUnBlj+fh+OGjNo/5tEmJ+a+HY5IyYHjs6mgDayDrcMDWalfib+/Y
 63AueTKG1st5Q2LqM0RvuVVLdeWFqGS864/CN0fbTwKD96x2u3amyx5HOU0J+Iz4HWol
 EVKqUnM5c7s3CUMSwYvoOgs7eTWowIsvXZsiPoKBWDWQu7zE30xGaKbPq2oxus1vrjlo
 mEWLmxfm7rCk6LLv3rIpJoMoRfnponjUOFmt7VUcjLab0p4YQNozVr/LNu2ISh6FS5VJ
 6W6TkNsDLv4XUOTUSfdSpA2uv25Ft0jwkwyrl88O9MytRKo73Ibsikc0cAadR9qSvizk
 oWTw==
X-Gm-Message-State: APuU4Z/8wCVYNF/7WZay2JPYjEy4TRe7FsBnOhT2iuUAZVNqer+vaNA/
 4zZwdNvuroFg8Yms25sW7m7dq2vAxuzqmiCU4bLxdqDit9cuiT9b0B5Prmu+L3bLSyMdQLrwRkr
 DCzmkCJU=
X-Gm-Gg: AZFdTZfc5sCSz+wvVp7TuBByHT7QnA+L9aDPRfVCkRzu31DQbhBiPPnQvUfPc1MwFsr
 JQ07kBBHedyj07o1jprK+lk3Jkx/ENBzx5KdVQ8d9ydVeUki+OJ5W0V8LXwR5qdjQ4YVXfo7gvQ
 /LetkUuZTweD50RFEWbpK74qXO2nyLwHIu/AHaI80AuhXtDTb0BIJ4sCks0ejzYEUAJ+KZfpbWJ
 RRNigSAMwIp+pDEjOZUXy7w487ymVXBIdy/2v7FipQhcaHtfkG3YCHPNikYJFJNZukkaMdzU9eZ
 I96lNQCOAihfOJ6qPBE5utBgOx4ZbhuSA5HmhksEbk01r+b/aFukpBk5BM4z1gwHx7ve+yIS4s5
 fuR3nbYp4VIrVCYC8p0K8c3RQTdv/93ctZLUIdeJ9mTkWpXMNs0YtZeF6yEVAR19az64mGBCqe1
 Xw8Hs6miXdSq1733JG661GB6dOZ8bPQPByDuxKtBxut77wc4qIVz8lg8NpyCX1j2ZQ6mJsDWpjz
 0FpcXkSgGN9fcqkiT2QwdchIFE5V9cSQbhOwYSe5oyTI4a3356hgxAfdEr4kSX4JD2NOGCPKOvD
 iDPKxEaM0vWa2MI5SkX9eTcv9RAaftIwm/UU4vyfVPkKOl6EGqrHFjTOeIdclgeaiIShszBbWKD
 25EjNLXgA5w+BQao1gFnqqLsAV0vR8qKzCMzASZJQI3k4
X-Received: by 2002:a17:906:f106:b0:c55:36c9:5907 with SMTP id
 a640c23a62f3a-c5536c95b78mr298155566b.10.1796658372044; 
 Mon, 07 Dec 2026 07:46:12 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.11
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:11 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 02/10] target/arm: cpu: handle 3-bit BTYPE
Date: Mon,  7 Dec 2026 16:45:59 +0100
Message-ID: <20261207154607.18329-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62f.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE extends the btype to 3 bits.

Take that into account for PSTATE and TBFLAG.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu.h               | 12 ++++++++----
 target/arm/syndrome.h          |  2 +-
 target/arm/tcg/translate-a64.c |  9 +++++++--
 3 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f501..0602accd0f 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1599,6 +1599,7 @@ void pmu_init(ARMCPU *cpu);
 #define PSTATE_A (1 << 8)
 #define PSTATE_D (1 << 9)
 #define PSTATE_BTYPE (3 << 10)
+#define PSTATE_BTYPE2 (1 << 14)
 #define PSTATE_SSBS (1 << 12)
 #define PSTATE_ALLINT (1 << 13)
 #define PSTATE_IL (1 << 20)
@@ -1615,7 +1616,8 @@ void pmu_init(ARMCPU *cpu);
 #define PSTATE_UINJ (1ULL << 36)
 #define PSTATE_NZCV (PSTATE_N | PSTATE_Z | PSTATE_C | PSTATE_V)
 #define PSTATE_DAIF (PSTATE_D | PSTATE_A | PSTATE_I | PSTATE_F)
-#define CACHED_PSTATE_BITS (PSTATE_NZCV | PSTATE_DAIF | PSTATE_BTYPE)
+#define CACHED_PSTATE_BITS (PSTATE_NZCV | PSTATE_DAIF | PSTATE_BTYPE \
+    | PSTATE_BTYPE2)
 /* Mode values for AArch64 */
 #define PSTATE_MODE_EL3h 13
 #define PSTATE_MODE_EL3t 12
@@ -1656,7 +1658,8 @@ static inline uint64_t pstate_read(CPUARMState *env)
     ZF = (env->ZF == 0);
     return (env->NF & 0x80000000) | (ZF << 30)
         | (env->CF << 29) | ((env->VF & 0x80000000) >> 3)
-        | env->pstate | env->daif | (env->btype << 10);
+        | env->pstate | env->daif | ((env->btype & 3) << 10)
+        | (((env->btype >> 2) & 1) << 14);
 }
 
 static inline void pstate_write(CPUARMState *env, uint64_t val)
@@ -1666,7 +1669,7 @@ static inline void pstate_write(CPUARMState *env, uint64_t val)
     env->CF = (val >> 29) & 1;
     env->VF = (val << 3) & 0x80000000;
     env->daif = val & PSTATE_DAIF;
-    env->btype = (val >> 10) & 3;
+    env->btype = ((val >> 14) & 1) << 2 | ((val >> 10) & 3);
     env->pstate = val & ~CACHED_PSTATE_BITS;
 }
 
@@ -2580,7 +2583,7 @@ FIELD(TBFLAG_A64, SVEEXC_EL, 2, 2)
 FIELD(TBFLAG_A64, VL, 4, 4)
 FIELD(TBFLAG_A64, PAUTH_ACTIVE, 8, 1)
 FIELD(TBFLAG_A64, BT, 9, 1)
-FIELD(TBFLAG_A64, BTYPE, 10, 2)         /* Not cached. */
+/* formerly BTYPE, can be reused */
 FIELD(TBFLAG_A64, TBID, 12, 2)
 FIELD(TBFLAG_A64, UNPRIV, 14, 1)
 FIELD(TBFLAG_A64, ATA, 15, 1)
@@ -2612,6 +2615,7 @@ FIELD(TBFLAG_A64, FPMR_EL, 45, 2)
 FIELD(TBFLAG_A64, MTE_STORE_ONLY, 47, 1)
 FIELD(TBFLAG_A64, MTE0_STORE_ONLY, 48, 1)
 FIELD(TBFLAG_A64, MTX, 49, 2)
+FIELD(TBFLAG_A64, BTYPE, 51, 3)         /* Not cached. */
 
 /*
  * Helpers for using the above. Note that only the A64 accessors use
diff --git a/target/arm/syndrome.h b/target/arm/syndrome.h
index 2a6fa903f2..ee78584384 100644
--- a/target/arm/syndrome.h
+++ b/target/arm/syndrome.h
@@ -452,7 +452,7 @@ static inline uint32_t syn_pactrap(void)
  * ISS encoding for an exception from a Branch Target Identification
  * instruction.
  */
-FIELD(BTI_ISS, BTYPE, 0, 2)
+FIELD(BTI_ISS, BTYPE, 0, 3)
 
 static inline uint32_t syn_btitrap(int btype)
 {
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index b356393661..79e10bec28 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -170,8 +170,13 @@ static void set_btype_raw(int val)
 
 static void set_btype(DisasContext *s, int val)
 {
-    /* BTYPE is a 2-bit field, and 0 should be done with reset_btype.  */
-    tcg_debug_assert(val >= 1 && val <= 3);
+    /* BTYPE is a 3-bit field for BTIE, and 0 should be done with reset_btype. */
+    if (dc_isar_feature(aa64_btie, s)) {
+        tcg_debug_assert(val >= 1 && val <= 0b111);
+    } else {
+        tcg_debug_assert(val >= 1 && val <= 3);
+    }
+
     set_btype_raw(val);
     DP_TBFLAG_A64(s->tbflags, BTYPE, val);
     s->btype_set = true;
-- 
2.54.0 (Apple Git-157)


