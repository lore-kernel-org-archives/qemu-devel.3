Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7FC606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E6cCxGJe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jx-0004aa-Mk; Thu, 03 Dec 2026 06:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j0-0003fO-JR
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:44 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iy-00087B-JJ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:42 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so7279163f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296299; x=1796901099; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N+v82W3NR48EWWfwn0V1Vi84YETPghUPElI2ddqHVds=;
 b=E6cCxGJePyETxhz/8glaCQv3RGPCN2vAsNwOOgTyfQzeD8Zuxm0g+/RO0/88AHfPRO
 BEFCeX8FpRQHmiwB9nc/tLshpc4EZx95LWqzz7NkPAN+sHv6Vj9a68oP7Jl/2D9keYbi
 f23asb2wYmix8ev51cPfOq9LbRYNOpMSMiFKT0Oo3gvNThSabHOddn2rLGwM1uwaYWTn
 /50sEK1AmEa8jpQIxjbGcHeXs4vc70/mecBYd8to6sTz+ANnujfnwW7lE9rK/+pu/CBn
 2ULnsZIWUbqVfkE8r8gavfl74M5e9/SwY18/lZ1Ji5IWfyVQaNJ2HnkCfh+hqJ7Iv0Zx
 QHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296299; x=1796901099;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N+v82W3NR48EWWfwn0V1Vi84YETPghUPElI2ddqHVds=;
 b=SN4aqn5iMc20V7TPy3EVwDKEG8kPbJR9aCQ2ggeTR6cxg1jMUrkXrnGrrNmoECPMNt
 rNYvujAK1aOKeeHyiWWIjH0OTRZ3ss9x2/nY1kcR3AJxz5w8MVZcTbAFEmA2qPMVcXdq
 yJB2fFiAKeasRTCnOyC1DCXQvLFkUYDp6Z+hmT/AmVbxfniIs9ozvdpQIlYutW6W89HS
 uAbjiUHSuJhIQ5kYwPDaofKQ49eJmoVx2Fv8GBJxFJyjvtTSNbcZS+g2ie1CoP8X5qTl
 XY+6MYT0kpX0rapDr5lnHANS2qPm2zAaTu+z54yB1AMFwqxpWPSw6zi+2eux3xOCiPTX
 qw8g==
X-Forwarded-Encrypted: i=1;
 AL+hErFzNsgKZrOlNlPpwJfPb2mDigre0bJr7sGHG1MWJRKUFjG4Ao4Pcg2y41x7R8CaKJtQcaOObnfAPFbo@nongnu.org
X-Gm-Message-State: APuU4Z/2bdg8Zi9Tdxn2enmPN0R1YszUEwFd2O0rmkg6D9pSTOyDNlnO
 hDDDfwYDxYWhtLJ9jY+vSq2vrONLDP3wBXU1xd9XoBBeTCqAOzj2ZGdqYn/WLBuYFd0=
X-Gm-Gg: AZFdTZdWixX+kp1rkrw35MkF7etz0o2EZnT0Ku/mNG8al/jkPEpK0R19bqb0VmIEPG+
 HbRHFr70bkMw2HRuUjFq7vkwv64omdzB7pOGbV4AuaYR0fA9aMYGRtxvDbLmSsI+nofLkDzkb1l
 TM0cCkqJ5DhmpKXhfNN2v5XN+KFcqIjeVxdlIyZcKfRKw8pLyCoJmlr0SUcJ2kDasjRPL8nFHRF
 kbJPQEaKk966NMe2OVD8XBoj/GfNhxVmkxhEmF5s3snIIc/TRScB0NNA1e1GLoaNSgYE8bEZDyJ
 pqbgWa0362qxFkyOvgLDCWxRVn6g56yMEgUP76KDpt61WuNi92vAKJZUTrZV+2huOgKUW/VZBBV
 rt4qXycV784te/vkfc9xtviYxJ2MU2CgKWLvrHQTJzATaNNG2HMEElS5HvquRVkvYynPT8fNEpU
 38qjSeN6QtEZYJnvXmIgVESizaiOCmCAhsFcsuWhDkm18u0Ie9W66hiU9Sg2OoF+/VAyNkzDZWz
 ZMtJYsx0lOVFlju2DogG+wNvD0GAjtV1ZGleA9ngrhl2g1UgjFXtCAa2eimQXsTfMvljd3AAt/H
 UrVgiC8juNgLdxEhVlKujmI/F6Q7fTBroaxPh0pLCr8eWWpwXhZNJxwKNfDXboYtm2ezBSJqAEW
 88tKETkf3WlSXQdRCePforQUY/iYWmdusIA==
X-Received: by 2002:a5d:5849:0:b0:4a4:4229:c3a2 with SMTP id
 ffacd0b85a97d-4abaf7401bbmr90823210f8f.11.1796296299138; 
 Thu, 03 Dec 2026 03:11:39 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 19/77] target/arm: GICv5 cpuif: Add comment about
 ICV_PPI_HMR<n>_EL1
Date: Thu,  3 Dec 2026 11:10:20 +0000
Message-ID: <20261203111118.1380524-20-peter.maydell@linaro.org>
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

The ICC_PPI_HMR<n>_EL1 and ICV_PPI_HMR<n>_EL1 registers are both
read-only and report whether PPIs have the edge or level handling
mode.  This doesn't change under virtualization and there is no
mechanism for the hypervisor to report a different value to the
guest.  However, we do need to honour the ICH_PPI_HVI bits that
make the PPI behave as if it was unimplemented (bit is RAZ/WI).

Add a readfn for these registers so we can mask them when they are
read by the hypervisor guest.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 40653410f85..075dd069553 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -425,6 +425,23 @@ static void gic_cdhm_write(CPUARMState *env, const ARMCPRegInfo *ri,
     gicv5_set_handling(gic, id, hm, domain, type, virtual);
 }
 
+static uint64_t gic_ppi_hmr_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    uint64_t value = raw_read(env, ri);
+
+    if (gicv5_icv_access(env)) {
+        /*
+         * The spec defines ICV_PPI_HMR<n>_EL1 virtual versions of these
+         * registers, but they are read-only and can only ever report the
+         * same value as the physical ICC_ versions. However we do need
+         * to make sure the bits RAZ/WI if the hypervisor has made the
+         * PPI appear disabled to the guest via ICH_PPI_HVIR<n>_EL2.
+         */
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+    }
+    return value;
+}
+
 static void gic_ppi_cactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
@@ -1054,6 +1071,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_HMRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_hm[0]),
+        .readfn = gic_ppi_hmr_read,
         .resetvalue = PPI_HMR0_RESET,
     },
     {   .name = "ICC_PPI_HMR1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1061,6 +1079,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_HMRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_hm[1]),
+        .readfn = gic_ppi_hmr_read,
         .resetvalue = PPI_HMR1_RESET,
     },
     {   .name = "ICC_HPPIR_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


