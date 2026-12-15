Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E089606A324
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=frida-re.20260707.gappssmtp.com header.i=@frida-re.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uNd0eGLF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTAC-00070K-VH; Tue, 15 Dec 2026 09:05:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT6D-0005Ve-Rj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:52 -0500
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT6A-00059g-Iq
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:48 -0500
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-3b00573377eso6291591fa.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=frida-re.20260707.gappssmtp.com; s=20260707; t=1797343305; x=1797948105;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a9mz15YZ1FxGUY+TviVWxi/cpEfHrNm6KSfb7Kddsg8=;
 b=uNd0eGLFqv1z8c+Yr+OrNiAvnSuSzku2Pq/FWyBeTPVDTxXG7/Ckd5/qee3cE4pME/
 6a2gqAMO6ZpIAlBidnog819itH+aPSPoOtrHww4VTxmmZVG/dYs1vsYOzynWuG1sKwJw
 7FpUTw04rhEVR/QwJ3y0nP4Z0aEao99DQsEtaAZdOx8Er7+0jq2DoakQ19bVuxiH/se5
 xa/U5z246x+XJn9BxLkL1E9bxSvsrSIYg10z8lFLz9EDdu2vKe6b0QbWo8QasHYTkuk3
 obB0Jw957DQEUSadERKYniSw40vwvinjoaz0o6SpbTYbwgzugUo/xDGWLjv2kC+60gVp
 fM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343305; x=1797948105;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a9mz15YZ1FxGUY+TviVWxi/cpEfHrNm6KSfb7Kddsg8=;
 b=QTG4E8XhNwuPGCSXKF4knSk90w9Q5zujRbDnfNqhfz5lsq3rKYmzFdVuHPAVZKLSJU
 mLER0761QoZeRkdSg1SvI+PUjBjzwwPI+MhskSIb24nSxKek1gU1OBfrZRMsO5K5fHYY
 o6m1FeyTtXJc+VGylpyDw3QSTxh3z4hTsE6+BIwT72lXFQYnCYj0DDLQirgCT7kfMi0D
 x2ZcHOO7lsdDbQmdZeXUkhmFicNl4AUFVf60ucYZMduZUEoBkAEfSc16NU3Gt2iZKdUO
 zwBTKKjnvh1Q9hyuuoawalJ2JWWvqgbtxc6uSojMHfhxqMXEOc9sismWo5Eb2DbqL8jz
 BjTw==
X-Gm-Message-State: AB4q+uFb5R/tCxQ24UEMbQMTe2Vc7Kj0cnxZfknPwwCtqyi0EUgLRKtZ
 1dN78iAg17tQRuSdDJu70aFhCuqDpwNp44ISi6Ubd0X/kRvFoqfPwQlVsVTCuC0pcaqSKP4rFal
 /Uup9iGUwaA==
X-Gm-Gg: AZFdTZc4PnJVuokLGty208EACF2QPuX7vH4JXrcFCbTBUGFckDD8pw+rI2pjvCKoeod
 PdOBEJj2Xzwt+r+Sd+jVMAQ6RjUawTPUGv4iUborQQKKuPcE2pipybI3j18Ln/yqgUnvxLccVj0
 CPHM+1lbSA1xDqM9iVWgG5HOpJTO9v9cO9ZqWy8a3ZyxevtZkE+lqsesv6HJCHQJ3u7y55ZRmnC
 7WTXNan06bexP5PGVe8ti3AQW1ronbyKJF7zDSUiix8oIqCO4F5o1wgoBQjM+zcgB8np+Lv2gVs
 4KKKz0JkRIHNUPEIsvl3z3AsH/lE+MwcEfWpc/fc7Ki/xLEVMm965hUEl6wVLnuvVZgu4IwIQ8H
 KdJ0C9Iyu9LOJn8q0oPWtEi9r+D7p2vbKiAzeRnKIkgmOpprZ1In7GuM27ekafVyJz+OkjgZ5Q7
 F9JSD2MgSkib07fnmj1HllPEgzF//HTKuSk05uqwCqh/YHS7p1SOadK7EW30zE/hdCcHEjsxaXa
 KbawD7/c4nybyIqevW9wMIRK4fCCyWhp0DwjH/Hr+O0OX/qzVNJTT7rvl5aGhmE4NMLNGsVPHGO
 zEOV9NDPjTnQef9oxMOFzR67zoFsCETvuEigUL/W5YmtNdt6F1xU68KYYPJt+PyPOhAhRnw=
