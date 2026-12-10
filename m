Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35234606A696
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WO8QhncS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYA-0000h2-RY; Thu, 10 Dec 2026 07:47:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX7-0000Uk-KM
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:13 -0500
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX3-0000wT-Hn
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:00 -0500
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6bc91681ccbso727959a12.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906755; x=1797511555; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wMp3JAzAzBGBsSLmV9a11JxupBZkBjehjLCEq3DJyiY=;
 b=WO8QhncS4Y295oH33PUx+8dj0aRMv561yYqABa2e/xDiN7TJoqbW71PKxDG6v1N69A
 4UOurwM/IZso7is14TzeEtu37it0U/O+W5Zc8j78X6ZaFkaF2tUx3Xlb0XjB//1+v7F2
 eDXcSrcnQoy3mGDm+MblBY2yCpwc68NOyKXlzV3ckR38DYXoJm4AvP7gbnTmPvnzksC+
 85HkR9ZzAb2huy7V0xOi5ql7WFf7mPJrSeRdXYw13+pgOMLLlb6GtZa1KjGulfShcBoB
 0YHMCrvBts5thTF7Xvy9SKGJf+PgypO6xQyu+ZYE8gvfdRTC2+q+FjlICuIKsMLx90Rx
 Hg4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906755; x=1797511555;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wMp3JAzAzBGBsSLmV9a11JxupBZkBjehjLCEq3DJyiY=;
 b=lYjkNKt9h6WM+HoGsHcctRElyrSGSQHFn++eFYq+m7vtPBQ9GTl8onjLxM5uQ1Buf8
 MaRpbRxoCIggy4Ej1OcnICv2QHOioTlHGNV9zaW/6siy8Kc/SiKfkek+6giDs/PkggM7
 d9FX+TrrnfVEhWoF8572xldH/hrvonK5ZrLgtRkWyslgelFU3/idUQgMRYm0HxoLnWGR
 RZn7s0gOX2QSM8bqgOLxb9AqncDFXIgQ8vPMF4ogZELTKxXnMsQWz69c80vYvah8ESRe
 NMv1qPlubXdg7ywx6OjYRGkJhlM50kt/4Y3LXilp7I0uH1E+qrZlxvLIsgN/MA4+3iQv
 zLGQ==
X-Gm-Message-State: AB4q+uHZ9y/Mp3J7z9XYAF8Sjq/2uSyFL1nm+jF1t8C55M0w0w9AirFr
 AEvXNxJvNQAPCwAzyTp5+28qsOXerDjOimLmPuXjZQJnIMAWon216N2JhKeHLnRXHPgPvJFPtw0
 ciols35U=
X-Gm-Gg: AZFdTZeNlIH0LlXwaOfyoa5OLC8Y08/xWWY5j2D6m7N9L7d4oEuU1goh8K1Yj6tmeJq
 u9pS6lqpkZ2gHGPxZLFQOAlnAZzCV4SUnyTNpPJB6fbkO2sJpreTvlDcvISR4LGrXqjx/iwGgxL
 mr4YZ9Dvr3fTed/WU+KUDxctGCNVckQ2oeGJsPA1CAJl6pi5/FrBmF13xEnFlCaBO5g+D2WLHDs
 9/reIGZa7gq8h/30PcDb0gbtgjpDXrxO2i7FXh3sMW8BCJtweFrioQJThug0vNC32eQ74R4MWnQ
 3NHkZlKx4chpefkmtf6oTy6r7702hIutpDngbqNTytMZ6usT4w+Y+4G9ChhvVYpEQW+rCNtZ01H
 JjY13pquRZELev0DecQT+/CScpS3DJL7Vd0XUSaJy20i3G9o8qPtONuOogV6fxguAlT7dSeRs4b
 RSlbnANy3iDV1g/fFNf32OVVt5SjfRRLkXZCRmOd3w1xDmWfMWsiWA8OXkkWVewiagK16GUeOLF
 ZSeIV6Ce9BerbAKaU5hGgUYthCef7G5Gi6K3EuDHKUljhOeIUp50OIx5c+A3lUGBX/0MU//O+hw
 rSGKKyz7BUCeeGNuDQNkLxiyFnxJBoThUtGaRxCox3jDz2LukomFsZEKk83sIu9FoV6Afju8buI
 REXcrWV98v7dwKPD8s1E7Jkyc7BNKuJ7/2h7lAA3KhWPEBg==
