Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8804606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PKO9QPmh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeA4z-00052J-1l; Thu, 17 Dec 2026 06:55:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA4w-00051a-Qr
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA4v-0001m0-Dj
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797508520;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hpQL+B4nMvG360e1HWlQ8EWX03L2i6UvQSWodXCu3Uo=;
 b=PKO9QPmh/yQQ+G7ULhzsBvQAsDobn5OCsIG60a9wKHYMtbUso8Ya3Hrq9bDqEXPNER67S/
 mkQIqxBpG+hiwrASjWqi7zikA55CEFrB0XtA7x8LF2fq6CfdidknnlVnIQGIjqgQ6uZ0kk
 FniAHMbJJJmDyI1/We3ktAYtRaxbp+A=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-126-H7f8SH_RNIugdXt9-ypw1g-1; Thu,
 17 Dec 2026 11:55:16 +0000
X-MC-Unique: H7f8SH_RNIugdXt9-ypw1g-1
X-Mimecast-MFC-AGG-ID: H7f8SH_RNIugdXt9-ypw1g_1797508515
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B31A219560AB; Thu, 17 Dec 2026 11:55:14 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DB3FB1956095; Thu, 17 Dec 2026 11:55:12 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Markus Armbruster <armbru@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v2 1/8] tests: expand test-error-report to cover cmdline
 locations
Date: Thu, 17 Dec 2026 11:55:01 +0000
Message-ID: <20261217115508.2619298-2-berrange@redhat.com>
In-Reply-To: <20261217115508.2619298-1-berrange@redhat.com>
References: <20261217115508.2619298-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The location testing only covered the source file locations
which was not ideal, since cmdline locations have subtly
different whitespace/separator formatting.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/unit/test-error-report.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/tests/unit/test-error-report.c b/tests/unit/test-error-report.c
index a8532fc58fc..47d0692f6da 100644
--- a/tests/unit/test-error-report.c
+++ b/tests/unit/test-error-report.c
@@ -33,7 +33,7 @@ test-error-report: info: test info*\
 }
 
 static void
-test_error_report_loc(void)
+test_error_report_loc_file(void)
 {
     if (g_test_subprocess()) {
         loc_set_file("some-file.c", 7717);
@@ -51,6 +51,28 @@ test-error-report: test error2*\
 ");
 }
 
+static void
+test_error_report_loc_cmdline(void)
+{
+    const char *const argv[] = {
+        "test-error-report", "-device", "crm114"
+    };
+    if (g_test_subprocess()) {
+        loc_set_cmdline((char **)argv, 1, 2);
+        error_report("%s", "test error1");
+        loc_set_none();
+        error_report("%s", "test error2");
+        return;
+    }
+
+    g_test_trap_subprocess(NULL, 0, 0);
+    g_test_trap_assert_passed();
+    g_test_trap_assert_stderr("\
+test-error-report: -device crm114: test error1*\
+test-error-report: test error2*\
+");
+}
+
 static void
 test_error_report_glog(void)
 {
@@ -112,7 +134,8 @@ main(int argc, char *argv[])
     error_init("test-error-report");
 
     g_test_add_func("/error-report/simple", test_error_report_simple);
-    g_test_add_func("/error-report/loc", test_error_report_loc);
+    g_test_add_func("/error-report/loc/file", test_error_report_loc_file);
+    g_test_add_func("/error-report/loc/cmdline", test_error_report_loc_cmdline);
     g_test_add_func("/error-report/glog", test_error_report_glog);
     g_test_add_func("/error-report/once", test_error_report_once);
     g_test_add_func("/error-report/timestamp", test_error_report_timestamp);
-- 
2.56.1


