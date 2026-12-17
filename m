Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F339606A331
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PNlSzrR+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKLt-0004mY-Ss; Thu, 17 Dec 2026 17:53:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBP-00024I-1q
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:55 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBK-0005Eq-Rp
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:37 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so591872a91.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543511; x=1798148311; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
 b=PNlSzrR+9kEQjcusGmkAZ+sEURfYIyJCuWq0cF6OeyHKInGS6SeY2MatwXZKINGkPQ
 9u1shOrasXDOKgOooY3soQBzrTh5OITaMJ15h8UjFWi9tgBfBhedyTLf7qQ+7+5bkaVN
 TfyRCBA+ppH1815n2WKc85R8f1odnnbHIZZF4xRvM4rt1j5vnNfmTmX9s+E8jNtF5ok9
 4Pm62Ns9VC3fKSU4TnIwlQG7pxo3YFYGLoRrHyd7rMLCRCHBOoSKdJGow+D1gH9HoJ9T
 jyN0tPyRZTHXswm6BcIvifq/Gc+OSit7AEajamgayNjC1V6hi5dOKG4FPfozlRR50e96
 70dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543511; x=1798148311;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
 b=XWfKp5M03K6zaOW/GLsVuWnKd7rSG1G3q599nMzu4Es6xSrkzZP02jFY3QlGV28V+e
 /fh7WN5yBpiNmvYZnFRCOH6lUt5LFEFb6nhWkTeqIQC88v5FUCKP7/VPrSudaq+KOook
 Mr4MbVQx3qbCc4iXSQB4qw7V2D3hHxiPTereVudigeMUWi4kNBMrl0dlkxIZLUmdFkYy
 u4et7o29ZmRgD5sD87nchhwh6A3DAgheXKuDf7B0Q8kqIpjGYHYJ3wYmEiV8K0Z+1314
 TfrtILQeeDXNP5mO93ZyzmRKIN/ntylf44SXS8R+i/EXHXaqpzOAAhowsYT/kroBeTas
 UxGQ==
X-Gm-Message-State: AB4q+uGVwJRPbfuzuLJoJqtPp0AuIq0sWkJnOkOHAqn6GTnS3IGFKNb2
 h4R3lavm+7UX4TRHZuYty1mF7F56Wg+/QbWeuiyijnilLgYypaGK8Px0IsVCACavpe4=
X-Gm-Gg: AZFdTZcafdOK0hY6pM2eep9iO/BID2h/M5gVykw1O0h8e5Wgit5mVSvUkALK/obncbH
 V87EqHjg6bmTzGFTSDdrDzw2x64q4UtIP+hLg+LylmAAJhd65yMXq+9mnLh+HHdctaiMFn3xhQI
 ptb4bFGQDc2LYQMxPBaY/dSd9VMfVzdtGr/QwvZIeaUynUAN7V1Ub7Htw9zCJlz8YoODVUdXgVt
 dNwHqhdlNOi2ahZgnU/waivrU/7qyayMZ/NhY27Hm/jdwWr+8SMXkeyQsthqkziI3nxff/r5vwY
 F6imMB5+tzuhbQCtXrnSydv6CbA1IEXSvrUAw51FY8JVkjMQWTMbJWTquMzKau2+mQpiTEVFffU
 jIrncrXevmkOX6KQbF0TSkryvZFKJIxV+WViziOZjZPONRzRA77I5/FFHYyo06RUb1BOd9YhzWZ
 UdYXcFabK6+FxXUgm0PkxJCN72x9Q86w4NZn7RRdBqIeTnOXYChw5T4xrjIo1K4xSucDJE9cMkR
 pEft6W8Xt4zAreTQoBmIE/Oa5HZZvw+tEFG0neiyOeKYByyZxBbC4+i5y8smbRkd6HaJLoidyFF
 UflB2vHP9ZhIB3x5TJLK5EU/o5qAJKmDi3FEw3icRBCOr6JwYRwNbYQb9qka3K/Z76o5bMvQZOq
 Q
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b970235c68mr2652742a91.24.1797543511072; 
 Thu, 17 Dec 2026 13:38:31 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:30 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 17/24] hw/arm/virt: Reserve one bit of guest physical
 address for RME
Date: Thu, 17 Dec 2026 15:37:50 -0600
Message-ID: <20261217213757.2945959-18-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x1031.google.com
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


