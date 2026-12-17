Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0823606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cy6VDcd9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeA5B-000565-6W; Thu, 17 Dec 2026 06:55:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA59-00054f-V7
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA57-0002SC-Qf
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797508533;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bdtzwt19qtoOWZCtqHlI+OTKFLiQSoCvsjxK9ykorEg=;
 b=Cy6VDcd9HtgxszC2eE204sITRHmk5DMTS7DgrpAptfvnTfA/wVqQFM3dsWtmTx5RyMI/Bw
 DMlD2g/8DMh2HlYZilfpMltFsjoTIWigjBniwYByw6SfoGlas9M27DgfzC/2IFDnnp+U5B
 19lHTQTSgEV9sU6BKJ8CP3dAAGy3qBY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-85-LvlgNX1tNVqVqoFzKiGToQ-1; Thu,
 17 Dec 2026 11:55:31 +0000
X-MC-Unique: LvlgNX1tNVqVqoFzKiGToQ-1
X-Mimecast-MFC-AGG-ID: LvlgNX1tNVqVqoFzKiGToQ_1797508529
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CDF1319560B4; Thu, 17 Dec 2026 11:55:29 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9D5CE1956086; Thu, 17 Dec 2026 11:55:27 +0000 (UTC)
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
Subject: [PATCH v2 7/8] util: convert error report code to use QMessageFormat
Date: Thu, 17 Dec 2026 11:55:07 +0000
Message-ID: <20261217115508.2619298-8-berrange@redhat.com>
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

Currently the vreport() function (called from error_report and
friends), will optionally print the timestamp and the guest
name, followed by the program name (if set) and the location
(if set).

Convert to the QMessageFormat APIs to unlock the ability to make
the message format configurable at runtime.

Reviewed-by: Eric Blake <eblake@redhat.com>
Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 MAINTAINERS                 |   1 +
 chardev/char.c              |   3 +-
 include/monitor/monitor.h   |   2 +
 include/qemu/error-report.h |  10 ++-
 monitor/monitor.c           |  15 ++++-
 stubs/meson.build           |   1 +
 stubs/monitor-core.c        |  11 ++++
 stubs/monitor-puts.c        |  18 ++++++
 util/error-report.c         | 123 +++++++++++++++++++++---------------
 9 files changed, 123 insertions(+), 61 deletions(-)
 create mode 100644 stubs/monitor-puts.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 02ad4411b7e..cbdf65f1079 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3628,6 +3628,7 @@ F: include/monitor/hmp-completion.h
 F: tests/qtest/test-hmp.c
 F: include/qemu/qemu-print.h
 F: util/qemu-print.c
+F: stubs/monitor*
 
 Network device backends
 M: Jason Wang <jasowangio@gmail.com>
