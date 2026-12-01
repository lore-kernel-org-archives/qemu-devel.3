Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC053606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NSB7oBIO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO5Z-00024R-JC; Tue, 01 Dec 2026 08:40:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYO5Y-000244-FN
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:40:08 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYO5W-0000FY-77
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:40:08 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso1765750f8f.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796132404; x=1796737204; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4SNCxEaMWATnJCN1AVBb7+/4xvpDGkPqrxVlyMZqJ9Q=;
 b=NSB7oBIOqt4NLCAlmjXNy3lbfV5jSX94gjfj1FCT1L6tmZrOEwzEI7Jl51rIvNRlSg
 KpCVTR15fBQpjncs5YkKvBFBkdyaGvzjpTLawrNgd+En1LqDhfiFiGlpLjuwpLNRymRF
 XJACQUXOdNYZY92arH6zxPp3ufP1r8Un1MldjOMlzbcIU4iQKgqqaqmZWuHlBxmia9xr
 B4VPk3SU0ephncjSAAfMx/0gVCAep+qpbCwSrQAoKlt2IN29Za0X1Se4/GgLFJhsZ71G
 /SvqX9d4mQg+JXU9LWFtUcxXksWupF6ynJUo510duak/4CJNXbS3LKO9965kV49ji7+t
 ex7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132404; x=1796737204;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4SNCxEaMWATnJCN1AVBb7+/4xvpDGkPqrxVlyMZqJ9Q=;
 b=NyYmbgWjhnqMX+crggQmBBc1xvg6Eq/1fxPw7FiPW1gLXpk0H83JH3vQ3wFb1N0s8C
 N1tI3yR6rsi6dKdtidehuLIaLcnl1ClIGFxlf9Krl3KKrLoBokYlM7wp0fNuGVF0JAXh
 e867mYmGui6vhkLnrubdi1RFNbHcKl7wU4XZDDNo3z6h0ZUmp3s3G/ntjod70cU9lxZg
 ErXmaa6P1D8/lfTKhLYOfT9pWsqE4IwfLjh/i64NGp6wtLrm1OjM1IaH7Q0XQKwvhbUF
 LBgyk8pffFJQ59ohkr729wMujHleZf8MSaxt9yKW11LXZ8hfzXyI96bOxGE99X76p+44
 YSAg==
X-Gm-Message-State: APuU4Z9873J1KDz2L+aA1jGymMx69Rh8twlfMQxfCgn4VbK2HMjrZUO4
 HvJxAMrVboDWblwICnPnFJgCdExPyBQ1sKHkZThNMwodZQAZeIsJ5ky4UnkYE6sKATmY5mmhcrX
 +5m4p
X-Gm-Gg: AZFdTZdLDh04yEf72vlNfdfJoYv6BuXMmxiRVMVuv3XEgL0TDu6Z9T1DjeX52bKzAhZ
 VRzCdMyb97WM4AnnLXUrQV57X19i3GZ++vKowYONO31qzT/BkN6awOxOiePUdRtFioCb/remjYd
 azwPLO/pBpPZyCEiFgEfeEBWsLAlzrLjfOgNxz8yNRLbtMTMHbe8RMmvPJCV5N3iEKdNXOE6h9e
 dHZMOBvi8bGR97VRpDoqkfm8DRcTVxdwYeVdh7uCgUv3dtdS0oJR5Hx5C+Qyh3a6RD2Uw++uaz8
 9/yu7oCWRkJBJCPeR4Q1/79e4i3UfSX/Jhkoe/WAZQSNz8B/xkDDKKXhIp4+PeimnL7z7clK7ZW
 PRDi88ILhKzD4QfDNwMUaZkzIjf3kBjQfPB8GS6XgNa8OFhRf+tGh7GyFyTMdswmKd/0rWfRiEr
 tq+m3ybOsH53KDJRBJIsyBeULywh88wU3RUbim1IdIpKbh5YVzDyoSJJylj9lqd4dWUSQIca45R
 h3nmoLnd/Tug6CLJAWSyOkNunnFgSiDypxB8Zgy0g17oNy675/ykBLNeTlRqB62HAkXW3v4MtFq
 tJePya4oR6nWSglmhzrznd6UgEisEvbAOKmUdxrttxyvOQhZbbmpc7CiXptYNLieI9M2LAK30kP
 vhuzOACorRJ58ntkqkvw=
