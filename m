Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01D7606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8hhQJuS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOYv-0004EV-5O; Wed, 09 Dec 2026 15:46:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOYk-0004De-9p
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:46:49 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOYe-0006nj-BM
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:46:39 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-677bc4704cbso1370622d50.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849195; x=1797453995; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fyZMRWcZTz205JBQehhzCi+gaVGUXjWUp/PS/M3OT7o=;
 b=t8hhQJuS+tb0Bvhy/i7EFxsaVkyrxiuyWI0LF6hSI3zf08wZdDi2jmOc5RUa8AVsly
 9jau9J5gfDyEZGhWUl11nclqaktYuTGklfIzOZDPr8qrKpUHZXI09QHJgrBxWNWX6OAD
 QnNKxaROY65uFmofGoVcqOCrc3xo6l6fyDyqGALDO/lOhAJvDTDyBhPCJo47BzLynzTG
 d0DBUsipteeaUAw8w/hicqojw357+aGf8QgCme4X2L3qqHqWozrUaDfQdSeXZo0xinAB
 3zNWamNMdPbbCh7mohn5p9iN/CLYO5ME5twMRkHHOimFjAFqFGS1FegrYndMYB0RBGJD
 xilw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849195; x=1797453995;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fyZMRWcZTz205JBQehhzCi+gaVGUXjWUp/PS/M3OT7o=;
 b=ESl6z4lG98xMvpCT0Hb2wDe+fkuyAI8+FPxwJD9Jm+D9m5hSzdbTQH+d68/2z5fWmU
 ILhpICmm3iE+bAVOt5e1j4CE2naRuKDCAw7NnDugyLhrPAY+qLjPlgFNT/0w7Bm7Vlz6
 eAhSLVUHz8u6FRgtIQPMDnfYr2NWQseYRcXLNh3FhSszTY7ANr6Zj2olDjTbisd+PmNr
 YGz5FzbnFH1tHpWyjIZXX2Zp06QpD/z7OY66HZtw5m3+5i4VlL7mjog5dZT4KloSEahI
 EAe6kLQDS9Fza6H9Thknt0U9ZuZVtJQrxLntvecSeex+142Td/jJ6f0Gbc9hiKybJQ//
 WnWQ==
X-Gm-Message-State: APuU4Z/eBmdj4FWy5j4+g8VjPLyi0FUPEhKsHsmLyBRps4Lu+6Mi5/LP
 nsI7tSLb99spoisLHNKevaN5aXno6YC+VwF4H4VXgHx9PltfkM/okFc43Q8OWOXH
X-Gm-Gg: AZFdTZfxOFNwPlHgQs3Vkn/hKHOSiorsvODI+R8bRtAZ8X8hzQFHuLIbzsQpO/aZcrQ
 DAQ/1Radl7+X8HucFNeYI301liUHzrl53EIthAd5bdoN2faDpVtFhAzzEW19KWljeQOoPU38FEK
 PiI8U0T5N89LU2Ltel0UN3Z3h250CUed3pZl5YclhyEZt9jnuxH0kHXmGzk4IyIqhp7cmaqRrSC
 PZ4GvxoqtBkSSfhof2GmlbKrhLYtjaFiQBgknw6fI1Yui/yyHOIVGu5GU1EGBSTLB8ltQL6K8wh
 jJAeKHnfes23zZCXF151Mc4fm//P2RPS5cJ4IrB8U6kqeAp+i3i9DAccMdirqWPD+IOgd0nIePy
 zH7nGTWC0Ml8KIyC1lo9b17xmqDLy4G/jAUYWJdN0qWfh2NQqMHrrY0vJ1fc0HBfWEwkRYZX95d
 qJRMP/NAhvjxQ8TXJzlLtWf6Bef4nBBeOX5YTLjPa7iHqSUBUQ9CyXKZvh5zpDBezp2ly7sq5tp
 KJM6mKWs/gmAwPAo4L1kf4rpapZ0BO6rdPqDIDMyPhJRwpDHsSyx7TVcyAKYQvg7m9mJnfAfFhL
 ZztmxrUMylAAyVBPGMltDrhsTQiVvBe6Ghz5tmu/yY/ypRteEMTQoq29eeYdA04dP4g9Q4QwBXv
 OxwLDSAmPrNfxuHWli7HbVQQMxJf0rhbujcQiSegs6g==
