Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09D1606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHgcnbEv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff3E-0004IQ-Pt; Mon, 21 Dec 2026 10:11:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa1M-0001Rc-7a
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:49:33 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa1J-0008C6-JE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:49:31 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38ab5b0184aso2574321eec.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797846568; x=1798451368; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PXGSGHBMM/6UerVVYoLVh0Ll3Ds1ILvBP3MnQZ/wKxE=;
 b=jHgcnbEvi2wlrMQIrIFhdhRs8JY7VuPye5sU7xg1DP7Klhk+mRhDP2M0aS8gl65NyV
 PGZKiLb1R+3w9EMdUfo8Nk5CkCJ9W5jZMtfEnCSsQc8VQ2py/PRJLoS9KpAQ/C/xvlSW
 6vJW4yb+hzotLgLRaReYkESV77uvWN9DJrS6xYrfP7zH01AvyxVXENRoP77fUMXCJIjs
 ijRO2r3SP7eqVHcSX9B4UdEk31InSdps3o3+RgpgANwT/6wIQ5D/fpjgIEHl1wXKmHx1
 kcUwi1oEaErRc4HcsGuUNLyTxq8js9gkxrPKiRjIn+FCDrFeBpSqXto2DnNyIqFmkx/5
 JFGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846568; x=1798451368;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PXGSGHBMM/6UerVVYoLVh0Ll3Ds1ILvBP3MnQZ/wKxE=;
 b=semoyl3/IH22eBPaq6qREaJ9rZ5IukTVx/CM56uubJyACfBK6z4p8vSWtpEyaqHwwz
 foAQ6E/OkZ40fAocpg+f61Kwf/c1+VebsMzGMkOsK8Okfor63+Xm3VDZfGuEAkHoBRrE
 8v7UmMJvmW1hZsr0KfJxNiBvjBDwp3upV0hmGsAGnM1aRdYx0TfTYIVZ92jawmUR1BI9
 ksZ7XqmZcFKY/xzd48Fdg4aOZSWwS98OXj8IvAA/7kKCBnzzLkAXw6RYAFkXbapDTi/d
 P8F0BS+b3cPc7tBA4Tnvvo3k3SGGzlh8DOz2jHGeX196pGHy2EYKZLFnsnYAPJYxmAyf
 sdSA==
X-Gm-Message-State: AB4q+uEuIBST7n2jDZWnE0A2H+W6NyDQ8y77oz9b4RDlaLYUC4eW3Cz6
 WENkOcyiPGT17PILAUjvllLvXZ9Cc+rFNEkoM5Gom0W6OP7DroGv6LSNipyaBQ==
X-Gm-Gg: AZFdTZcnjDHQvPmEClg5LJ52qt9k/dQdYu4P92ghtfDgotatgMjqzp3nRglNeZC3dCQ
 LUb37slmkcyuLWbKnvugRu9pdrKTruL4LQMhH/8236GNORPY1756GalJVSHQabTvIm+IneNZg9H
 EQBB/UKBfk6UDvZO+QnDRTvQHnqWH5hU5yY1vaKFJTwwpD1SqTLY+lWhLNJlq/69995dINA+4sA
 g9rm/juyKkbmWD6xj1DcaOSq4PMY8uX2PF+6fvWqmKX1E9H6QV3wOdvU2QsVxcZuzXg9dB3O9O/
 WMGriJROSr3LXWPtjdR5mMmMdbC/eDTb0kBqtfpLWXAPObM5RMgRYXx0w3JzPnJ9M6+WtBGkwgq
 pUOzrPNIFeP++iTd46fKsTdJhszRZBxWfIfQd2hjTo513QAHBQqEDGreYPGgToQgunav9wYXcC+
 V6u8YVT2q4dkQ+vpstjOEgwZKlyqXe/vXTWPOl7TG9LPXClOyx2/0xY0DimGkGHPCLZED5ocWQ+
 pXMirCAmm/3V6S8TxxgSdGs/2JIc9JLv5f0npDxLA/bATfJVu2RSU8zd36lcZIzunO8L7wFETha
 aSijWnRKwCaSTNfjAq/yAFgZrfGF4GJXw5TCoeEEmdlFhmnrqjETqa5MSmb+K0aIDn+0tMAxoyl
 YTwNn2DchL0gpO0zQj+DQWevH/cl2kIyTUIwkID29LNhPVv4tT0hLYD4tvShm5tqTbvO1cA==
