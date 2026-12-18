Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73460606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Iz3wImjz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVya-0003hV-La; Fri, 18 Dec 2026 06:18:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxw-0002vY-Aa
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxu-0002jh-4o
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592653;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/sLzwPYkZuFV84+3Pbk2C+pZ/QylIXwo+cW0ZyaOz0k=;
 b=Iz3wImjzn3b/XxTczrlxSS25kAGtkQXiJ8UxLDVJmRTHb4jxPhEKF8TFKpvvSO6of1Stza
 szG55IjP/s7NKwT2qs5epp7i3vp5uAIvj1NQtc03zFTQx9VNUr5Q4ZO+1c+2aW/Obq4cWC
 VCvdgaxHSQloyw0Rc+QnUS6qq1ZWUjk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-31-bg7t71PuNV2pyzmgfBWKog-1; Fri,
 18 Dec 2026 11:17:29 +0000
X-MC-Unique: bg7t71PuNV2pyzmgfBWKog-1
X-Mimecast-MFC-AGG-ID: bg7t71PuNV2pyzmgfBWKog_1797592647
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6D6F81800353
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:27 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 96E71180047A; Fri, 18 Dec 2026 11:17:26 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 18/27] tests/qtest: pass full MachineInfo when iterating
 machines
Date: Fri, 18 Dec 2026 11:16:55 +0000
Message-ID: <20261218111704.1516266-19-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the callbacks used with qtest_cb_for_every_machine
only need the machine name, but this will change in a future
commit. Pass the full MachineInfo struct since the caller has
it readily available.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qtest/cpu-plug-test.c          | 41 ++++++++++++++++------------
 tests/qtest/device-introspect-test.c | 12 ++++----
 tests/qtest/libqtest.c               |  5 ++--
 tests/qtest/libqtest.h               |  5 ++--
 tests/qtest/qom-test.c               |  9 ++----
 tests/qtest/test-hmp.c               |  9 ++----
 6 files changed, 41 insertions(+), 40 deletions(-)

diff --git a/tests/qtest/cpu-plug-test.c b/tests/qtest/cpu-plug-test.c
index e68f39cf561..0c6fa506b26 100644
--- a/tests/qtest/cpu-plug-test.c
+++ b/tests/qtest/cpu-plug-test.c
@@ -77,16 +77,16 @@ static void test_data_free(gpointer data)
     g_free(pc);
 }
 