X-Received: by 2002:a05:690e:1389:b0:67e:d3bd:d29b with SMTP id
 956f58d0204a3-6802db62cc9mr1603319d50.121.1796849194680; 
 Wed, 09 Dec 2026 12:46:34 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802caf594fsm1840800d50.18.2026.12.09.12.46.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:46:33 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 15:46:30 -0500
Subject: [PATCH 2/2] tests/tcg/hppa: Test base modification of prefetches
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-hppa-prefetch-base-v1-2-9e93e3e10926@gmail.com>
References: <20261209-hppa-prefetch-base-v1-0-9e93e3e10926@gmail.com>
In-Reply-To: <20261209-hppa-prefetch-base-v1-0-9e93e3e10926@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2294; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=+ZbscBY0KnCYIYJ4PrxVvkLToVUi+BCLwS1PaaA0ws8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIl96kU3MxgttJXN9BhXP2+b9IRqeKSZ0ub9voFWFz56
 eTw0sO64yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK6Zks7IMGHjHxcts1
 BL/39hjGy86ZUz3+7/qRjwdVF8ViXfHROD1YwMa8KmH1kqdf7J1cNpS9hcD/QWsk/0aYs5l/Hv1
 cxdx/kOcgMA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb132.google.com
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

The expected values match a PA8900.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 tests/tcg/hppa/meson.build |  1 +
 tests/tcg/hppa/prefetch.c  | 38 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/tests/tcg/hppa/meson.build b/tests/tcg/hppa/meson.build
index 8c1813636c..5f5532d78b 100644
--- a/tests/tcg/hppa/meson.build
+++ b/tests/tcg/hppa/meson.build
@@ -3,6 +3,7 @@ tests = []
 tests += tcg_tests['multiarch-linux-user']['tests']
 
 tests += {
+  'prefetch.c': {'qemu_args': ['-cpu', 'pa-8700']},
   'stby.c': {'cflags': ['-pthread']},
 }
 
diff --git a/tests/tcg/hppa/prefetch.c b/tests/tcg/hppa/prefetch.c
new file mode 100644
index 0000000000..27bed63fe3
--- /dev/null
+++ b/tests/tcg/hppa/prefetch.c
@@ -0,0 +1,38 @@
+/*
+ * Test base register modification by PA 2.0 prefetches,
+ * which are loads to %r0.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdio.h>
+
+static int buf[64];
+
+#define TEST(insn, idx, expect)                                         \
+    do {                                                                \
+        unsigned long b = (unsigned long)&buf[32];                      \
+        unsigned long x = (idx);                                        \
+        long d;                                                         \
+        asm volatile(insn : "+r"(b) : "r"(x) : "memory");               \
+        d = b - (unsigned long)&buf[32];                                \
+        if (d != (expect)) {                                            \
+            fprintf(stderr, "%s: base moved by %ld, expected %d\n",     \
+                    insn, d, (expect));                                 \
+            err = 1;                                                    \
+        }                                                               \
+    } while (0)
+
+int main(void)
+{
+    int err = 0;
+
+    TEST("ldws,mb 8(%0),%%r0", 0, 8);
+    TEST("ldws,ma 8(%0),%%r0", 0, 8);
+    TEST("ldwm 64(%0),%%r0", 0, 64);
+    TEST("ldwx,sm %1(%0),%%r0", 3, 12);
+    TEST("ldwx,m %1(%0),%%r0", 3, 3);
+    TEST("ldwm -64(%0),%%r0", 0, -64);
+    TEST("ldw 8(%0),%%r0", 0, 0);
+    return err;
+}

-- 
2.56.1