X-Received: by 2002:a05:693c:2298:b0:389:e2ab:16e2 with SMTP id
 5a478bee46e88-38a9a0194bemr11149060eec.11.1797846568006; 
 Mon, 21 Dec 2026 01:49:28 -0800 (PST)
Received: from t14.dsi.edu.net ([14.99.167.142])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a338226sm23279855eec.14.2026.12.21.01.49.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:49:27 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: qemu-devel@nongnu.org
Cc: mark.cave-ayland@ilande.co.uk, atar4qemu@gmail.com, pbonzini@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 ahhyoushh <iush.wrk@gmail.com>
Subject: [PATCH 2/2] tests/tcg/sparc64: Add FNADD and FNHADD regression tests
Date: Mon, 21 Dec 2026 15:18:16 +0530
Message-ID: <20261221094816.2005534-3-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221094816.2005534-1-iush.wrk@gmail.com>
References: <20261221094816.2005534-1-iush.wrk@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=iush.wrk@gmail.com; helo=mail-dy1-x1333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:11:31 -0500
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

Register SPARC64 Linux-user TCG tests in the Meson build system.

Test FNADD and FNHADD in single and double precision under all
four rounding modes. Check result encodings and FSR exception
flags, including signed zeros, NaNs, overflow and underflow.

The test fails on unmodified QEMU and passes with the fix.

Signed-off-by: ahhyoushh <iush.wrk@gmail.com>
---
 MAINTAINERS                   |   1 +
 meson_options.txt             |   4 +
 scripts/meson-buildoptions.sh |   2 +
 tests/tcg/meson.build         |   1 +
 tests/tcg/sparc64/fnadd.c     | 167 ++++++++++++++++++++++++++++++++++
 tests/tcg/sparc64/meson.build |  21 +++++
 6 files changed, 196 insertions(+)
 create mode 100644 tests/tcg/sparc64/fnadd.c
 create mode 100644 tests/tcg/sparc64/meson.build

diff --git a/MAINTAINERS b/MAINTAINERS
index 1a9248e4..43884854 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -452,6 +452,7 @@ F: hw/sparc64/
 F: include/hw/sparc/sparc64.h
 F: disas/sparc.c
 F: tests/functional/sparc*/meson.build
+F: tests/tcg/sparc64/
 
 X86 TCG CPUs
 M: Paolo Bonzini <pbonzini@redhat.com>
diff --git a/meson_options.txt b/meson_options.txt
index ada23347..4e550749 100644
--- a/meson_options.txt
+++ b/meson_options.txt
@@ -493,6 +493,10 @@ option('tcg_tests_cross_cc_sh4', type: 'string',
        description: 'cc for sh4 tcg tests')
 option('tcg_tests_cross_cflags_sh4', type: 'string',
        description: 'cflags for sh4 tcg tests')
+option('tcg_tests_cross_cc_sparc64', type: 'string',
+       description: 'cc for sparc64 tcg tests')
+option('tcg_tests_cross_cflags_sparc64', type: 'string',
+       description: 'cflags for sparc64 tcg tests')
 option('tcg_tests_cross_cc_tricore', type: 'string',
        description: 'cc for tricore tcg tests')
 option('tcg_tests_cross_cflags_tricore', type: 'string',
diff --git a/scripts/meson-buildoptions.sh b/scripts/meson-buildoptions.sh
index 0f8b56bd..0198cbe3 100644
--- a/scripts/meson-buildoptions.sh
+++ b/scripts/meson-buildoptions.sh
@@ -552,6 +552,7 @@ _meson_option_parse() {
     --tcg-tests-cross-cc-riscv64=*) quote_sh "-Dtcg_tests_cross_cc_riscv64=$2" ;;
     --tcg-tests-cross-cc-s390x=*) quote_sh "-Dtcg_tests_cross_cc_s390x=$2" ;;
     --tcg-tests-cross-cc-sh4=*) quote_sh "-Dtcg_tests_cross_cc_sh4=$2" ;;
