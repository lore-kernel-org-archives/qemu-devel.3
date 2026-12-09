Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC04C606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C08VDxYF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO69-0005QP-O8; Wed, 09 Dec 2026 15:17:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5k-0005GH-Ql
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:46 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5j-0001h5-56
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:44 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so9776175ad.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847402; x=1797452202; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=C08VDxYF+fPFkhRisYaBPltf0dI8rQvnruVEOPauKeILQ8JX8uY8hXSJH/ax/W7fw2
 Gzm1ypfYn0VQLyS08trNdiOGXU9XJGminBBWW2Js3imhIVa93ZBP78iZB2uGAlJAYqNy
 4Gu1wZAM9XpFbKh0TqYyY4rcBnKeaJYX/jQ77Ez8p2jpxE7r0miVkNArUkfLc7NPOv54
 jy11cQuCbyYk5xJNGWQf46yPY9A95CcWGRmZuV/JpmSeco58i7+5zucChV/vyo5kjGrh
 cWlUHBuhdnOxb+4ReQ9+n1bu3YJxDSYmbiTLeejAiBWczV0iKhvYTJ7hijKpmriUaVJq
 4puA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847402; x=1797452202;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=VYLkJ54NjDza9icx5cO8St5Ag+EkmHLJPoXN5TVdyesW5D0OQg0Mb8n03BFTtV1NPC
 CAhlj1hAhzyEFXU1dmeNfIGnRsbRgBAwkXaC1xfm0nT+8sDaTdasDqESwFdvQSParrxJ
 gHE8Za95dARK1bBfsXYedZIbMfZ46gvBePCDeo1rmkl88KdKNVojIPuhOG+SEOzFYHxz
 oQNuPNJoIrfCIIKRQ6TwrTt6m0ZBLXj9VLEbSZe8snvPYi4X1VNPjcB3JRXxbPzLSwaQ
 xm2ApBA2N2MLFwBIT7hk9CYGB/VQPJJjWvDkBA79bgIsZHkKnS6O/j4IUJYIFdQ+rFtQ
 /atQ==
X-Gm-Message-State: AB4q+uF3pKAtKcDl7cdownt5ZKmT4H3PKlgA9H3PUX1i7+YGNYzn3y3R
 Fd1U36O85IbIkXC7F2+MjBJOmuTHGcRvph7Yqf5UOVV5aKtmwOzWxDhELXHsfJekJ1Q=
X-Gm-Gg: AZFdTZd/KKUeSj9tnjuLvRYPMcgZTKiaHFW+5LqQ60iN8sGMFtW0v/7hZp1wt9smM6j
 MXs4b8f8obC27Ezl9mqGNyJxyanWuZZYkcbAkYWA5Pe7G4BSFM54thvl9e6Lr0OAD7iYPU1O/nI
 gz48Gwkd+SpGDdBlEPvNWq1l6myRUQaIGW+RKHcq37o8qVqtgeR0xc6DRzr+r4yGGf8ZmbImKyG
 XBcSP3ZFXFRABi46kRpxLgvD2WQoTBaLCRgOk96ZaOiEFLOQ9S8RNvEeQIU3DZ7bZlKLLR1wXbf
 nhkbj79tkuu+J8SeHRocBkd0VQL8IUE7o6Y9F0V3grkPvVaPJxXfryHd8Rzo/x+5X2tq6DOPQwS
 FtmRUHeXsUsrkMMzfTAwZZCF3q1PM5mAKQiTGsRijuRlRQMbN30WmyVdpUmaeH4FfQCNFwLvuB2
 7jZ/Td7FhyQQC389Z4bps8H05HhPFN9or1ZdWHQBNiXWvRPAKsyYmuWRevxGoXOz1AdqrU2hJIn
 GwHFtDQ4oiDeEbGuFRKthZz9HDTdtOMm9rsGJDiQJx1nexeVNPO1hYDOLMh7nuU54djz1SdofH9
 eRzTYnut1y6SiamQssdDR/0cPd+QDqZFCsyRMKjmNLjupGqb1dEL4Qs=
X-Received: by 2002:a17:902:d50f:b0:2ed:ef1:f78 with SMTP id
 d9443c01a7336-2f42c3f6ef3mr39049615ad.21.1796847401594; 
 Wed, 09 Dec 2026 12:16:41 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:41 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 08/24] target/arm/kvm: Add support for PSCI 0.2 to
 'features' flag
Date: Wed,  9 Dec 2026 14:16:11 -0600
Message-ID: <20261209201627.358877-9-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62e.google.com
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

From: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>

Starting with kernel 7.4, hosts initialing a confidential VM are
required to support the KVM_CAP_ARM_PSCI_0_2 extension.

Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index dc1004785cb0..80296e0a867c 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -390,6 +390,14 @@ static void kvm_arm_get_host_cpu_features(ARMHostCPUFeatures *ahcf, Error **errp
         features |= 1ULL << ARM_FEATURE_PMU;
     }
 
+    if (kvm_check_extension(kvm_state, KVM_CAP_ARM_PSCI_0_2)) {
+        /*
+         * Versions >= v0.2 are backward compatible with v0.2
+         * omit the feature flag for v0.1 .
+         */
+        init.features[0] |= 1 << KVM_ARM_VCPU_PSCI_0_2;
+    }
+
     if (!kvm_arm_create_scratch_host_vcpu(fdarray, &init, errp)) {
         return;
     }
-- 
2.53.0


