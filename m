Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA35B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PLRNNrBY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSd-0007e7-4V; Wed, 16 Dec 2026 02:30:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSD-00077S-81; Wed, 16 Dec 2026 02:29:38 -0500
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS7-0004Ju-D8; Wed, 16 Dec 2026 02:29:36 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=hD07NyFGXqicZz3MaXcFoO7xm8rVpb8uiMajxbHRvMc=;
 b=PLRNNrBYhUArJWdWWi8DLUGdaxAKye9LezZXPVgMSm+sNhttSlLXpWxhkARxsLExznzi6zut0
 FKUv+/lMbChGTF8/M07bVk+6y/Rj9KYuzXFDtSHQGKJrrwZHJ/vVRAsAgZHmMNWk722gkHa+B37
 agJiNSD8oYaOt12+GVHTh/M=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jq59L689mz12LcV;
 Wed, 16 Dec 2026 15:27:50 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 6BFA520333;
 Wed, 16 Dec 2026 15:29:28 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:27 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 31/31] qapi: Add MPAM cache introspection schema and stub
Date: Wed, 16 Dec 2026 15:29:17 +0800
Message-ID: <20261216072917.1129052-32-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.220;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout05.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Add the query-mpam-cache QMP command: the MpamBm bitmap type, the
per-RIS MpamRegs register state and the MpamCacheInfo summary of a
cache MSC.  The stub keeps non-system targets linking; the
implementation walks the QOM tree for the board-created cache MSCs.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v3:
- Bump Since to 12.0.
- Include the schema directly after misc-arm.json, before
  misc-i386.json.
- Make the query-mpam-cache description start with "Return", like the
  other query commands.
v2:
- Drop the dedicated section heading and include the schema after
  misc-arm.json and misc-i386.json, so the definitions stay in the
  Miscellanea section.
- Drop the blank line between @Name: and the introduction, and move the
  MpamBm member detail from the introduction to @words.
- Use uint32 for the bitmap words and register fields, uint64 for
  MPAMF_IDR and MPAMF_ESR.
- Bump Since: to 11.2.
- Drop the stray "#lazy" comment and the redundant Returns: text, and
  remove the optional @level filter.
- Put the QMP stub in stubs/ so non-ARM targets link.
- Restore Jonathan Cameron as the author, as in v1: the QMP
  schema and implementation are derived from his RFC.
---
 hw/arm/meson.build         |   2 +-
 hw/arm/mpam-qapi.c         |  49 +++++++++++++++++
 hw/arm/mpam.c              |  65 ++++++++++++++++++++++
 include/hw/arm/mpam.h      |   3 ++
 qapi/meson.build           |   1 +
 qapi/mpam.json             | 107 +++++++++++++++++++++++++++++++++++++
 qapi/qapi-schema.json      |   1 +
 stubs/meson.build          |   1 +
 stubs/qmp-arm-mpam.c       |  12 +++++
 tests/qtest/qmp-cmd-test.c |   1 +
 10 files changed, 241 insertions(+), 1 deletion(-)
 create mode 100644 hw/arm/mpam-qapi.c
 create mode 100644 qapi/mpam.json
 create mode 100644 stubs/qmp-arm-mpam.c

diff --git a/hw/arm/meson.build b/hw/arm/meson.build
index 816786b916..4540603599 100644
--- a/hw/arm/meson.build
+++ b/hw/arm/meson.build
@@ -108,7 +108,7 @@ arm_common_ss.add(when: 'CONFIG_RASPI', if_true: files(
     'bcm2838_peripherals.c',
     'bcm2838_pcie.c'))
 arm_common_ss.add(when: 'CONFIG_STRONGARM', if_true: files('strongarm.c'))
-arm_common_ss.add(when: 'CONFIG_MPAM', if_true: files('mpam.c'))
+arm_common_ss.add(when: 'CONFIG_MPAM', if_true: files('mpam.c', 'mpam-qapi.c'))
 arm_common_ss.add(when: 'CONFIG_SX1', if_true: files('omap_sx1.c'))
 arm_common_ss.add(when: 'CONFIG_VERSATILE', if_true: files('versatilepb.c'))
 arm_common_ss.add(when: 'CONFIG_VEXPRESS', if_true: files('vexpress.c'))
