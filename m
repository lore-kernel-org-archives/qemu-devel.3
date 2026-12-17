Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF79606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iqT4T/7j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKLM-0003NN-TI; Thu, 17 Dec 2026 17:53:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB7-0001uQ-7l
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:31 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB4-0002Tz-PZ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:20 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so896584b3a.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543492; x=1798148292; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=iqT4T/7jKWclOHdcG1UPPt7PPDB1Lu4dOGjlIcFq8DOcdnkC0vgoNaIAodmznBUosZ
 /wYglu2oXinasJ08ENh8DNlciHUoZsVBN5DL++xB368jArgvcLm4ToanC9N+oj/IFtW3
 wXNROSw16NSRRcFaca407tUrczo112Cab8781MNJmtSKYXWlWTHokDuphE14IW68ELK/
 39AXZrgxIiVgOfBcWab2Z8URtOuB/1FOgSfvlEDg853Dv0raJTdIJzYCbBkrso42Y3TN
 vP27mf+MO95pzQ0TxW/79otkOMLU4JD1vShOHo33pxJPRdDXfsykLC30MGeOAKLyWYiZ
 Z7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543492; x=1798148292;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=n3GJo3gVQYggULI9xQ1Qc5X0cKYPG57qdpJD9Y54QRhU1Ri+UAtcrHy+l0CGFzQyF+
 hfo5fpKDlZaIgaBEbDX+N+xJdsy6shXpLlqzkMMqS5JpnmRjzMmjjw0E3SFQZvtUaX58
 O5Y7ThphajL5Xe/RjQja6+mqgrg/66mpxIHqT6aQmLY7tmYUUSLLMajxBn4rhryGJlLU
 tWEaobMAW2sG5tDToRO4Kh/sV2+avNz6bVCX6gsoVT+Ub/nyxBCD/jsSTTVVBuIsd07n
 DFmHSP2hiJDu2YnnotZi9FCeX6qqbn79StdvbYlbVYOC93EfWF1OCGayUSRj26y2YAes
 zx4A==
X-Gm-Message-State: AB4q+uEHVtbrGbMFbUuFpqE/Qm/A2J4We4uOXt0+Qp9lQPD7deYr42b4
 nByrFB58jd15ztcfzSKg3H/wAd8wOtJnPdTgWE0W31oro65HXSGxOf/C014rUsJ0s+o=
X-Gm-Gg: AZFdTZcmZLVBOqiszwGC+SwMY+vgk1L0XeTz9S2Ah5bBpPrzjq2oBeJPuH9ioWVFvby
 40XW7bg8XTl4LoiDCiAcE72lePrtg/JzekX9gL02VPcfkXix1XKFGkXpH2hki7I/GhUZC7yswk0
 X7hwKQQeqCy6CKCKKaxJ8d49jp6i3ES/QxE9XbUw7EBAKFRQ+SwEWe5DFqsBzuCBsYjoQxfGPPC
 /5Ez/mFdA8oThDJSrek1Y4DZ3KBst6a+KdvBbHvgbbjqmTqOfCeBxvo4CiLW+91QvrEIBDgvJh3
 g8GAD7MMS6Bnfmg0eIQ1ge/qx6DjgINsI4BY8E72EtlNMgt+n3uIHLmGudRV5QCSn7uwvt5Y1Dm
 VK5MpJnNmByavtNhTijMb/LN6lS3+sGB7zyz1UULdIx/PuSNbK/sobqXn4J52lfqyoAq+VA37h2
 Fil55c0q2PniB/+BigEctNurKc/JqqzLPoHt35aq2xgOUOegdLF6AU+R981yxZPbUfrSC/jmmkH
 wwXIAf1xPAFr7Ril4KkxfJK9WvywCPNfpk/IrAZDj5K60vX+j+idfT50loiBpy/YMXtzHIssi3+
 c0AxgiWONIGuO+luhvsGE5YKvVh3dD5pRru/5a9qqZpYAZScsnAzZWVNdIQms2gHXMxcU12EPiW
 CAQ==
X-Received: by 2002:a17:90b:180c:b0:3b3:af45:6a6b with SMTP id
 98e67ed59e1d1-3b96fad0d2amr2603410a91.3.1797543492499; 
 Thu, 17 Dec 2026 13:38:12 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:12 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 08/24] target/arm/kvm: Add support for PSCI 0.2 to
 'features' flag
Date: Thu, 17 Dec 2026 15:37:41 -0600
Message-ID: <20261217213757.2945959-9-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42d.google.com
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


