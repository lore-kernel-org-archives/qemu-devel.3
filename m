Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851E3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J6QyX7ue
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeA50-00052v-Uf; Thu, 17 Dec 2026 06:55:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA4y-00052H-OC
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA4x-0001xq-9e
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797508522;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fMoq3eHHCTzwiYFGjCIr+Vpv9zmi1JXyoM68WNGdAUQ=;
 b=J6QyX7ueHk6HAo54JrDXQGZZiVSgE3+qlnJM4jiDJDMRCl5iIcY+eiv4EpTpVSFkvT0x6S
 kBdYdvbng1wptQDKgYWhatbz8fcg8TpdoUddgSb7LLpfmV75WsM92aNK/UEroSSJruRbK8
 CshwmT/u6OLRXCD+HEVzobSZC/0QPzg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-662-iQnryufeOYyXFpXBp2N4tw-1; Thu,
 17 Dec 2026 11:55:18 +0000
X-MC-Unique: iQnryufeOYyXFpXBp2N4tw-1
X-Mimecast-MFC-AGG-ID: iQnryufeOYyXFpXBp2N4tw_1797508517
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 342EF19560A7; Thu, 17 Dec 2026 11:55:17 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2E341195608C; Thu, 17 Dec 2026 11:55:14 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Markus Armbruster <armbru@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v2 2/8] util: pull location formatting out into loc_as_string
Date: Thu, 17 Dec 2026 11:55:02 +0000
Message-ID: <20261217115508.2619298-3-berrange@redhat.com>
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

This extracts the logic for formatting a location into
a separate 'loc_as_string' method.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 include/qemu/error-report.h |  1 +
 util/error-report.c         | 42 +++++++++++++++++++++++++------------
 2 files changed, 30 insertions(+), 13 deletions(-)

diff --git a/include/qemu/error-report.h b/include/qemu/error-report.h
index dc423d36071..5aea41480a7 100644
--- a/include/qemu/error-report.h
+++ b/include/qemu/error-report.h
@@ -29,6 +29,7 @@ void loc_restore(Location *loc);
 void loc_set_none(void);
 void loc_set_cmdline(char **argv, int idx, int cnt);
 void loc_set_file(const char *fname, int lno);
+char *loc_as_string(const char *sep);
 
 int error_vprintf(const char *fmt, va_list ap) G_GNUC_PRINTF(1, 0);
 int error_printf(const char *fmt, ...) G_GNUC_PRINTF(1, 2);
diff --git a/util/error-report.c b/util/error-report.c
index 8932beebfb9..bc5f95b2339 100644
--- a/util/error-report.c
+++ b/util/error-report.c
@@ -176,36 +176,52 @@ void loc_set_file(const char *fname, int lno)
 }
 
 /*
- * Print current location to current HMP monitor if we have one, else
- * to stderr.
+ * Return the current location formatted as a string
  */
-static void print_loc(MonitorHMP *hmp)
+char *loc_as_string(const char *sep)
 {
-    const char *sep = "";
+    GString *str = g_string_new("");
     int i;
     const char *const *argp;
 
-    if (!hmp && g_get_prgname()) {
-        fprintf(stderr, "%s:", g_get_prgname());
-        sep = " ";
-    }
     switch (cur_loc->kind) {
     case LOC_CMDLINE:
         argp = cur_loc->ptr;
         for (i = 0; i < cur_loc->num; i++) {
-            error_printf_hmp(hmp, "%s%s", sep, argp[i]);
+            g_string_append_printf(str, "%s%s", sep, argp[i]);
             sep = " ";
         }
-        error_printf_hmp(hmp, ": ");
         break;
     case LOC_FILE:
-        error_printf_hmp(hmp, "%s:", (const char *)cur_loc->ptr);
+        g_string_append_printf(str, "%s", (const char *)cur_loc->ptr);
         if (cur_loc->num) {
-            error_printf_hmp(hmp, "%d:", cur_loc->num);
+            g_string_append_printf(str, ":%d", cur_loc->num);
         }
-        error_printf_hmp(hmp, " ");
         break;
     default:
+        break;
+    }
+
+    return g_string_free(str, FALSE);
+}
+
+/*
+ * Print current location to current HMP monitor if we have one, else
+ * to stderr.
+ */
+static void print_loc(MonitorHMP *hmp)
+{
+    g_autofree const char *loc = NULL;
+    const char *sep = "";
+
+    if (!hmp && g_get_prgname()) {
+        fprintf(stderr, "%s:", g_get_prgname());
+        sep = " ";
+    }
+    loc = loc_as_string(sep);
+    if (loc && *loc) {
+        error_printf_hmp(hmp, "%s: ", loc);
+    } else {
         error_printf_hmp(hmp, "%s", sep);
     }
 }
-- 
2.56.1