X-Received: by 2002:a5d:64ef:0:b0:4a7:5eea:fd1b with SMTP id
 ffacd0b85a97d-4abb954dafcmr71445373f8f.49.1796132403732; 
 Tue, 01 Dec 2026 05:40:03 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66144094f8f.18.2026.12.01.05.40.02
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:40:02 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 2/2] tests/tcg/aarch64: test WFE after a failed store-exclusive
Date: Tue,  1 Dec 2026 13:39:59 +0000
Message-ID: <20261201133959.1091637-3-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201133959.1091637-1-peter.maydell@linaro.org>
References: <20261201133959.1091637-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Mehnert <frank.mehnert@gmail.com>

Add a test case for the common spin lock pattern "WFE, load-exclusive,
store-exclusive, on failure back to WFE", where the lock is released by
a plain store and without SEV.

CPU 0 executes LDAXR on the free lock, then CPU 1 takes the lock with
a plain store. The following STXR of CPU 0 must fail, and the WFE after
it must complete at once because the store of CPU 1 cleared the global
monitor of CPU 0, which generates a WFE wakeup event. The virtual
timer interrupt, 1s out, ends a WFE that misses the event, so the test
fails instead of hanging.

The test starts CPU 1 through PSCI and therefore needs two CPUs.

Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
Tested-by: Alex Bennée <alex.bennee@linaro.org>
Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Message-id: 20261126143258.1056688-3-frank.mehnert@kernkonzept.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 tests/tcg/aarch64/system/wfxt.c      | 103 ++++++++++++++++++++++++++-
 tests/tcg/aarch64/system/meson.build |   2 +-
 2 files changed, 103 insertions(+), 2 deletions(-)

