Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CB3606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QH+thE9z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jQ-0003y6-P9; Thu, 03 Dec 2026 06:12:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iw-0003cX-Nj
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4it-00084k-Ee
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:38 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso564675f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296294; x=1796901094; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TUzQqDBz+8lpR2VqWQXsKGJws5vKxM2TzhSuWagI02o=;
 b=QH+thE9zeKR0P4PZUx3pmNiMaNx3fd7fZPY2ITbxZ5g+wOw+Ngj7kj0DfTQFk2cduK
 C0/idhmUPTeJ0+RGVVlFhUv2yucCe28ChMqZ6UPDB8L9VpBZJ7ydy9wUXntEI4OJfBZo
 SeRPKNm9VwDugSuPNQJ1yvyvZnVL/lxWAUGvW8/202l/iXnL2GcfDpcHtnAFO/5qk4nA
 m6dZ+bWIIdQQZUVrDWgK8QD2c4OHSoygnTVHMngUy2ATwCzDtRocc43o4mQBaWEZH7pg
 l7qZF8wRLGXvYBwsufroyImYuM7ELOYYvz8EycSpGknNTk38sSYYF8eAj3YyB5IuH2Pv
 Cohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296294; x=1796901094;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TUzQqDBz+8lpR2VqWQXsKGJws5vKxM2TzhSuWagI02o=;
 b=2xRVQxadPLpGRFojGuy8ipvzDHqxeiLGW2obt0GyxxPsqMhTUdQtY+HTrlFBi7QLtk
 xwdf2SfgjloObwRYInBEIkIKAm81Qm1i2r+0Los27ALGCalNKoXrwJcMas8t8Xklfx0U
 L+3fqGHyn/JV44O792zFVTdpC5q485C2pUeNeeydRYo+HPJyUEAQkXG2Tef0J87ZobV0
 F0w+4xJimLZ9wtzp0Cf+NnmkXSeMhJxOexy3rKYF+FWfCY0hv+UJ8sTUZCuupLZIB2wT
 eWWVuHMwIf2FacuBobMNtdoxookVp/01Tf4QHbaRFtGBxFo4enPTt2vVdx4QUMinM4zD
 g8Ew==
X-Forwarded-Encrypted: i=1;
 AL+hErH7cVViWcvpKRAq/S9R3TLpdY79igKA29zWBqFwJM8hVlliHjxY9R/pd90gm6LtyYiG0JiIaPHYZA4j@nongnu.org
X-Gm-Message-State: APuU4Z+6T/9NE6Lrp9nEIwpMIJw5MiSEi5iRV/LD0ElLKV65nXrNBv56
 9etE4Pafs0GNXLwotdNc2/zqFxRNzQMyonPyOHRUOL5og9JYTHzXBaRQ1tfHfM75Eow=
X-Gm-Gg: AZFdTZfkS9FfcT8qg4fj8N9KteJrqnJTebgu6oZawqVDe0ynonMXw3GAGB4hMzJDeZF
 UhKLRe6fMGrbCu4oUI+qHV4gOlvgB1/pWPcvW162g5UxiewVbEg/fZbR1B0FaiEFNJ0naA371GY
 lUMTWE4xxogzXSj/d8d4pTOXLfHUg+x+U9q89g7Pifs6qguyk5PDlybtJ6A6iXpOpVgbtcnlpio
 HJIvcKxi99NJ+dEno0AFuwkf+ojQZL6krWIFpfljRj/KvRgURDaIwSu4Ry0WbGB89Ju2m2AlG/h
 VT8T/Tnvq8+PpwgwgJe0Gcr8DkAc67CyAs7euYFJz2F2f2NdBi9dBDi1P4t5o1hV/qwqRpatuDB
 O1NOLQf7fyViIyJd+gSfOpwgbX8ZcvpwgsWRk6/aVZPuSzdCZsFMFf+vNHMYlxEIvSzT2tEbwsF
 4rpf8B7Jhd3cv4npGi6vn+40dNZGxD4ThQUlXa/4KVOcwqqZqtE3HmcMfL0ZGLD3M1jqXSMeAwn
 mgO3GHdU7e9n30LqR14vreGnv24EQ7TI25x8urHaswsNHVq+DL5Nxk1DUShyBGDad926XgBLuQP
 QKchRPY4oVqHN1nD5oNUTYk/cZ7Fa7hEqPZLYDOKAsaB7uZfy3cmHS4jp67vWK6qGsrtczFc9PQ
 +qEv8FdgaFpztwyNJn0aRffDzBTCxyfcjNA==
X-Received: by 2002:a05:6000:41c8:b0:4d0:3569:698e with SMTP id
 ffacd0b85a97d-4d035696adcmr1938933f8f.7.1796296293887; 
 Thu, 03 Dec 2026 03:11:33 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:33 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 14/77] target/arm: GICv5 cpuif: Implement ICV_APR_EL1
Date: Thu,  3 Dec 2026 11:10:15 +0000
Message-ID: <20261203111118.1380524-15-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x430.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the redirection of the ICC_APR_EL1 encoding to the
hypervisor guest's view ICV_APR_EL1; the data for this is stored in
the ICH_APR_EL2 register.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index e012bd76897..ef37e33fded 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -99,6 +99,17 @@ static bool gicv5_legacy_enabled(CPUARMState *env)
     return false;
 }
 
+static bool gicv5_icv_access(CPUARMState *env)
+{
+    /*
+     * Return true if ICC_*_EL1 accesses should redirect to ICV_*_EL1
+     * (i.e. we are in a hypervisor guest). Note that unlike GICv3 we
+     * don't need to care about HCR_FMO. See I_XVDWC.
+     */
+    return arm_current_el(env) == 1 && (arm_hcr_el2_eff(env) & HCR_IMO) &&
+            !gicv5_legacy_enabled(env);
+}
+
 static GICv5Domain gicv5_logical_domain(CPUARMState *env)
 {
     /*
@@ -522,16 +533,25 @@ static void gic_icc_apr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
      * With an architectural 5 bits of priority, this register has 32
      * non-RES0 bits
      */
-    GICv5Domain domain = gicv5_logical_domain(env);
     value &= 0xffffffff;
-    env->gicv5_cpuif.icc_apr[domain] = value;
-    gicv5_update_irq_fiq(env);
+
+    if (gicv5_icv_access(env)) {
+        env->gicv5_cpuif.ich_apr_el2 = value;
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        env->gicv5_cpuif.icc_apr[domain] = value;
+        gicv5_update_irq_fiq(env);
+    }
 }
 
 static uint64_t gic_icc_apr_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
-    GICv5Domain domain = gicv5_logical_domain(env);
-    return env->gicv5_cpuif.icc_apr[domain];
+    if (gicv5_icv_access(env)) {
+        return env->gicv5_cpuif.ich_apr_el2;
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        return env->gicv5_cpuif.icc_apr[domain];
+    }
 }
 
 static void gic_icc_apr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
-- 
2.43.0


