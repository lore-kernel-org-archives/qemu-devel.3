Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2040606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ut+lWG+C;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pjGBzCxV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDg-0002HQ-Sn; Mon, 07 Dec 2026 14:17:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDJ-0001eU-5s
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDH-0007aa-0H
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671046;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XjQB4wsESPAI6jJPsXsYs6Y3bXSduiuudI6M7oHSKUU=;
 b=Ut+lWG+CpCoMmnnx0DquMz1nExgeZAp+D19AXyeQtRPqeHBcg/J6z9gZlcHecjq8B3ME7K
 hlkLEPsrCZP5chF3MuEyzPsq5ll6avHeGWFMLQs/+QlZ1/nb8Vky2JHeDAAoorm0oZ1vl2
 LODbnRSGHOeA7iaBaSXRPjOqc/V8vBk=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-203-K_8C66krOImOBb4c2UQm0A-1; Mon, 7 Dec 2026 19:17:24 +0000
X-MC-Unique: K_8C66krOImOBb4c2UQm0A-1
X-Mimecast-MFC-AGG-ID: K_8C66krOImOBb4c2UQm0A_1796671044
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-946038e22f5so5027085a.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671044; x=1797275844; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XjQB4wsESPAI6jJPsXsYs6Y3bXSduiuudI6M7oHSKUU=;
 b=pjGBzCxVpEh8nNJGmj9E8Pt+68jwGFJVTPmKgESXyBJ+mAoMeRS/zoRQbSEoxhzVHC
 HVkb+1+adHWDJRJpoB2NCtFUFBhqyDgfOm7KQqoLZrQdPH9aDzN2ZJXz1FO1bwqjcYbM
 rMgPfr34Re012LVtZ7IevJriMzQkojLO+2s2hn5gmt03jzyjtWxodw8DT5MZ7UMmymlG
 Bwm+Amxp65L/KtUDncJDGqeFIDu7M5w1caJQvTP2A1wqM1ukcWNUtKVXrgD/iCf4/qjs
 V5K+7kDfGVjBR7ZR2IjJDcrXO2DwF8248soUe5/LMV1HqOybkukmMXkkFjAqGIZv4jmm
 r1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671044; x=1797275844;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XjQB4wsESPAI6jJPsXsYs6Y3bXSduiuudI6M7oHSKUU=;
 b=LStNsXJhA6PoZvZsF9wKggJdIrQNUrFu0AsXl6vHy9UfOrZJEt5uMZpvQ1Cg7DWpAq
 6w3HI6TIcEso6vvSHCFIHHPmy5gYCYK20Y7C5qXaadWBgxOrNa9jS8pQOL1DVdnPPPYE
 yscae5ju3yFAU8Bvt7erBPzMMUW9HrX/XX8TsKZcfuEgNd28/aG9MnuBhe5GHnRD2lHz
 JHQDNmzhpQANWIxpkmIrFKo7sYM+qZNjXBrZMDQpM9ewTyzyS1bIP2mmP5Fs4CvgdzCD
 ynQXVwRJRtsE+IQhIJaaqUeo29lItf5Ga3PKn1eNEazN9LUFP7Z78kihrnLGBFd3eGEb
 xTGA==
X-Gm-Message-State: APuU4Z/TNmlXZymqZw6A53rnHxggh+SMwyAt/pURy4PKxnfPLT7ghKIS
 0UygtPOeCCOblReVUSMJMewUB74uwyCJg+TJ6cej6mzvCNx5KbudZOCVz34/xSXY0Mg0r4nZ1Gv
 AmvL2nuV0CJtM0My/uyISQF6rQ/RsPcUmo99w2+5thgCxDlYeR77bF/bJxE4kP2S+I7Ts+Ite9g
 tYDPu12P9cMDKG6Qkxaj5XHY0yHVAV3BvwsL4t+A==
X-Gm-Gg: AZFdTZeYBSGe378KHU4+Q7m6nkbgJWtDdNYOMGGgXXtXHGHDK0FguvJ2j3Z0mYDx0+N
 40FwliFeSZwhecNBDcnfniP0c3etTAR7/RV+LHNeB/FQ0qJCzWQ2Jx/oX0Crxv/rgCymEJwgHO0
 8/EOX2pucQvjRFHuEi28cLQtFL01Yf/1EgsX1dw+kbAx0ZAJ6QZdYcjaDLlOeTNkMW/J9qVi/gw
 ZGYH9N7Ge0yT6FhVwvJbutioT8cEep/Het6NHtk2VTHq6J+H+5+jDYZSmXpJc6IYJRHhhdIw/vn
 nLVuBE4Ym6YfbSDYlH1RjU/wlXfxvyBo8Pb91+WOrBP81F7HXjI0+e6FRdaUz79bTC7brJM3XBY
 fHYzBhLCC7oZHSO3T4cwsbts65HfUhIEloubAY/aMa1Tc
X-Received: by 2002:a05:620a:4554:b0:93e:9292:1b96 with SMTP id
 af79cd13be357-94a82698c81mr1770003385a.3.1796671043647; 
 Mon, 07 Dec 2026 11:17:23 -0800 (PST)
