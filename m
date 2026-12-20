Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB4F606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuLa66P4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9iu-0006FE-6o; Sun, 20 Dec 2026 00:44:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9io-0006Ej-4Q
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:38 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9im-0003Ld-CW
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:37 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8f22973cad1so1132584b3a.2
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797745475; x=1798350275; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZdjHRVA0rG59M/T50FirdvR7lFHbwyDdSLA15HiXX70=;
 b=AuLa66P4QPX4L4r2akVWUILCCO7mNBsqgj559aypMUJ7adWT+fiHGHwPNeIy31aAio
 zMZ+lTyI6fw6XeKK/8ikZPjO+09coesq9sp3nw3pdts2e4iA+52olAfQYVX4sxGUlOEw
 xIC/nWChCbbMhkFwy3t+HiVDXsGLoz/v8Ysoq6ydDTO0jp2nmh6PNcCM2nLf9OG/+rSd
 jEhBLlIE/uaiQd2kaCh1qqyNTlAIID5qtd+Smu1Zxof0y382i52imKuZ/gPdHFbox15B
 HIVIU1jv5p5FErW6qjs6fSBNZ0TormvthI9xmh4DB24vp+53C09plof9xt1NU435GeKT
 +EyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797745475; x=1798350275;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZdjHRVA0rG59M/T50FirdvR7lFHbwyDdSLA15HiXX70=;
 b=f+up4JueObOFcwKWW3Eo8x3TdfS2s+E/DnPR13mjw36y9Xv5RGBtW/9D6QEdOLoYk7
 CwXauSMcDhIjvMyFKpmu7QX+KVTWYoAwfxb5jOU9jXLcEWnaStJzXpKAujAhCF7KpVZd
 +T4iHeXy8xIRyGKFdJvBbh3WFSQ3QWKbGlBvza7ABgY5reykfWXw48CgulYBr6HL4jFh
 hGCowt7kg7UcsF9ddggsc54gJDI6LQd+j081dn2ohF/C8955mO/1BKcV/zCdAJYzCL3q
 v4UYcCXg//nCJh+FUtxookTrAUCC7H49CVpeJ58LzL6wz5dnnwYNiryD++Py1WtqnIfv
 KHFQ==
X-Gm-Message-State: AB4q+uHIoh0ZHRHKEU+X2SjkLWHwUmYXFg/nOL9wS9sOHL2EJmdF0qK3
 +7Q5Kf1M6czyts8lSTIHzhzWaQ8PhKy2N7Xgwls+5tbpurFoed6JO24AYTBye2SW
X-Gm-Gg: AZFdTZf4JvUPzZChnBzFIu7zyWGkM1CAW/IchgRBLobymGmkrEwVbNFhTiTxeT2QVsh
 LkYLI/BJuJsE18KhKXZ6d3ZTK815VcdRHqyk6+EaG0M3GZ4zm45/K8lPpjpyPrFL7olSsFNctYM
 3LUkQffT2/NVcdOn/4kQ7TZqYmjdcPAF0/5Pjp1gRYgWCBw7goHTdsXtpFjxSR8+CKsofCoPauD
 Sr0WjsS59zfHZvu2VzCmgZGKad2ySOAQf94YuvcmcSnfwHRNfmMOppCSvZONkf8FWgzvEMaMiej
 kNPqtUBI5czdi0/QJjyRxcNY7u6I27VHZQ0KRO4Y+G7WpPVzfv5YbYMmfN3dsElM2t7JTSgJS2l
 Ga9HidYAejrZA+3UXVOPT3qtEemFKtG2tAxTtZrf9x7riYiwDZEAATmzZT2b7e3XiH+eZUrpwFQ
 Hy5ifmjbwVz3l2FIWIaqicEHpBdgaHMRLf5B/SClhc44BoWKcvN9sdQESsb3lfqGBLKdnC3dpeE
 ZNve25iT3/ZrBhgqglygHVEc7cvfdiJvGgKEXh+Lixiq+Uq6CyLk6ILkOX7O6cdkkmhvsasA/xy
 n2m7uji8ZENhQUTPZpMwMB65FHqhLFM00/xPSy63Ig==
