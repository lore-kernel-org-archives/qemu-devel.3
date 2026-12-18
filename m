Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1E2606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JccVY0tr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyM-0003EI-NL; Fri, 18 Dec 2026 06:18:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxs-0002uF-JP
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxq-00027K-8C
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592649;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CCDoEjSRApfbnbBpvm/3QLT27qVNPmuHG9Q9Y0nPN8k=;
 b=JccVY0trIPDmdDw/t0kvwniLW38Dovofq3vZG/KI7Ino+37Ct2sIrN5GW6lB+iJBgvBi48
 1OdWiFWwpXURWfHMlyOHW9bjgRKHJrWJp+vX8/w2MRioOImT+aAWRPIeGwMmazveDrDPtT
 YEv+TK2yWbK/QSw0eG6AwzTrzueESYM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-495-P1w161qKMyqiNU5H0-zWfQ-1; Fri,
 18 Dec 2026 11:17:27 +0000
X-MC-Unique: P1w161qKMyqiNU5H0-zWfQ-1
X-Mimecast-MFC-AGG-ID: P1w161qKMyqiNU5H0-zWfQ_1797592646
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 444BB1956080
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:26 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8094E180047A; Fri, 18 Dec 2026 11:17:25 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 17/27] tests/qtest: use QAPI MachineInfoList directly
Date: Fri, 18 Dec 2026 11:16:54 +0000
Message-ID: <20261218111704.1516266-18-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The qtest_get_machines method invents a custom struct for returning
data from 'query-machines', which throws away most information and
needs custom parsing of the response. Use the QAPI MachineInfoList
struct directly and rely on the standard visitor to parse it.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qtest/libqtest.c | 116 ++++++++++++++---------------------------
 1 file changed, 39 insertions(+), 77 deletions(-)

diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
index 739ae034178..5cdf12f83f1 100644
--- a/tests/qtest/libqtest.c
+++ b/tests/qtest/libqtest.c
@@ -35,6 +35,10 @@
 #include "qobject/qlist.h"
 #include "qobject/qstring.h"
 #include "qobject/qbool.h"
+#include "qapi/error.h"
+#include "qapi/qapi-visit-machine.h"
+#include "qapi/qobject-input-visitor.h"
+#include "qapi/qapi-types-machine.h"
 
 #define ACCEPT_TIMEOUT_MS 250
 #define ACCEPT_RETRIES (4 * 50)
@@ -1714,45 +1718,25 @@ static bool qtest_is_old_versioned_machine(const char *mname)
     return res;
 }
 
-struct MachInfo {
-    char *name;
-    char *alias;
-};
-
 struct CpuModel {
     char *name;
     char *alias_of;
     bool deprecated;
 };
 
-static void qtest_free_machine_list(struct MachInfo *machines)
-{
-    if (machines) {
-        for (int i = 0; machines[i].name != NULL; i++) {
-            g_free(machines[i].name);
-            g_free(machines[i].alias);
-        }
-
-        g_free(machines);
-    }
-}
-
 /*
  * Returns an array with pointers to the available machine names.
  * The terminating entry has the name set to NULL.
  */
-static struct MachInfo *qtest_get_machines(const char *var)
+static struct MachineInfoList *qtest_get_machines(const char *var)
 {
-    static struct MachInfo *machines;
+    static struct MachineInfoList *machines;
     static char *qemu_bin;
     const char *new_qemu_bin;
-    QDict *response, *minfo;
-    QList *list;
-    const QListEntry *p;
-    QObject *qobj;
-    QString *qstr;
+    QDict *response;
+    QObject *list;
     QTestState *qts;
-    int idx;
+    Visitor *v;
 
     new_qemu_bin = qtest_qemu_binary(var);
     if (g_strcmp0(qemu_bin, new_qemu_bin)) {
@@ -1760,7 +1744,7 @@ static struct MachInfo *qtest_get_machines(const char *var)
         qemu_bin = g_strdup(new_qemu_bin);
 
         /* new qemu, clear the cache */
-        qtest_free_machine_list(machines);
+        qapi_free_MachineInfoList(machines);
         machines = NULL;
     }
 
@@ -1773,37 +1757,18 @@ static struct MachInfo *qtest_get_machines(const char *var)
     qts = qtest_init_ext(var, "-machine none", NULL, true);
     response = qtest_qmp(qts, "{ 'execute': 'query-machines' }");
     g_assert(response);
-    list = qdict_get_qlist(response, "return");
+    list = qdict_get(response, "return");
     g_assert(list);
 
-    machines = g_new(struct MachInfo, qlist_size(list) + 1);
-
-    for (p = qlist_first(list), idx = 0; p; p = qlist_next(p), idx++) {
-        minfo = qobject_to(QDict, qlist_entry_obj(p));
-        g_assert(minfo);
-
-        qobj = qdict_get(minfo, "name");
-        g_assert(qobj);
-        qstr = qobject_to(QString, qobj);
-        g_assert(qstr);
-        machines[idx].name = g_strdup(qstring_get_str(qstr));
-
-        qobj = qdict_get(minfo, "alias");
-        if (qobj) {                               /* The alias is optional */
-            qstr = qobject_to(QString, qobj);
-            g_assert(qstr);
-            machines[idx].alias = g_strdup(qstring_get_str(qstr));
-        } else {
-            machines[idx].alias = NULL;
-        }
-    }
+    v = qobject_input_visitor_new(list);
+    visit_type_MachineInfoList(v, NULL, &machines, &error_abort);
+    visit_free(v);
 
     qtest_quit(qts);
     qobject_unref(response);
 
     silence_spawn_log = false;
 
-    memset(&machines[idx], 0, sizeof(struct MachInfo)); /* Terminating entry */
     return machines;
 }
 