+    --tcg-tests-cross-cc-sparc64=*) quote_sh "-Dtcg_tests_cross_cc_sparc64=$2" ;;
     --tcg-tests-cross-cc-tricore=*) quote_sh "-Dtcg_tests_cross_cc_tricore=$2" ;;
     --tcg-tests-cross-cc-x86-64=*) quote_sh "-Dtcg_tests_cross_cc_x86_64=$2" ;;
     --tcg-tests-cross-cc-xtensa=*) quote_sh "-Dtcg_tests_cross_cc_xtensa=$2" ;;
@@ -580,6 +581,7 @@ _meson_option_parse() {
     --tcg-tests-cross-cflags-riscv64=*) quote_sh "-Dtcg_tests_cross_cflags_riscv64=$2" ;;
     --tcg-tests-cross-cflags-s390x=*) quote_sh "-Dtcg_tests_cross_cflags_s390x=$2" ;;
     --tcg-tests-cross-cflags-sh4=*) quote_sh "-Dtcg_tests_cross_cflags_sh4=$2" ;;
+    --tcg-tests-cross-cflags-sparc64=*) quote_sh "-Dtcg_tests_cross_cflags_sparc64=$2" ;;
     --tcg-tests-cross-cflags-tricore=*) quote_sh "-Dtcg_tests_cross_cflags_tricore=$2" ;;
     --tcg-tests-cross-cflags-x86-64=*) quote_sh "-Dtcg_tests_cross_cflags_x86_64=$2" ;;
     --tcg-tests-cross-cflags-xtensa=*) quote_sh "-Dtcg_tests_cross_cflags_xtensa=$2" ;;
diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
index 01c0aaf9..a3089bbd 100644
--- a/tests/tcg/meson.build
+++ b/tests/tcg/meson.build
@@ -186,6 +186,7 @@ subdir('riscv32')
 subdir('riscv64')
 subdir('s390x')
 subdir('sh4')
+subdir('sparc64')
 subdir('tricore')
 subdir('x86_64')
 subdir('xtensa')
