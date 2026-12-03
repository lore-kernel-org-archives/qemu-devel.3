Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE28606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QgNLSHye
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAMi-0002yV-7j; Thu, 03 Dec 2026 12:13:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZALd-0000Et-ND
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:12:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZALb-0006ni-C5
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:11:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796317915;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ct/E1WkLqb2hSwd7DbuTCXHhPKfsBDsz+GoN9DyA5jE=;
 b=QgNLSHyeJUjtFrolhKH5fjk+SOXDXd7MmRU4vsBbyacj0M8p0futU0fdnwlRXxEto4W7O4
 G7VLPuB2PVzhGQ2SpnO31WrBISPMQxDk3B4e19us89seUpmpQIwsJ/imgqotOzHa49yf2e
 tiTld/nlXwHiVOOy/tLY/JR74kzmCEg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-180-lKbSkYr5NnODX-Z8zJfQkg-1; Thu,
 3 Dec 2026 17:11:50 +0000
X-MC-Unique: lKbSkYr5NnODX-Z8zJfQkg-1
X-Mimecast-MFC-AGG-ID: lKbSkYr5NnODX-Z8zJfQkg_1796317908
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9850A1920C0F; Thu,  3 Dec 2026 17:11:48 +0000 (UTC)
Received: from eauger-thinkpadp1gen8.rmtfr.csb
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 33067195605B; Thu,  3 Dec 2026 17:11:45 +0000 (UTC)
From: Eric Auger <eric.auger@redhat.com>
To: eric.auger.pro@gmail.com, eric.auger@redhat.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, shaju.abraham@nutanix.com,
 khushit.shah@nutanix.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, skolothumtho@nvidia.com, philmd@oss.qualcomm.com
Cc: armbru@redhat.com,
	mbawa@redhat.com,
	cohuck@redhat.com
Subject: [PATCH v11 19/20] arm-qmp-cmds: introspection for ID register props
Date: Thu,  3 Dec 2026 18:09:08 +0100
Message-ID: <20261203171020.2594683-20-eric.auger@redhat.com>
In-Reply-To: <20261203171020.2594683-1-eric.auger@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=eric.auger@redhat.com; helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

From: Cornelia Huck <cohuck@redhat.com>

Enhance the current host model query-cpu-model-expansion with the
capability to return SYSREG_* options and also test possible
values.

If no SYSREG prop is set, query-cpu-model-expansion returns the
default host values for all SYSREG properties. They are extracted
from a scratch vcpu featuring all the KVM advertised capabilities.

Here is a qmp-shell example:

