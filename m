Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03337606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiCHdjNz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZkBX-0000hA-Pp; Sat, 05 Dec 2026 02:27:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBV-0000gb-3V
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:53 -0500
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBT-0004Y3-2g
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:52 -0500
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b8627e0eb2so2095315a12.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 23:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796455669; x=1797060469; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZlG5sNKBkvXvY9Mqh0mDtE4lKYoM32I/uSr5hNM8NDQ=;
 b=yiCHdjNzajss6ieZXaxGslN8uhxSlw31uiJssJsx3aweU2BvZxaf4mGe5K+thckswb
 BM8B0tJE4HAZLiYtxUWP/WAQq+n1kwb6tTSBhga8wNGSU2ZuvCbP7PWbx1cxRbpf17pS
 S+YpgkAqtcpGeKNy/AUp1fHPcofit7WesSzFKIZ4OnA+jd+B7i/KNdpvcukxBdLjzuv7
 eiJleUkshmwvFpNzbpxoxomyXPAdjNvGny1jzh9MZe1hVKF/US5MGEyqfZ8E6HOK36pN
 FsSxr7/qUxYjY869EJ/g3TBVT/VSF9OLFHotiii13hN7QuYJbG6KCq79rIbczVZxOlZX
 LHWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796455669; x=1797060469;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZlG5sNKBkvXvY9Mqh0mDtE4lKYoM32I/uSr5hNM8NDQ=;
 b=0ZcyMT2J91HaTRcInGmVV64IxDMWh0VKUwLoRTH8zdY5E+os6Q6Nv4f8Fb3QD55c4j
 VyAmdo+9iRSfeG9cTx+2JCQfTiL72U0mH6uGqe4ESjZ5z+vuIQXDEt9CY03JgU2wqlHm
 3LWe+/dC7lP/Lx/2F583vfbtQZNQ0787xNwoj9U+70t2OtOFsfouDnAVtIOCULDgPlPw
 DcWI7GPynZ7eycn7EkHbcVBxyTs24W+O0BCV3bCL9j4Y9h3QFFcRnf7Bl5imcZRScBIt
 GziF7fjX5DLz2Ls/rGjmCB+M9//NYddj7DD5hpa1yHzSF7cZlHFx50WG8ZFVpdmyPPQ3
 xLng==
X-Gm-Message-State: AB4q+uF+d7S3NHlBM+xZ/TdRNtnAPNcxWAcK4/hXCgh9hd7lieZdembQ
 7kCadn3FDVWQUxtwSv02yrhZ9qc8wQAhJZML98n8Hz3fOD1PcaHwr/szINwQtRBP
X-Gm-Gg: AZFdTZd3wWacKOFEsvKUDmH4b3HvIR8nFbqdAVVpYepxvsPgBbXbPCj/uHPGg/i8M/2
 AiSrJODxOh+1eY/JTY7NrlmaZyJ+GsIaZkknDs14oTZC40COQ9I/1TVwTKIiZ/HL45nu0ifKniw
 CFD+IIBUKvYEXdmEfjhAPvyuxAfcXR5ebLghJxZ+gWvxZe+3w/Zgln7bqAQMKN/MqGzNw6Kq6es
 5Pagtd4J9GKonO8XmtSAEj87puGOJCwKqBnNwOml2Su6iTV/qaXB3eUy+5OrLkOapYiQ7uEtcAV
 ubGfUq4Mtua3OxWELeo79VJSPGkRg3pioTK1H1GKU+c6DNtEdT7MvsQbuxzmuAECqn1JC7KxlWQ
 Fl4MKyiwxZzOLS7uEdW+C+7RYRhcbkQtUcnSd4l1vdiD3pxl4LvBeJjDhvM3dS7Fi4sg/Gi8oFy
 X8exJ9HfU+pwCOrzK6XjLyGdVISmwUG5oBzcBWJYAxNuCH5FUMRzD2QO6JY4JKYAqAppyOodbC8
 I6vvjqnpAgpTEKuqnhwcW2rK44RBwDScM9rO23kCspcIkTxlXk8ks19EZcMRKFQFiLrlb+bAOJl
 j4HoM/LeXlu6GrCXY99K3tRIUR7Mupml5rwJUMA7EZG2x7tVqOXcbH9Hk1WMhIY1faCSLsgTDjv
 dIuYScGiBWcgEUkJEI4WUkk8rQpzNhlFnO9PQIiB7