diff --git a/hw/arm/mpam-qapi.c b/hw/arm/mpam-qapi.c
new file mode 100644
index 0000000000..c3e5fee3d7
--- /dev/null
+++ b/hw/arm/mpam-qapi.c
@@ -0,0 +1,49 @@
+/*
+ * QEMU MPAM QMP commands
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/arm/mpam.h"
+#include "qom/object.h"
+#include "qapi/qapi-commands-mpam.h"
+
+typedef struct MPAMQueryState {
+    MpamCacheInfoList **head;
+} MPAMQueryState;
+
+static int mpam_query_cache(Object *obj, void *opaque)
+{
+    MPAMQueryState *state = opaque;
+    MpamCacheInfoList *infolist;
+    MpamCacheInfo *info;
+
+    if (!object_dynamic_cast(obj, TYPE_MPAM_MSC_CACHE)) {
+        return 0;
+    }
+
+    infolist = g_malloc0(sizeof(*infolist));
+    info = g_malloc0(sizeof(*info));
+
+    mpam_cache_fill_info(obj, info);
+
+    infolist->value = info;
+
+    *state->head = infolist;
+    state->head = &infolist->next;
+
+    return 0;
+}
+
+MpamCacheInfoList *qmp_query_mpam_cache(Error **errp)
+{
+    MpamCacheInfoList *head = NULL;
+    MPAMQueryState state = {
+        .head = &head,
+    };
+
+    object_child_foreach_recursive(object_get_root(), mpam_query_cache, &state);
+
+    return head;
+}
diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 77459f63cb..bbf8198941 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -809,6 +809,71 @@ DECLARE_INSTANCE_CHECKER(MPAMMSCMemState, MPAM_MSC_MEM_DEVICE,
 DECLARE_INSTANCE_CHECKER(MPAMMSCCacheState, MPAM_MSC_CACHE_DEVICE,
                          TYPE_MPAM_MSC_CACHE);
 
+void mpam_cache_fill_info(Object *obj, MpamCacheInfo *info)
+{
+    MPAMMSCCacheState *cs = MPAM_MSC_CACHE_DEVICE(obj);
+    MPAMMSCState *s = MPAM_MSC_DEVICE(obj);
+    MpamRegsList *reg_list = NULL, **r_next = &reg_list;
+    int b;
+
+    info->cpu = cs->cpu;
+    info->level = cs->cache_level;
+    info->type = cs->cache_type;
+    for (int i = 0; i < s->num_ris; i++) {
+        MpamRegsList *regs;
+        MpamRegs *r;
+        MpamBmList *bm_list = NULL, **bm_next = &bm_list;
+
+        Mpamf *mpamf = &s->mpamf[i];
+
+        r = g_malloc0(sizeof(*r));
+        regs = g_malloc0(sizeof(*regs));
+        regs->value = r;
+
+        *r = (MpamRegs) {
+            .idr = mpamf->idr,
+            .iidr = mpamf->iidr,
+            .aidr = mpamf->aidr,
+            .cpor_idr = mpamf->cpor_idr,
+            .ccap_idr = mpamf->ccap_idr,
+            .mbw_idr = mpamf->mbw_idr,
+            .pri_idr = mpamf->pri_idr,
+            .partid_nrw_idr = mpamf->partid_nrw_idr,
+            .msmon_idr = mpamf->msmon_idr,
+            .csumon_idr = mpamf->csumon_idr,
+            .mbwumon_idr = mpamf->mbwumon_idr,
+            .ecr = s->ecr,
+            .esr = s->esr,
+            .cfg_part_sel = mpamf->cfg_part_sel,
+        };
+
+        for (int p = 0; p < s->num_int_partid; p++) {
+            uint32List *w_list = NULL, **w_next = &w_list;
+            MpamBm *bm = g_malloc0(sizeof(*bm));
+            MpamBmList *bml = g_malloc0(sizeof(*bml));
+
+            bml->value = bm;
+
+            for (b = 0; b < MPAM_CPBM_WORDS; b++) {
+                uint32List *il = g_malloc0(sizeof(*il));
+
+                il->value = mpamf->per_nrw_id[p].cfg_cpbm[b];
+                *w_next = il;
+                w_next = &il->next;
+
+            }
+            *bm_next = bml;
+            bm_next = &bml->next;
+            bm->words = w_list;
+        }
+        r->cfg_cpbm = bm_list;
+        *r_next = regs;
+        r_next = &regs->next;
+    }
+    info->regs = reg_list;
+
+}
+
 static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
 {
     MPAMMSCState *s = MPAM_MSC_DEVICE(opaque);
diff --git a/include/hw/arm/mpam.h b/include/hw/arm/mpam.h
index 815c038674..fbea6e5b34 100644
--- a/include/hw/arm/mpam.h
+++ b/include/hw/arm/mpam.h
@@ -7,6 +7,7 @@
 #define _MPAM_H_
 
 #include "qom/object.h"
+#include "qapi/qapi-commands-mpam.h"
 
 #define TYPE_MPAM_MSC_MEM "mpam-msc-mem"
 #define TYPE_MPAM_MSC_CACHE "mpam-msc-cache"
@@ -20,4 +21,6 @@
 /* IHI 0099: MPAMCFG_PART_SEL.RIS is 4 bits. */
 #define MPAM_MSC_MAX_NUM_RIS 16
 
