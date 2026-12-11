Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50966606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i11/7tRh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbzwe-0003mu-CP; Fri, 11 Dec 2026 07:41:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbzwP-0003Gc-Oq
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:41:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbzwO-0006mp-5r
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:41:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796992896;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9+IEDsVCoYZB+h4MOSIF+kyqksvcv4vR4djv1wpG7Cc=;
 b=i11/7tRhqYS+tZwsmjh7dkrBNt8g289RmouM4Qps5+qnXKd8j0hRg0WkGqpzFsi38m+rOC
 pYUUglVxFKUzbTLY6K0M9LQaYy4L3sTAbiKyodeqMkr8a0Fq7hpM3Y/SE1wtukJj5Exook
 0W9FDu0DpULawrLUOM+kuE9GUyp87ZI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-651-Y52QcujAPRmeNGnzpXmQ_A-1; Fri,
 11 Dec 2026 12:41:33 +0000
X-MC-Unique: Y52QcujAPRmeNGnzpXmQ_A-1
X-Mimecast-MFC-AGG-ID: Y52QcujAPRmeNGnzpXmQ_A_1796992892
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8632E19560B0; Fri, 11 Dec 2026 12:41:32 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 125CB1956086; Fri, 11 Dec 2026 12:41:30 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v2 34/48] qapi: report target compatibility for machine types
Date: Fri, 11 Dec 2026 12:40:12 +0000
Message-ID: <20261211124026.1712681-35-berrange@redhat.com>
In-Reply-To: <20261211124026.1712681-1-berrange@redhat.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a 'targets' field to MachineInfo which is populated with
the list of targets a machine is declard to be compatible
with.

To avoid reporting redundant information for the traditional
per-target emulator binaries, this new field is only emitted
if no target is currently selected, or the 'all-targets'
flag is explicitly set.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/core/machine-qmp-cmds.c | 13 +++++++++++++
 qapi/machine.json          |  7 ++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/hw/core/machine-qmp-cmds.c b/hw/core/machine-qmp-cmds.c
index 3f06ce8c75f..db2f9fc15d4 100644
--- a/hw/core/machine-qmp-cmds.c
+++ b/hw/core/machine-qmp-cmds.c
@@ -35,6 +35,7 @@
 #include "hw/s390x/storage-keys.h"
 #include "qom/object_interfaces.h"
 #include "qemu/target-info-def.h"
+#include "qemu/base-arch-defs.h"
 
 /*
  * QMP query for enabled and present accelerators
@@ -167,6 +168,7 @@ MachineInfoList *qmp_query_machines(bool has_compat_props, bool compat_props,
         const char *default_cpu_type = machine_class_default_cpu_type(mc);
         MachineInfo *info;
         AliasedClass *alc = ALIASED_CLASS(oc);
+        TargetSpecificClass *tsc = TARGET_SPECIFIC_CLASS(oc);
 
         /*
          * If we've selected a specific target, then filter
@@ -202,6 +204,17 @@ MachineInfoList *qmp_query_machines(bool has_compat_props, bool compat_props,
             info->alias = g_strndup(alc->aliases[0], len);
         }
 
+        if (tsc->targets) {
+            SysEmuTargetList **targets = &info->targets;
+            size_t i;
+            info->has_targets = true;
+            for (i = 0; i < SYS_EMU_TARGET__MAX; i++) {
+                if (tsc->targets & QEMU_ARCH_BIT(i)) {
+                    QAPI_LIST_APPEND(targets, i);
+                }
+            }
+        }
+
         info->name = g_strdup(mc->name);
         info->cpu_max = !mc->max_cpus ? 1 : mc->max_cpus;
         info->hotpluggable_cpus = mc->has_hotpluggable_cpus;
diff --git a/qapi/machine.json b/qapi/machine.json
index 785b73622e7..c233f4f6cc0 100644
--- a/qapi/machine.json
+++ b/qapi/machine.json
@@ -166,6 +166,10 @@
 # @aliases: a list of aliases for the machine type name.
 #     The first element will always match @alias (since 12.0)
 #
+# @targets: a list of compatible targets for the machine (since 12.0)
+#      Note that this may include targets that the current
+#      binary is not capable of executing.
+#
 # @is-default: whether the machine is default
 #
 # @cpu-max: maximum number of CPUs supported by the machine type
@@ -201,7 +205,7 @@
 #
 # @unstable: Member @compat-props is experimental.
 #
-# @deprecated: Member @alias is deprecated. Use @aliases instead.
+# @deprecated: Member @alias is deprecated.  Use @aliases instead.
 #
 # Since: 1.2
 ##
@@ -209,6 +213,7 @@
   'data': { 'name': 'str',
             '*alias': { 'type': 'str', 'features': ['deprecated'] },
             '*aliases': ['str'],
+            '*targets': ['SysEmuTarget'],
             '*is-default': 'bool', 'cpu-max': 'int',
             'hotpluggable-cpus': 'bool',  'numa-mem-supported': 'bool',
             'deprecated': 'bool', '*default-cpu-type': 'str',
-- 
2.56.1


