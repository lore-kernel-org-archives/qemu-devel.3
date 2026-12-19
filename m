Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBF3606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 19:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=E8uxsV4Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf0PY-00038O-8L; Sat, 19 Dec 2026 14:48:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <e97de1f599f8f2a919f34f0de926ec3522b26dfe@kylie.crudebyte.com>)
 id 1xf0PW-00038B-Hg
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 14:48:06 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <e97de1f599f8f2a919f34f0de926ec3522b26dfe@kylie.crudebyte.com>)
 id 1xf0PU-0006rJ-MX
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 14:48:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Message-Id:Cc:To:Subject:Date:From:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=XcaBDRsGsSUrC5AH3NlvKTERcYT2rcJpAkCQ8QnlOx0=; b=E8uxs
 V4Q3WKoAxeGrMFdn20arlFdM210+fK47vEg1iKY+dEnjcwV7EanfIcK2SOEhNUyHOmFUe7HOeff8g
 VpWjk0Pt3QqZ6KHkbP1UEdRGp0z0oCuhA+HX6WGDrURIcEQaKxW21zleFOQlBDqV8PCx/7KdALRpP
 YB5jR9uReaEtGqHH0xywOlSBEvGlzVWOs+kXg7MsqY3mwtfHqE9uHOOfb3trpmO9aQenvV6HLVTh7
 A148QWZwnaKsBv057KwE9Eh/Pz8fefq4UMdqXEniZWA+sX4TYBlGFeDsCa449v1Yhd8tqTyWjNsdS
 UnHncMVM80CMjPnZ64/F4tvilFxMHTpzij6VAPQOhkT5on6C7LkM0xMKN5Wn1Jv6kNmyGuwGoKFzO
 WN0UBgSBFEqb+aOiApa3gv/eSaZp3qWyF7VygSOeo3xx4B29GR/JcgNj7ZZ8fwHkYdOnsKPX6Qsr/
 Adq18VQ/qt3jhHCm6lnljqZ2hmWqtT15ckWGX2hBaSDAiFmbVuOBGp/hA21T+2QlCGlPHDXEAfkAV
 m0+ck/bHdVpeZPGsBapefZwL0SpsWI5S1JZ73LDy49SvWgZqGfvSapJkHdjA9c0ZofUoJrm9Utut9
 qx9rINoBnyCgE63Sl9NdUvC36OrCnrWi4Pji8WW9XsLagKHLm/RiSAn7ncwLRk=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Sat, 19 Dec 2026 20:42:15 +0100
Subject: [PATCH] tests/unit/forktest: disable core dumps for expected aborts
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>,
    Greg Kurz <groug@kaod.org>
Message-Id: <E1xf0PR-00000000GNC-1jNS@kylie.crudebyte.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=e97de1f599f8f2a919f34f0de926ec3522b26dfe@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The test-9p-internals test suite is expecting certain individual tests to
abort() the running (sub)process. So process abortion is the sane result.

Therefore disable core dumps specifically for those subprocesses running
those tests expected to abort(), to prevent them from spilling the
test directory with useless core dumps.

Core dumps are not disabled for tests that are not expected to abort. So
these would still rightfully generate core dumps.

Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
Reported-by: Fabiano Rosas <farosas@suse.de>
Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/unit/forktest.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/tests/unit/forktest.h b/tests/unit/forktest.h
index ece5ccd835..4cd9a310f1 100644
--- a/tests/unit/forktest.h
+++ b/tests/unit/forktest.h
@@ -12,6 +12,9 @@
 
 #include <signal.h>
 #include <sys/wait.h>
+#ifdef CONFIG_POSIX
+# include <sys/resource.h>
+#endif
 
 /* Test case passed without aborting, as expected. */
 #define FORKTEST_EXIT_OK 0
@@ -30,6 +33,19 @@ static inline void forktest_exit(int code)
     _exit(code);
 }
 
+/* disable core dumps in caller's process */
+static inline void forktest_disable_coredumps(void)
+{
+#ifdef CONFIG_POSIX
+    struct rlimit rlim;
+
+    if (getrlimit(RLIMIT_CORE, &rlim) == 0) {
+        rlim.rlim_cur = 0;
+        setrlimit(RLIMIT_CORE, &rlim);
+    }
+#endif
+}
+
 /* Wraps the actual test code to run, forked into a subprocess. */
 typedef struct {
     /* entry point of the test case (to be executed on a subprocess) */
@@ -63,6 +79,10 @@ static inline void forktest_run(ForkTest test)
         g_error("fork failed: %s", g_strerror(errno));
     }
     if (pid == 0) {
+        if (test.expect_abort) {
+            /* prevent test's expected abort() from writing a core dump */
+            forktest_disable_coredumps();
+        }
         test.child_fn(test.opaque);
         forktest_exit(FORKTEST_EXIT_MISSED);
     }
-- 
2.47.3


