Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEC5606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KOw/nO58
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVya-0003fE-1g; Fri, 18 Dec 2026 06:18:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxv-0002vG-ND
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxu-0002ln-9q
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592653;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/H6lproWpxeb3H0aQpCx8NbmDn2Z9jVOwGgijx14Ef0=;
 b=KOw/nO58VTfZ9yGnS0Q23M37TUNC8SSvpTRt7O0xOlU1NO8COku9og3pG9otdcPIrnhw2P
 X23o0hbKFiBtnncnTMBtpxPIZhYHlwembMV6cvGIXy4Jz8Ir+YidVzcyys9oyYq26dRDWD
 DWtIhXGYS1KhDCg7aJm3a3BO05zWfAE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-614-cD7j9egON4CKgQigPN0bXA-1; Fri,
 18 Dec 2026 11:17:31 +0000
X-MC-Unique: cD7j9egON4CKgQigPN0bXA-1
X-Mimecast-MFC-AGG-ID: cD7j9egON4CKgQigPN0bXA_1797592650
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DA6C61965628
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:29 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EA039180047A; Fri, 18 Dec 2026 11:17:28 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 20/27] tests/qtest: check security status of machine type
Date: Fri, 18 Dec 2026 11:16:57 +0000
Message-ID: <20261218111704.1516266-21-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that we're enforcing that built-in devices must be declared
secure if a machine is declared secure, we need to have some
testing to catch mistakes.

The qom-test already spawns QEMU once for each machine type.
For machine types that are declared secure, ensure that we run
with -compat insecure-input=crash, to prove that all built-in
devices are also secure.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qtest/qom-test.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/tests/qtest/qom-test.c b/tests/qtest/qom-test.c
index 053c82372b5..d3b9c5f7e94 100644
--- a/tests/qtest/qom-test.c
+++ b/tests/qtest/qom-test.c
@@ -190,17 +190,26 @@ static void test_properties(QTestState *qts, const char *path, bool recurse)
 
 static void test_machine(gconstpointer data)
 {
-    const char *machine = data;
+    const MachineInfo *machine = data;
     QDict *response;
     QTestState *qts;
     g_autoptr(QList) paths = qlist_new();
 
-    qts = qtest_initf("-machine %s -object memory-backend-ram,id=%s,size=%d",
-                      machine, RAM_NAME, RAM_SIZE);
+    /*
+     * If the machine is marked as secure, then we turn on
+     * security checking to validate that we correctly
+     * marked all built-in devices as secure too.
+     */
+    qts = qtest_initf("-machine %s "
+                      "-compat insecure-input=%s "
+                      "-object memory-backend-ram,id=%s,size=%d",
+                      machine->name,
+                      machine->secure ? "crash" : "accept",
+                      RAM_NAME, RAM_SIZE);
 
     if (g_test_slow()) {
         /* Make sure we can get the machine class properties: */
-        g_autofree char *qom_machine = g_strdup_printf("%s-machine", machine);
+        g_autofree char *qom_machine = g_strdup_printf("%s-machine", machine->name);
 
         response = qtest_qmp(qts, "{ 'execute': 'qom-list-properties',"
                                   "  'arguments': { 'typename': %s } }",
@@ -221,7 +230,7 @@ static void test_machine(gconstpointer data)
 static void add_machine_test_case(const MachineInfo *machine)
 {
     g_autofree char *path = g_strdup_printf("qom/%s", machine->name);
-    qtest_add_data_func(path, machine->name, test_machine);
+    qtest_add_data_func(path, machine, test_machine);
 }
 
 static void test_qom_qtests(void)
-- 
2.56.1