X-Received: by 2002:a17:90b:4cce:b0:3bb:6edc:fdb4 with SMTP id
 98e67ed59e1d1-3bb6edcff9bmr742865a91.2.1797745474757; 
 Sat, 19 Dec 2026 21:44:34 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4ed87bsm6019962a91.2.2026.12.19.21.44.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:44:34 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 2/3] linux-user: allocate the sched_*affinity mask on the heap
Date: Sun, 20 Dec 2026 14:44:26 +0900
Message-ID: <20261220054427.110917-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220054427.110917-1-takano32@gmail.com>
References: <20261220054427.110917-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x42d.google.com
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

sched_getaffinity and sched_setaffinity allocate a mask of the guest's
length on the stack, so a large length crashes QEMU.  The kernel only
uses as many bytes as a CPU mask needs.  Allocate the mask with
g_try_malloc0() instead, and fail with ENOMEM if that fails.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                      | 15 ++++++++++-----
 tests/tcg/multiarch/linux/linux-big-len.c | 10 ++++++++++
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index ae7a191b25c..94dece72989 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -12003,7 +12003,7 @@ static abi_long do_syscall1(CPUArchState *cpu_env, int num, abi_long arg1,
     case TARGET_NR_sched_getaffinity:
         {
             unsigned int mask_size;
-            unsigned long *mask;
+            g_autofree unsigned long *mask = NULL;
 
             /*
              * sched_getaffinity needs multiples of ulong, so need to take
@@ -12014,8 +12014,10 @@ static abi_long do_syscall1(CPUArchState *cpu_env, int num, abi_long arg1,
             }
             mask_size = (arg2 + (sizeof(*mask) - 1)) & ~(sizeof(*mask) - 1);
 
-            mask = alloca(mask_size);
-            memset(mask, 0, mask_size);
+            mask = g_try_malloc0(mask_size);
+            if (mask_size && !mask) {
+                return -TARGET_ENOMEM;
+            }
             ret = get_errno(sys_sched_getaffinity(arg1, mask_size, mask));
 
             if (!is_error(ret)) {
@@ -12043,7 +12045,7 @@ static abi_long do_syscall1(CPUArchState *cpu_env, int num, abi_long arg1,
     case TARGET_NR_sched_setaffinity:
         {
             unsigned int mask_size;
-            unsigned long *mask;
+            g_autofree unsigned long *mask = NULL;
 
             /*
              * sched_setaffinity needs multiples of ulong, so need to take
@@ -12053,7 +12055,10 @@ static abi_long do_syscall1(CPUArchState *cpu_env, int num, abi_long arg1,
                 return -TARGET_EINVAL;
             }
             mask_size = (arg2 + (sizeof(*mask) - 1)) & ~(sizeof(*mask) - 1);
-            mask = alloca(mask_size);
+            mask = g_try_malloc0(mask_size);
+            if (mask_size && !mask) {
+                return -TARGET_ENOMEM;
+            }
 
             ret = target_to_host_cpu_mask(mask, mask_size, arg3, arg2);
             if (ret) {
diff --git a/tests/tcg/multiarch/linux/linux-big-len.c b/tests/tcg/multiarch/linux/linux-big-len.c
index d0c9019b43d..b8f6190b3b6 100644
--- a/tests/tcg/multiarch/linux/linux-big-len.c
+++ b/tests/tcg/multiarch/linux/linux-big-len.c
@@ -4,8 +4,10 @@
  *
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
+#define _GNU_SOURCE
 #include <assert.h>
 #include <errno.h>
+#include <sched.h>
 #include <stdlib.h>
 #include <sys/mman.h>
 #include <sys/socket.h>
@@ -31,6 +33,13 @@ static void test_sockaddr_len(void *buf)
     close(sv[1]);
 }
 
+static void test_affinity_len(void *buf)
+{
+    /* The kernel only uses the bytes that a CPU mask needs. */
+    assert(sched_getaffinity(0, BIG_LEN, buf) == 0);
+    assert(sched_setaffinity(0, BIG_LEN, buf) == 0);
+}
+
 int main(void)
 {
     void *buf;
@@ -39,5 +48,6 @@ int main(void)
                MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
     assert(buf != MAP_FAILED);
     test_sockaddr_len(buf);
+    test_affinity_len(buf);
     return EXIT_SUCCESS;
 }
-- 
2.53.0


