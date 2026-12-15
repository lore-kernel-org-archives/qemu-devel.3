Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6BB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2/6/SC3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTth-0003Xp-2c; Tue, 15 Dec 2026 09:52:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTtP-0003Oz-U8
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:44 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTtN-0007l8-TE
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:39 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so623023a91.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346356; x=1797951156; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nJU6fCSK0B7hA5xrD2DC1LX9qSCsLvFABY1J0er4xhw=;
 b=L2/6/SC346HfT3bR5L865O4M5DouNym2+qQfStYutNz7ZjZhX/ExI7WVHGtSGgXzr5
 SI2kYZ2yw0ZGp+SE/dKjzIn6Fz4ckI9Thx/O1pqctWsYMW1OZH0DgwFoC+9NgqrlefG5
 5VourgAfaT8IHHQTKSyiJ4kP+I0cEK7WhNa0IBi7Cv1cYYR4eE5sFanL6UW042YBvZYV
 V7CQXkGtOucM9ef10Ox7MCeUBWLGVAXpHZWKi1hlN18zvnyr6Gp0WpnFRH5dp4hrlhFh
 GXt6N1dG07vnyfsuM3RsKt2j9Y9HyPRmOLGXFOvGuGPO8fY1CjfLwi+XsXKlO8vld2hT
 y5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346356; x=1797951156;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nJU6fCSK0B7hA5xrD2DC1LX9qSCsLvFABY1J0er4xhw=;
 b=Vf2pj2lywnCFZqzvDOZVpyIdWst6mGcuOZU3cxPn8VjONZBsZ46OfEngWxS0nelxMU
 x6RS3leFNfsczMLYa0D2sq/hy8yW90DQ2ttITpBvZ8Zwf5cvYHAiFxxoSa1v9nd2oTn0
 wPPuxMyeBc77RIacW0slcR69t6mjHJS1J+BMxbK0Tpv3/aW2fHDNxOb6OPP1qKF39DDQ
 yWbf1zTySI3mq6Tv+wU5XUVyfV/rY8cnioaWfYrmRD+mY57eAvV+vayJt77KCmXSkHRg
 9mLYDHfu2d38w3QgjEU6+SV3LAYLK8lWBb7WdCVD8AuJl7wl99lw1wFRx0uofpPFbkI/
 4vjg==
X-Gm-Message-State: AB4q+uFTVoJHilgTdqwBilDimtC5y8IIeDz4rEhbQA5c4FY6i/5MbYpI
 MppE03x5/4jCtVveIfWygR9PzRimMsrDqU00gcSTpyALonKExp+oyTuJNyDzJw==
X-Gm-Gg: AZFdTZd96hVHFIfHsqWw9agt1hoyCt/E/fZ6WMWTNOHBkGZpE0VSisoUv2HqW0KL/OW
 DsHhn+ZYkwSfVWPeUdXyxPsPowTKX7KE1kiostBLxUgXpiSHxpVcs2tLqLvkBxnLmDHOK1Cg4A/
 7HwEtiS9IanqM/yrINZ13k0X/QGJ8GTJbWQXQ7BjaNa3JwF5qFqv8LO1zsrCSJicjO22gLwkDFn
 fkpb+wrY9ZIxwiY8lhPUB5CVXu0sbUu04AbMlsdH0hv9FQpiWI2RvAzi3qta73a2b0BV4+i6aTJ
 uBB9oXqnzCOHTU4gFz4igc/WOqklklnjI2DCyUmkSpK+BIP3xK6V2HV2/YKcvshqOQpKGomN0dm
 eD7wUfZHOzbrYOr41nsykayVmaaLe0sh93Rp1jmvSWiZlqusVTufVPbE3qplhJPFka1ZFIeb6MP
 dUwQge7zLtwgn6LPvdslspyVMNVVq7x/KY2lxckYEpFJiiLGY7fHUQ+MyLax+WNxCc6jW+EJFOK
 KWFBRbVCKEgp5MuAK4FwOyfG4OpE/znR9nUkYWlQ66LQD5nK+Pt2Yli0jsSVk+CwIt4mUHXZY5v
 n4ghChJUdwWnl2mPI6pmXrdA37y56Nw0hmY/Fz+woeE=
X-Received: by 2002:a17:90b:5643:b0:3ad:a462:f07f with SMTP id
 98e67ed59e1d1-3b8ea01b906mr9618999a91.45.1797346356334; 
 Tue, 15 Dec 2026 06:52:36 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79be2b51sm2454658b3a.28.2026.12.15.06.52.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:52:35 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: check the ifc_buf pointer in SIOCGIFCONF
