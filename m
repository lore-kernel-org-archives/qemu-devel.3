Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E5E606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dhYhbvNZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbzve-0002Yg-8e; Fri, 11 Dec 2026 07:40:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbzvc-0002Xs-1h
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:40:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbzva-0006em-Ci
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:40:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796992846;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RvBZ5OprIhQEiXCuNPBGFt8GlA2OlJVlJlJkmSxwAYw=;
 b=dhYhbvNZGS/k1hZid7RFVEIBeMIPpq2YZpSvCvGXb2zAbQKW5MOlOtCxiDvAfj9mcYMxsk
 FGGEfwNqTHy/Vj74uRgWVJnNnjV4mayoE9XwpwOuVBNxsC8jtW2fwdWBuQMxWN2R2AffBL
 cYrT61Z7PmiNISZvJnA/20rUba3LK1Q=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-220-YAiBQTr8NBGgzBbmkg1yZg-1; Fri,
 11 Dec 2026 12:40:41 +0000
X-MC-Unique: YAiBQTr8NBGgzBbmkg1yZg-1
X-Mimecast-MFC-AGG-ID: YAiBQTr8NBGgzBbmkg1yZg_1796992840
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9A9031956047; Fri, 11 Dec 2026 12:40:40 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2AC881956086; Fri, 11 Dec 2026 12:40:38 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v2 06/48] qapi: report multiple aliases in MachineInfo
Date: Fri, 11 Dec 2026 12:39:44 +0000
Message-ID: <20261211124026.1712681-7-berrange@redhat.com>
In-Reply-To: <20261211124026.1712681-1-berrange@redhat.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MachineInfo struct is extended to report the list of aliases
from the TYPE_ALIASED interface, in preference to the traditional
alias from the TYPE_MACHINE struct.

Initially we use 'alias' to fill the 'aliases' field in QOM. As
machines get converted to set 'aliases', the first 'aliases'
element will get used to fill 'alias. This provides backcompat
during the transition phase.

When emitting the MachineInfo data, the first element of @aliases
will always match @alias. A later commit will deprecate @alias to
start the clock on its removal.

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/core/machine-qmp-cmds.c | 25 +++++++++++++++++++++++++
 qapi/machine.json          |  4 ++++
 2 files changed, 29 insertions(+)

diff --git a/hw/core/machine-qmp-cmds.c b/hw/core/machine-qmp-cmds.c
index 0558d6d703c..787c69e176f 100644
--- a/hw/core/machine-qmp-cmds.c
+++ b/hw/core/machine-qmp-cmds.c
@@ -33,6 +33,7 @@
 #include "system/runstate.h"
 #include "system/system.h"
 #include "hw/s390x/storage-keys.h"
+#include "qom/object_interfaces.h"
 
 /*
  * QMP query for enabled and present accelerators
@@ -163,6 +164,7 @@ MachineInfoList *qmp_query_machines(bool has_compat_props, bool compat_props,
         MachineClass *mc = el->data;
         const char *default_cpu_type = machine_class_default_cpu_type(mc);
         MachineInfo *info;
+        AliasedClass *alc = ALIASED_CLASS(mc);
 
         info = g_malloc0(sizeof(*info));
         if (mc->is_default) {
@@ -170,8 +172,31 @@ MachineInfoList *qmp_query_machines(bool has_compat_props, bool compat_props,
             info->is_default = true;
         }
 
+        if (alc->aliases) {
+            strList **aliases = &info->aliases;
+            size_t i;
+            info->has_aliases = true;
+            for (i = 0; alc->aliases[i] != NULL; i++) {
+                /*
+                 * We record type names internally, but publically
+                 * we report machine types to the user, hence must
+                 * strip the typename suffix
+                 */
+                int len = strlen(alc->aliases[i]) - strlen(TYPE_MACHINE_SUFFIX);
+                QAPI_LIST_APPEND(aliases,
+                                 g_strndup(alc->aliases[i], len));
+            }
+            if (!mc->alias) {
+                int len = strlen(alc->aliases[0]) - strlen(TYPE_MACHINE_SUFFIX);
+                info->alias = g_strndup(alc->aliases[0], len);
+            }
+        }
         if (mc->alias) {
             info->alias = g_strdup(mc->alias);
+            if (!info->aliases) {
+                strList **aliases = &info->aliases;
+                QAPI_LIST_APPEND(aliases, g_strdup(mc->alias));
+            }
         }
 
         info->name = g_strdup(mc->name);
diff --git a/qapi/machine.json b/qapi/machine.json
index 18d9dce849b..90dd03fd65a 100644
--- a/qapi/machine.json
+++ b/qapi/machine.json
@@ -163,6 +163,9 @@
 #
 # @alias: an alias for the machine name
 #
+# @aliases: a list of aliases for the machine type name.
+#     The first element will always match @alias (since 12.0)
+#
 # @is-default: whether the machine is default
 #
 # @cpu-max: maximum number of CPUs supported by the machine type
@@ -202,6 +205,7 @@
 ##
 { 'struct': 'MachineInfo',
   'data': { 'name': 'str', '*alias': 'str',
+            '*aliases': ['str'],
             '*is-default': 'bool', 'cpu-max': 'int',
             'hotpluggable-cpus': 'bool',  'numa-mem-supported': 'bool',
             'deprecated': 'bool', '*default-cpu-type': 'str',
-- 
2.56.1