X-Received: by 2002:a05:651c:893:b0:3b0:3707:1035 with SMTP id
 38308e7fff4ca-3b87631028fmr8293791fa.19.1797343302231; 
 Tue, 15 Dec 2026 06:01:42 -0800 (PST)
Received: from localhost.localdomain ([81.166.38.67])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b8d757b84csm4323611fa.1.2026.12.15.06.01.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:01:41 -0800 (PST)
From: =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 4/5] accel/tcg: Invalidate TBs again once a store to a code
 page is done
Date: Tue, 15 Dec 2026 15:00:55 +0100
Message-ID: <20261215140056.23902-5-oleavr@frida.re>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215140056.23902-1-oleavr@frida.re>
References: <20261215140056.23902-1-oleavr@frida.re>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=2a00:1450:4864:20::22f;
 envelope-from=oleavr@frida.re; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Dec 2026 09:05:47 -0500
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

notdirty_write() invalidates the TBs of a page before the store that hit
it is performed.  Another vCPU may retranslate the page from its old
contents in between, and as the page is protected again by then, the
stale TB is never invalidated.  The vCPU running it keeps executing the
old code indefinitely, as seen with one vCPU patching an instruction
that another one is running in a loop.

Queue the written range and invalidate it once more after the store.
Since the store may be made by a helper through a host pointer, it is
only known to be complete once the vCPU leaves the current TB, so
request an exit and process the queue then.  Translation holds the page
lock until its TB is linked, so this either removes the TB or makes the
translator read the new contents.

Signed-off-by: Ole André Vadla Ravnås <oleavr@frida.re>
---
 accel/tcg/cpu-exec.c        |  7 ++++
 accel/tcg/cputlb.c          | 68 +++++++++++++++++++++++++++++++++++++
 accel/tcg/internal-common.h |  9 +++++
 include/hw/core/cpu.h       |  8 +++++
 4 files changed, 92 insertions(+)

diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 4497701..3c60b45 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -787,6 +787,10 @@ static inline bool icount_exit_request(CPUState *cpu)
 static inline bool cpu_handle_interrupt(CPUState *cpu,
                                         TranslationBlock **last_tb)
 {
+#ifndef CONFIG_USER_ONLY
+    tlb_recheck_code_writes(cpu);
+#endif
+
     /*
      * If we have requested custom cflags with CF_NOIRQ we should
      * skip checking here. Any pending interrupts will get picked up
@@ -1056,6 +1060,9 @@ int cpu_exec(CPUState *cpu)
 
     excp = cpu_exec_setjmp(cpu, &sc);
 
+#ifndef CONFIG_USER_ONLY
+    tlb_recheck_code_writes(cpu);
+#endif
     cpu_exec_exit(cpu);
     return excp;
 }
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 7513f7c..20774e6 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1313,6 +1313,73 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
     return false;
 }
 
+static void tlb_recheck_code_write(CPUState *cpu, unsigned i)
+{
+    CPUTLBCommon *c = &cpu->neg.tlb.c;
+
+    tb_invalidate_phys_range_fast(cpu, c->smc_recheck_start[i],
+                                  c->smc_recheck_last[i] -
+                                  c->smc_recheck_start[i] + 1, 0);
+}
+
+void tlb_recheck_code_writes(CPUState *cpu)
+{
+    CPUTLBCommon *c = &cpu->neg.tlb.c;
+    unsigned i;
+
+    for (i = 0; i < c->smc_recheck_count; i++) {
+        tlb_recheck_code_write(cpu, i);
+    }
+    c->smc_recheck_count = 0;
+}
+
+/*
+ * The TBs of a clean page are invalidated before the store that hit it is
+ * performed, and another vCPU may retranslate the old contents in between.
+ * Translation holds the page lock until its TB is linked, so invalidating
+ * once more after the store either removes such a TB or makes the
+ * translator see the new contents.
+ *
+ * Stores reach here from the load/store helpers, the atomic helpers and
+ * from target helpers that probe pages and then write through a host
+ * pointer, so the store is only known to be complete once this vCPU leaves
+ * the current TB.  Queue the range, one entry per page, and make the vCPU
+ * leave its TB chain so that the queue is processed promptly.  A helper
+ * that probes more pages than the queue holds before writing to them is
+ * not expected; should it happen, the oldest entry is rechecked early.
+ */
+static void tlb_queue_code_write_recheck(CPUState *cpu, ram_addr_t ram_addr,
+                                         unsigned size)
+{
+    CPUTLBCommon *c = &cpu->neg.tlb.c;
+    const unsigned capacity = ARRAY_SIZE(c->smc_recheck_start);
+    ram_addr_t last = ram_addr + size - 1;
+    unsigned i;
+
+    for (i = 0; i < c->smc_recheck_count; i++) {
+        if (((c->smc_recheck_start[i] ^ ram_addr) & TARGET_PAGE_MASK) == 0) {
+            c->smc_recheck_start[i] = MIN(c->smc_recheck_start[i], ram_addr);
+            c->smc_recheck_last[i] = MAX(c->smc_recheck_last[i], last);
+            return;
+        }
+    }
+
+    if (c->smc_recheck_count == capacity) {
+        tlb_recheck_code_write(cpu, 0);
+        memmove(&c->smc_recheck_start[0], &c->smc_recheck_start[1],
+                (capacity - 1) * sizeof(c->smc_recheck_start[0]));
+        memmove(&c->smc_recheck_last[0], &c->smc_recheck_last[1],
+                (capacity - 1) * sizeof(c->smc_recheck_last[0]));
+        c->smc_recheck_count--;
+    }
+
+    i = c->smc_recheck_count++;
+    c->smc_recheck_start[i] = ram_addr;
+    c->smc_recheck_last[i] = last;
+
+    qatomic_set(&cpu->neg.icount_decr.u16.high, -1);
+}
+
 static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
                            CPUTLBEntryFull *full, uintptr_t retaddr)
 {
@@ -1323,6 +1390,7 @@ static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
     if (!physical_memory_get_dirty_flag(ram_addr, DIRTY_MEMORY_CODE)) {
         tb_invalidate_phys_range_fast(cpu, ram_addr, size, retaddr);
     }
+    tlb_queue_code_write_recheck(cpu, ram_addr, size);
 
     /*
      * Set both VGA and migration bits for simplicity and to remove
diff --git a/accel/tcg/internal-common.h b/accel/tcg/internal-common.h
index 853d1b5..3879ff4 100644
--- a/accel/tcg/internal-common.h
+++ b/accel/tcg/internal-common.h
@@ -66,6 +66,15 @@ void tlb_init(CPUState *cpu);
  */
 void tlb_destroy(CPUState *cpu);
 
+/**
+ * tlb_recheck_code_writes - invalidate TBs again after code writes
+ * @cpu: CPU whose completed writes to clean pages should be rechecked
+ *
+ * Another vCPU may have retranslated a page between notdirty_write()
+ * and the store that followed it.  Call once those stores are done.
+ */
+void tlb_recheck_code_writes(CPUState *cpu);
+
 bool tcg_exec_realizefn(CPUState *cpu, Error **errp);
 void tcg_exec_unrealizefn(CPUState *cpu);
 
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 5b7c330..fd2ad00 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -326,6 +326,14 @@ typedef struct CPUTLBCommon {
     size_t full_flush_count;
     size_t part_flush_count;
     size_t elide_flush_count;
+    /*
+     * Ranges of clean pages written since their TBs were invalidated by
+     * notdirty_write(), which runs before the store.  They are invalidated
+     * again once the store is known to be complete.  Owned by the vCPU.
+     */
+    uint64_t smc_recheck_start[8];
+    uint64_t smc_recheck_last[8];
+    unsigned smc_recheck_count;
 } CPUTLBCommon;
 
 /*
-- 
2.56.0