diff --git a/chardev/char.c b/chardev/char.c
index 972550ba1f8..727d6152a6a 100644
--- a/chardev/char.c
+++ b/chardev/char.c
@@ -102,7 +102,8 @@ static void do_write_log_timestamps(Chardev *s, const uint8_t *buf, size_t len)
 
         if (s->log_line_start) {
             if (!timestr) {
-                timestr = real_time_iso8601();
+                g_autoptr(GDateTime) dt = g_date_time_new_now_utc();
+                timestr = g_date_time_format_iso8601(dt);
             }
             do_write_log(s, (const uint8_t *)timestr, strlen(timestr));
             do_write_log(s, (const uint8_t *)" ", 1);
diff --git a/include/monitor/monitor.h b/include/monitor/monitor.h
index 2a550aec023..cf56bea9c3e 100644
--- a/include/monitor/monitor.h
+++ b/include/monitor/monitor.h
@@ -38,9 +38,11 @@ int monitor_get_fd(Monitor *mon, const char *fdname, Error **errp);
 int monitor_fd_param(Monitor *mon, const char *fdname, Error **errp);
 
 int monitor_puts(Monitor *mon, const char *str);
+int monitor_puts_len(Monitor *mon, const char *str, size_t len);
 void monitor_flush(Monitor *mon);
 
 int monitor_puts_locked(Monitor *mon, const char *str);
+int monitor_puts_len_locked(Monitor *mon, const char *str, size_t len);
 void monitor_flush_locked(Monitor *mon);
 
 AddfdInfo *monitor_fdset_add_fd(int fd, bool has_fdset_id, int64_t fdset_id,
diff --git a/include/qemu/error-report.h b/include/qemu/error-report.h
index 482bbcc8fd3..c69aca6a188 100644
--- a/include/qemu/error-report.h
+++ b/include/qemu/error-report.h
@@ -14,6 +14,7 @@
 #define QEMU_ERROR_REPORT_H
 
 #include "qemu/location.h"
+#include "qemu/message-format.h"
 
 int error_vprintf(const char *fmt, va_list ap) G_GNUC_PRINTF(1, 0);
 int error_printf(const char *fmt, ...) G_GNUC_PRINTF(1, 2);
@@ -31,6 +32,8 @@ bool error_report_once_cond(bool *printed, const char *fmt, ...)
 bool warn_report_once_cond(bool *printed, const char *fmt, ...)
     G_GNUC_PRINTF(2, 3);
 
+void error_set_format(QMessageFormat *format);
+
 void error_init(const char *argv0);
 
 /*
@@ -58,11 +61,6 @@ void error_init(const char *argv0);
 extern bool message_with_timestamp;
 extern bool error_with_guestname;
 extern const char *error_guest_name;
-
-/*
- * Return current datetime in ISO 8601 format.
- * Caller is responsible to g_free() the returned string.
- */
-char *real_time_iso8601(void);
+extern QMessageFormat *error_format;
 
 #endif
diff --git a/monitor/monitor.c b/monitor/monitor.c
index 2654b81890d..309fd8483ce 100644
--- a/monitor/monitor.c
+++ b/monitor/monitor.c
@@ -248,7 +248,7 @@ void monitor_flush(Monitor *mon)
 }
 
 /* flush at every end of line */
-int monitor_puts_locked(Monitor *mon, const char *str)
+int monitor_puts_len_locked(Monitor *mon, const char *str, size_t len)
 {
     int i;
     char c;
@@ -267,10 +267,21 @@ int monitor_puts_locked(Monitor *mon, const char *str)
     return i;
 }
 
+int monitor_puts_locked(Monitor *mon, const char *str)
+{
+    return monitor_puts_len_locked(mon, str, strlen(str));
+}
+
+int monitor_puts_len(Monitor *mon, const char *str, size_t len)
+{
+    QEMU_LOCK_GUARD(&mon->mon_lock);
+    return monitor_puts_len_locked(mon, str, len);
+}
+
 int monitor_puts(Monitor *mon, const char *str)
 {
     QEMU_LOCK_GUARD(&mon->mon_lock);
-    return monitor_puts_locked(mon, str);
+    return monitor_puts_len_locked(mon, str, strlen(str));
 }
 
 static MonitorQAPIEventConf monitor_qapi_event_conf[QAPI_EVENT__MAX] = {
diff --git a/stubs/meson.build b/stubs/meson.build
index 744fb759a2f..44bc3cae821 100644
--- a/stubs/meson.build
+++ b/stubs/meson.build
@@ -9,6 +9,7 @@ stub_ss.add(files('is-daemonized.c'))
 stub_ss.add(files('monitor-core.c'))
 stub_ss.add(files('monitor-cur.c'))
 stub_ss.add(files('monitor-hmp.c'))
+stub_ss.add(files('monitor-puts.c'))
 stub_ss.add(files('qapi-event-emit.c'))
 stub_ss.add(files('replay-mode.c'))
 stub_ss.add(files('trace-control.c'))
diff --git a/stubs/monitor-core.c b/stubs/monitor-core.c
index 8dfd46d2a8a..117cb8886c4 100644
--- a/stubs/monitor-core.c
+++ b/stubs/monitor-core.c
@@ -18,4 +18,15 @@ int monitor_hmp_vprintf(MonitorHMP *mon, const char *fmt, va_list ap)
     }
     return -1;
 }
+
+int monitor_hmp_printf(MonitorHMP *mon, const char *fmt, ...)
+{
+    va_list ap;
+    int ret;
+    va_start(ap, fmt);
+    ret = monitor_hmp_vprintf(mon, fmt, ap);
+    va_end(ap);
+    return ret;
+}
+
 #endif
diff --git a/stubs/monitor-puts.c b/stubs/monitor-puts.c
new file mode 100644
index 00000000000..2503fefb7d5
--- /dev/null
+++ b/stubs/monitor-puts.c
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include "qemu/osdep.h"
+#include "monitor/hmp.h"
+
+#ifdef CONFIG_HMP
+
+int monitor_puts_len(Monitor *mon, const char *str, size_t len)
+{
+    if (g_test_initialized() && !g_test_subprocess() &&
+        getenv("QTEST_SILENT_ERRORS")) {
+        g_test_message("%.*s", (int)len, str);
+        return len;
+    }
+    return -1;
+}
+
+#endif
diff --git a/util/error-report.c b/util/error-report.c
index 4982f9d6636..4f19da99739 100644
--- a/util/error-report.c
+++ b/util/error-report.c
@@ -13,6 +13,7 @@
 #include "qemu/osdep.h"
 #include "monitor/hmp.h"
 #include "qemu/error-report.h"
+#include "qemu/message-format.h"
 
 /*
  * @report_type is the type of message: error, warning or
@@ -22,12 +23,78 @@ typedef enum {
     REPORT_TYPE_ERROR,
     REPORT_TYPE_WARNING,
     REPORT_TYPE_INFO,
+
+    REPORT_TYPE__MAX
 } report_type;
 
 /* Prepend timestamp to messages */
 bool message_with_timestamp;
 bool error_with_guestname;
 const char *error_guest_name;
