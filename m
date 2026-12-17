Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F81606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aZXDaPQA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeA5F-00058s-Tw; Thu, 17 Dec 2026 06:55:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA5E-00057I-3W
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeA5C-0002Se-1K
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:55:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797508537;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=EaZARPMD/rNcnQCD2IS41RYP1gUoAfz4JlZVV9i+P5Q=;
 b=aZXDaPQAEDc9axFJxeub4xc6Ohgmv3McuSAATinTuvXa4haHef+TM+HOEvIfgXggqDw750
 LBjTilaNbxOglH1oZTrqpF0psiShJ3FOmIZstD1abBpYSj9hZQDQ5SnALvQT4S0sqrntMz
 YXjGXfcwj1l2RyH0c7d8MiJtIfZmdbM=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-225-VW7ONJCQOMqtiTafD4q6wQ-1; Thu,
 17 Dec 2026 11:55:33 +0000
X-MC-Unique: VW7ONJCQOMqtiTafD4q6wQ-1
X-Mimecast-MFC-AGG-ID: VW7ONJCQOMqtiTafD4q6wQ_1797508532
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 347B21800361; Thu, 17 Dec 2026 11:55:32 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2C5381956088; Thu, 17 Dec 2026 11:55:30 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Markus Armbruster <armbru@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v2 8/8] util: add '-msg format=FORMATSTR' argument
Date: Thu, 17 Dec 2026 11:55:08 +0000
Message-ID: <20261217115508.2619298-9-berrange@redhat.com>
In-Reply-To: <20261217115508.2619298-1-berrange@redhat.com>
References: <20261217115508.2619298-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow the prefix for error messages and log messages to be runtime
configurable by introducing the '-msg format=FORMATSTR' argument.
This accepts a QMessageFormat templated string, and if set, the
existing 'timestamp' and 'guest-name' options to -msg must not
be used.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 qemu-options.hx | 79 +++++++++++++++++++++++++++++++++++++++++++++++--
 system/vl.c     | 37 +++++++++++++++++++++--
 2 files changed, 111 insertions(+), 5 deletions(-)

diff --git a/qemu-options.hx b/qemu-options.hx
index 5fe9d73eaa3..16cd50aab69 100644
--- a/qemu-options.hx
+++ b/qemu-options.hx
@@ -5730,22 +5730,95 @@ ERST
 #endif
 
 DEF("msg", HAS_ARG, QEMU_OPTION_msg,
-    "-msg [timestamp=on|off][,guest-name=on|off]\n"
+    "-msg [timestamp=on|off][,guest-name=on|off][format=FORMATSTR]\n"
     "                control error message format\n"
     "                timestamp=on enables timestamps (default: off)\n"
     "                guest-name=on enables guest name prefix but only if\n"
-    "                              -name guest option is set (default: off)\n",
+    "                              -name guest option is set (default: off)\n"
+    "                format=FORMATSTR configure the message format string\n"
+    "                              for logs and errors\n",
     QEMU_ARCH_ALL)
 SRST
-``-msg [timestamp=on|off][,guest-name=on|off]``
+``-msg [timestamp=on|off][,guest-name=on|off][,format=FORMATSTR]``
     Control error message format.
 
+    The simple historical options are:
+
     ``timestamp=on|off``
         Prefix messages with a timestamp. Default is off.
 
     ``guest-name=on|off``
         Prefix messages with guest name but only if -name guest option is set
         otherwise the option is ignored. Default is off.
+
+    These are mutually exclusive with use of the more flexible
+    format string option:
+
+    ``format=FORMATSTR``
+        Prefix log and error messages with a string constructed from FMTSTR.
+
+    A ``FORMATSTR`` string is a concatenation of any of the following:
+
+    ``literal-text``
+        Any literal text string, except '{', '}' and '\' must be
+        escaped with a leading '\'. A comma must also be escaped
+        from the option parsing by doubling it up.
+
+    ``{variable}``
+        One of the named data items listed below.
+
+    ``{?{variable}FORMATSTR}``
+        A conditional output testing whether a variable is
+        set, and outputting ``FORMATSTR`` if true.
+
+    ``{!{variable}FORMATSTR}``
+        A conditional output testing whether a variable is
+        unset, and outputting ``FORMATSTR`` if true.
+
+    Valid variable names are:
+
+    ``timestamp``
+        The ISO 8601 formatted current time in UTC.
+
+    ``progname``
+        The current program name.
+
+    ``thread``
+        The current thread name.
+
+    ``tid``
+        The thread ID.
+
+    ``pid``
+        The process ID.
+
+    ``location``
+        The current input location.
+
+    ``progloc``
+        The current program name and input location combined,
+        with whitespace separator only if the location reflects
+        a command line argument.
+
+    ``guestname``
+        The current guest mame.
+
+    ``level``
+        The message severity level.
+
+    ``levelalt``
+        The message severity level, but empty for error or debug.
+
+    The default built-in format, when FORMATSTR is not
+    specified, is:
+
+    ``"{progloc}{?{progloc}: }{levelalt}{?{levelalt}: }"``
+
+    If ``timestamp=on`` and ``guest-name=on`` were given, they
+    would be equivalent to also adding the following to the
+    default built-in format:
+
+    ``"{timestamp} {guestname} "``
 ERST
 
 DEF("dump-vmstate", HAS_ARG, QEMU_OPTION_dump_vmstate,
diff --git a/system/vl.c b/system/vl.c
index 7ae6a8298fc..41add4b9887 100644
--- a/system/vl.c
+++ b/system/vl.c
@@ -383,6 +383,11 @@ static QemuOptsList qemu_msg_opts = {
             .help = "Prepends guest name for error messages but only if "
                     "-name guest is set otherwise option is ignored\n",
         },
+        {
+            .name = "format",
+            .type = QEMU_OPT_STRING,
+            .help = "The message prefix format string for errors and logs",
+        },
         { /* end of list */ }
     },
 };
@@ -819,10 +824,36 @@ static void realtime_init(void)
 }
 
 
-static void configure_msg(QemuOpts *opts)
+static bool configure_msg(QemuOpts *opts)
 {
+    Error *local_err = NULL;
+    const char *formatstr = qemu_opt_get(opts, "format");
     message_with_timestamp = qemu_opt_get_bool(opts, "timestamp", false);
     error_with_guestname = qemu_opt_get_bool(opts, "guest-name", false);
+
+    if (formatstr) {
+        QMessageFormat *format = NULL;
+
+        if (message_with_timestamp || error_with_guestname) {
+            error_report("-msg 'format' is mutually exclusive with "
+                         "'timestamp' and 'guest-name'");
+            return false;
+        }
+
+        format =
+            qmessage_format_new_from_string(formatstr, &local_err);
+        if (!format) {
+            error_report_err(local_err);
+            return false;
+        }
+        qemu_log_set_format(format); /* takes ownership of format */
+
+        format =
+            qmessage_format_new_from_string(formatstr, &error_abort);
+        error_set_format(format);
+    }
+
+    return true;
 }
 
 
@@ -3693,7 +3724,9 @@ void qemu_init(int argc, char **argv)
                 if (!opts) {
                     exit(1);
                 }
-                configure_msg(opts);
+                if (!configure_msg(opts)) {
+                    exit(1);
+                }
                 break;
             case QEMU_OPTION_dump_vmstate:
                 if (vmstate_dump_file) {
-- 
2.56.1