-static void add_pc_test_case(const char *mname)
+static void add_pc_test_case(const MachineInfo *machine)
 {
     char *path;
     PlugTestData *data;
 
-    if (!g_str_has_prefix(mname, "pc-")) {
+    if (!g_str_has_prefix(machine->name, "pc-")) {
         return;
     }
     data = g_new(PlugTestData, 1);
-    data->machine = mname;
+    data->machine = machine->name;
     data->cpu_model = "Haswell"; /* 1.3+ theoretically */
     data->device_model = g_strdup_printf("%s-%s-cpu", data->cpu_model,
                                          qtest_get_arch());
@@ -96,24 +96,25 @@ static void add_pc_test_case(const char *mname)
     data->maxcpus = data->sockets * data->cores * data->threads;
 
     path = g_strdup_printf("cpu-plug/%s/device-add/%ux%ux%u&maxcpus=%u",
-                           mname, data->sockets, data->cores,
+                           machine->name, data->sockets, data->cores,
                            data->threads, data->maxcpus);
     qtest_add_data_func_full(path, data, test_plug_with_device_add,
                              test_data_free);
     g_free(path);
 }
 
-static void add_pseries_test_case(const char *mname)
+static void add_pseries_test_case(const MachineInfo *machine)
 {
     char *path;
     PlugTestData *data;
 
-    if (!g_str_has_prefix(mname, "pseries-") ||
-        (g_str_has_prefix(mname, "pseries-2.") && atoi(&mname[10]) < 7)) {
+    if (!g_str_has_prefix(machine->name, "pseries-") ||
+        (g_str_has_prefix(machine->name, "pseries-2.") &&
+         atoi(&machine->name[10]) < 7)) {
         return;
     }
     data = g_new(PlugTestData, 1);
-    data->machine = mname;
+    data->machine = machine->name;
     data->cpu_model = "power8_v2.0";
     data->device_model = g_strdup("power8_v2.0-spapr-cpu-core");
     data->sockets = 2;
@@ -122,24 +123,24 @@ static void add_pseries_test_case(const char *mname)
     data->maxcpus = data->sockets * data->cores * data->threads;
 
     path = g_strdup_printf("cpu-plug/%s/device-add/%ux%ux%u&maxcpus=%u",
-                           mname, data->sockets, data->cores,
+                           machine->name, data->sockets, data->cores,
                            data->threads, data->maxcpus);
     qtest_add_data_func_full(path, data, test_plug_with_device_add,
                              test_data_free);
     g_free(path);
 }
 
-static void add_s390x_test_case(const char *mname)
+static void add_s390x_test_case(const MachineInfo *machine)
 {
     char *path;
     PlugTestData *data;
 
-    if (!g_str_has_prefix(mname, "s390-ccw-virtio-")) {
+    if (!g_str_has_prefix(machine->name, "s390-ccw-virtio-")) {
         return;
     }
 
     data = g_new(PlugTestData, 1);
-    data->machine = mname;
+    data->machine = machine->name;
     data->cpu_model = "qemu";
     data->device_model = g_strdup("qemu-s390x-cpu");
     data->sockets = 1;
@@ -148,20 +149,24 @@ static void add_s390x_test_case(const char *mname)
     data->maxcpus = data->sockets * data->cores * data->threads;
 
     path = g_strdup_printf("cpu-plug/%s/device-add/%ux%ux%u&maxcpus=%u",
-                           mname, data->sockets, data->cores,
+                           machine->name, data->sockets, data->cores,
                            data->threads, data->maxcpus);
     qtest_add_data_func_full(path, data, test_plug_with_device_add,
                              test_data_free);
     g_free(path);
 }
 
-static void add_loongarch_test_case(const char *mname)
+static void add_loongarch_test_case(const MachineInfo *machine)
 {
     char *path;
     PlugTestData *data;
 
+    if (!g_str_has_prefix(machine->name, "virt")) {
+        return;
+    }
+
     data = g_new(PlugTestData, 1);
-    data->machine = mname;
+    data->machine = machine->name;
     data->cpu_model = "la464";
     data->device_model = g_strdup("la464-loongarch-cpu");
     data->sockets = 1;
@@ -170,7 +175,7 @@ static void add_loongarch_test_case(const char *mname)
     data->maxcpus = data->sockets * data->cores * data->threads;
 
     path = g_strdup_printf("cpu-plug/%s/device-add/%ux%ux%u&maxcpus=%u",
-                           mname, data->sockets, data->cores,
+                           machine->name, data->sockets, data->cores,
                            data->threads, data->maxcpus);
     qtest_add_data_func_full(path, data, test_plug_with_device_add,
                              test_data_free);
@@ -189,8 +194,8 @@ int main(int argc, char **argv)
         qtest_cb_for_every_machine(add_pseries_test_case, g_test_quick());
     } else if (g_str_equal(arch, "s390x")) {
         qtest_cb_for_every_machine(add_s390x_test_case, g_test_quick());
-    } else if (g_str_equal(arch, "loongarch64") && qtest_has_machine("virt")) {
-        add_loongarch_test_case("virt");
+    } else if (g_str_equal(arch, "loongarch64")) {
+        qtest_cb_for_every_machine(add_loongarch_test_case, g_test_quick());
     }
 
     return g_test_run();
diff --git a/tests/qtest/device-introspect-test.c b/tests/qtest/device-introspect-test.c
index f6eca2c8eb7..ba7124ecb1d 100644
--- a/tests/qtest/device-introspect-test.c
+++ b/tests/qtest/device-introspect-test.c
@@ -368,17 +368,19 @@ static void test_abstract_interfaces(void)
     qtest_quit(qts);
 }
 
-static void add_machine_test_case(const char *mname)
+static void add_machine_test_case(const MachineInfo *machine)
 {
     char *path, *args;
 
-    path = g_strdup_printf("device/introspect/concrete/defaults/%s", mname);
-    args = g_strdup_printf("-M %s", mname);
+    path = g_strdup_printf("device/introspect/concrete/defaults/%s",
+                           machine->name);
+    args = g_strdup_printf("-M %s", machine->name);
     qtest_add_data_func_full(path, args, test_device_intro_concrete, g_free);
     g_free(path);
 
-    path = g_strdup_printf("device/introspect/concrete/nodefaults/%s", mname);
-    args = g_strdup_printf("-nodefaults -M %s", mname);
+    path = g_strdup_printf("device/introspect/concrete/nodefaults/%s",
+                           machine->name);
+    args = g_strdup_printf("-nodefaults -M %s", machine->name);
     qtest_add_data_func_full(path, args, test_device_intro_concrete, g_free);
     g_free(path);
 }
diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
index 5cdf12f83f1..90309db4160 100644
--- a/tests/qtest/libqtest.c
+++ b/tests/qtest/libqtest.c
@@ -38,7 +38,6 @@
 #include "qapi/error.h"
 #include "qapi/qapi-visit-machine.h"
 #include "qapi/qobject-input-visitor.h"
-#include "qapi/qapi-types-machine.h"
 
 #define ACCEPT_TIMEOUT_MS 250
 #define ACCEPT_RETRIES (4 * 50)
@@ -1848,7 +1847,7 @@ bool qtest_has_cpu_model(const char *cpu)
     return false;
 }
 
-void qtest_cb_for_every_machine(void (*cb)(const char *machine),
+void qtest_cb_for_every_machine(void (*cb)(const MachineInfo *machine),
                                 bool skip_old_versioned)
 {
     MachineInfoList *machines = qtest_get_machines(NULL);
@@ -1867,7 +1866,7 @@ void qtest_cb_for_every_machine(void (*cb)(const char *machine),
         }
         if (!skip_old_versioned ||
             !qtest_is_old_versioned_machine(machine->name)) {
-            cb(machine->name);
+            cb(machine);
         }
     }
 }
diff --git a/tests/qtest/libqtest.h b/tests/qtest/libqtest.h
index 20982d3fe8d..ba9e3a009b8 100644
--- a/tests/qtest/libqtest.h
+++ b/tests/qtest/libqtest.h
@@ -20,6 +20,7 @@
 #include "qobject/qobject.h"
 #include "qobject/qdict.h"
 #include "qobject/qlist.h"
+#include "qapi/qapi-types-machine.h"
 #include "libqmp.h"
 
 typedef struct QTestState QTestState;
@@ -1034,9 +1035,9 @@ void qtest_qmp_fds_assert_success(QTestState *qts, int *fds, size_t nfds,
  * @cb: Pointer to the callback function
  * @skip_old_versioned: true if versioned old machine types should be skipped
  *
- * Call a callback function for every name of all available machines.
+ * Call a callback function with MachineInfo for every available machine.
  */
-void qtest_cb_for_every_machine(void (*cb)(const char *machine),
+void qtest_cb_for_every_machine(void (*cb)(const MachineInfo *machine),
                                 bool skip_old_versioned);
 
 /**
diff --git a/tests/qtest/qom-test.c b/tests/qtest/qom-test.c
index cf4c6b5add5..053c82372b5 100644
--- a/tests/qtest/qom-test.c
+++ b/tests/qtest/qom-test.c
@@ -218,13 +218,10 @@ static void test_machine(gconstpointer data)
     qtest_quit(qts);
 }
 
-static void add_machine_test_case(const char *mname)
+static void add_machine_test_case(const MachineInfo *machine)
 {
-    char *path;
-
-    path = g_strdup_printf("qom/%s", mname);
-    qtest_add_data_func(path, mname, test_machine);
-    g_free(path);
+    g_autofree char *path = g_strdup_printf("qom/%s", machine->name);
+    qtest_add_data_func(path, machine->name, test_machine);
 }
 
 static void test_qom_qtests(void)
diff --git a/tests/qtest/test-hmp.c b/tests/qtest/test-hmp.c
index a523dbb446c..775c3c732dd 100644
--- a/tests/qtest/test-hmp.c
+++ b/tests/qtest/test-hmp.c
@@ -137,13 +137,10 @@ static void test_machine(gconstpointer data)
     g_free(args);
 }
 
-static void add_machine_test_case(const char *mname)
+static void add_machine_test_case(const MachineInfo *machine)
 {
-    char *path;
-
-    path = g_strdup_printf("hmp/%s", mname);
-    qtest_add_data_func(path, mname, test_machine);
-    g_free(path);
+    char *path = g_strdup_printf("hmp/%s", machine->name);
+    qtest_add_data_func(path, machine->name, test_machine);
 }
 
 int main(int argc, char **argv)
-- 
2.56.1


