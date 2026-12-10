Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B59606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QHnCHHml
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYF-0000iV-Uq; Thu, 10 Dec 2026 07:47:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXD-0000Wk-5T
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX5-0001St-Nr
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:04 -0500
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so2536412a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906758; x=1797511558; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8YHmdee+qnQE3dRkuCczJz8pkOhCpPHOnsP8Ma+D7sk=;
 b=QHnCHHmlbbYUpF6zX3Y8G1CwHEOuDcBNPyCCJoCkVOkFsmLgK7YwCr/Wt9H0D0QGle
 ZLHVt6o6eGmDHqJV8TWCrnASC/rtFmFjWSzAkKDbqTNkAJIfTRQPqLQtVPUSbyQ2v8IZ
 b5ylSNGi3LDn1q8PZGmoNqVzjHo2aPlfWrHkMOmrdWQnBck3wYYhQ7hlqRUyUMU+UfFC
 skT5Aij8FeK94VZsuQJUn2IBVRtufbQvnxZHRzpFTc9KOQZHMtQMy8K9NANbDo1beSP9
 LES+QzXdWXBZWc6baJfJJVhFEd9fIu7NSZ4P6wgPl8dGEX3BsJNVJUpXpnn1OEzRoQkQ
 xPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906758; x=1797511558;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8YHmdee+qnQE3dRkuCczJz8pkOhCpPHOnsP8Ma+D7sk=;
 b=h3+YaqNW+2QoaiY+64NL/UANgs7yh/9LvLtQ3exYm+UISECv124NKB3k7gJzShvZiQ
 UrX5iPq6kYOOu9f91V0hrhjMMA3WL3Zq3X7FdUOzQvOmlk8f547WRGvj81AgCn7wIE1y
 BTmR2h99H8nbAOFnEF2EtH7DcFeSWc7Ro6/aw/abP4wcKknHrji6AHXuoobjh6J/jzaA
 9OYphvcypObo+yv/4RTZPDud54TSQ55NV44ltVfreZAE3naxAGwA6ZoOqIL9U7SWE2R7
 ThCe/sy0CzwDu+QkIR+k+aSdZxo32qxfcF5u4TkLHXdPNIkQMuC8xPPIQAHeiISkHw9c
 s0hw==
X-Gm-Message-State: AB4q+uHs3VGu7WdR3Oppc1NNRq64JbpJiCyIGU5VL3Tym2MRWi/iHwwe
 l71g4pVbs4/JDDflNzLRuN5cqXE9eagzsLXXHngNslbNM6H3q57U7UmJ+L06uapP4ps4kFuwPYu
 vtK9aqO0=
X-Gm-Gg: AZFdTZeb9KlzYMAgiCkU0+FhI4ujZhBsVuNsR907x2edaMOF0lcIA0aUXOlhE9C9DFr
 Y6yQTcQPTCmuxQtgX2gUkvvG7Uc0Jv+IeLb2UFv+MdYCTv51us7alZhnmtXvbPr+Gq96BLRt+vh
 ZBAPQxbgf4XwMQvVGQVlZNuWD1OpcSm70CFvcOBum4715AJKRDofq62oXzyckF3hZVh1B2/jHGj
 5flvVYVXH7Pb/eqgpq6PGoA7Kj+sytUpS6n77vGvTeeioB6NrY8n5d14wO5TCMKEEijVIipia1u
 qHl2hnu2Bl4NiYoPmcKqe9E0b+JZPEdiSVneZa0UxFcOAadz6tMtb0xUHK+/ffFFQe/6VgW9tyB
 JBmpVHogWHRWMKe4t/dQnh9L/EU6Epm4jP4+wiXfD5N9Gecw01boyNXMSpS4LquXBP32TYggDse
 oy1DK+liDTLKY3i20AbYVg2vhv/7j1GQXsFaUSHrq7o6xSDEy/D5wwKu1OyMGBFVouv+rzgflP7
 q+r2JO2hfCul4iLb1OVm/aTneqM/YlBOX3kkL8h4VH5pscuZ/0uLPLJ9UZZAXYMRmiu7LW7MgQ0
 G9y5ee703A/1z+mnjjOksd+qs/bykfZZJXAZGOrMicUigZjIC55nPNyv9Vd/VJYc+JDyx1GY1XZ
 JVTAMESIY66k9cN2y9rVhqR1HiEMb1Jk/LlaKKcwfe8a+
X-Received: by 2002:aa7:d34c:0:b0:6ba:139c:47b2 with SMTP id
 4fb4d7f45d1cf-6be65f717e0mr2687873a12.25.1796906758094; 
 Thu, 10 Dec 2026 04:45:58 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:57 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 07/10] target/arm: m_helper: CONTROL and EPSR for BTI