+void mpam_cache_fill_info(Object *obj, MpamCacheInfo *info);
+
 #endif /* _MPAM_H_ */
diff --git a/qapi/meson.build b/qapi/meson.build
index 7477953492..57508217ff 100644
--- a/qapi/meson.build
+++ b/qapi/meson.build
@@ -42,6 +42,7 @@ qapi_all_modules = [
   'machine-s390x',
   'migration',
   'misc',
+  'mpam',
   'net',
   'pragma',
   'qom',
diff --git a/qapi/mpam.json b/qapi/mpam.json
new file mode 100644
index 0000000000..75e0be3f9a
--- /dev/null
+++ b/qapi/mpam.json
@@ -0,0 +1,107 @@
+# -*- Mode: Python -*-
+# vim: filetype=python
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+##
+# @MpamBm:
+#     A bitmap control value, as used by MPAM cache-portion (CPBM) and
+#     memory-bandwidth-portion (MBW_PBM) controls.
+#
+# @words: The bitmap, one 32-bit word per element, least significant
+#     first.
+#
+# Since: 12.0
+##
+{ 'struct': 'MpamBm',
+  'data' : { 'words' : [ 'uint32' ]
+           }
+}
+
+##
+# @MpamRegs:
+#     Per RIS register state of an emulated MPAM Memory System
+#     Component.
+#
+# @idr: MPAMF_IDR, the MPAM features identification register
+#
+# @iidr: MPAMF_IIDR, the MPAM implementer identification register
+#
+# @aidr: MPAMF_AIDR, the MPAM architecture identification register
+#
+# @cpor-idr: MPAMF_CPOR_IDR, cache-portion feature register
+#
+# @ccap-idr: MPAMF_CCAP_IDR, cache-capacity feature register
+#
+# @mbw-idr: MPAMF_MBW_IDR, memory-bandwidth feature register
+#
+# @pri-idr: MPAMF_PRI_IDR, priority feature register
+#
+# @partid-nrw-idr: MPAMF_PARTID_NRW_IDR, PARTID narrowing register
+#
+# @msmon-idr: MPAMF_MSMON_IDR, monitor feature register
+#
+# @csumon-idr: MPAMF_CSUMON_IDR, cache-usage monitor register
+#
+# @mbwumon-idr: MPAMF_MBWUMON_IDR, memory-bandwidth monitor register
+#
+# @ecr: MPAMF_ECR, the error control register
+#
+# @esr: MPAMF_ESR, the error status register
+#
+# @cfg-part-sel: MPAMCFG_PART_SEL, the partition-selection register
+#
+# @cfg-cpbm: The configured cache-portion bitmaps, one per
+#     internal PARTID
+#
+# Since: 12.0
+##
+{ 'struct' : 'MpamRegs',
+  'data' : { 'idr' : 'uint64',
+             'iidr' : 'uint32',
+             'aidr' : 'uint32',
+             'cpor-idr': 'uint32',
+             'ccap-idr': 'uint32',
+             'mbw-idr': 'uint32',
+             'pri-idr': 'uint32',
+             'partid-nrw-idr': 'uint32',
+             'msmon-idr': 'uint32',
+             'csumon-idr': 'uint32',
+             'mbwumon-idr': 'uint32',
+             'ecr': 'uint32',
+             'esr': 'uint64',
+             'cfg-part-sel': 'uint32',
+             'cfg-cpbm': ['MpamBm']
+          }
+}
+
+##
+# @MpamCacheInfo:
+#     Information about an MPAM cache Memory System Component.
+#
+# @cpu: First CPU of the set associated with the cache
+#
+# @level: Level of cache
+#
+# @type: Type of cache
+#
+# @regs: The per RIS register state
+#
+# Since: 12.0
+##
+{ 'struct': 'MpamCacheInfo',
+  'data' : { 'cpu' : 'uint16',
+             'level' : 'uint8',
+             'type' : 'uint8',
+             'regs' : ['MpamRegs']
+           }
+}
+
+##
+# @query-mpam-cache:
+#     Return MpamCacheInfo for all cache-related MSCs
+#
+# Since: 12.0
+##
+{ 'command': 'query-mpam-cache',
+  'returns' : ['MpamCacheInfo'],
+  'allow-preconfig': true }
diff --git a/qapi/qapi-schema.json b/qapi/qapi-schema.json
index b93dd68d94..8481e49859 100644
--- a/qapi/qapi-schema.json
+++ b/qapi/qapi-schema.json
@@ -65,6 +65,7 @@
 { 'include': 'yank.json' }
 { 'include': 'misc.json' }
 { 'include': 'misc-arm.json' }
+{ 'include': 'mpam.json' }
 { 'include': 'misc-i386.json' }
 { 'include': 'audio.json' }
 { 'include': 'acpi.json' }
diff --git a/stubs/meson.build b/stubs/meson.build
index 744fb759a2..59dd7bfa2f 100644
--- a/stubs/meson.build
+++ b/stubs/meson.build
@@ -80,6 +80,7 @@ if have_system
   stub_ss.add(files('win32-kbd-hook.c'))
   stub_ss.add(files('xen-hw-stub.c'))
   stub_ss.add(files('qmp-arm-gic.c'))
+  stub_ss.add(files('qmp-arm-mpam.c'))
   stub_ss.add(files('qmp-i386-rtc.c'))
   stub_ss.add(files('qmp-i386-sev.c'))
   stub_ss.add(files('qmp-i386-sgx.c'))
diff --git a/stubs/qmp-arm-mpam.c b/stubs/qmp-arm-mpam.c
new file mode 100644
index 0000000000..12ebd54256
--- /dev/null
+++ b/stubs/qmp-arm-mpam.c
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qapi/qapi-commands-mpam.h"
+
+
+MpamCacheInfoList *qmp_query_mpam_cache(Error **errp)
+{
+    error_setg(errp, "MPAM is not available on this target");
+    return NULL;
+}
diff --git a/tests/qtest/qmp-cmd-test.c b/tests/qtest/qmp-cmd-test.c
index 5138582bb3..7a9de982b9 100644
--- a/tests/qtest/qmp-cmd-test.c
+++ b/tests/qtest/qmp-cmd-test.c
@@ -106,6 +106,7 @@ static bool query_is_ignored(const char *cmd)
         /* Success depends on target-specific build configuration: */
         "query-pci",              /* CONFIG_PCI */
         "x-query-virtio",         /* CONFIG_VIRTIO */
+        "query-mpam-cache",       /* CONFIG_MPAM (arm only) */
         /* Success depends on launching SEV guest */
         "query-sev-launch-measure",
         /* Success depends on Host or Hypervisor SEV support */
-- 
2.34.1