X-Received: by 2002:a05:6402:d09:b0:6ba:2b11:9e21 with SMTP id
 4fb4d7f45d1cf-6bcc1f46a13mr2616646a12.23.1796455669241; 
 Fri, 04 Dec 2026 23:27:49 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbfe0f76sm1590857a12.18.2026.12.04.23.27.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 23:27:49 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 Michael Roth <michael.roth@amd.com>,
 Kostiantyn Kostiuk <kkostiuk@redhat.com>
Subject: [PATCH v2 5/5] tests/unit/test-qga: test 'guest-get-cpustats'
Date: Sat,  5 Dec 2026 08:26:36 +0100
Message-ID: <20261205072637.90459-6-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205072637.90459-1-bogorodskiy@gmail.com>
References: <20261205072637.90459-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x529.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test for 'guest-get-cpustats'. As it works only
on Linux and FreeBSD, guard the test accordingly.

Validate that the result is not empty and all the required
fields are present.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
---
 tests/unit/test-qga.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tests/unit/test-qga.c b/tests/unit/test-qga.c
index a8ef6b0e21..530bf97fd1 100644
--- a/tests/unit/test-qga.c
+++ b/tests/unit/test-qga.c
@@ -1119,6 +1119,38 @@ static void test_qga_get_disks(gconstpointer fix)
 }
 #endif
 
+static void test_qga_get_cpustats(gconstpointer fix)
+{
+    const TestFixture *fixture = fix;
+    g_autoptr(QDict) ret = NULL;
+    QList *list;
+    const QListEntry *entry;
+
+    ret = qmp_fd(fixture->fd, "{'execute': 'guest-get-cpustats'}");
+    g_assert_nonnull(ret);
+    qmp_assert_no_error(ret);
+
+    list = qdict_get_qlist(ret, "return");
+    g_assert(!qlist_empty(list));
+    QLIST_FOREACH_ENTRY(list, entry) {
+        QDict *qdict;
+
+        qdict = qobject_to(QDict, entry->value);
+        g_assert(qdict);
+#if defined(CONFIG_LINUX)
+        g_assert_cmpstr(qdict_get_str(qdict, "type"), ==, "linux");
+#else
+        g_assert_cmpstr(qdict_get_str(qdict, "type"), ==, "bsd");
+        g_assert(qdict_haskey(qdict, "irq"));
+#endif
+        g_assert(qdict_haskey(qdict, "cpu"));
+        g_assert(qdict_haskey(qdict, "user"));
+        g_assert(qdict_haskey(qdict, "nice"));
+        g_assert(qdict_haskey(qdict, "system"));
+        g_assert(qdict_haskey(qdict, "idle"));
+    }
+}
+
 int main(int argc, char **argv)
 {
     TestFixture fix;
@@ -1185,6 +1217,9 @@ int main(int argc, char **argv)
 #if defined(CONFIG_WIN32) || defined(CONFIG_LIBUDEV) || defined(CONFIG_FREEBSD)
     g_test_add_data_func("/qga/get-disks", &fix, test_qga_get_disks);
 #endif
+#if defined(CONFIG_LINUX) || defined(CONFIG_FREEBSD)
+    g_test_add_data_func("/qga/get-cpustats", &fix, test_qga_get_cpustats);
+#endif
 
     ret = g_test_run();
 
-- 
2.56.0


