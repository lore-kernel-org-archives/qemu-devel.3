Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109A7606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 20:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IoD6zUc3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZwlC-0001Kk-Sh; Sat, 05 Dec 2026 15:53:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fxlin0261@gmail.com>)
 id 1xZrIN-0003Nc-SV
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 10:03:34 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fxlin0261@gmail.com>)
 id 1xZrIK-00009U-Th
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 10:03:26 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-170135e43c7so4627284c88.0
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 07:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796483002; x=1797087802; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ugyg9tq/QZwEZcMwGvs3sDraE2xoTpWenrhIIxRLbgM=;
 b=IoD6zUc3UhCwWazm8gF1f1Iu/TGm1ctYzXtwSB0Eqdm3MMuzda6lGfgUVVADklz12o
 WeYdCp5uOENfQNjB8hhK4fTy0pC3iQa5Y3aj9Ul4upPYRF5AltU/ytj+vKdqXL8TNSxI
 fWAsnH4ickq7/EVOErva6LD8V2QfMZldAnTF7iqDv8LIwX07t6u31+M6rpCOevjXf8Ib
 e/5P+Ts4so4UGF+mB5ok5JZKiBLpNsMKTv3AGEa4zgXZ9WMsXeM30MGHAaq1KAJ5Ldmi
 MTd80T7fh+gl9EheTBPrmFUoeg40AWug1BSvn+hC+xPQVB1kfdLqx7PLzFwPmEM/UQ4V
 NJ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796483002; x=1797087802;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ugyg9tq/QZwEZcMwGvs3sDraE2xoTpWenrhIIxRLbgM=;
 b=oXvnSzvF0y+/3QeEccJnjRsR17tvfbc76nz5vNSKjwjQgXi/fYxfVS+7geq5299f+q
 XnBiOYT/MPn6loBETKmXGNTOMLGCUTicyzYL2Vsk41AjkbBHTx4ahcwl0LWjKC4E8zQ+
 7yM4dBmCTdws3lbtoGXJAFmO2I005Xw0CHS6dZQWnGqwueCyY3QRpAkSZ25dtIxqfYjK
 QvUT4IEwecDZtql7VaE+lhiJsAI+WJoFtZFzcO3x3Sfbzea0fK5QPabCNu4+Ocyj3yVM
 icfDVEaxJr0qpda6K6+HK8aC7iosbvaeVxFSEnCw6F9RrvxLTOU0PZMS5p602is+vf2N
 DqCw==
X-Gm-Message-State: APuU4Z9h4yTX4JNBq9oGQOkVTrnS95tYwi+kZU6IunE0hlgknW3bWg+e
 rciA8E0lfnG0TvWmNQnZ0ziq+HYf+QU3aLjA5ItS5aE/TRfulvd/B2qA0I+SLmBEwcbSHKxA
X-Gm-Gg: AZFdTZfqVcywLXz0zwdxVrJ2S6EDcNHxheLjZl5Cy8XUK198czf1PayAFhpFSB41p2D
 NZd1Q5zoTQH0o1H2hlXRprWZ7TN2RRkUVEF2pNUOyLkQrJypssw0LWDaHqSnRQw5Q0UPigxaLW4
 EAZMCExy7ZcNsUx0Q8ixeyjx22cZafj/1GKGbc0c6/b6h0qFmNofXLk08NZKt6qIIZ/mPPbaqn6
 kXB0HEZuRwk7TQapDgI31qI1YB/TvhkfXLTMTMkFVwK1fD17ADBHIaBaGQU2lnfuRxULhFnolqV
 0ZqOzN9ZbG/qEHLYxNS3wslX91EOkv+Iscwd8RmgvpztiUai+U5OoOG76p/oiqR1JegXDXy9O40
 7M67bboE8K4l8j6cYMeGNgltHl+BrRd7pmyveQNx9C9R87g3EsqS4QvyO1iX3b0Nr+VuYDXarly
 a/oO2gxLkhPURIvxzc6zfZyV0J1T1LQaMhHiXgaJ/RJbydWrDaifRlInBz5Hm4fMN8sNZfg3FXu
 1e/LDgqtGWu4fZH1ciFwAQ/0oCQEyp/Pas18jvvBYPrmPPo7nYPfNzv7SVcJqefbhDkjHxPSFqp
 SkQBmC9CFOtU6LyA5oCIxIyf7HV9aZ35bBYrs16vn5HK2j7qN/dGu2v9hW6/Ev7U2SoGkL1mTAZ
 oXgpUvIQWiDKd
X-Received: by 2002:a05:701b:424e:20b0:1b2:6cba:7f48 with SMTP id
 a92af1059eb24-1b5d710d5c2mr5931490c88.31.1796483001793; 
 Sat, 05 Dec 2026 07:03:21 -0800 (PST)
Received: from localhost.localdomain
 (172-236-243-133.ip.linodeusercontent.com. [172.236.243.133])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d64706d3sm17187098c88.13.2026.12.05.07.03.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:03:21 -0800 (PST)