X-Received: by 2002:a05:620a:4554:b0:93e:9292:1b96 with SMTP id
 af79cd13be357-94a82698c81mr1769995385a.3.1796671043024; 
 Mon, 07 Dec 2026 11:17:23 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f4787a8sm1006036485a.15.2026.12.07.11.17.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:22 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 21/21] tests/migration-test: Handshake test cases
Date: Mon,  7 Dec 2026 14:16:44 -0500
Message-ID: <20261207191644.1521268-22-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Smoke test the handshake over different scenarios, covering:

- Vanilla (only main thread)
- Multifd only
- Postcopy only
- Multifd + postcopy
- Postcopy recoveries + TLS coverage

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 tests/qtest/migration/postcopy-tests.c | 31 +++++++++++++++++++++
 tests/qtest/migration/precopy-tests.c  | 24 ++++++++++++++++
 tests/qtest/migration/tls-tests.c      | 38 ++++++++++++++++++++++++++
 3 files changed, 93 insertions(+)

diff --git a/tests/qtest/migration/postcopy-tests.c b/tests/qtest/migration/postcopy-tests.c
index b770ad9ff4..97a5fe8556 100644
--- a/tests/qtest/migration/postcopy-tests.c
+++ b/tests/qtest/migration/postcopy-tests.c
@@ -14,12 +14,20 @@
 #include "libqtest.h"
 #include "migration/framework.h"
 #include "migration/migration-util.h"
+#include "migration/migration-qmp.h"
 #include "qobject/qlist.h"
 #include "qemu/module.h"
 #include "qemu/option.h"
 #include "qemu/range.h"
 #include "qemu/sockets.h"
 
+static void *migrate_hook_start_handshake(QTestState *from, QTestState *to)
+{
+    migrate_set_parameter_bool(from, "handshake", 1);
+    migrate_set_parameter_bool(to, "handshake", 1);
+    return NULL;
+}
+
 static void test_postcopy(char *name, MigrateCommon *args)
 {
     test_postcopy_common(args);
@@ -39,6 +47,14 @@ static void test_postcopy_preempt(char *name, MigrateCommon *args)
     test_postcopy_common(args);
 }
 
+static void test_postcopy_preempt_handshake(char *name, MigrateCommon *args)
+{
+    args->start_hook = migrate_hook_start_handshake;
+    args->start.caps[MIGRATION_CAPABILITY_POSTCOPY_PREEMPT] = true;
+
+    test_postcopy_common(args);
+}
+
 static void test_postcopy_recovery(char *name, MigrateCommon *args)
 {
     test_postcopy_recovery_common(args, POSTCOPY_FAIL_NONE);
@@ -89,6 +105,16 @@ static void test_multifd_postcopy_preempt(char *name, MigrateCommon *args)
     test_postcopy_common(args);
 }
 
+static void test_multifd_postcopy_preempt_handshake(char *name,
+                                                    MigrateCommon *args)
+{
+    args->start_hook = migrate_hook_start_handshake;
+    args->start.caps[MIGRATION_CAPABILITY_MULTIFD] = true;
+    args->start.caps[MIGRATION_CAPABILITY_POSTCOPY_PREEMPT] = true;
+
+    test_postcopy_common(args);
+}
+
 static void test_multifd_postcopy_preempt_recovery(char *name,
                                                    MigrateCommon *args)
 {
@@ -118,10 +144,15 @@ void migration_test_add_postcopy(MigrationTestEnv *env)
             "/migration/postcopy/recovery/double-failures/reconnect",
             test_postcopy_recovery_fail_reconnect);
 
+        migration_test_add("/migration/postcopy/preempt/handshake",
+                           test_postcopy_preempt_handshake);
+
         migration_test_add("/migration/multifd+postcopy/plain",
                            test_multifd_postcopy);
         migration_test_add("/migration/multifd+postcopy/preempt/plain",
                            test_multifd_postcopy_preempt);
