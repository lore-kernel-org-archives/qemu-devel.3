Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A3E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xit5Gtdv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6Z-0005gn-Dl; Wed, 09 Dec 2026 15:17:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5w-0005Lb-7M
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:56 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5u-0001kR-Ju
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:55 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo15472525ad.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847413; x=1797452213; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=xit5GtdvapxML1qUeDsd+saIJ3lZyAgszyfVLZwpuzkQ0h1LDwKObqehyn8tYvrKKP
 P5EMxvYr0OaTEFbhUjEuHbhguviQFoSW7U1qM8UyBzSpo/ErUFMzpoqqaf4BeiF9rsg7
 T9tiAKz+qBd1nJYvqKGIfO+02nADoDY3rjXKxzEo0TshB3W5o2MpNYclyo0HvcU1J+zt
 aP4ldl5u/pYn2b366zjZCvtNB6/dernLYLycavLjt0mI0CWxU2pmgh7tC/G73YRjFk95
 HjPb3qtkLiZPsCjNBgM2bUL7E5EfcLFM/K19mlPyecojBD+A8Lm2x04r7hywmW9X4D4t
 DPpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847413; x=1797452213;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=ADr7Ovjs3GEjOV3pAoAFtS7/c/dwTYEfS++4cO1401kr++w05Gprt+SlnZ1oTu3orP
 NwOVcud0JaSpCSdSVgDVUtbCZIJApPeHTs0eJ+HgWXhfA6rFc7hVnVJ/ACodMsKvLNH5
 VVZffyylbSJf8gmH1mKdTeEHpnc3i27ci6fLi4l9XKFFyadg0AhdJ3FFtJ52GeY1z9od
 Lq+e20KsAPPbwo5S0cCRQT4ErPc6TZW59kNVgPI6y4eg7u+NeTDd96f5Asg+1XQh7Nzu
 dtMiPFaG3DPP+u+yJywYSiovdjOR76LwOKBhvQDRK+jiRwqHJJWRjTtKR/Fo9+rBnIYD
 BeTw==
X-Gm-Message-State: AB4q+uEsF9SOuievStFWonNP4/DiTp7MO9rkleL5FNVzTM+SW1FgmI4h
 UiB3uC0KB26NQklchXn8IaVo/BLyH94LE+9admm85n3A942ih6l16d/y5kytsPzMRv8=
X-Gm-Gg: AZFdTZftnbGgim7iUjWYl1LCKd5auE7AZpKP8eHZbhnB5iNX5AIC32gFBv5CDsLDSzj
 LFAH3ov9CUiGjJtZJU1S1etefmLAQIlrNRb9ZWGSzOvn4hojI4AmnRXFW1/WabBQ+C35c5OZgDq
 S1SdFbVrIuBVHfeoNpSZeWEgf6O6o5D+6w6/bv6qM78/6p5rAGXpSnqMAcFTJrTJI+SbTz5jRYk
 fanP3DDJem8z5otdHcdsAN8iIq9qUN/I5mq/yVemiAsNXF9bBJhw2tGffeghPfizzsktlD8J4uJ
 yv+34z2RE7Z+JoNM3/mX0nV5IAD9J9cLZmOP1LEVQcQsm80lePtCMVyFEgyzVutxeZW9CtMmp9V
 OFB6JtnY14szMvE1JNLV1Fa2qDvRjWmnTeT2Hz7Omkj6XTP2BvVyqFKbkKQN6ffn9IXF1N2LGud
 X5BfX4tl6IG2caVbdUhxH+8JPTwpZ1KzZmYdifySxglxDxWFVQDk3Wo+vSuMri9AJma6NMoPriQ
 9BqyS0mP8eia1EGOE3d18aeXo2leH0yyTa5GMnfq3QxDfiew51lVL5RjsgjYbFgb8Nkghs4qi59
 LT9TPklUv/NPEVAfIwRgrX0uEglWvkajrmWpt+RsFrxNW2mhVQY8Z58S
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id
 d9443c01a7336-2f42c53535emr40932125ad.34.1796847413339; 
 Wed, 09 Dec 2026 12:16:53 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:52 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 16/24] hw/arm/virt: Embed Realm VM type with IPA address
 space
Date: Wed,  9 Dec 2026 14:16:19 -0600
Message-ID: <20261209201627.358877-17-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x633.google.com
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


