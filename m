Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EED606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q3aq8Vd6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWJR-0002ci-E4; Tue, 01 Dec 2026 17:27:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJE-0002Zo-Vk
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:53 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJA-0001px-Hg
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:46 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so11830293f8f.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164002; x=1796768802; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nRTycDt9r+x8xX51CNJ9jbqX+RbzSJfgzuD8RcTwJIc=;
 b=Q3aq8Vd6W3CumHO8dvZ2cp2WVNz8ZD4bmzbKjYW8q3OtkSSClQXdBv2rv9XZTMhs3A
 ccUkQmM98TwdO45CyUQQKV7L3EaQ9MUM5z6VwPI8LFMmDh4mrdbDxMEm3vB9wU1hDD/C
 wKKArsO/2cgFhZbbwcv9euUSYXt6i3RAtET99x52NfidnrO5ocJO80Tb6ZoinqP61uQS
 iG65KZagS9A8rVjBkTtVdyb7H1XWmmA7GoTVof3KsvQ7cg8bnoJFhGIUmxouNuFsznHf
 gF1FGTFeW+V+axPHUTC1j8kra6w0jkAvUFuylR4pBLypGhrslgRSAhPiP74hy2sQU0tl
 I7OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164002; x=1796768802;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nRTycDt9r+x8xX51CNJ9jbqX+RbzSJfgzuD8RcTwJIc=;
 b=CyCJqYnwPRoNkEufBoKUisqhbLKGJdNaP4dhyisu2FAQQra0U+XXTHlt1zQ1IWt9vz
 NxIhvZ5UrEli9teVf3vq/mpq5FoJgSy6nctpLwrYtJWaDV2iOszruIkBCKoYHvuH92Q2
 2ylrUkRw+RXDJhwNTcMdJQSaSn81alsDZtfpp9yTKsyFrKOkYN7Iv1gcsTI8TRKv7Api
 rhc1sfJ3HOGka9jHiKLx58Por+DCnprVWHMLoBtdBNErOuxkOK7riLMU3pXbJBltRuvy
 6Klp5h0/oCr9mAV+Gyr3/3eJK5SRZxM5DYh5ZGGyLngD+6umIRPYeCeF73Oyq71YMu6/
 e1Vg==
X-Gm-Message-State: APuU4Z8iEfJkgQfSMWndzPrscz5uZvyUbFqevYNDunKSOVf91o7Z9J5c
 xumblJUoV4prQHNmENOG6tIZTecmtENTbadN7mHYqKM0iErXNCXDwTL7R1DtHAy/Cf4H7KmJWdc
 59/D0KA0=
X-Gm-Gg: AZFdTZcefgBbGAToTw9T+uVJHM5atHPCH6UApwiAIcmTVXIPspzv7jSiY2rzX+Bf6zQ
 60hqLLqKDxuh4PKmhJqWxzptSbUJRuBZQNmeX6Jl1+fsPop+vyfIxxfkYwvHavm7RYn+dypX2pX
 GTgWUEZLSXio4cz43f5wrrIXOJC2Mb4fwf8O/6019sZFrLZ1tNlzXYT+dYBRwTrx1OMtweZddxB
 Z5va4vfLc5g4QKT1UrKx0/hWZJXKMUCcbOlnTAU3aPc8/Z4V6q819/f6RwgjA/pz1PuffUtyzYU
 T/+Ae5hA+XW78wB0ECw94DbrKinapvIDVbACv+STxqvIaY6eMNTdBDCTEX4qjs4pYTeCeg29WtM
 zmz3/lxRrRU7CGKmsu9zjQIz1wtbbDIZnQMtQAG4Z33nOEREezzzLmuRqR96oIl4myxDC1Lg4fc
 iXJse/eJMhlFVhAuvTGrjkD+1VR7M0e9CJ7kp3R3mBWs8MC80iPfp402iSzxznGCuC5zSPugv7k
 WWQdRdwUbRw5Dfqkq/LL+IiVGjtTbn3Hztc3Tl2PWzgSVHVbk+HE7/RwB0uhG+9frvhCfDQFD8t
 g76LD31Rq9n7/ha/nOgPKrixsxgSI8TJCFxwZp4LjFa/uEOoQuYfiYqg3pMvlzycgoBiVSZjLsD
 XoI7X9nnPLZ3t8Mesv+4+ouWyS+/bE2ydZolJCIizCXEb
X-Received: by 2002:adf:e889:0:b0:491:da8f:7276 with SMTP id
 ffacd0b85a97d-4abb2dda221mr57523616f8f.26.1796164002351; 
 Tue, 01 Dec 2026 14:26:42 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:42 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 02/11] target/arm: cpu: handle 3-bit BTYPE
Date: Tue,  1 Dec 2026 23:25:34 +0100
Message-ID: <20261201222543.49402-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE extends the btype to 3 bits.

Take that into account for PSTATE and TBFLAG.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu.h               | 12 ++++++++----
 target/arm/tcg/translate-a64.c |  9 +++++++--
 2 files changed, 15 insertions(+), 6 deletions(-)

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