X-Received: by 2002:a05:6402:234b:b0:6bc:4863:5704 with SMTP id
 4fb4d7f45d1cf-6be6600f51fmr4128790a12.31.1796906754626; 
 Thu, 10 Dec 2026 04:45:54 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.53
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:54 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 04/10] target/arm: aarch32: add BTI tracking for tbflags
Date: Thu, 10 Dec 2026 13:45:39 +0100
Message-ID: <20261210124545.79727-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x536.google.com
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

Armv8.1-M has BTI, track it using the same
env->btype as on AArch64.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu.h        | 10 +++++++++-
 target/arm/tcg/hflags.c |  4 ++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 439b5f52f9..54e5bde416 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -292,7 +292,7 @@ typedef struct CPUArchState {
     uint32_t QF; /* 0 or 1 */
     uint32_t GE; /* cpsr[19:16] */
     uint32_t condexec_bits; /* IT bits.  cpsr[15:10,26:25].  */
-    uint32_t btype;  /* BTI branch type.  spsr[11:10].  */
+    uint32_t btype;  /* BTI branch type.  spsr[11:10]. M-profile: epsr[21] */
     uint64_t daif; /* exception masks, in the bits they are in PSTATE */
     uint64_t svcr; /* PSTATE.{SM,ZA} in the bits they are in SVCR */
 
@@ -1593,6 +1593,7 @@ void pmu_init(ARMCPU *cpu);
 #define XPSR_N CPSR_N
 #define XPSR_NZCV CPSR_NZCV
 #define XPSR_IT CPSR_IT
+#define XPSR_B (1U << 21)
 
 /* Bit definitions for ARMv8 SPSR (PSTATE) format.
  * Only these are valid when in AArch64 mode; in
@@ -1706,6 +1707,7 @@ static inline uint32_t xpsr_read(CPUARMState *env)
         | (env->CF << 29) | ((env->VF & 0x80000000) >> 3) | (env->QF << 27)
         | (env->thumb << 24) | ((env->condexec_bits & 3) << 25)
         | ((env->condexec_bits & 0xfc) << 8)
+        | (env->btype << 21)
         | (env->GE << 16)
         | env->v7m.exception;
 }
@@ -1741,6 +1743,10 @@ static inline void xpsr_write(CPUARMState *env, uint32_t val, uint32_t mask)
         /* Note that this only happens on exception exit */
         write_v7m_exception(env, val & XPSR_EXCP);
     }
+
+    if (mask & XPSR_B) {
+        env->btype = ((val & XPSR_B) != 0);
+    }
 #endif
 }
 
@@ -2577,6 +2583,8 @@ FIELD(TBFLAG_M32, FPCCR_S_WRONG, 4, 1)          /* Not cached. */
 FIELD(TBFLAG_M32, MVE_NO_PRED, 5, 1)            /* Not cached. */
 /* Set if in secure mode */
 FIELD(TBFLAG_M32, SECURE, 6, 1)
+/* B: set on BTI-setting instructions. */
+FIELD(TBFLAG_M32, B, 7, 1)
 
 /*
  * Bit usage when in AArch64 state
diff --git a/target/arm/tcg/hflags.c b/target/arm/tcg/hflags.c
index c0b47f484e..bfa61ab80c 100644
--- a/target/arm/tcg/hflags.c
+++ b/target/arm/tcg/hflags.c
@@ -834,6 +834,10 @@ TCGTBCPUState arm_get_tb_cpu_state(CPUState *cs)
             if (mve_no_pred(env)) {
                 DP_TBFLAG_M32(flags, MVE_NO_PRED, 1);
             }
+
+            if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
+                DP_TBFLAG_M32(flags, B, env->btype);
+            }
         } else {
             /* Note that VECLEN+VECSTRIDE are RES0 for M-profile. */
             DP_TBFLAG_A32(flags, VECLEN, env->vfp.vec_len);
-- 
2.54.0 (Apple Git-157)


