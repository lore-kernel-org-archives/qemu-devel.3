Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35FD606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R8ofQRGw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAM6-0000ig-Sk; Thu, 03 Dec 2026 12:12:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZALB-0008CQ-Ay
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:11:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZAL9-0006hr-2G
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:11:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796317887;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nZlAFnE2IVEQ5vZgDcsRk2aPzjNyKChcjlHm47T+Ims=;
 b=R8ofQRGw7yKUsw2sNVXCJKMJ3HdJlRPtakHW2CrkMYtdOyoClLfpWHMcMfeu+t7+8m5bKM
 7tOQr1GANfTuXo9uP9NMjRgCGE2wOLbgRZdixC/WBjRsd2zjntbOJGKATw2cuWEtU3KSL/
 UZ10FMqslg/9y00EYIEBewQv5du+D48=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-221-9sZuF-prPBa9JdksSy3G2A-1; Thu,
 3 Dec 2026 17:11:21 +0000
X-MC-Unique: 9sZuF-prPBa9JdksSy3G2A-1
X-Mimecast-MFC-AGG-ID: 9sZuF-prPBa9JdksSy3G2A_1796317880
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0705018B6266; Thu,  3 Dec 2026 17:11:15 +0000 (UTC)
Received: from eauger-thinkpadp1gen8.rmtfr.csb
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C31E7195605B; Thu,  3 Dec 2026 17:11:11 +0000 (UTC)
From: Eric Auger <eric.auger@redhat.com>
To: eric.auger.pro@gmail.com, eric.auger@redhat.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, shaju.abraham@nutanix.com,
 khushit.shah@nutanix.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, skolothumtho@nvidia.com, philmd@oss.qualcomm.com
Cc: armbru@redhat.com,
	mbawa@redhat.com,
	cohuck@redhat.com
Subject: [PATCH v11 10/20] target/arm/cpu64: Add properties for writable IDReg
 fields
Date: Thu,  3 Dec 2026 18:08:59 +0100
Message-ID: <20261203171020.2594683-11-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-1-eric.auger@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=eric.auger@redhat.com; helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For KVM vcpu models, we add properties for all writable
ID reg fields. This relies on the idreg writable mask retrieved
from KVM, which is matched against the register description
found in target/arm/cpu-idregs.h.inc.

REVIDR_EL1 and AIDR_EL1 are writable but they do not expose any
field. So they will need to be handled separately.

The setter and getter are not yet implemented and currently
return an error.

Note in the future, other acceleration types may benefit from
those properties.

Signed-off-by: Eric Auger <eric.auger@redhat.com>
Suggested-by: Khushit Shah <khushit.shah@nutanix.com>

---

v10 -> v11:
- Remove writable_only
- add &uint64_type_info in object_property_add

v9 -> v10
- instead of parsing the writable mask, scroll through the fields
  but still do some sanity checks. Add the writable param
- move the code to cpu64.c Do not pass any ARM64SysReg handle
  anymore. Rename the functions

v7 -> v8
- scratch the '!' in the error_setg
- addapt to the removal of struct ArmIdRegArchVal

v5 -> v6
- for enum values, check against value value when setting the prop
- do not check writable_map flag anymore

v4 -> v5:
- free prop_name
- check cpu->writable_map as a preamble in kvm_arm_expose_idreg_properties
---
 target/arm/cpu64.c      | 107 ++++++++++++++++++++++++++++++++++++++++
 target/arm/trace-events |   6 +++
 2 files changed, 113 insertions(+)

diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index 0e5956e5fe..003e8fbdf7 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -38,6 +38,8 @@
 #include "hw/core/qdev-properties.h"
 #include "internals.h"
 #include "cpu-features.h"
+#include "cpu-idregs.h"
+#include "trace.h"
 
 /* convert between <register>_IDX and SYS_<register> */
 #define DEF(NAME, OP0, OP1, CRN, CRM, OP2)      \
@@ -812,6 +814,110 @@ static void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
     arm_register_cpreg_mig_tolerance(cpu, KVM_REG_ARM_FW_FEAT_BMAP_REG(3),
                                      UINT64_MAX, 0, ToleranceOnlySrcTestValue);
 }