From: fxlin0261 <fxlin0261@gmail.com>
To: qemu-devel@nongnu.org
Cc: philmd@oss.qualcomm.com, aurelien@aurel32.net, jiaxun.yang@flygoat.com,
 arikalo@gmail.com, qemu-stable@nongnu.org, fxlin0261 <fxlin0261@gmail.com>
Subject: [PATCH] target/mips: Clamp negative Loongson PACKUSHB inputs to zero
Date: Sat,  5 Dec 2026 23:03:06 +0800
Message-ID: <20261205150306.194227-1-fxlin0261@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=fxlin0261@gmail.com; helo=mail-dl1-x1231.google.com
X-Spam_score_int: 15
X-Spam_score: 1.5
X-Spam_bar: +
X-Spam_report: (1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_ENVFROM_END_DIGIT=0.25,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:53:27 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Loongson PACKUSHB packs signed 16-bit values into unsigned bytes.
The helper clamps values above 255 but leaves negative values unchanged
before taking the low eight bits. As a result, -1 produces 255 when it
should produce 0.

Clamp each halfword to the range 0 to 255 before packing it. Add a TCG
regression test with negative values in both source registers so that
it catches the bug in either half of the packed result.

Fixes: bd277fa1966b ("target-mips: Implement Loongson Multimedia Instructions")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5083
AI-used-for: code, tests
Signed-off-by: fxlin0261 <fxlin0261@gmail.com>
---
 target/mips/tcg/lmmi_helper.c        |  6 ++----
 tests/tcg/mips64/meson.build         |  4 ++++
 tests/tcg/mips64/test_mmi_packushb.c | 31 ++++++++++++++++++++++++++++
 3 files changed, 37 insertions(+), 4 deletions(-)
 create mode 100644 tests/tcg/mips64/test_mmi_packushb.c

diff --git a/target/mips/tcg/lmmi_helper.c b/target/mips/tcg/lmmi_helper.c
index acda1b69be..a2f3b50d99 100644
--- a/target/mips/tcg/lmmi_helper.c
+++ b/target/mips/tcg/lmmi_helper.c
@@ -307,13 +307,11 @@ uint64_t HELPER(packushb)(uint64_t fs, uint64_t ft)
 
     for (i = 0; i < 4; ++i) {
         int16_t tmp = fs >> (i * 16);
-        tmp = SATUB(tmp);
-        fd |= (uint64_t)(tmp & 0xff) << (i * 8);
+        fd |= (uint64_t)MIN(MAX(tmp, 0), UINT8_MAX) << (i * 8);
     }
     for (i = 0; i < 4; ++i) {
         int16_t tmp = ft >> (i * 16);
-        tmp = SATUB(tmp);
-        fd |= (uint64_t)(tmp & 0xff) << (i * 8 + 32);
+        fd |= (uint64_t)MIN(MAX(tmp, 0), UINT8_MAX) << (i * 8 + 32);
     }
 
     return fd;
diff --git a/tests/tcg/mips64/meson.build b/tests/tcg/mips64/meson.build
index ad69e36d91..49ecaac1fc 100644
--- a/tests/tcg/mips64/meson.build
+++ b/tests/tcg/mips64/meson.build
@@ -3,6 +3,10 @@ tests = []
 tests += tcg_tests['multiarch-linux-user']['tests']
 
 tests += {
+  '../mips64/test_mmi_packushb.c': {
+    'qemu_args': ['-cpu', 'Loongson-3A1000'],
+    'protocol': 'tap',
+  },
   '../mips64/octeon-insns.c': {
     'qemu_args': ['-cpu', 'Octeon68XX'],
     'protocol': 'tap',
diff --git a/tests/tcg/mips64/test_mmi_packushb.c b/tests/tcg/mips64/test_mmi_packushb.c
new file mode 100644
index 0000000000..3129eb2b54
--- /dev/null
+++ b/tests/tcg/mips64/test_mmi_packushb.c
@@ -0,0 +1,31 @@
+/*
+ * Test signed halfword to unsigned byte saturation in Loongson MMI PACKUSHB.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <inttypes.h>
+#include "../include/tap.h"
+
+int main(void)
+{
+    /* Least significant lane first: -2, -1, 1, 256. */
+    uint64_t fs = UINT64_C(0x01000001fffffffe);
+    /* Least significant lane first: -32767, 0, 255, 32767. */
+    uint64_t ft = UINT64_C(0x7fff00ff00008001);
+    uint64_t result;
+
+    TAP_START();
+    /* Use the encoding for assemblers without Loongson MMI support. */
+    asm volatile(
+        "dmtc1 %[fs], $f0\n\t"
+        "dmtc1 %[ft], $f2\n\t"
+        ".word 0x4b620102\n\t" /* packushb $f4, $f0, $f2 */
+        "dmfc1 %[result], $f4"
+        : [result] "=r" (result)
+        : [fs] "r" (fs), [ft] "r" (ft)
+        : "$f0", "$f2", "$f4");
+    tap_report(result == UINT64_C(0xffff0000ff010000),
+               "PACKUSHB result = 0x%016" PRIx64, result);
+    return tap_done();
+}
-- 
2.43.0