Date: Tue, 15 Dec 2026 14:52:33 +0000
Message-ID: <20261215145233.1164940-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

do_ioctl_ifconf() hands the result of lock_user() for target_ifc_buf to
thunk_convert() without looking at it.  An ifc_buf that cannot be locked,
NULL or a length that reaches past the mapping, leaves argptr NULL and
QEMU writes the first ifreq[] through it.

Report EFAULT when the buffer cannot be locked and there is at least one
ifreq to copy.

Fixes: 059c2f2cd773 ("linux-user: convert ioctl(SIOCGIFCONF, ...) result.")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                     |  4 ++
 tests/tcg/multiarch/linux/linux-ifconf.c | 65 ++++++++++++++++++++++++
 tests/tcg/multiarch/meson.build          |  1 +
 3 files changed, 70 insertions(+)
 create mode 100644 tests/tcg/multiarch/linux/linux-ifconf.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d2a6cfb4547..d6f4620b9a7 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4903,6 +4903,10 @@ static abi_long do_ioctl_ifconf(const IOCTLEntry *ie, uint8_t *buf_temp,
         if (target_ifc_buf != 0) {
             /* copy ifreq[] to target user */
             argptr = lock_user(VERIFY_WRITE, target_ifc_buf, target_ifc_len, 0);
+            if (!argptr && nb_ifreq > 0) {
+                ret = -TARGET_EFAULT;
+                nb_ifreq = 0;
+            }
             for (i = 0; i < nb_ifreq ; i++) {
                 thunk_convert(argptr + i * target_ifreq_size,
                               host_ifc_buf + i * sizeof(struct ifreq),
diff --git a/tests/tcg/multiarch/linux/linux-ifconf.c b/tests/tcg/multiarch/linux/linux-ifconf.c
new file mode 100644
index 00000000000..d4b3281db4d
--- /dev/null
+++ b/tests/tcg/multiarch/linux/linux-ifconf.c
@@ -0,0 +1,65 @@
+/*
+ * SIOCGIFCONF must report EFAULT, not crash, when there is something to
+ * write and the guest buffer is unusable.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <net/if.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+int main(void)
+{
+    struct ifconf ifc;
+    struct ifreq req[64];
+    void *bad;
+    int s;
+
+    s = socket(AF_INET, SOCK_DGRAM, 0);
+    if (s < 0) {
+        return EXIT_SUCCESS; /* no IPv4 sockets here */
+    }
+
+    /* A NULL buffer asks for the size needed. */
+    memset(&ifc, 0, sizeof(ifc));
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == 0);
+    if (ifc.ifc_len == 0) {
+        return EXIT_SUCCESS; /* no IPv4 addresses, nothing to write */
+    }
+
+    /* A buffer that can hold the result works. */
+    memset(&ifc, 0, sizeof(ifc));
+    ifc.ifc_len = sizeof(req);
+    ifc.ifc_req = req;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == 0);
+    assert(ifc.ifc_len > 0);
+
+    /* An unusable buffer is reported, not followed. */
+    bad = mmap(NULL, 65536, PROT_NONE,
+               MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+    assert(bad != MAP_FAILED);
+    memset(&ifc, 0, sizeof(ifc));
+    ifc.ifc_len = sizeof(struct ifreq);
+    ifc.ifc_buf = bad;
+    errno = 0;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == -1 && errno == EFAULT);
+
+    ifc.ifc_len = sizeof(struct ifreq);
+    ifc.ifc_buf = (char *)1;
+    errno = 0;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == -1 && errno == EFAULT);
+
+    /* Nothing to write needs no buffer. */
+    ifc.ifc_len = 0;
+    ifc.ifc_buf = bad;
+    assert(ioctl(s, SIOCGIFCONF, &ifc) == 0);
+
+    return EXIT_SUCCESS;
+}
diff --git a/tests/tcg/multiarch/meson.build b/tests/tcg/multiarch/meson.build
index 8f2f57d9ab4..3474ab935fa 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -56,6 +56,7 @@ tests += {
 
 # Linux tests
 tests += {
+  multiarch/'linux/linux-ifconf.c': {},
   multiarch/'linux/linux-madvise.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
   multiarch/'linux/linux-shmat-maps.c': {},

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