+
+static void set_sysreg_prop(Object *obj, Visitor *v,
+                            const char *name, void *opaque,
+                            Error **errp)
+{
+    error_setg(errp, "%s setter not yet implemented", name);
+}
+
+static void get_sysreg_prop(Object *obj, Visitor *v,
+                            const char *name, void *opaque,
+                            Error **errp)
+{
+    error_setg(errp, "%s getter not yet implemented", name);
+}
+
+/**
+ * aarch64_add_idreg_properties: Add SYSREG_<REG>_<FIELD> properties
+ * for named fields of an ID register
+ *
+ * @obj: CPU object
+ * @reg: Description of the sysreg
+ *
+ * Always check the consistency between writable_mask and register
+ * fields description: if a field is writable make sure all its bits
+ * are writable. Also make sure only named fields are writable.
+ */
+static int
+aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
+{
+    uint64_t map = reg->writable_mask;
+    int nb_sysreg_props = 0;
+
+    for (int i = 0; i < reg->fields_count; i++) {
+        ARM64SysRegField *field = &reg->fields[i];
+        int lower = field->shift;
+        int length = field->length;
+        int upper = lower + length - 1;
+        uint64_t field_writable_mask = extract64(map, lower, length);
+        uint64_t field_mask = MAKE_64BIT_MASK(lower, length);
+        char *prop_name;
+
+        /* skip reserved fields, but still account them in writable_mask */
+        if (g_str_equal(field->name, "RES0") ||
+            g_str_equal(field->name, "RES1") ||
+            g_str_equal(field->name, "RAZ")) {
+            map &= ~field_mask;
+            continue;
+        }
+
+        if (field_writable_mask &&
+            field_writable_mask != MAKE_64BIT_MASK(0, length)) {
+            /* only a part of the field is writable, this should never happen */
+            error_report("field %s is not fully writable! (0x%"PRIx64")",
+                         field->name, field_writable_mask);
+        }
+        map = map & ~field_mask;
+
+        if (!field_writable_mask) {
+            continue;
+        }
+
+        prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
+        object_property_add(obj, prop_name, "uint64", &uint64_type_info,
+                            get_sysreg_prop, set_sysreg_prop, NULL, field);
+        trace_add_idreg_property(prop_name, lower, upper, field_writable_mask);
+        g_free(prop_name);
+        nb_sysreg_props++;
+    }
+    if (map) {
+        error_report("%s has writable bits which do not match "
+                     "any named field! (0x%" PRIx64")", reg->name, map);
+    }
+    trace_nb_sysreg_props(reg->name, nb_sysreg_props);
+    return 0;
+}
+
+
+/**
+ * aarch64_add_idreg_properties:
+ *
+ * Add SYSREG_<REG>_<FIELD> properties for every IDReg fields
+ *
+ * @cpu: cpu the properties are attached to
+ */
+static void aarch64_add_idreg_properties(Object *obj)
+{
+    for (int i = 0; i < NUM_ID_IDX; i++) {
+        ARM64SysReg *sysregdesc = &arm64_id_regs[i];
+
+        if (!sysregdesc->writable_mask) {
+            continue;
+        }
+        /*
+         * special case REVIDR_EL1 and AIDR_EL1 which are writable but
+         * do not expose named fields. They will need to be handled
+         * separately
+         */
+        if (!strcmp(sysregdesc->name, "REVIDR_EL1") ||
+            !strcmp(sysregdesc->name, "AIDR_EL1")) {
+            continue;
+        }
+        aarch64_add_one_idreg_properties(obj, sysregdesc);
+    }
+}
 #endif
 
 void aarch64_host_initfn(Object *obj)
@@ -829,6 +935,7 @@ void aarch64_host_initfn(Object *obj)
     kvm_arm_set_cpreg_mig_tolerances(cpu);
     kvm_arm_set_cpu_features_from_host(cpu);
     aarch64_add_sve_properties(obj);
+    aarch64_add_idreg_properties(obj);
 #elif defined(CONFIG_HVF)
     hvf_arm_set_cpu_features_from_host(cpu);
 #elif defined(CONFIG_WHPX)
diff --git a/target/arm/trace-events b/target/arm/trace-events
index 8c7faf57c7..ddc79eb666 100644
--- a/target/arm/trace-events
+++ b/target/arm/trace-events
@@ -19,6 +19,12 @@ get_host_cpu_idregs(const char *name, uint64_t value) "scratch vcpu host value f
 arm_cpu_reset(uint64_t mp_aff) "cpu %" PRIu64
 arm_emulate_firmware_reset(uint64_t mp_aff, unsigned target_el) "cpu %" PRIu64 " @EL%u"
 
+# cpu64.c
+add_idreg_property(const char* name, int lower, int upper, bool writable) "%s [%d:%d] writable=%d"
+get_sysreg_prop(const char *name, uint64_t value) "%s 0x%"PRIx64
+set_sysreg_prop(const char *name, uint64_t old, uint64_t mask, uint64_t field_value, uint64_t new) "%s old reg value=0x%"PRIx64" mask=0x%"PRIx64" new field value=0x%"PRIx64" new reg value=0x%"PRIx64
+nb_sysreg_props(const char *name, int count) "%s: %d SYSREG properties"
+
 # arm-powerctl.c
 arm_powerctl_set_cpu_on(uint64_t mp_aff, unsigned target_el, const char *mode, uint64_t entry, uint64_t context_id) "cpu %" PRIu64 " (EL %u, %s) @ 0x%" PRIx64 " with R0 = 0x%" PRIx64
 arm_powerctl_set_cpu_on_and_reset(uint64_t mp_aff) "cpu %" PRIu64
-- 
2.56.1


