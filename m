Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49358606A6BE
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0VCJ3+t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXaH-0005Hs-Gd; Fri, 18 Dec 2026 08:01:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xeXYz-0004aA-Dv
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:59:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xeXYx-0006LJ-21
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:59:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797598794;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=b5E7fb6pJUHQsg3LD8xvQS4j6tYj6W+uy32I/tNx6NE=;
 b=a0VCJ3+tsdstfPdlLwzOu65aAriM9xITjuxPgN5o9k/S3kMxud63MTwJnEeCY79ip5dEd5
 69fSDI5QOKm8ewVpuujuwU8VHcF1Olh8Tgxl6SwfirsMt5zoWnDpgJ2e04hF/mvc3TIhXL
 sneO6f2jkEogvKK1ISG6s4YrjJnty2w=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-86-D64SCsIwN6it-uHvxxCf4Q-1; Fri,
 18 Dec 2026 12:59:50 +0000
X-MC-Unique: D64SCsIwN6it-uHvxxCf4Q-1
X-Mimecast-MFC-AGG-ID: D64SCsIwN6it-uHvxxCf4Q_1797598789
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3325319541B1; Fri, 18 Dec 2026 12:59:49 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.3])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CDDAA195608D; Fri, 18 Dec 2026 12:59:48 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 5C25C21E6882; Fri, 18 Dec 2026 13:59:46 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [PULL 3/3] qapi: Fix memory leak in string_output_set()
Date: Fri, 18 Dec 2026 13:59:46 +0100
Message-ID: <20261218125946.3751674-4-armbru@redhat.com>
In-Reply-To: <20261218125946.3751674-1-armbru@redhat.com>
References: <20261218125946.3751674-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

string_output_set() frees the passed string pointer on LM_NONE and LM_STARTED, but leaks it on LM_IN_PROGRESS and LM_END. Free it in all list states and cover strList in test-string-output-visitor.

Fixes: ea7ec158c1de ("string-output-visitor: Support lists for non-integer types")
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Message-ID: <20261211-qapi-string-output-leak-v1-1-152d627bab0d@gmail.com>
Reviewed-by: Markus Armbruster <armbru@redhat.com>
[Fixes: tag added]
Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 qapi/string-output-visitor.c            |  3 ++-
 tests/unit/test-string-output-visitor.c | 26 +++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/qapi/string-output-visitor.c b/qapi/string-output-visitor.c
index 5115536b153..3fd8303f75b 100644
--- a/qapi/string-output-visitor.c
+++ b/qapi/string-output-visitor.c
@@ -84,7 +84,6 @@ static void string_output_set(StringOutputVisitor *sov, char *string)
             g_string_free(sov->string, true);
         }
         sov->string = g_string_new(string);
-        g_free(string);
         break;
 
     case LM_IN_PROGRESS:
@@ -96,6 +95,8 @@ static void string_output_set(StringOutputVisitor *sov, char *string)
     default:
         abort();
     }
+
+    g_free(string);
 }
 
 static void string_output_append(StringOutputVisitor *sov, int64_t a)
diff --git a/tests/unit/test-string-output-visitor.c b/tests/unit/test-string-output-visitor.c
index 7ef305361eb..405e758cb1f 100644
--- a/tests/unit/test-string-output-visitor.c
+++ b/tests/unit/test-string-output-visitor.c
@@ -153,6 +153,28 @@ static void test_visitor_out_string(TestOutputVisitorData *data,
     }
 }
 
+static void test_visitor_out_strList(TestOutputVisitorData *data,
+                                     const void *unused)
+{
+    const char *value[] = { "alpha", "beta", "gamma" };
+    strList *list = NULL, **tail = &list;
+    char *str;
+
+    for (size_t i = 0; i < ARRAY_SIZE(value); i++) {
+        QAPI_LIST_APPEND(tail, g_strdup(value[i]));
+    }
+
+    visit_type_strList(data->ov, NULL, &list, &error_abort);
+
+    str = visitor_get(data);
+    if (data->human) {
+        g_assert_cmpstr(str, ==, "\"alpha\", \"beta\", \"gamma\"");
+    } else {
+        g_assert_cmpstr(str, ==, "alpha, beta, gamma");
+    }
+    qapi_free_strList(list);
+}
+
 static void test_visitor_out_no_string(TestOutputVisitorData *data,
                                        const void *unused)
 {
@@ -240,6 +262,10 @@ int main(int argc, char **argv)
                             &out_visitor_data, test_visitor_out_intList, false);
     output_visitor_test_add("/string-visitor/output/intList-human",
                             &out_visitor_data, test_visitor_out_intList, true);
+    output_visitor_test_add("/string-visitor/output/strList",
+                            &out_visitor_data, test_visitor_out_strList, false);
+    output_visitor_test_add("/string-visitor/output/strList-human",
+                            &out_visitor_data, test_visitor_out_strList, true);
 
     g_test_run();
 
-- 
2.55.0


