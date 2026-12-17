Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E0F606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O2DBYcXt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKLG-0001na-ID; Thu, 17 Dec 2026 17:52:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAx-0001qO-AJ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAr-0000tn-AU
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:08 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso558452a91.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543482; x=1798148282; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
 b=O2DBYcXtkLx8TJeqcgfGAiZjBMgSqu8FKR5DCByUXqnCeDO7liUV+kJl9/ypSxcA9T
 0P2/J4kxIowX1TPMGd1wvFMQaNxZmKnRGb2GEIgYPBBYCvVCgITXtf7xJYe3VgLCoqX8
 ZnSegrj5hV53mKuYvrS4/XhBHVNi50xTylrpuSPT5ZisUUjAd5cEtilXWMfVbJg7poxI
 CC9n43s7ESoNXkrcYe8jA463kEuuS72obuiQ2YFoe1rrgSJc0l51Q2r4J8EDQcsbHQ5M
 XxjZHFV0fiP3nxqzEp5L94tso0JLaKZENmcJ8WJkQriW+6ApjB1hhkCX/sDcpFcS9fum
 UcKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543482; x=1798148282;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
 b=DckQJr+D7D9JQjVFdZn6t/9jeuClLDmYSR5tk4syp/N6l2GqWiQLGCGHqwcX+Ipw4H
 W5AyS1aIcYT/Jj/Ku7qHg1IkcjMJZUtZ8elUqpIbkHs57K1WBH9Va7EmKGa2LZikm+T0
 0N2TAQHniZ19rSNnV+/vXB4/p1x19AGyCpG3jE37nAqMSgWw6xSOz56qf9oi9a5rGEYU
 GVeWlp22raBsqawx3HipJ0K8TrEWk4ZxChP9TQ/2PuxRJEbKfN0iZd2Y7ObPdVJoz55R
 k8x7cVxY7MP5qGSuWckFriVXSwkdi9S8t/0o6+0MhJiw7a7Wu1rP8uHBapHTvirBxNTV
 CwVw==
X-Gm-Message-State: AB4q+uHRLwT4/hQxHO7zdjuOLC3UC//MlQfAlQcjP0FxGXa+p1/kN3xk
 q7wIM6WS0YPdSGmLg/7gM/4Nzb6yuMAkASWGKRTKfhewko85Nv4+kz2hGpQfXUdz5F8=
X-Gm-Gg: AZFdTZdNtV3hbRbYpwx1Zd32HX5lbL4H8bo/szyTbrdHqpvnGyOzCQ2mGpjrtwLXWHM
 7kXC8dCnTekaJ2ZHA7tsQkiiX7odwBLWb8wmCoxBls+JCD33sRTfSbmoZ7bZ1qk99fLetlSFcAu
 o4jxIdgcc5zmTyLXa0djcaj0HRtTjNNe+8AhYcWLlpKDnXVyfwV62cg1wTIpOUXpRVO5j3Av+dX
 3Hp7fhVPRxCix6ZcKvuo7c+KOv+MIew5n14g/plCZ191b9rGOb9Sk+bcFwBLEoq4gE0e+rdzktr
 demxcvdRfUOP0yPyLlpxYDq597YA7fDJpJPvVY2NqAKOKtuuri6gI/nLXPMO1+D3VrhkGCtnrct
 S5bm+fYYFJIWipyBD0nLtDdUiymu5WUcEcKw4Vi+FK6rnX0o5LPMAE8/GeCz5K3hYzom4JZ0p9L
 Rd5mKqes5UhX8kA/2lrarWuXXE/XoLrAbbNeOFNQqGRHciigzGQoG/vr6+o/AaZFUXdqrR5+m/u
 gC7K7G1+x3RMDyZPNX6tBR7lfXDYgtw46SITBxwjoWJDonPalXX/e4foHN+Fl8wes0SWASRTVIK
 9+j7V52f8vzP/vp8PR21Xu0Sn+FbrRXGbn2I64bJEQJrjYOkWhM1C4RVaVhQKGjF6RJ44wa9T5G
 9cUv9Gt5KFz7XRMLgGefxDw==
