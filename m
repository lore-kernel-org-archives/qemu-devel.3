Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3FE606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vroYThOf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO5t-0005Js-Ug; Wed, 09 Dec 2026 15:16:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5e-0005EM-Gk
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:39 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5c-0001f2-8J
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:37 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f11330e550so9096415ad.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847394; x=1797452194; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
 b=vroYThOf4TyETOYt2nzBTKLf7ZtImu87VbJPeSKqdXS6MM2MWAKky9JNWvVcSN3Meq
 mRE1egaEAMw/fmsgN70Jvj9zJ/aV3yRPEq2SnT8NffA9XXXYyh+orL5jWIHRo0v6EdAE
 rItYuEfJaDB62k88Zqhqe0d76z+siosjOQRq24LpsGItrAY5nO/ULM6on+29VbOG28Wd
 OeWHOXuxA/+aY9OwhvGNXIRZtW+xkCetgA/DqAZiK31EQlBSXXhUZi9qbW1mNsgt/U7G
 1T+KOGfWW6wm+RNJq3VhB7BU4Th8Mc0Kiio+3pXIhUu1UOGhONYYTnjCbtT2tRZOZqcy
 vQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847394; x=1797452194;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
 b=sjCMbEJrVonGibtVdTNxw4S0TUSDV1Ne0X/9BTtlfooK6VUFQcXsO0xTm03VyRSZZ2
 JB6Tt1zIZEWJTnwTVtSOvDigTRBReb+5afcSnoBoufTf7LNhaJYf+oTDGff1/9OrDCCK
 yGeFz7QZdbnJvpUUQgcNAzGw2IltG/Rkbpx2rC4ai2F4CMnmD6RJi9Lvw+L2emTy8YAc
 JcNcd7A6YxTO/dNK3lg3VKJV/RDm0hkxQl3cc7+q8/YrPc0v9kdtofBRrz2c9Aw4FdSW
 niAvfTcWQhR7gkeaRVF1gaII59yVeeGFH+6ynD5ix0d1/JM2EH/A91bptppnS578zL9m
 4Mhg==
X-Gm-Message-State: AB4q+uFIrEJl+3PzKV0I1nQ6OYH26G6/2BOyj0CjgIl2SPy9eW5i8elA
 OPzGYV/W+mBH8tYvY+qd8hmdvQ348zeDJSEyXsq8nO8aNsQp7GR4fyhjInD6FDq3Fjo=
X-Gm-Gg: AZFdTZcQLBQS7/aILAQ46L1go5BIsAwWMJBDFezb41wxa7qG75s1WHg/d4oC4jduFkh
 of/cTAm82GrNphcW/fFOKVZ4qFAfjoFsb62XO9swgUPMeuf/5VEvj1JYQw7zZadyiRirOinKF9Z
 UR3Bkl2H3koaBB/UbLS0uZnuqX5XglkZ4+eo3C7B+z+XTVA/HdXs939XXCjzwsvd/lgRnX4sDIp
 j0qnZvzjBlIdnlmBhxxpjYoR+fcVEUtkBppxK8h1HfYpui1m2AOi5opGtW6HkHnM3oeydVRqbhZ
 yABE8hkywNaL/aasowmX4z0jA3kpc+aoIAuk4WfN1XrH1xJdgTQXNodhaQJ/Jd6MYtdAXJN3f8f
 XDdfmnLYbmteRVvzWoCO8IXWUC/ZUYLu0Y7DiS22U/Mn1s54zHr7kWhEu1N4/A1zrOxDckA9hJo
 Z2pzjyG1Lc2vOcMzUCsRD0wpMQtzkmUonF8kzlUHWm6hTKpHki5mkw8xdg4V6GgBvL0jUVLgFaU
 VCeLfT6e2dCxgS05d1QY0BDOeWmtGDAz3gyoxC0MULB7Szf+dMUD5HV/x4SQw0uMND0a9QXjy63
 BCK+NQRMtkEALKHTlVGkt5w+u2cLjaKpK+JbJtReLWS8J0O9VGzFwa0=
X-Received: by 2002:a17:903:144b:b0:2ed:948:b68 with SMTP id
 d9443c01a7336-2f42c421e84mr38528135ad.9.1796847394274; 
 Wed, 09 Dec 2026 12:16:34 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:33 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 03/24] target/arm/kvm-rme: Add mechanic to initialize realms
