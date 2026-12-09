Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0043606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+vgrkI0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO5r-0005IM-SG; Wed, 09 Dec 2026 15:16:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5e-0005EL-Gi
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:39 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5a-0001ep-9H
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:36 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f037bc348dso11549025ad.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847393; x=1797452193; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
 b=u+vgrkI09k54bmqrkw90rb3ODZ+/82tUb2yysNGrBgXpRqG6l8QdfjcDBIBmSdgCjx
 RmCgMaXYFTJpVT37i9qo6qI7weat/LLtsIf1m6L5LBNearKYDSsmgq0Ml5HoxDytetWz
 C3QTFno9meiNVyfuRQfPFbA6oQERWYvDGH2b5OpaPReHchXdkssxWgJLVtYIZ5Iwk/YR
 Kl3Zl0nXhLmy+vlvHs7InSX48jlxbxLCGhObxY23yZQ0otm4UTQRbk4/JelqrhsPwAME
 cCHnJLBt+qHBwdDQ2a2oeHTlsHZjHxXuaKW4FUPvUM+OvQEJvm4Z4x0NbArZLCJ7J0+P
 pvwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847393; x=1797452193;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
 b=XN7v3v9O9LtF76WEruhRLlJDeCeYQNjDGncG8NiH1mVhixH7OZHpcV1TBqmCcSBMcK
 NQ5Ac6bqB7A5cX3J4libGr6Kmi26yzny/hSVdGP/dI7n/CAy17i+yaANOhM5tCYUj6gs
 BQdKsn6HEEKLjyS8+2+Jl/vMxudF4sowFxAunqplnPtGpve7MUXIvsSCLUABI4EKXBC8
 doK0GyzxHCle2xOiCZB0jxT54JtqZ9JH/fon9Y14qjBurT6RjvvdCQIQQFvfP09bzm8J
 5xMbf3Ab3IIhQNhvQoIl4d48nEu42rhiQZkAJdYY70WCgopDFtzP4yaGbmEjutqvPGPN
 VamA==
X-Gm-Message-State: AB4q+uFT3GzwA3jWISZzatVgU+o7SojNK1CKtYk3IA5RNTZvCcCF8XTj
 FB2ZuYt0cCzhqAS4b3xswt37ky+9Xd7lfoMOoMoyr5XWL7Q+LHhcVhZ2xzED0HFdBUA=
X-Gm-Gg: AZFdTZfWtxSzKrqKObqpKcflWUOrblXPcSz8Vmc1VuGf6M+y4Dm4wHgsVnShwaNi7dK
 SBeuimSSOrVTbAGRo8b67hr/VpHAJYS7OQrlA0BZVtMdWoZBDssT5UbHER7HFtE9XzclYHVUho3
 7Dt1X7I3XChuh2Xwh07Z7bNRtgD4iFLxj1o1JCtdFhdzj0c2bqMW0XjBe+RYycyeVkwB92VVOIi
 LMxHIVI4kXP+Coume2Nq+RyqAWXTVD1ZLv42ce48izyqg9zeN3sG1JxuHK6pRx5WnN6jc4eRWSW
 jkGM3QFEkeBV86KtraDlGjEQjhKMfCKxlABXhSEDhR+KLw8BpN0kA7PwrGFMP4/eP+UIItd5+d/
 6YKG9FIHeJ5O/ZWbf08cIE5gX7Dh9Coa1O9QWykeVtlDYmIBP+eyOnUoiqc0e4xaMuF2mTCsIaf
 vRIEQZPezTEzDUM+2lpGMI/QB0l+8H7l85gNCUFdneLosbB/kPXDBrqSK8QUiyTZAXK8CNK5WZc
 CNN3L7X2zFChgUmcPtvSLsRJbAyMgK5dd52Px62h4dFtsaCdClQ4WLJxmw5uLpHfGwPatDDYeWB
 4gIZXjdpTBsYSx+QNT3bXRgpLus5ZYgFZfiNIahvkjkdjoyxgfTbg71goOFwerrHOuHQ8W9cYhW
 1
X-Received: by 2002:a17:903:1d1:b0:2ef:effd:4606 with SMTP id
 d9443c01a7336-2f42c34a4a7mr45311585ad.2.1796847392798; 
 Wed, 09 Dec 2026 12:16:32 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:32 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 02/24] target/arm: Add confidential guest support
Date: Wed,  9 Dec 2026 14:16:05 -0600
Message-ID: <20261209201627.358877-3-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x630.google.com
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