(QEMU) query-cpu-model-expansion type=full model={"name":"host"}
{"return": {"model": {"name": "host", "props": {"SYSREG_ID_AA64PFR0_EL1_EL3": 1,
"SYSREG_ID_AA64ISAR2_EL1_CLRBHB": 0, "SYSREG_CTR_EL0_L1Ip": 3,
"SYSREG_MIDR_EL1_PartNum": 3407, "SYSREG_CTR_EL0_DminLine": 4,
"SYSREG_ID_AA64MMFR0_EL1_PARange": 5, "SYSREG_ID_AA64MMFR1_EL1_ECBHB": 0
../..

It becomes also possible to test new SYSREG property values.

With Full expansion of the host model, the SYSREG props are tested
against a scratch vcpu. With static expansion, no check is performed
against KVM but only against qemu code (the value does not exceed the
field size and if the field is associated to enum values, the set
value belongs to the list of arch enum values.

Examples
(QEMU) query-cpu-model-expansion type=full model={"name":"host","props":{"SYSREG_ID_AA64ISAR0_EL1_DP":0x13}}
{"error": {"class": "GenericError", "desc": "idreg SYSREG_ID_AA64ISAR0_EL1_DP set value (0x13) exceeds length of field (4)!"}}

(QEMU) query-cpu-model-expansion type=full model={"name":"host","props":{"SYSREG_ID_AA64ISAR0_EL1_DP":0x2}}
{"error": {"class": "GenericError", "desc": "idreg SYSREG_ID_AA64ISAR0_EL1_DP set value (0x2) does not match any arch valid enum value!"}}

Signed-off-by: Eric Auger <eric.auger@redhat.com>
Signed-off-by: Cornelia Huck <cohuck@redhat.com>

---

v10 -> v11:
- move machine enforcements in a separate helper, add has_el3
- also use scratch vcpu for SYSREG read and not only for write testing

v9 -> v10:
- use new proto for kvm_arm_create_init_scratch_vcpu, rework error path
  and fix visit_type_uint64 call

v8 -> v9:
- fix the leak reported by Khushit
- implement static mode for host

v7 -> v8:
- do not check if the prop exists (this is checked elsewhere with a
  different error message)
- clarify that examples given in the commit msg are based on qmp-shell

v5 -> v6:
- add the write capability
---
 target/arm/arm-qmp-cmds.c | 160 ++++++++++++++++++++++++++++++++++----
 1 file changed, 146 insertions(+), 14 deletions(-)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index 9d3a3d9aa4..313167d7a4 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -21,6 +21,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/error-report.h"
 #include "qemu/target-info.h"
 #include "hw/core/boards.h"
 #include "kvm_arm.h"
@@ -31,6 +32,7 @@
 #include "system/qmp-cpu.h"
 #include "qapi/qapi-commands-misc-arm.h"
 #include "qobject/qdict.h"
+#include "qobject/qnum.h"
 #include "qom/qom-qobject.h"
 #include "cpu.h"
 
@@ -80,17 +82,57 @@ static const char *cpu_model_advertised_features[] = {
     NULL
 };
 
+/*
+ * virt machine property values influence some vcpu property values. This is
+ * the case for 'virtualization'.
+ */
+static void arm_cpu_apply_machine_defaults(Object *obj)
+{
+    Error *local_err = NULL;
+    bool virt, secure;
+
+    if (!object_property_find(obj, "has_el2")) {
+        return;
+    }
+
+    virt = object_property_get_bool(OBJECT(current_machine),
+                                    "virtualization", &local_err);
+    if (local_err) {
+        error_free(local_err); /* machine has no virtualization property */
+        return;
+    }
+    if (!virt) {
+        object_property_set_bool(obj, "has_el2", false, NULL);
+    }
+
+    secure = object_property_get_bool(OBJECT(current_machine),
+                                    "secure", &local_err);
+    if (local_err) {
+        error_free(local_err); /* machine has no secure property */
+        return;
+    }
+    if (!secure) {
+        object_property_set_bool(obj, "has_el3", false, NULL);
+    }
+}
+
 CpuModelExpansionInfo *
 qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
                                   CpuModelInfo *model,
                                   Error **errp)
 {
     CpuModelExpansionInfo *expansion_info;
+    ObjectPropertyIterator iter;
+    ObjectProperty *idregprop;
     const QDict *qdict_in;
     QDict *qdict_out;
     ObjectClass *oc;
     Object *obj;
+    Visitor *visitor = NULL;
+    Error *err = NULL;
     const char *name;
+    int fdarray[3];
+    int fd = -1;
     int i;
 
     if (type != CPU_MODEL_EXPANSION_TYPE_FULL) {
@@ -135,10 +177,10 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
 
     obj = object_new(object_class_get_name(oc));
 
-    if (model->props) {
-        Visitor *visitor;
-        Error *err = NULL;
+    arm_cpu_apply_machine_defaults(obj);
 
+    /* Apply legacy composite options if any (they influence the vcpu init) */
+    if (model->props) {
         visitor = qobject_input_visitor_new(model->props);
         if (!visit_start_struct(visitor, "model.props", NULL, 0, errp)) {
             visit_free(visitor);
@@ -156,21 +198,79 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
             }
         }
 
-        if (!err) {
-            visit_check_struct(visitor, &err);
+        if (err) {
+            goto bail_out;
         }
-        if (!err) {
-            arm_cpu_finalize_features(ARM_CPU(obj), &err);
+    }
+
+    arm_cpu_finalize_features(ARM_CPU(obj), &err);
+    if (err) {
+        goto bail_out;
+    }
+
+    /*
+     * For KVM vcpu expansion, always use a scratch vcpu initialized with
+     * the vcpu init features derived from the legacy composite options
+     */
+
+    if (kvm_enabled()) {
+        fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(obj), fdarray, errp);
+        if (fd < 0) {
+            goto bail_out;
         }
+    }
+
+    /* apply SYSREG props if any */
+    if (model->props) {
+        qdict_in = qobject_to(QDict, model->props);
+        for (const QDictEntry *entry = qdict_first(qdict_in);
+                 entry != NULL; entry = qdict_next(qdict_in, entry)) {
+            const char *key = qdict_entry_key(entry);
+            QObject *val_obj = qdict_entry_value(entry);
+            ObjectProperty *prop;
+            Visitor *v;
+            uint64_t val;
+
+            if (!g_str_has_prefix(key, "SYSREG_")) {
+                continue;
+            }
+
+            prop = object_property_find(obj, key);
+
+            /* consume the prop to avoid unexpected parameter */
+            if (!visit_type_uint64(visitor, key, &val, errp)) {
+                goto bail_out;
+            }
+
+            v = qobject_input_visitor_new(val_obj);
+
+            /* test the write according to qemu policy */
+            if (!object_property_set(obj, key, v, errp)) {
+                visit_free(v);
+                goto bail_out;
+            }
+
+             /* test the write according to kvm policy */
+            if (kvm_enabled() && prop) {
+                ARM64SysRegField *field = (ARM64SysRegField *)prop->opaque;
+
+                if (!kvm_idreg_write_scratch_vcpu(ARM_CPU(obj), field, val,
+                                                  errp)) {
+                    visit_free(v);
+                    goto bail_out;
+                }
+            }
+            visit_free(v);
+        }
+
+        visit_check_struct(visitor, &err);
+        if (err) {
+            goto bail_out;
+        }
+
         visit_end_struct(visitor, NULL);
         visit_free(visitor);
-        if (err) {
-            object_unref(obj);
-            error_propagate(errp, err);
-            return NULL;
-        }
-    } else {
-        arm_cpu_finalize_features(ARM_CPU(obj), &error_abort);
+        visitor = NULL;
     }
 
     expansion_info = g_new0(CpuModelExpansionInfo, 1);
@@ -192,15 +292,47 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
         }
     }
 
+    object_property_iter_init(&iter, obj);
+
+    while ((idregprop = object_property_iter_next(&iter))) {
+        QObject *value;
+
+        if (!g_str_has_prefix(idregprop->name, "SYSREG_")) {
+            continue;
+        }
+        value = object_property_get_qobject(obj, idregprop->name, &error_abort);
+        qdict_put_obj(qdict_out, idregprop->name, value);
+    }
+
     if (!qdict_size(qdict_out)) {
         qobject_unref(qdict_out);
     } else {
         expansion_info->model->props = QOBJECT(qdict_out);
     }
 
+    if (fd >= 0) {
+        kvm_arm_destroy_scratch_host_vcpu(fdarray);
+        CPU(obj)->kvm_fd = -1;
+    }
+
     object_unref(obj);
 
     return expansion_info;
+
+bail_out:
+    if (fd >= 0) {
+        kvm_arm_destroy_scratch_host_vcpu(fdarray);
+        CPU(obj)->kvm_fd = -1;
+    }
+    if (visitor) {
+        visit_end_struct(visitor, NULL);
+        visit_free(visitor);
+    }
+    if (err) {
+        error_propagate(errp, err);
+    }
+    object_unref(obj);
+    return NULL;
 }
 
 static void arm_cpu_add_definition(gpointer data, gpointer user_data)
-- 
2.56.1


