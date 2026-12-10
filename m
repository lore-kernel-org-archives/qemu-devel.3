Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3099606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cRsdk3XF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYa-0000tp-Om; Thu, 10 Dec 2026 07:47:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXD-0000Wh-3K
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX5-0001Dp-Bp
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:02 -0500
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6b167ffd132so3719236a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906756; x=1797511556; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9BAMQu3G4DeL7qlj6XcgbEOjJ3u0fOixizRqsIEIPts=;
 b=cRsdk3XFyi9vgS3JiamdpzpxbzWs1Lijnih0KqC6kTQZsbHN+Wvg5tX9x/BZdn+6bT
 CD78ISvP06hoW6lno7JtLzJO0SIomJ3g27tvErsps+P4Vbd40fIOj1b0fGBpb2q3LwnE
 iOAIVHK/dLbEJaOigs0Ml4KH7cJ73hg4F8IfMtw91+t17QS4EZhMsGKjtIIDS/L30jGB
 SlO7hKRJAWcZMX52t2mc8THNdrj6enUNIH5ZzB5qKMn8++qK7mCGVxirsQd+h+CQP84d
 ekWD25JaYgFt211jmRGc0eDgp7htMTODP0TyVZnDzB0ZGlViJZ22O25Ko8WacS/fho7e
 iQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906756; x=1797511556;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9BAMQu3G4DeL7qlj6XcgbEOjJ3u0fOixizRqsIEIPts=;
 b=jd/oP9oCDltxH5ogAiFa/zrzNNJAXjlolEhlf8ENZBV4ysWL/oPioACVq2v1VfmNhI
 sV6+LwB+zOU4EBpMYN1Pj02CohKQgO7RrESHIFI72qbsZGRgWhlJJtnkq9nngOm3d9Bs
 1t52FYldsPsFIYYHjXlnEtT0nXcylhDpLSV/VJpzOg9MRy/VRDCrTxFtJcwnKS50chew
 qp/eQY1+JwwSHZbMLBSU8IQ+W1qHJgj+F5DCYsqT23ccZYCOKGE7g4rnrzeyL5rF1yek
 sykCJM2uEm4j6ZPGmHguU/BiFTXJhZV0QFFbrvRQU+wUNW6vzUnEflmuTeVAlddXKeKF
 HvLw==
X-Gm-Message-State: AB4q+uF7QgC/X9xjN6VNcKwk/51jJo07h7ZWmLaXYbfKtwVNNzj+ubx3
 lWfnUuyQmULWwmFusIduaOkJU4MhmAHgajUT+ry1JigXQKLMABLI/lCnTvomNTuruGcVWtMNiAp
 LPRZ+fhA=
X-Gm-Gg: AZFdTZfwuZbm51krzKqzQDklRW1u+gShnZFPgvfCvhiYEOkTBUfUH/dKAKbftZjhb/M
 fZ2CuwaJ5pwwHWaD2+duBvypC14aI7kg8PrRMvmDw7KwxS1FZr9FrplKIgeI98IGZ5rYLqLHmVn
 hKHC5E5DJe02kh331SlGyjW52iALN0eHB9Ikvgvq6/5jTa369qO8Z8d2+zH3qWXjgmGRHcF4tAJ
 GVK2RN7r8ZUEkcWP3DS/4+YWZ9uFQe1xrEMWhgYPTl1egReaEfVfbeLhQmDKq/eN8ADSZtdE0lR
 x+huk7RxeP+CoYbbz9MgIJBCZVMhzbHGoPf8bQRdX5MYUn6ntw+Dys5JjPOsultU2lNCBatvHpo
 mbQj0RoOzQhk/ZngdtCBrVlZgL8QduAEhxSxjnoVYPwaLZK+D86MBvh37gFOUo1QJcT+7Vk2lxX
 Vj0CuaCVXHYE94eh8RAduQHe3K9Qb08UEK1v0/j9cPyHooRD38rY62omEQzGvShI3hpfXjgKvk+
 F0qDpcWO36xT8Qz+fErQvrjhuFQxbv9mZ2jydzzWjr30q2pEwqWzArkIhpTdLkY4FcFbJKk3M7A
 WGH2321oDAVhxOCNHNw1KsRObuMcvNk/788Pc4aMxgAQxjGVMqvx0ivwI+WcFfA6emHTDdJ1kGs
 buAOpDJdShvXu0EkE1Gr2pLLr/chL9UIQdtuMdseSwDyY
X-Received: by 2002:a05:6402:2410:b0:6bd:ad74:895a with SMTP id
 4fb4d7f45d1cf-6be65e0891cmr3274341a12.21.1796906756362; 
 Thu, 10 Dec 2026 04:45:56 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.54
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:56 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 05/10] target/arm: aarch32: make arm_v7m_mrs_control aware of
 priv level
Date: Thu, 10 Dec 2026 13:45:40 +0100
Message-ID: <20261210124545.79727-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Armv8.1-M Arm says that CONTROL should be readable from unpriv.
Expose the user-mode BTI enablement value in that case too.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/gdbstub.c      | 3 ++-
 target/arm/internals.h    | 2 +-
 target/arm/tcg/m_helper.c | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/target/arm/gdbstub.c b/target/arm/gdbstub.c
index d6e29c4cf4..6972385dd4 100644
--- a/target/arm/gdbstub.c
+++ b/target/arm/gdbstub.c
@@ -411,7 +411,8 @@ static int arm_gdb_get_m_systemreg(CPUState *cs, GByteArray *buf, int reg)
      * banked and non-banked bits.
      */
     if (reg == M_SYSREG_CONTROL) {
-        return gdb_get_reg32(buf, arm_v7m_mrs_control(env, env->v7m.secure));
+        return gdb_get_reg32(buf, arm_v7m_mrs_control(env, env->v7m.secure,
+            arm_current_el(env)));
     }
     return m_sysreg_get(env, buf, reg, env->v7m.secure);
 }
diff --git a/target/arm/internals.h b/target/arm/internals.h
index d888a6c942..8bdcae3098 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1832,7 +1832,7 @@ static inline bool arm_gdbstub_is_aarch64(ARMCPU *cpu)
 }
 
 /* Read the CONTROL register as the MRS instruction would. */
-uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure);
+uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure, unsigned el);
 
 /*
  * Return a pointer to the location where we currently store the
diff --git a/target/arm/tcg/m_helper.c b/target/arm/tcg/m_helper.c
index 8561247ed0..3740057204 100644
--- a/target/arm/tcg/m_helper.c
+++ b/target/arm/tcg/m_helper.c
@@ -59,7 +59,7 @@ static uint32_t v7m_mrs_xpsr(CPUARMState *env, uint32_t reg, unsigned el)
     return xpsr_read(env) & mask;
 }
 
-uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure)
+uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure, unsigned el)
 {
     uint32_t value = env->v7m.control[secure];
 
-- 
2.54.0 (Apple Git-157)


