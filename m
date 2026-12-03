Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF13606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r143mlXr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jQ-0003xk-2x; Thu, 03 Dec 2026 06:12:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iy-0003d4-2q
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:40 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-00085X-LQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso12729353f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296296; x=1796901096; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rF1TGYotra5Ji6l1j7j9cUDm+mW2PgjdqQ5DibPzGd4=;
 b=r143mlXr/0a1XmVFkBTOaIl+xg0F315T2Fuw/NJZWvU9cztN2QnPJOdtYRxMR02llB
 ojt7yZbmXm5XMx6ZemFFaFaEAylqHdgYWvjCMjMd8cIxTY3sn34LqXpp9UYCIRPMrF9E
 uLxCkCRlemSqfmj/flnNwZI/iSJBtLGEsUNA/ec6lO+IVZaqIW9lQJGTNRlG6JWALIXH
 h9ubVp2vSl6nl5Il1q1MxSyUjXU3cHffQLC6vcj7rlzEE9lJT0RLA10lF5YgHBWYyBGS
 Xtx/s5nsNvEh+lH0ICdovZfsSQklcIJK7RFxusSHRYnHkpZhqWnT+XW8UVb0by4UpTRP
 Vlqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296296; x=1796901096;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rF1TGYotra5Ji6l1j7j9cUDm+mW2PgjdqQ5DibPzGd4=;
 b=fHVXgyjdsmq02px4dqy5XW2qHXurV1GY/yy97NqVv2AUHfdn5VYr8qgns9f5Aq2IMP
 Skit7i/SG2feCJlemd4PfZPwHBPJ9lU6FLSbsT1ktP+O6ab+i/H2EJ79F5F3nOfLsEyJ
 Pj8pfo8tZ7zzVADagU2uFoKaqszGkIJOmua5kBB4xgrJvEz0oSSpyI/iRhO0/5y63nmm
 lPBjlNi5FcA/rMc1BgYZ1Wl9mr9tPhp+rMpMAR2GApgPmPoKhh5KAZUDu+2nil922Sqa
 UVGjm1iWPba9UxRPA57kUUrMlZU5HxR02JoAFje/YH00I/AnvI6JayGhtbH+fAz1BVjE
 D+lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEt2fVM9pIFzMl1gmLB4LrOsx3k/Vt0g3psnX/mFVQTqJ2ChJje96AABtWFf9sGLQNLreqcMeP1PxMT@nongnu.org
X-Gm-Message-State: APuU4Z8hJTIzueax+q1V9YWFhkjma3dezNKc1uUe8QL07EJV2Psme/0+
 A1wqxPmIAsh57bwxVZJtQBHHPxwsDeeiVv9Zp3Coal+o5LhmIB1gOJURHlZcZvo8T+sPSWd3uHR
 zhd/P
X-Gm-Gg: AZFdTZdBdSufNEt1cofwIwxiKtUjdzinymodO0dueiquMgCaMQPnwsJfHf+crbkpy6h
 +ntl2vUChQo5959rv3n8QvAti0ywOJQrNVoIDeuQ65L5pzMrd168QNrFeFZ40LAkYqzQzcbb49B
 lCu6bKR9TWM8mrcbP/FQseNWL3i1jG54bNAKGX7cAYZwLvzEjZhzggiNMcyVx3tBguDc22pgjbl
 L3b5RQUsca3QIoDOchbscifpNue4f0tgTnz9iR8GXNLSt4ZMcZ5dW1svwxuFPlr/15hfOs5wKY+
 vCVAeG+A5+Y1EDqQPGx7Rt92lEXbvQMu7g71OPtyIxjHZLZoMO+TW1sbHaJap6OfONgyjtQpXCz
 AxXRKOPX6wekT4BFJ0HdwytzpcN+bUdN7oTK4pdZrX7jpH2P+ALt2JVeLwNN75agsDqShkLoiFy
 HvnL6FNigCBOf9/BIHedBZuHXKMoWOipZyHOOR5ZGQDbQnqTNK3snARKUT6/U4N2qMpqYcMN3Io
 x+I3vkG9XU0VDdMvl0wbxOnrKGt9Y1hStPw8WsdldHjMxwC00IwZjCn3Ww0yOxVvV7slKKF8qlL
 mXJ+0fUFGW9UYvYzHLsnwt4DGIzaiVl9mITRG+jGk1TRzZIJXe4sOvvi2IF7FLz2XO9JxY0CmaJ
 NCGftHXZRtZe3S1lbmZUtfASj6PFtjl0Pv4o+EBr3BQ9DblCgcn4Tgco=
X-Received: by 2002:a05:6000:4381:b0:4a7:e4c7:2795 with SMTP id
 ffacd0b85a97d-4bb965c79f4mr52756829f8f.36.1796296296196; 
 Thu, 03 Dec 2026 03:11:36 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:35 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 16/77] target/arm: GICv5 cpuif: Implement ICV_PCR_EL1
Date: Thu,  3 Dec 2026 11:10:17 +0000
Message-ID: <20261203111118.1380524-17-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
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

Implement the redirection of the ICC_PCR_EL1 encoding to the
hypervisor guest's view ICV_PCR_EL1. This contains only the
PRIORITY field, which is stored in ICH_VMCR_EL2.VMPR.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 67ffd259595..6e7625b0537 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -612,18 +612,32 @@ static void gic_icc_cr0_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
 
 static uint64_t gic_icc_pcr_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
-    GICv5Domain domain = gicv5_logical_domain(env);
-    return env->gicv5_cpuif.icc_pcr[domain];
+    if (gicv5_icv_access(env)) {
+        return FIELD_EX64(env->gicv5_cpuif.ich_vmcr_el2,
+                          ICH_VMCR_EL2, VPMR);
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        return env->gicv5_cpuif.icc_pcr[domain];
+    }
 }
 
 static void gic_icc_pcr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
-    GICv5Domain domain = gicv5_logical_domain(env);
+    if (gicv5_icv_access(env)) {
+        /* The PRIORITY field lives in ICH_VMCR_EL2.VPMR */
+        uint64_t vmcr = env->gicv5_cpuif.ich_vmcr_el2;
 
-    value &= R_ICC_PCR_PRIORITY_MASK;
-    env->gicv5_cpuif.icc_pcr[domain] = value;
-    gicv5_update_irq_fiq(env);
+        vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, VPMR,
+                          FIELD_EX64(value, ICC_PCR, PRIORITY));
+        env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+
+        value &= R_ICC_PCR_PRIORITY_MASK;
+        env->gicv5_cpuif.icc_pcr[domain] = value;
+        gicv5_update_irq_fiq(env);
+    }
 }
 
 static void gic_icc_pcr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
-- 
2.43.0