diff --git a/tests/tcg/sparc64/fnadd.c b/tests/tcg/sparc64/fnadd.c
new file mode 100644
index 00000000..71af6ede
--- /dev/null
+++ b/tests/tcg/sparc64/fnadd.c
@@ -0,0 +1,167 @@
+/*
+ * Regression test for SPARC FNADD and FNHADD (Oracle SPARC Architecture
+ * 2015, section 8.5.2): negate the exact result before rounding.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <inttypes.h>
+#include <stdint.h>
+#include <stdio.h>
+
+#define NX 0x01
+#define UF 0x04
+#define OF 0x08
+#define NV 0x10
+
+/* FSR.RD, FSR.AEXC, FSR.CEXC */
+#define FSR_MASK UINT64_C(0xc00003ff)
+
+/* FSR.RD order: nearest even, toward zero, +infinity, -infinity. */
+#define ALL(x) { x, x, x, x }
+#define NEG_TIE(even, away) { even, even, even, away }
+#define POS_TIE(even, away) { even, even, away, even }
+#define CANCEL_ZERO(sign) { 0, 0, 0, sign }
+
+struct test_case {
+    uint64_t a, b;
+    uint64_t add[4], half[4];
+    unsigned int add_exceptions, half_exceptions;
+};
+
+static const struct test_case single_tests[] = {
+    /* Positive and negative halfway cases. */
+    { 0x3f800000, 0x33800000,
+      NEG_TIE(0xbf800000, 0xbf800001), NEG_TIE(0xbf000000, 0xbf000001),
+      NX, NX },
+    { 0xbf800000, 0xb3800000,
+      POS_TIE(0x3f800000, 0x3f800001), POS_TIE(0x3f000000, 0x3f000001),
+      NX, NX },
+    /* Same-sign zeros negate; exact cancellation follows FSR.RD. */
+    { 0, 0, ALL(0x80000000), ALL(0x80000000), 0, 0 },
+    { 0x80000000, 0x80000000, ALL(0), ALL(0), 0, 0 },
+    { 0, 0x80000000,
+      CANCEL_ZERO(0x80000000), CANCEL_ZERO(0x80000000), 0, 0 },
+    { 0x3f800000, 0xbf800000,
+      CANCEL_ZERO(0x80000000), CANCEL_ZERO(0x80000000), 0, 0 },
+    /* Halving before rounding prevents overflow. */
+    { 0x7f7fffff, 0x7f7fffff,
+      { 0xff800000, 0xff7fffff, 0xff7fffff, 0xff800000 },
+      ALL(0xff7fffff), OF | NX, 0 },
+    /* Exact subnormal sum, inexact tiny halved result. */
+    { 1, 0, ALL(0x80000001), NEG_TIE(0x80000000, 0x80000001), 0, UF | NX },
+    /* Halved result is tiny before rounding, even when rounded to normal. */
+    { 0x007ffffe, 0x00800001, ALL(0x80ffffff),
+      { 0x80800000, 0x807fffff, 0x807fffff, 0x80800000 }, 0, UF | NX },
+    { 0x7f800000, 0xff800000, ALL(0x7fffffff), ALL(0x7fffffff), NV, NV },
+    { 0x7f800000, 0x7f800000, ALL(0xff800000), ALL(0xff800000), 0, 0 },
+    /* NaN sign and payload are preserved; signalling NaNs are quieted. */
+    { 0xffc00123, 0x3f800000, ALL(0xffc00123), ALL(0xffc00123), 0, 0 },
+    { 0x3f800000, 0xff800123, ALL(0xffc00123), ALL(0xffc00123), NV, NV },
+    { 0xffc00123, 0x7fc00456, ALL(0x7fc00456), ALL(0x7fc00456), 0, 0 },
+    { 0xff800123, 0x7fc00456, ALL(0xffc00123), ALL(0xffc00123), NV, NV },
+};
+
+static const struct test_case double_tests[] = {
+    { 0x3ff0000000000000, 0x3ca0000000000000,
+      NEG_TIE(0xbff0000000000000, 0xbff0000000000001),
+      NEG_TIE(0xbfe0000000000000, 0xbfe0000000000001), NX, NX },
+    { 0xbff0000000000000, 0xbca0000000000000,
+      POS_TIE(0x3ff0000000000000, 0x3ff0000000000001),
+      POS_TIE(0x3fe0000000000000, 0x3fe0000000000001), NX, NX },
+    { 0, 0, ALL(0x8000000000000000), ALL(0x8000000000000000), 0, 0 },
+    { 0x8000000000000000, 0x8000000000000000, ALL(0), ALL(0), 0, 0 },
+    { 0, 0x8000000000000000,
+      CANCEL_ZERO(0x8000000000000000), CANCEL_ZERO(0x8000000000000000),
+      0, 0 },
+    { 0x3ff0000000000000, 0xbff0000000000000,
+      CANCEL_ZERO(0x8000000000000000), CANCEL_ZERO(0x8000000000000000),
+      0, 0 },
+    { 0x7fefffffffffffff, 0x7fefffffffffffff,
+      { 0xfff0000000000000, 0xffefffffffffffff,
+        0xffefffffffffffff, 0xfff0000000000000 },
+      ALL(0xffefffffffffffff), OF | NX, 0 },
+    { 1, 0, ALL(0x8000000000000001),
+      NEG_TIE(0x8000000000000000, 0x8000000000000001), 0, UF | NX },
+    { 0x000ffffffffffffe, 0x0010000000000001, ALL(0x801fffffffffffff),
+      { 0x8010000000000000, 0x800fffffffffffff,
+        0x800fffffffffffff, 0x8010000000000000 }, 0, UF | NX },
+    { 0x7ff0000000000000, 0xfff0000000000000,
+      ALL(0x7fffffffffffffff), ALL(0x7fffffffffffffff), NV, NV },
+    { 0x7ff0000000000000, 0x7ff0000000000000,
+      ALL(0xfff0000000000000), ALL(0xfff0000000000000), 0, 0 },
+    { 0xfff8000000000123, 0x3ff0000000000000,
+      ALL(0xfff8000000000123), ALL(0xfff8000000000123), 0, 0 },
+    { 0x3ff0000000000000, 0xfff0000000000123,
+      ALL(0xfff8000000000123), ALL(0xfff8000000000123), NV, NV },
+    { 0xfff8000000000123, 0x7ff8000000000456,
+      ALL(0x7ff8000000000456), ALL(0x7ff8000000000456), 0, 0 },
+    { 0xfff0000000000123, 0x7ff8000000000456,
+      ALL(0xfff8000000000123), ALL(0xfff8000000000123), NV, NV },
+};
+
+#define DEFINE_OP(name, uint_type, fp_type, constraint)                       \
+    static uint64_t name(uint64_t a, uint64_t b, uint64_t fsr_in,              \
+                         uint64_t *fsr_out)                                  \
+    {                                                                         \
+        union { uint_type i; fp_type f; } x = { .i = a }, y = { .i = b }, r; \
+                                                                              \
+        asm volatile("ldx %2, %%fsr\n\t"                                    \
+                     #name " %3, %4, %0\n\t"                                \
+                     "stx %%fsr, %1"                                         \
+                     : "=" constraint (r.f), "=m"(*fsr_out)                  \
+                     : "m"(fsr_in), constraint (x.f), constraint (y.f));      \
+        return r.i;                                                           \
+    }
+
+DEFINE_OP(fnadds, uint32_t, float, "f")
+DEFINE_OP(fnhadds, uint32_t, float, "f")
+DEFINE_OP(fnaddd, uint64_t, double, "e")
+DEFINE_OP(fnhaddd, uint64_t, double, "e")
+
+typedef uint64_t (*fp_op)(uint64_t, uint64_t, uint64_t, uint64_t *);
+
+static int check(const char *name, fp_op op, const struct test_case *test,
+                 unsigned int rd, uint64_t expected, unsigned int exceptions)
+{
+    uint64_t fsr_in = (uint64_t)rd << 30;
+    uint64_t expected_fsr = fsr_in | (exceptions << 5) | exceptions;
+    uint64_t fsr, result;
+
+    result = op(test->a, test->b, fsr_in, &fsr);
+    fsr &= FSR_MASK;
+    if (result != expected || fsr != expected_fsr) {
+        fprintf(stderr, "%s(0x%016" PRIx64 ", 0x%016" PRIx64 ") RD=%u:\n"
+                "  result 0x%016" PRIx64 " expected 0x%016" PRIx64 "\n"
+                "  FSR    0x%08" PRIx64 " expected 0x%08" PRIx64 "\n",
+                name, test->a, test->b, rd, result, expected, fsr, expected_fsr);
+        return 1;
+    }
+    return 0;
+}
+
+int main(void)
+{
+    unsigned int rd, i;
+    int failed = 0;
+
+    for (rd = 0; rd < 4; rd++) {
+        for (i = 0; i < sizeof(single_tests) / sizeof(single_tests[0]); i++) {
+            const struct test_case *t = &single_tests[i];
+
+            failed |= check("fnadds", fnadds, t, rd,
+                            t->add[rd], t->add_exceptions);
+            failed |= check("fnhadds", fnhadds, t, rd,
+                            t->half[rd], t->half_exceptions);
+        }
+        for (i = 0; i < sizeof(double_tests) / sizeof(double_tests[0]); i++) {
+            const struct test_case *t = &double_tests[i];
+
+            failed |= check("fnaddd", fnaddd, t, rd,
+                            t->add[rd], t->add_exceptions);
+            failed |= check("fnhaddd", fnhaddd, t, rd,
+                            t->half[rd], t->half_exceptions);
+        }
+    }
+    return failed;
+}
diff --git a/tests/tcg/sparc64/meson.build b/tests/tcg/sparc64/meson.build
new file mode 100644
index 00000000..d15edb0e
--- /dev/null
+++ b/tests/tcg/sparc64/meson.build
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+if 'qemu-sparc64' in emulators
+  tcg_tests += {
+    'sparc64-linux-user': {
+      'cc': 'sparc64-linux-gnu-gcc',
+      'cc_dockerfile': 'debian-all-test-cross',
+      'folder': 'sparc64',
+      'gdb_arch': 'sparc:v9',
+      'qemu': emulators['qemu-sparc64'],
+      'tests': [
+        {
+          'fnadd.c': {
+            'cflags': ['-mcpu=niagara3'],
+            'qemu_args': ['-cpu', 'Sun-UltraSparc-T2,+vis3'],
+          },
+        },
+      ],
+    },
+  }
+endif
-- 
2.56.1