X-Received: by 2002:a17:90b:1fc8:b0:3b9:6260:318c with SMTP id
 98e67ed59e1d1-3b9701a1d79mr2498478a91.39.1797543482327; 
 Thu, 17 Dec 2026 13:38:02 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:01 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 02/24] target/arm: Add confidential guest support
Date: Thu, 17 Dec 2026 15:37:35 -0600
Message-ID: <20261217213757.2945959-3-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x1032.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Add a new RmeGuest object, inheriting from ConfidentialGuestSupport, to
support the Arm Realm Management Extension (RME). It is instantiated by
passing on the command-line:

  -M virt,confidential-guest-support=<id>
  -object rme-guest,id=<id>

This is only the skeleton. Support will be added in following patches.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/system/confidential-guest-support.rst |  1 +
 qapi/qom.json                              |  1 +
 target/arm/kvm-rme.c                       | 42 ++++++++++++++++++++++
 target/arm/meson.build                     |  5 ++-
 4 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 target/arm/kvm-rme.c

diff --git a/docs/system/confidential-guest-support.rst b/docs/system/confidential-guest-support.rst
index 58732d658f95..2d0b5c1b2654 100644
--- a/docs/system/confidential-guest-support.rst
+++ b/docs/system/confidential-guest-support.rst
@@ -44,5 +44,6 @@ Currently supported confidential guest mechanisms are:
 * POWER Protected Execution Facility (PEF) (see :ref:`power-papr-protected-execution-facility-pef`)
 * s390x Protected Virtualization (PV) (see :doc:`s390x/protvirt`)
 * AWS Nitro Enclaves (see :doc:`nitro`)
+* Arm Realm Management Extension (RME)
 
 Other mechanisms may be supported in future.
diff --git a/qapi/qom.json b/qapi/qom.json
index 47fb6306a427..491fa2d98bbe 100644
--- a/qapi/qom.json
+++ b/qapi/qom.json
@@ -1304,6 +1304,7 @@
     { 'name': 'pr-manager-helper',
       'if': 'CONFIG_LINUX' },
     'qtest',
+    'rme-guest',
     'rng-builtin',
     'rng-egd',
     { 'name': 'rng-random',
diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
new file mode 100644
index 000000000000..42e1d1e7b859
--- /dev/null
+++ b/target/arm/kvm-rme.c
@@ -0,0 +1,42 @@
+/*
+ * QEMU Arm RME support
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright Linaro 2026
+ */
+
+#include "qemu/osdep.h"
+
+#include "hw/core/boards.h"
+#include "hw/core/cpu.h"
+#include "kvm_arm.h"
+#include "migration/blocker.h"
+#include "qapi/error.h"
+#include "qom/object_interfaces.h"
+#include "system/confidential-guest-support.h"
+#include "system/kvm.h"
+#include "system/runstate.h"
+
+#define TYPE_RME_GUEST "rme-guest"
+OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
+
+struct RmeGuest {
+    ConfidentialGuestSupport parent_obj;
+};
+
+OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
+                                          CONFIDENTIAL_GUEST_SUPPORT,
+                                          { TYPE_USER_CREATABLE }, { })
+
+static void rme_guest_class_init(ObjectClass *oc, const void *data)
+{
+}
+
+static void rme_guest_init(Object *obj)
+{
+}
+
+static void rme_guest_finalize(Object *obj)
+{
+}
diff --git a/target/arm/meson.build b/target/arm/meson.build
index 0369f96b4cc6..9d322a7aad28 100644
--- a/target/arm/meson.build
+++ b/target/arm/meson.build
@@ -31,7 +31,10 @@ arm_common_user_system_ss.add(when: 'TARGET_AARCH64', if_true: files(
 arm_common_system_ss.add(files(
   'arm-qmp-cmds.c',
 ))
-arm_system_ss.add(when: 'CONFIG_KVM', if_true: files('hyp_gdbstub.c', 'kvm.c'))
+arm_system_ss.add(when: 'CONFIG_KVM', if_true: files(
+  'hyp_gdbstub.c',
+  'kvm.c',
+  'kvm-rme.c'))
 arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
 
 arm_user_ss.add(files('cpu.c'))
-- 
2.53.0


