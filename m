Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189D8606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm6m/i3g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeglO-0005ac-80; Fri, 18 Dec 2026 17:49:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegl6-0005Oe-2L
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:05 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegl4-0005Jy-7Z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:49:03 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4BFF14063C;
 Fri, 18 Dec 2026 22:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954681F000D9;
 Fri, 18 Dec 2026 22:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634141;
 bh=2PjBRDFV7xupJgBiQneIUfeqOzscVLWiG+jxsCJRx50=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dm6m/i3geWn+M1jLYpQH4p2fGfcbTEIR03DLjbSO6qyJvACUvLLaQpMtBzfc0Lqu2
 YGJIN6/QZ9kP/HUthUy1ssvqbiiUd9ugx7kE+XKqmik0LlHmTafGFES8LsoiJwkp8W
 OYocEn30MwNPD2/+fAgbbl3AqrQuR6mHkldd/+6F2Tpt4pLR4Kau8lTLEZ6AMnrcdE
 fuUVXYQFgf0CVvCX6cIY1Rta8LEXBIRp2eRt/TEfwKDrsBICxtljYE/GkthFVT9zJb
 ks8u0Coj9jPFste4OeLU+YimXVVu+vASy5uwUrQqF+542mE4gtAapWVl7tWf/+rEoM
 ttwr1S5eu4odg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PULL 12/19] linux-user: check the ifc_buf pointer in SIOCGIFCONF
Date: Fri, 18 Dec 2026 23:48:25 +0100
Message-ID: <20261218224833.3097-13-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218224833.3097-1-deller@kernel.org>
References: <20261218224833.3097-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: TAKANO Mitsuhiro <takano32@gmail.com>

do_ioctl_ifconf() hands the result of lock_user() for target_ifc_buf to
thunk_convert() without looking at it.  An ifc_buf that cannot be locked,
NULL or a length that reaches past the mapping, leaves argptr NULL and
QEMU writes the first ifreq[] through it.

Report EFAULT when the buffer cannot be locked and there is at least one
ifreq to copy.

Fixes: 059c2f2cd773 ("linux-user: convert ioctl(SIOCGIFCONF, ...) result.")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/syscall.c                     |  4 ++
 tests/tcg/multiarch/linux/linux-ifconf.c | 65 ++++++++++++++++++++++++
 tests/tcg/multiarch/meson.build          |  1 +
 3 files changed, 70 insertions(+)
 create mode 100644 tests/tcg/multiarch/linux/linux-ifconf.c

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index 0ad6662515..d2adedbe7d 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -4909,6 +4909,10 @@ static abi_long do_ioctl_ifconf(const IOCTLEntry *ie, uint8_t *buf_temp,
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
index 0000000000..d4b3281db4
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
index bb2079dc0f..150c4d44e2 100644
--- a/tests/tcg/multiarch/meson.build
+++ b/tests/tcg/multiarch/meson.build
@@ -56,6 +56,7 @@ tests += {
 
 # Linux tests
 tests += {
+  multiarch/'linux/linux-ifconf.c': {},
   multiarch/'linux/linux-madvise.c': {},
   multiarch/'linux/linux-msgsnd-range.c': {},
   multiarch/'linux/linux-null-buffer.c': {},
-- 
2.54.0


