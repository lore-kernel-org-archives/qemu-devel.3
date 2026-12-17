Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D0E606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F6A9Ov2U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKO0-0001Il-4d; Thu, 17 Dec 2026 17:55:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBP-00024M-2m
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:55 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBK-0004wZ-RF
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:37 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso900952a12.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543508; x=1798148308; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=F6A9Ov2UUqbcxVTAsJinBE19vzBMeAj/ZIzJv/Oo3O7EiRDGoA66KliBKFqhAwsI+P
 h15s0ARwpnVQH5EAqIM2/nvfZfG8E6RBKOX21LmYTNsUfNTVF3zpxRV+CxPjme9eBfR5
 5ofT/k3r3yKeewjaRvHIRl76SaAXQl58HIly07My8GE6WaCJtfoxKVxnagdkGCe8NeHB
 JlZt3uleXLD2CWUHa9ZWmflBtXBGrQ3DD1WdcCkhnUoesairgj4NMoPCUYe/F5n7utyD
 co6d50YDlQC9G9QBZoB1L3UQBbXpfZoOm//DFdQs3zRJ7x3ARA+fdmcUKtjsTwdXqqQ4
 LaiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543508; x=1798148308;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=G2EJ+7ZSw7UkPk+PCJ8+3VSrKTqSy+1IHLmV4QqsS09CB7BcafxdTU8X8dIy0FTai7
 UX+c8HyHq0KpmUrok3rL1dr/zoLoidaLbP4UOf2Fw3aAwfUlptzv9uvo2oRJy+Udf0v/
 XLKPeBKahKatoLcsviGa8CiQ2KsLyHqSAotJCqtbiGOntM9fOyXX3fjA8xKheucK/3Nj
 HEmIU0/FMwfextl5CKfQKtqN8QurFwTlfpbltplwuKdoKO/aHT+HWpLt4ZrKqTPOUJv6
 FvevpgiQIGBbjJVhhD2WFTk/DT6cuxH3xgRri3MY57ZrCA+RHoSq++vgS3+Y2pKIyIWr
 Lypg==
X-Gm-Message-State: AB4q+uERbDJC8+efo85x1i1D7ZL0AvVnCoxhEHlAj2N0rMURvC1YJlrK
 5oc8zhAWkZJaG7XqIB/4I1xKVhPsZvKVgr1SHVJaXi6kRXHCkfBY/cwTPg6/EDmgIaSfanSmFCI
 4oQWK
X-Gm-Gg: AZFdTZcyVJePrgsLaaxGtgGYNu1Cs/Gdrm4QPdHvzUtp4XF00SaCWaZ6TSL1clei+M7
 aYTdJCDnkzI3MtNfAKuuGL5QfUr12aco8s3THSp6fQVlitbcvRyEWcNTkw1SNawXV4fHXSn/KtJ
 bI8yfzbTo4cpK+m3TEOuNl74aCrWNmPAamxJ0K2rL3heMb3kMDIKIwz8LydkU1opMBCKMQ/ayMT
 nInGKylTZGOz97BjS74S040HxI7M4F0ugS/ZAweZKZuSm9De4dPiw+m4uvjjCaXfVDjEft0ULOf
 YgXS1CC7ahGC74fX1f6fCOC9ADguCb2EQ+VbCsO+hHmMDRkbhJrWrEDyqJK+FAthO838Z+FEDkK
 E7pz1cnVmJSDeNuZR5n9eECbBpeoaeNdQWTh3qK5r7Qm7J/+c9FfWKh5QftMhlr7hccl2N83mH7
 IAJgaETxpsfgzDdbERSUMrmZpGIDTS4d0F6ewWiW7mNHJ3rT2RBcqMZFF+nhMBjHByfqv/lJJMl
 mxnZDPxDnFQhVSyBK3nsebdxot9xE65C2LVCfeIe2MutqnvsL+0ikgA14LJbmunUW9XecqIy/xy
 UIiZogXYoJ+leY54UGiV4QNCw6LZiLnLCqAN+vJdIoBL0BShY1yf9KjKbMxH4H71hI/O96AQ4XI
 7
X-Received: by 2002:a17:90b:4d09:b0:3b3:c4dd:5437 with SMTP id
 98e67ed59e1d1-3b96f55b2a7mr2603659a91.5.1797543508217; 
 Thu, 17 Dec 2026 13:38:28 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:27 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 16/24] hw/arm/virt: Embed Realm VM type with IPA address
 space
Date: Thu, 17 Dec 2026 15:37:49 -0600
Message-ID: <20261217213757.2945959-17-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pg1-x533.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Set the Ream VM bit in the IPA address space size when needed.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0ed6df4b9b9e..349257f53f2d 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -95,6 +95,8 @@
 #include "qemu/guest-random.h"
 #include "hw/watchdog/sbsa_gwdt.h"
 
+#include <linux/kvm.h>
+
 static GlobalProperty arm_virt_compat_defaults[] = {
     { TYPE_VIRTIO_IOMMU_PCI, "aw-bits", "48" },
 };
@@ -4058,6 +4060,7 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
 static int virt_kvm_type(MachineState *ms, const char *type_str)
 {
     VirtMachineState *vms = VIRT_MACHINE(ms);
+    int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size, requested_pa_size;
     bool fixed_ipa;
 
@@ -4087,7 +4090,11 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
      * the implicit legacy 40b IPA setting, in which case the kvm_type
      * must be 0.
      */
-    return fixed_ipa ? 0 : requested_pa_size;
+    if (fixed_ipa) {
+        return 0;
+    }
+
+    return requested_pa_size | vm_type;
 }
 
 static int virt_get_physical_address_range(MachineState *ms,
-- 
2.53.0