Date: Wed,  9 Dec 2026 14:16:06 -0600
Message-ID: <20261209201627.358877-4-mathieu.poirier@linaro.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initialise an @rme_guest object and install a handler to get notified
when the Realm is ready to start.  That way we can finish readying the
Realm once we know everything is in place.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm-rme.c | 51 ++++++++++++++++++++++++++++++++++++++++++++
 target/arm/kvm.c     | 15 +++++++++++--
 2 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index 42e1d1e7b859..b3edfa8e0a95 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -13,6 +13,7 @@
 #include "kvm_arm.h"
 #include "migration/blocker.h"
 #include "qapi/error.h"
+#include "qemu/error-report.h"
 #include "qom/object_interfaces.h"
 #include "system/confidential-guest-support.h"
 #include "system/kvm.h"
@@ -29,12 +30,62 @@ OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
                                           CONFIDENTIAL_GUEST_SUPPORT,
                                           { TYPE_USER_CREATABLE }, { })
 
+static RmeGuest *rme_guest;
+
+static void rme_vm_state_change(void *opaque, bool running, RunState state)
+{
+    if (!running) {
+        return;
+    }
+
+    kvm_mark_guest_state_protected();
+}
+
+static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
+{
+    KVMState *s = KVM_STATE(current_accel());
+    static Error *rme_mig_blocker;
+
+    if (!rme_guest) {
+        return 0;
+    }
+
+    if (!kvm_vm_check_extension(s, KVM_CAP_ARM_RMI)) {
+        error_setg(errp, "VM doesn't support Realms");
+        return -ENODEV;
+    }
+
+    error_setg(&rme_mig_blocker, "RME: migration is not implemented");
+    migrate_add_blocker(&rme_mig_blocker, &error_fatal);
+
+    /*
+     * The realm activation is done last, when the VM starts, after all images
+     * have been loaded and all vcpus finalized.
+     */
+    qemu_add_vm_change_state_handler(rme_vm_state_change, NULL);
+
+    cgs->require_guest_memfd = true;
+    cgs->ready = true;
+    return 0;
+}
+
 static void rme_guest_class_init(ObjectClass *oc, const void *data)
 {
+    ConfidentialGuestSupportClass *klass = CONFIDENTIAL_GUEST_SUPPORT_CLASS(oc);
+
+    klass->kvm_init = kvm_arm_rme_init;
 }
 
 static void rme_guest_init(Object *obj)
 {
+    ConfidentialGuestSupport *cgs = CONFIDENTIAL_GUEST_SUPPORT(obj);
+
+    if (rme_guest) {
+        error_report("a single instance of RmeGuest is supported");
+        exit(1);
+    }
+    rme_guest = RME_GUEST(obj);
+    cgs->convert_in_place = true;
 }
 
 static void rme_guest_finalize(Object *obj)
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c56..04dd85ee2776 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -34,6 +34,7 @@
 #include "hw/pci/pci.h"
 #include "exec/memattrs.h"
 #include "system/address-spaces.h"
+#include "system/confidential-guest-support.h"
 #include "gdbstub/enums.h"
 #include "hw/core/boards.h"
 #include "hw/core/irq.h"
@@ -657,7 +658,8 @@ int kvm_arch_get_default_type(MachineState *ms)
 
 int kvm_arch_init(MachineState *ms, KVMState *s)
 {
-    int ret;
+    Error *local_err = NULL;
+    int ret = 0;
     /* For ARM interrupt delivery is always asynchronous,
      * whether we are using an in-kernel VGIC or not.
      */
@@ -671,6 +673,15 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
 
     cap_has_mp_state = kvm_check_extension(s, KVM_CAP_MP_STATE);
 
+    /* Initialize confidential guest (Realm) if needed */
+    if (ms->cgs) {
+        ret = confidential_guest_kvm_init(ms->cgs, &local_err);
+        if (ret < 0) {
+            error_report_err(local_err);
+            return ret;
+        }
+    }
+
     /* Check whether user space can specify guest syndrome value */
     cap_has_inject_serror_esr =
         kvm_check_extension(s, KVM_CAP_ARM_INJECT_SERROR_ESR);
@@ -721,7 +732,7 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
     hw_breakpoints = g_array_sized_new(true, true,
                                        sizeof(HWBreakpoint), max_hw_bps);
 
-    return 0;
+    return ret;
 }
 
 unsigned long kvm_arch_vcpu_id(CPUState *cpu)
-- 
2.53.0


