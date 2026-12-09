Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429DD606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JqpUwMJc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6Y-0005g6-HT; Wed, 09 Dec 2026 15:17:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5x-0005MT-Hp
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:58 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5v-0001l7-Ss
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:57 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so12828985ad.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847415; x=1797452215; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
 b=JqpUwMJcqeBOrOqAz85MxbBwV4eAHs80QVXVgeJrXcm1vNhXMAkrSaDbRgzgB0vb+i
 rWOYiLqYtajRvcJD9n5dPWUpKFhFyCuLf8CyaUo8BCWEyWqw+dhGuNlcyYbQVhKdEBvi
 QCG01I0n76x8SlaLgGdxu3sdNkUMrukdHF8QC7KOqumeuO8aWNjjdSnXvAeFB2bjtpBs
 9FWXuRZyKh75z+S1KRnRZes2TiU7C5Z70cmMXaGhu1mUFVEACbyMZ9yCUWZinbjJgGby
 8RtUj6guLrTbsKvXP50fcQ0m30mx0Oj5cpx0iMyOJ60ON1eyJ+5P0YRmowiPVyfqfO1P
 nYKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847415; x=1797452215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
 b=yT9SsK/PLpqIwICxMAeXgAVnMgLrDuFD9njvL1ZEPIQc1GXeSzrK0q8j42adCw8m4Z
 Q5zCOoKyqMPuHa8X1h6xrKiwAFsdipJoazJ8uk6CGh/zcE7Xt7K7+1xMlk5GcZ/IbXtm
 8TaqLg+yQrAneFsQtgOoTvr7kO06CZnwrhl3+Es2meWsq0GSF1sY1X9BtlekWVTHZ8bC
 5ypHS91bWKHBfFHdGz5p62XpGb08S0r1SyiWiAc2UbeDk8vY/bwHiA4squXofyATUzjB
 JlYFd8dqceIcUuWvgdRTLPWUGHXIwuiQVP2kfyviN7XSDGDs/PljRQ1TWHWYqMlgIw80
 b5Ew==
X-Gm-Message-State: AB4q+uG1c9Ue5T9A2thFa+rRMeiKP5if99XTVp5y8jhEFNMjjdIOdqct
 zEDESYOplqoxARsR/AwiFfE0nxl2DHu1qb8QOdCVPZIUsZG8AGZf+fQwmoLzxPlnIjo=
X-Gm-Gg: AZFdTZcLf5JUE2rYJwJPxEQqVe1TBgyeHnUkOXnTxS1xJc6JGrMuAWm4V7hyuHExp03
 JQMQ1B6Q5QQYYvd6PiPGx69YXChlTi0JXBqrvALt5wVmoSwiqfmyY1uRUT7paURJGLu1XMKchmB
 7ea8qvdsYppBa9T64vw7QLih7uETLY3vdGyrMG3ceidCPoraDVLtc0ZzJbQc0rIejmcGTq1+SBf
 2ZQFYFYehxBarG5arYbEdcwUe2wYwXdrF/Hk6dBWtSCqDS20zdjtDDZBzS/XvjHg7ReP8VOrg1v
 UGJdv9MOrUE17mccCfx+h0/Mg+wjJ3KHO/tHB/d7q4ltWnLJVyCicin9xX61hkb8Dx0HHLu4Sm3
 1qJUXgjrSi5+ipSrop/pAYl7RvDaAZ9V4XlznJlpyD2kmNEUf9+DsfRToW7jGhCIEd1O5kyBwd+
 AC+2coKmJTJCtvsK22icm2mUh4ghwDCGzgwt3UqVhMCyY5G1CFOVJ9FBDNBVBT6H7ZDrrPDaFKu
 +d7bu+4sMd+t0ozBTtuKlN1Ij8D1OW9L5K/W9OvycW04jzba4GM3vAfrFLF8bZCRwF2QCJqioNF
 tRRvJIcVKWlcwW6CZiqn2YnC9YtWil9NlPIJ8A/m/veRGrOqN2hmlIQ=
X-Received: by 2002:a17:902:f64d:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f42c3f95a8mr39718135ad.21.1796847414622; 
 Wed, 09 Dec 2026 12:16:54 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:54 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 17/24] hw/arm/virt: Reserve one bit of guest physical
 address for RME
Date: Wed,  9 Dec 2026 14:16:20 -0600
Message-ID: <20261209201627.358877-18-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x629.google.com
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

When RME is enabled, the upper GPA bit is used to distinguish protected
from unprotected addresses. Reserve it when setting up the guest memory
map.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 349257f53f2d..9dd89f39a044 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4062,14 +4062,24 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
     VirtMachineState *vms = VIRT_MACHINE(ms);
     int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size, requested_pa_size;
+    int rme_reserve_bit = 0;
     bool fixed_ipa;
 
-    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa);
+    if (vm_type == KVM_VM_TYPE_ARM_REALM) {
+        /*
+         * With RME, the upper GPA bit differentiates Realm from NS memory.
+         * Reserve the upper bit to ensure that highmem devices will fit.
+         */
+        rme_reserve_bit = 1;
+    }
+
+    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa) -
+                     rme_reserve_bit;
 
     /* we freeze the memory map to compute the highest gpa */
     virt_set_memmap(vms, max_vm_pa_size);
 
-    requested_pa_size = 64 - clz64(vms->highest_gpa);
+    requested_pa_size = 64 - clz64(vms->highest_gpa) + rme_reserve_bit;
 
     /*
      * KVM requires the IPA size to be at least 32 bits.
@@ -4078,11 +4088,11 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
         requested_pa_size = 32;
     }
 
-    if (requested_pa_size > max_vm_pa_size) {
+    if (requested_pa_size > max_vm_pa_size + rme_reserve_bit) {
         error_report("-m and ,maxmem option values "
                      "require an IPA range (%d bits) larger than "
                      "the one supported by the host (%d bits)",
-                     requested_pa_size, max_vm_pa_size);
+                     requested_pa_size, max_vm_pa_size + rme_reserve_bit);
         return -1;
     }
     /*
-- 
2.53.0


