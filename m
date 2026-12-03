Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083BA606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RtZOqysf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kK-0005e8-5B; Thu, 03 Dec 2026 06:13:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jD-0003pN-4s
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:55 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jA-00009q-Or
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:54 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so9091390f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296311; x=1796901111; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J+HHRO8KwL04dtu4xI7vo7PTd/Iad0TUQpDTeIgzvQY=;
 b=RtZOqysfnP/bKQqlckzgCsQxLJddasHG1xJCzxcz2LTLWl47Ud8WNNxRAKkggNLnDQ
 N0YoZEsOwAY4LRxIRQydP5KDRl4DFq57RF/4p2LTqzmQ69E2rW03h5/egc6LCdzubnCE
 +LF1wnrt2yynwPNk4F/tkVTPUinBPnqJWETRdK68aAJk/jQepTvNyLsYu33ePr2wEbqn
 ZvNA+RCWvpOxT9F0cFNC6cLUWey4MjGJ2Oq9e4S/J3vwqvitnNT4lZD6ZbV9o5TCBJ62
 gxBKPWP+z4hm0L5B1EbnxxBrAnFsK96orQKoLH0xwjGHw774FpzJurPUjevNuxwZEOVA
 u4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296311; x=1796901111;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J+HHRO8KwL04dtu4xI7vo7PTd/Iad0TUQpDTeIgzvQY=;
 b=DhbPOtIEMizZqlaPnWAlsbH8YlNlPJ6JwKwONIaXRp+IHp6I27D+scryAFepWz/kAl
 PVnwAuDY/7QSSWaTgtNNf9aGKJad4wiNZUr6NP/hGakDpySGmWl9wkyJ8itgtv2asBhN
 rIqgVDVjN82I7X1TkCj7BixuLkyLnhNVYyF4Wv7NpIUGSF00ZCA+0PsYi36czfolQDY7
 FGYNlY+ZAPBVe2a2m7JMDUNdrOgKm5MPOH9iQkrBUvxu78uqyWzvd0MeSaPT5G7GY6lw
 rCvDrMd3ot/T3hjAVxz3w1qbVgtBmrI4qufOJ4yoAPDPzYR2GhX2PbCyJ0Cl23fQUAQB
 iMCw==
X-Forwarded-Encrypted: i=1;
 AL+hErGFksNWx1oys0puIA+Zyd+rPLVzi20tmyQFYFPklo3f4YpUezBi4X6EwDJ9K9EY4eVMZBA4SHbI+4YS@nongnu.org
X-Gm-Message-State: APuU4Z/sD949clE69QaTaarpkIS9BvDHOIckMARUgbUDXlJlFaUQbJX/
 nCDem8/Rt+U2al0nR5TFwPfG1UW+Scuj5T7YjGoJsOaV503u1uHmDPX70WsYad242K8=
X-Gm-Gg: AZFdTZcZ0mGoRVR/ECY6X+7hyXXZ356GYxpibWPjwvvkMzV2nYevXU+bZVhYnCLedI0
 wIg3RmcgBSDLlYw6KG19Zvy6DoOWDEICzr3JPDLetkjL3E5h69HD0iq7HNFir0V7fO9y8B31tbP
 3efK+wWGznT+SronLHHEETXsryYbZ7S+5obF69pX3uK6gUghJscZ5RaLgiU1mRpMQM2jBL1UC4d
 R74UqF1LOu9UAQWrqNrYq2KifFPbo1DVwLNeQFAFtwLIL6fFrNZ2XDoCCQ37GgDvJKYpLtLlz7U
 6jSTMni+tPJo4YqjI3jsqrrk61Udhqikw8r/4z1y+HdeUCIthpOQB/m7JaOKPJUfTg1rM0mLiPw
 My7NS0OOWT34IHtvSvzOAnu0xFG2demexwJfMBVl4O2Uy/CzPHqLqPv+h53jWf5ELKihu5TSPvC
 EMWoiPDiWzJE1+V/xSOCqYzEZFNMIGCjDtbhFldbHZDhZPRwouBr4cukgKWgetCUfDy+NoRf+63
 nV9TXnoU2AKFrbAChJrpTNMAOVPPZ05b8+YTmrALdSSBbCq+lTAn7lyDzL58Izix19SyPvGY7KQ
 Izd1knyccXPYYmBZ3ppp604poW+8hg4OU/U40UFmW45NMkey9Qo3+i0gbI5KdW6i48ymTcA/sEa
 Ow0x3jDZfhTLDyx361B9bh+F/KsLll/0TpA==
X-Received: by 2002:a05:6000:2990:10b0:492:b5e9:4916 with SMTP id
 ffacd0b85a97d-4abb079237dmr59585673f8f.24.1796296311012; 
 Thu, 03 Dec 2026 03:11:51 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:50 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 30/77] target/arm: GICv5 cpuif: Handle virtual interrupts
 for GIC CDDI
Date: Thu,  3 Dec 2026 11:10:31 +0000
Message-ID: <20261203111118.1380524-31-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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

Handle the virtual interrupt domain in our GIC CDDI implementation:
for LPIs and SPIs we just pass through the "virtual" parameter, but
for PPIs we must look at the virtual PPI state rather than the
physical PPI state.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 11 ++++++++---
 target/arm/tcg/trace-events  |  2 +-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 0d03f784cff..cf67f0ed94d 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1254,7 +1254,7 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5IntType type = FIELD_EX64(value, GIC_CDDI, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDDI, ID);
 
-    trace_gicv5_cddi(domain, value);
+    trace_gicv5_cddi(domain, virtual, value);
 
     switch (type) {
     case GICV5_PPI:
@@ -1268,8 +1268,13 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
         ppireg = id / 64;
         ppibit = 1ULL << (id % 64);
 
-        env->gicv5_cpuif.ppi_active[ppireg] &= ~ppibit;
-        gic_recalc_ppi_hppi(env);
+        if (virtual) {
+            env->gicv5_cpuif.ich_ppi_active[ppireg] &= ~ppibit;
+            gic_recalc_virt_ppi_hppi(env);
+        } else {
+            env->gicv5_cpuif.ppi_active[ppireg] &= ~ppibit;
+            gic_recalc_ppi_hppi(env);
+        }
         break;
     }
     case GICV5_LPI:
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index 8e7e4c119db..31c6eafd8ed 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -8,7 +8,7 @@ gicv5_gicr_cdia_fail(int domain, const char *reason) "domain %d CDIA attempt fai
 gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrupt 0x%x"
 gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
 gicv5_vcdeoi(void) "virtual interrupt domain CDEOI performing priority drop"
-gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x%x"
+gicv5_cddi(int domain, bool virtual, uint32_t id) "domain %d virtual %d CDDI deactivating interrupt ID 0x%x"
 gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
 gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
 gicv5_update_ppi_state(int ppi, bool level) "PPI %d source level now %d"
-- 
2.43.0