@@ -1886,54 +1851,51 @@ bool qtest_has_cpu_model(const char *cpu)
 void qtest_cb_for_every_machine(void (*cb)(const char *machine),
                                 bool skip_old_versioned)
 {
-    struct MachInfo *machines;
-    int i;
-
-    machines = qtest_get_machines(NULL);
+    MachineInfoList *machines = qtest_get_machines(NULL);
+    MachineInfoList *entry;
 
-    for (i = 0; machines[i].name != NULL; i++) {
+    for (entry = machines; entry != NULL; entry = entry->next) {
+        MachineInfo *machine = entry->value;
         /* Ignore machines that cannot be used for qtests */
-        if (!strncmp("xenfv", machines[i].name, 5) ||
-            g_str_equal("xenpv", machines[i].name) ||
-            g_str_equal("xenpvh", machines[i].name) ||
-            g_str_equal("vmapple", machines[i].name) ||
-            g_str_equal("nitro", machines[i].name) ||
-            g_str_equal("nitro-enclave", machines[i].name)) {
+        if (!strncmp("xenfv", machine->name, 5) ||
+            g_str_equal("xenpv", machine->name) ||
+            g_str_equal("xenpvh", machine->name) ||
+            g_str_equal("vmapple", machine->name) ||
+            g_str_equal("nitro", machine->name) ||
+            g_str_equal("nitro-enclave", machine->name)) {
             continue;
         }
         if (!skip_old_versioned ||
-            !qtest_is_old_versioned_machine(machines[i].name)) {
-            cb(machines[i].name);
+            !qtest_is_old_versioned_machine(machine->name)) {
+            cb(machine->name);
         }
     }
 }
 
 char *qtest_resolve_machine_alias(const char *var, const char *alias)
 {
-    struct MachInfo *machines;
-    int i;
-
-    machines = qtest_get_machines(var);
+    MachineInfoList *machines = qtest_get_machines(NULL);
+    MachineInfoList *entry;
 
-    for (i = 0; machines[i].name != NULL; i++) {
-        if (machines[i].alias && g_str_equal(alias, machines[i].alias)) {
-            return g_strdup(machines[i].name);
+    for (entry = machines; entry != NULL; entry = entry->next) {
+        MachineInfo *machine = entry->value;
+        if (machine->alias && g_str_equal(alias, machine->alias)) {
+            return g_strdup(machine->name);
         }
     }
 
     return NULL;
 }
 
-bool qtest_has_machine_with_env(const char *var, const char *machine)
+bool qtest_has_machine_with_env(const char *var, const char *machname)
 {
-    struct MachInfo *machines;
-    int i;
-
-    machines = qtest_get_machines(var);
+    MachineInfoList *machines = qtest_get_machines(NULL);
+    MachineInfoList *entry;
 
-    for (i = 0; machines[i].name != NULL; i++) {
-        if (g_str_equal(machine, machines[i].name) ||
-            (machines[i].alias && g_str_equal(machine, machines[i].alias))) {
+    for (entry = machines; entry != NULL; entry = entry->next) {
+        MachineInfo *machine = entry->value;
+        if (g_str_equal(machname, machine->name) ||
+            (machine->alias && g_str_equal(machname, machine->alias))) {
             return true;
         }
     }
-- 
2.56.1