Date: Thu, 10 Dec 2026 13:45:42 +0100
Message-ID: <20261210124545.79727-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x535.google.com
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/internals.h    |  2 ++
 target/arm/tcg/m_helper.c | 22 +++++++++++++++-------
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index 8bdcae3098..cd0f27ca0d 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -93,6 +93,8 @@ FIELD(V7M_CONTROL, NPRIV, 0, 1)
 FIELD(V7M_CONTROL, SPSEL, 1, 1)
 FIELD(V7M_CONTROL, FPCA, 2, 1)
 FIELD(V7M_CONTROL, SFPA, 3, 1)
+FIELD(V7M_CONTROL, BTI_EN, 4, 1)
+FIELD(V7M_CONTROL, UBTI_EN, 5, 1)
 FIELD(V7M_CONTROL, PAC_EN, 6, 1)
 FIELD(V7M_CONTROL, UPAC_EN, 7, 1)
 
diff --git a/target/arm/tcg/m_helper.c b/target/arm/tcg/m_helper.c
index 3740057204..9eb42398a5 100644
--- a/target/arm/tcg/m_helper.c
+++ b/target/arm/tcg/m_helper.c
@@ -67,6 +67,12 @@ uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure, unsigned el)
         /* SFPA is RAZ/WI from NS; FPCA is stored in the M_REG_S bank */
         value |= env->v7m.control[M_REG_S] & R_V7M_CONTROL_FPCA_MASK;
     }
+
+    if (el) {
+        value &= ~(R_V7M_CONTROL_BTI_EN_MASK | R_V7M_CONTROL_UBTI_EN_MASK);
+        value |= env->v7m.control[secure] & R_V7M_CONTROL_UBTI_EN_MASK;
+    }
+
     return value;
 }
 
@@ -96,7 +102,7 @@ uint32_t HELPER(v7m_mrs)(CPUARMState *env, uint32_t reg)
     case 0 ... 7: /* xPSR sub-fields */
         return v7m_mrs_xpsr(env, reg, 0);
     case 20: /* CONTROL */
-        return arm_v7m_mrs_control(env, 0);
+        return arm_v7m_mrs_control(env, 0, 0);
     default:
         /* Unprivileged reads others as zero.  */
         return 0;
@@ -2193,7 +2199,7 @@ static bool v7m_handle_execute_nsc(ARMCPU *cpu)
     env->regs[14] &= ~1;
     env->v7m.control[M_REG_S] &= ~R_V7M_CONTROL_SFPA_MASK;
     switch_v7m_security_state(env, true);
-    xpsr_write(env, 0, XPSR_IT);
+    xpsr_write(env, 0, XPSR_IT | XPSR_B);
     env->regs[15] += 4;
     arm_rebuild_hflags(env);
     return true;
@@ -2460,7 +2466,7 @@ uint32_t HELPER(v7m_mrs)(CPUARMState *env, uint32_t reg)
     case 0 ... 7: /* xPSR sub-fields */
         return v7m_mrs_xpsr(env, reg, el);
     case 20: /* CONTROL */
-        return arm_v7m_mrs_control(env, env->v7m.secure);
+        return arm_v7m_mrs_control(env, env->v7m.secure, el);
     case 0x94: /* CONTROL_NS */
         /*
          * We have to handle this here because unprivileged Secure code
@@ -2671,10 +2677,11 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
                 env->v7m.control[M_REG_S] |= val & R_V7M_CONTROL_FPCA_MASK;
             }
 
-            /* Only update PAC_EN / UPAC_EN if PACBTI is implemented. */
+            /* Only update (U)PAC_EN / (U)BTI_EN if PACBTI is implemented. */
             if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
                 uint32_t enable_mask =
-                    R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK;
+                    R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK
+                    | R_V7M_CONTROL_BTI_EN_MASK | R_V7M_CONTROL_UBTI_EN_MASK;
                 env->v7m.control[M_REG_NS] &= ~enable_mask;
                 env->v7m.control[M_REG_NS] |= val & enable_mask;
             }
@@ -2851,10 +2858,11 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
             }
         }
 
-        /* Only update PAC_EN / UPAC_EN if PACBTI is implemented. */
+        /* Only update (U)PAC_EN / (U)BTI_EN if PACBTI is implemented. */
         if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
             uint32_t enable_mask =
-                R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK;
+                R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK
+                | R_V7M_CONTROL_BTI_EN_MASK | R_V7M_CONTROL_UBTI_EN_MASK;
             env->v7m.control[env->v7m.secure] &= ~enable_mask;
             env->v7m.control[env->v7m.secure] |= val & enable_mask;
         }
-- 
2.54.0 (Apple Git-157)