+        migration_test_add("/migration/multifd+postcopy/preempt/handshake",
+                           test_multifd_postcopy_preempt_handshake);
         migration_test_add("/migration/multifd+postcopy/preempt/recovery/plain",
                            test_multifd_postcopy_preempt_recovery);
         if (env->is_x86) {
diff --git a/tests/qtest/migration/precopy-tests.c b/tests/qtest/migration/precopy-tests.c
index d57ffcac23..1dd53d54af 100644
--- a/tests/qtest/migration/precopy-tests.c
+++ b/tests/qtest/migration/precopy-tests.c
@@ -35,6 +35,13 @@
 
 static char *tmpfs;
 
+static void *migrate_hook_start_handshake(QTestState *from, QTestState *to)
+{
+    migrate_set_parameter_bool(from, "handshake", 1);
+    migrate_set_parameter_bool(to, "handshake", 1);
+    return NULL;
+}
+
 static void test_precopy_unix_plain(char *name, MigrateCommon *args)
 {
     /*
@@ -45,6 +52,12 @@ static void test_precopy_unix_plain(char *name, MigrateCommon *args)
     test_precopy_unix_common(args);
 }
 
+static void test_precopy_unix_handshake(char *name, MigrateCommon *args)
+{
+    args->start_hook = migrate_hook_start_handshake;
+    test_precopy_unix_common(args);
+}
+
 static void test_precopy_unix_suspend_live(char *name, MigrateCommon *args)
 {
     /*
@@ -404,6 +417,13 @@ static void test_multifd_tcp_channels_none(char *name, MigrateCommon *args)
     test_precopy_common(args);
 }
 
+static void test_multifd_tcp_handshake(char *name, MigrateCommon *args)
+{
+    args->start_hook = migrate_hook_start_handshake;
+    args->start.caps[MIGRATION_CAPABILITY_MULTIFD] = true;
+    test_precopy_common(args);
+}
+
 /*
  * This test does:
  *  source               target
@@ -1115,6 +1135,8 @@ void migration_test_add_precopy(MigrationTestEnv *env)
         return;
     }
 
+    migration_test_add("/migration/precopy/unix/handshake",
+                       test_precopy_unix_handshake);
     migration_test_add("/migration/precopy/tcp/plain/guest-memfd",
                        test_precopy_tcp_plain_gmemfd);
     migration_test_add("/migration/precopy/tcp/plain/switchover-ack",
@@ -1142,6 +1164,8 @@ void migration_test_add_precopy(MigrationTestEnv *env)
                        test_multifd_tcp_zero_page_legacy);
     migration_test_add("/migration/multifd/tcp/plain/zero-page/none",
                        test_multifd_tcp_no_zero_page);
+    migration_test_add("/migration/multifd/tcp/handshake",
+                       test_multifd_tcp_handshake);
     if (g_str_equal(env->arch, "x86_64")
         && env->has_kvm && env->has_dirty_ring) {
 
diff --git a/tests/qtest/migration/tls-tests.c b/tests/qtest/migration/tls-tests.c
index 9bdb1165af..f656261663 100644
--- a/tests/qtest/migration/tls-tests.c
+++ b/tests/qtest/migration/tls-tests.c
@@ -380,6 +380,26 @@ static void test_postcopy_preempt_tls_psk(char *name, MigrateCommon *args)
     test_postcopy_common(args);
 }
 
+static void *migrate_hook_start_tls_psk_handshake(QTestState *from,
+                                                  QTestState *to)
+{
+    migrate_set_parameter_bool(from, "handshake", 1);
+    migrate_set_parameter_bool(to, "handshake", 1);
+
+    return migrate_hook_start_tls_psk_match(from, to);
+}
+
+static void test_postcopy_preempt_all_handshake(char *name,
+                                                MigrateCommon *args)
+{
+    args->start_hook = migrate_hook_start_tls_psk_handshake;
+    args->end_hook = migrate_hook_end_tls_psk;
+
+    args->start.caps[MIGRATION_CAPABILITY_POSTCOPY_PREEMPT] = true;
+
+    test_postcopy_recovery_common(args, POSTCOPY_FAIL_NONE);
+}
+
 static void test_postcopy_recovery_tls_psk(char *name, MigrateCommon *args)
 {
     args->start_hook = migrate_hook_start_tls_psk_match;
@@ -422,6 +442,19 @@ static void test_multifd_postcopy_preempt_recovery_tls_psk(char *name,
     test_postcopy_recovery_common(args, POSTCOPY_FAIL_NONE);
 }
 
+static void
+test_multifd_postcopy_preempt_recovery_tls_psk_handshake(char *name,
+                                                         MigrateCommon *args)
+{
+    args->start_hook = migrate_hook_start_tls_psk_handshake;
+    args->end_hook = migrate_hook_end_tls_psk;
+
+    args->start.caps[MIGRATION_CAPABILITY_MULTIFD] = true;
+    args->start.caps[MIGRATION_CAPABILITY_POSTCOPY_PREEMPT] = true;
+
+    test_postcopy_recovery_common(args, POSTCOPY_FAIL_NONE);
+}
+
 static void test_precopy_unix_tls_psk(char *name, MigrateCommon *args)
 {
     args->start_hook = migrate_hook_start_tls_psk_match;
@@ -741,11 +774,16 @@ void migration_test_add_tls(MigrationTestEnv *env)
                            test_postcopy_preempt_tls_psk);
         migration_test_add("/migration/postcopy/preempt/recovery/tls/psk",
                            test_postcopy_preempt_all);
+        migration_test_add("/migration/postcopy/preempt/recovery/tls/psk/handshake",
+                           test_postcopy_preempt_all_handshake);
         migration_test_add("/migration/multifd+postcopy/recovery/tls/psk",
                            test_multifd_postcopy_recovery_tls_psk);
         migration_test_add(
             "/migration/multifd+postcopy/preempt/recovery/tls/psk",
             test_multifd_postcopy_preempt_recovery_tls_psk);
+        migration_test_add(
+            "/migration/multifd+postcopy/preempt/recovery/tls/psk/handshake",
+            test_multifd_postcopy_preempt_recovery_tls_psk_handshake);
     }
 #ifdef CONFIG_TASN1
     migration_test_add("/migration/precopy/unix/tls/x509/default-host",
-- 
2.56.0