diff --git a/tests/tcg/aarch64/system/wfxt.c b/tests/tcg/aarch64/system/wfxt.c
index 9d50590a684..2cec6cfbbec 100644
--- a/tests/tcg/aarch64/system/wfxt.c
+++ b/tests/tcg/aarch64/system/wfxt.c
@@ -1,5 +1,5 @@
 /*
- * WFIT/WFET timeout test
+ * WFIT/WFET timeout test, WFE wakeup after a failed store-exclusive
  *
  * Copyright (c) 2026 Google LLC
  * Author: Fuad Tabba <fuad.tabba@linux.dev>
@@ -91,6 +91,106 @@ static int test_one(const char *name, void (*wait)(uint64_t), uint64_t freq)
     return 0;
 }
 
+/*
+ * At EL2 with virtualization enabled, QEMU's PSCI implementation uses the
+ * SMC conduit.
+ */
+#define PSCI_CPU_ON 0xc4000003UL
+
+static uint64_t psci_cpu_on(uint64_t mpidr, uint64_t entry)
+{
+    register uint64_t x0 asm("x0") = PSCI_CPU_ON;
+    register uint64_t x1 asm("x1") = mpidr;
+    register uint64_t x2 asm("x2") = entry;
+    register uint64_t x3 asm("x3") = 0;
+
+    asm volatile("smc #0" : "+r" (x0) : "r" (x1), "r" (x2), "r" (x3)
+                 : "memory");
+    return x0;
+}
+
+static uint32_t lock_word;
+static uint32_t lock_step;
+
+asm(".pushsection .bss\n"
+    ".balign 16\n"
+    "secondary_stack:\n"
+    ".space 4096\n"
+    "secondary_stack_end:\n"
+    ".popsection\n"
+    ".global secondary_entry\n"
+    "secondary_entry:\n"
+    "adrp x0, secondary_stack_end\n"
+    "add x0, x0, :lo12:secondary_stack_end\n"
+    "mov sp, x0\n"
+    "b secondary_main\n");
+
+/* CPU 1 takes the lock while CPU 0 is between LDAXR and STXR. */
+static void __attribute__((used)) secondary_main(void)
+{
+    while (__atomic_load_n(&lock_step, __ATOMIC_ACQUIRE) != 1) {
+    }
+    __atomic_store_n(&lock_word, 1, __ATOMIC_RELAXED);
+    __atomic_store_n(&lock_step, 2, __ATOMIC_RELEASE);
+
+    for (;;) {
+        asm volatile("wfi");
+    }
+}
+
+/*
+ * Spin lock pattern: "LDAXR, STXR, on failure WFE" with a lock released
+ * by a plain store and without SEV. The store-exclusive fails because
+ * another CPU took the lock. That store cleared the global monitor of
+ * this CPU, which generates a WFE wakeup event, so the following WFE
+ * must complete at once.
+ */
+static int test_wfe_lock(uint64_t freq)
+{
+    uint64_t entry, now, elapsed;
+    uint32_t val, status;
+
+    asm("adrp %0, secondary_entry\n"
+        "add %0, %0, :lo12:secondary_entry" : "=r" (entry));
+    if (psci_cpu_on(1, entry) != 0) {
+        ml_printf("FAIL: cannot start CPU 1\n");
+        return 1;
+    }
+
+    /* Clear the event register */
+    asm volatile("sevl; wfe");
+
+    asm volatile("ldaxr %w0, [%1]" : "=r" (val) : "r" (&lock_word)
+                 : "memory");
+    __atomic_store_n(&lock_step, 1, __ATOMIC_RELEASE);
+    while (__atomic_load_n(&lock_step, __ATOMIC_ACQUIRE) != 2) {
+    }
+    asm volatile("stxr %w0, %w2, [%1]" : "=&r" (status)
+                 : "r" (&lock_word), "r" (1) : "memory");
+
+    if (val != 0 || status == 0) {
+        ml_printf("FAIL: store-exclusive succeeded on a taken lock\n");
+        return 1;
+    }
+
+    /* The virtual timer interrupt, 1s out, wakes the CPU if WFE sleeps */
+    now = read_sysreg(cntvct_el0);
+    write_sysreg(cntv_cval_el0, now + freq);
+    write_sysreg(cntv_ctl_el0, 1);
+
+    asm volatile("wfe");
+
+    elapsed = read_sysreg(cntvct_el0) - now;
+    write_sysreg(cntv_ctl_el0, 0);
+
+    ml_printf("wfe after failed stxr: woke after %ld ticks\n", elapsed);
+    if (elapsed > freq / 2) {
+        ml_printf("FAIL: wfe missed the event of the failed stxr\n");
+        return 1;
+    }
+    return 0;
+}
+
 int main(void)
 {
     uint64_t freq;
@@ -113,6 +213,7 @@ int main(void)
 
     ret = test_one("wfit", wfit, freq);
     ret |= test_one("wfet", wfet, freq);
+    ret |= test_wfe_lock(freq);
 
     return ret;
 }
diff --git a/tests/tcg/aarch64/system/meson.build b/tests/tcg/aarch64/system/meson.build
index 8710ebfdad3..a3cc77c1a0d 100644
--- a/tests/tcg/aarch64/system/meson.build
+++ b/tests/tcg/aarch64/system/meson.build
@@ -75,7 +75,7 @@ tests += {
   'wfxt.c': {
     'cflags': cflags,
     'qemu_args': ['-M', 'virt,virtualization=on,gic-version=2',
-                  '-cpu', 'max', '-smp', '1',
+                  '-cpu', 'max', '-smp', '2',
                   '-semihosting-config', 'enable=on,arg=2',
                   qemu_base_args]
   },
-- 
2.43.0


