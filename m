Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A514A606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OEdMHdqP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeA5A-00055N-OE; Thu, 17 Dec 2026 06:55:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA59-00054T-IW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA57-0002SA-QP
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797508532;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+ceFbtM7eZKjz7ElpDQS+s/zIb4dpYjJDVj0THXGMFg=;
 b=OEdMHdqPWIQajferPKHQG4DMKT83/CbmDE3kZMJUCVuD5bfl4ZaRsNLsZ2cK4zUjtSyJ1w
 VVtZE3aSduTxtwRdANQlBps99xtT26DvYSr3Q9J7tsPC4NBAnzOKZ+fyFX+LATtvmYJgEi
 ylVazcLMQSNYMBXjEQ0DntxzYIuwQ18=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-687-4SRSNRZAMUKNCCyGkAhzNQ-1; Thu,
 17 Dec 2026 11:55:28 +0000
X-MC-Unique: 4SRSNRZAMUKNCCyGkAhzNQ-1
X-Mimecast-MFC-AGG-ID: 4SRSNRZAMUKNCCyGkAhzNQ_1797508527
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4B439195608B; Thu, 17 Dec 2026 11:55:27 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0CA6A1956086; Thu, 17 Dec 2026 11:55:24 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Markus Armbruster <armbru@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Eric Blake <eblake@redhat.com>
Subject: [PATCH v2 6/8] util: convert log code to support QMessageFormat
Date: Thu, 17 Dec 2026 11:55:06 +0000
Message-ID: <20261217115508.2619298-7-berrange@redhat.com>
In-Reply-To: <20261217115508.2619298-1-berrange@redhat.com>
References: <20261217115508.2619298-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The log code is currently hardcoded to emit a timestamp prefix
based on the '-msg timestamp=on|off' flag. This extends the
API to allow a full message format string to be configured,
with the default being "{timestamp} " when '-msg timestamp=on'
or empty string otherwise.

Reviewed-by: Eric Blake <eblake@redhat.com>
Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 include/qemu/log.h |  3 +++
 util/log.c         | 32 +++++++++++++++++++++++++++-----
 2 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/include/qemu/log.h b/include/qemu/log.h
index 92956e5d0f5..2686e1b9297 100644
--- a/include/qemu/log.h
+++ b/include/qemu/log.h
@@ -3,6 +3,7 @@
 
 /* A small part of this API is split into its own header */
 #include "qemu/log-for-trace.h"
+#include "qemu/message-format.h"
 
 /* 
  * The new API:
@@ -137,4 +138,6 @@ int qemu_str_to_log_mask(const char *str);
  */
 void qemu_print_log_usage(FILE *f);
 
+void qemu_log_set_format(QMessageFormat *format);
+
 #endif
diff --git a/util/log.c b/util/log.c
index 7cffbc1bf89..e621f1d1d06 100644
--- a/util/log.c
+++ b/util/log.c
@@ -47,6 +47,8 @@ static __thread Notifier qemu_log_thread_cleanup_notifier;
 unsigned qemu_loglevel;
 static bool log_per_thread;
 static GArray *debug_regions;
+QMessageFormat *log_format;
+
 
 /* Returns true if qemu_log() will really write somewhere. */
 bool qemu_log_enabled(void)
@@ -145,14 +147,19 @@ FILE *qemu_log_trylock(void)
     return f;
 }
 
+
+static void msg_writefn(void *opaque, const char *str, size_t len)
+{
+    FILE *fp = opaque;
+    ignore_value(fwrite(str, 1, len, fp));
+}
+
+
 FILE *qemu_log_trylock_with_context(void)
 {
     FILE *f = qemu_log_trylock();
-    if (f && log_depth == 1 && message_with_timestamp) {
-        g_autofree const char *timestr = NULL;
-        g_autoptr(GDateTime) dt = g_date_time_new_now_utc();
-        timestr = g_date_time_format_iso8601(dt);
-        fprintf(f, "%s ", timestr);
+    if (f && log_depth == 1) {
+        qmessage_format_emit(log_format, QMESSAGE_LEVEL_DEBUG, msg_writefn, f);
     }
     return f;
 }
@@ -229,6 +236,16 @@ valid_filename_template(const char *filename, bool per_thread, Error **errp)
     return filename ? vft_strdup : vft_stderr;
 }
 
+
+void qemu_log_set_format(QMessageFormat *format)
+{
+    QEMU_LOCK_GUARD(&global_mutex);
+
+    qmessage_format_free(log_format);
+    log_format = format;
+}
+
+
 /* enable or disable low levels log */
 static bool qemu_set_log_internal(const char *filename, bool changed_name,
                                   int log_flags, Error **errp)
@@ -241,6 +258,11 @@ static bool qemu_set_log_internal(const char *filename, bool changed_name,
     QEMU_LOCK_GUARD(&global_mutex);
     logfile = global_file;
 
+    if (!log_format) {
+        log_format = qmessage_format_new_from_string(
+            message_with_timestamp ? "{timestamp} " : NULL, errp);
+    }
+
     /* The per-thread flag is immutable. */
     if (log_per_thread) {
         log_flags |= LOG_PER_THREAD;
-- 
2.56.1