+QMessageFormat *error_format;
+QMessageFormat *hmp_format;
+
+static const QMessageLevel levelmap[] = {
+    QMESSAGE_LEVEL_ERROR,
+    QMESSAGE_LEVEL_WARN,
+    QMESSAGE_LEVEL_INFO,
+};
+QEMU_BUILD_BUG_ON(G_N_ELEMENTS(levelmap) != REPORT_TYPE__MAX);
+
+
+#define PROGLOC_FMT "{progloc}{?{progloc}: }"
+#define LOCATION_FMT "{location}{?{location}: }"
+#define LEVEL_FMT "{levelalt}{?{levelalt}: }"
+#define HMP_FMT LOCATION_FMT LEVEL_FMT
+#define STDIO_FMT PROGLOC_FMT LEVEL_FMT
+
+static void msg_writefn(void *opaque, const char *buf, size_t len)
+{
+    FILE *fp = opaque;
+    ignore_value(fwrite(buf, 1, len, fp));
+}
+
+
+static void error_message_format_emit_stdio(FILE *fp, report_type type)
+{
+
+    if (!error_format) {
+        const char *formatstr;
+        if (message_with_timestamp && error_with_guestname) {
+            formatstr = "{timestamp} {guestname} " STDIO_FMT;
+        } else if (message_with_timestamp) {
+            formatstr = "{timestamp} " STDIO_FMT;
+        } else if (error_with_guestname) {
+            formatstr = "{guestname} " STDIO_FMT;
+        } else {
+            formatstr = STDIO_FMT;
+        }
+        error_format = qmessage_format_new_from_string(formatstr, &error_abort);
+    }
+
+    qmessage_format_emit(error_format, levelmap[type], msg_writefn, fp);
+}
+
+static void hmp_writefn(void *opaque, const char *buf, size_t len)
+{
+    MonitorHMP *hmp = opaque;
+    monitor_puts_len(MONITOR(hmp), buf, len);
+}
+
+static void error_message_format_emit_hmp(MonitorHMP *hmp, report_type type)
+{
+    if (!hmp_format) {
+        hmp_format = qmessage_format_new_from_string(HMP_FMT, &error_abort);
+    }
+
+    qmessage_format_emit(hmp_format, levelmap[type], hmp_writefn, hmp);
+}
+
+void error_set_format(QMessageFormat *format)
+{
+    qmessage_format_free(error_format);
+    error_format = format;
+}
 
 /*
  * Print to the @hmp monitor, else to stderr.
@@ -80,32 +147,6 @@ int error_printf(const char *fmt, ...)
     return ret;
 }
 
-/*
- * Print current location to current HMP monitor if we have one, else
- * to stderr.
- */
-static void print_loc(MonitorHMP *hmp)
-{
-    g_autofree const char *loc = NULL;
-    const char *sep = "";
-
-    if (!hmp && g_get_prgname()) {
-        fprintf(stderr, "%s:", g_get_prgname());
-        sep = " ";
-    }
-    loc = loc_as_string(sep);
-    if (loc && *loc) {
-        error_printf_hmp(hmp, "%s: ", loc);
-    } else {
-        error_printf_hmp(hmp, "%s", sep);
-    }
-}
-
-char *real_time_iso8601(void)
-{
-    g_autoptr(GDateTime) dt = g_date_time_new_now_utc();
-    return g_date_time_format_iso8601(dt);
-}
 
 /*
  * Print a message to current HMP monitor if we have one, else to
@@ -119,34 +160,12 @@ G_GNUC_PRINTF(2, 0)
 static void vreport(report_type type, const char *fmt, va_list ap)
 {
     MonitorHMP *hmp = monitor_cur_hmp();
-    gchar *timestr;
 
-    if (!hmp) {
+    if (hmp) {
+        error_message_format_emit_hmp(hmp, type);
+    } else {
         qemu_flockfile(stderr);
-    }
-
-    if (message_with_timestamp && !hmp) {
-        timestr = real_time_iso8601();
-        fprintf(stderr, "%s ", timestr);
-        g_free(timestr);
-    }
-
-    /* Only prepend guest name if -msg guest-name and -name guest=... are set */
-    if (error_with_guestname && error_guest_name && !hmp) {
-        fprintf(stderr, "%s ", error_guest_name);
-    }
-
-    print_loc(hmp);
-
-    switch (type) {
-    case REPORT_TYPE_ERROR:
-        break;
-    case REPORT_TYPE_WARNING:
-        error_printf_hmp(hmp, "warning: ");
-        break;
-    case REPORT_TYPE_INFO:
-        error_printf_hmp(hmp, "info: ");
-        break;
+        error_message_format_emit_stdio(stderr, type);
     }
 
     error_vprintf_hmp(hmp, fmt, ap);
-- 
2.56.1


