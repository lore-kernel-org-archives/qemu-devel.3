Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D32606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rzXhhOSe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4j9-0003mB-8a; Thu, 03 Dec 2026 06:11:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4is-0003b2-0E
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:38 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007vo-BF
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:33 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7614936f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296287; x=1796901087; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hPQIYAsNHvQ3dUY9UXug7uayR90dJFtZTGKp1tOh47E=;
 b=rzXhhOSewBfTQ2TQ9jjPi107L3UCzK5uI9k+4qua8rkrZB7MWhM3aDG6Ekx83ZUcZr
 7uCJkZB2XtMi3QVka1smI9MRJj8NF5XjpmJCLumgk7qlrAW4yGrt9VxcT0pOdOq0KlTq
 Vpx9K1dlpG8EFIiKUX22pNFl3gPF46y72MES3Q3qfDhdfNa9pBWbjuuhmASQ2raA6oxu
 Pl4O3ZgunHacgQTxb8kg2dgHIN5StcNw2ASkoaeGtDlSKSEcc+fG+SOsOk94olPvdIfV
 1A2oKuBwCbqsPUGnbsw88JwJdQi6Qv7ijLK2swjWJzp/xgP+SuIyGvWxpJ+S59Sq6AuZ
 uGMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296287; x=1796901087;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hPQIYAsNHvQ3dUY9UXug7uayR90dJFtZTGKp1tOh47E=;
 b=w/SRx3BtXczWzn6/2ofrXY7/9p2aUvxlLKzlq0H/W6dbdo5qcIM+A/aJ9TMcXdSpaP
 xUR8Ow9F+DDQp8RVyu+UDuA7jckKM0ty6DqNjDhAqgYgEZClZ8VxqSL/UFaD46E5WdmZ
 eIm+shYdU7sDH/vAkj0iadTOHJ+t5K/8rR1cunmAscZhzbcGinuzYC7kPJzk/qE0z/Ww
 x2PbMsCjjjgT64rkPIQKkrwe2K5NCjVrljOoZBC63SKGRBcdHAiTNqzK63GAcWd0gxyg
 Fm2dsfIkcNSMMJJoUytfOrkpCr7KnRYJKJ6ai8ycY3IszDCg15TCNIYZdTQhQMnObxh1
 ehrA==
X-Forwarded-Encrypted: i=1;
 AL+hErHA1fj1p8OKV1lv37Cwh1Tvg9x7Nu77PmbzF8jUvuBt/+TIDijJCbd+dysqgYxFLtHw2fFwq0Y99UvK@nongnu.org
X-Gm-Message-State: APuU4Z901gEY/TkGaIHxvzO+ieWd3cl6jJWSe/VVGjzNM2hgJtD9pk6s
 mqJNEubO+CpSHbOWlhBJt3qyDNgABYUivSaJnLQJwVRZIwKDo5QEAasSuullreG/P5c=
X-Gm-Gg: AZFdTZfrY2XKZhgGihw6F8J8zuWLPW43JeZM2hFRjookr4V5OfeH2z5XdbyqWXMbsvb
 OLqZisGvN2ox183vpNimWfAgGbJZ5G9xZNIauBcL7/f0D1fQqyRvRyFCT5BvNMC+DoWKAKvvooF
 1FCo0H6jd1T9UyQQ6mCsIlYpyVdrOnaJAyTTFYqDcA/TVNCYaNPsVVBOQw55hxP2xcB7TjaXb3J
 veGr6jWnYd2E5ucHZ4c3oJYtW+aCGXyQREPpEdBOZxtff17xDTqUIVt/m+1Lejo6i0dY44ZEB1e
 +dkpgukTvRicOtZETnnjmsvtsYiGXvHAEVYyR5+YUitDLv9i7tb7eEMtCzZ0xteeug9XypkxkpH
 g1CUjbZ/PhqK049feRlI5KGETzsJIO76qkeyXvPOSXmsam8aA1LgDxKse5iYPWyGw0liK9A6bPq
 dHtptQDdTo+ux4jP4IQT499R6d8kbHB+lUrQN+ovguq4qP9n7FPoUOKHKSL9+b+LupOPg9qUsC1
 1Uk2OaZlojwWNXmUakbs+XJJ80dT8dYCbfVrKOiFjXxBQ/U7wDItAy3IYeR1Wi9MuGgH97ie21r
 W7HfEhyYl6aH47scWioi/ROIqOjAMP/gpPml4WO5gI9cKynQn2Eqzpg0WBit1Y+dD8nYXuWOHRM
 Ewm6wYoLv7ksoQY/g30B3dEATAdN16oBpCA==
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id
 ffacd0b85a97d-4abb86e5099mr80996052f8f.57.1796296286623; 
 Thu, 03 Dec 2026 03:11:26 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:25 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 07/77] target/arm: GICv5 cpuif: Implement
 ICH_PPI_DVIR<n>_EL2
Date: Thu,  3 Dec 2026 11:10:08 +0000
Message-ID: <20261203111118.1380524-8-peter.maydell@linaro.org>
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

Implement ICH_PPI_DVIR<n>_EL2, which is the register that controls
whether pending physical PPIs are directly injected as virtual PPIs
to the virtual interrupt domain.

Bits in this register are RAZ/WI from EL1 and EL2 if the PPI is
not assigned to the current interrupt domain, but since we don't
yet implement EL3 GICv5 support yet all PPIs are always assigned
to the current interrupt domain.

In this commit we just implement the register access to the state;
actual injection of PPIs will be dealt with later. We give the
register a writefn because eventually writing to this will need
to trigger a recalculation of VIRQ/VFIQ.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  1 +
 target/arm/tcg/gicv5-cpuif.c | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 3944a2ef104..384c15586eb 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -601,6 +601,7 @@ typedef struct CPUArchState {
         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
+        uint64_t ich_ppi_dvi[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_priority[GICV5_NUM_PPIS / 8];
     } gicv5_cpuif;
 
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 24065274690..233adc42440 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -487,6 +487,12 @@ static void gic_ich_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
     raw_write(env, ri, value);
 }
 
+static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                  uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 /*
  * ICC_APR_EL1 is banked and reads/writes as the version for the
  * current logical interrupt domain.
@@ -961,6 +967,27 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .accessfn = access_gicv5_ich_reg,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_apr_el2),
     },
+    /*
+     * Note that DVIR bits RAZ/WI when the PPI isn't assigned to the
+     * current domain, so we will need to mask them when we implement
+     * EL3 support and ICC_PPI_DOMAINR<n>_EL3
+     */
+    {   .name = "ICH_PPI_DVIR0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 0,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb40,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_dvi[0]),
+        .writefn = gic_ich_ppi_dvi_write,
+    },
+    {   .name = "ICH_PPI_DVIR1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 1,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb48,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_dvi[1]),
+        .writefn = gic_ich_ppi_dvi_write,
+    },
     {   .name = "ICH_PPI_ENABLER0_EL2", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 2,
         .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
-- 
2.43.0


