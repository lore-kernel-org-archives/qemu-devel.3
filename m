Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FDD606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=frida-re.20260707.gappssmtp.com header.i=@frida-re.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mu+RLBv1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTAI-00071v-Qm; Tue, 15 Dec 2026 09:06:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT6A-0005VJ-R8
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:48 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT66-0004le-6Y
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:45 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so8276891fa.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=frida-re.20260707.gappssmtp.com; s=20260707; t=1797343300; x=1797948100;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O0z2gh5vu8fLcY92M9/s/kCUbwnkUT+K/dkKigkMjVs=;
 b=Mu+RLBv1UGDs5WkrJDjbcau+vpWOBUtcA3kY1rmBlSqgqtf+JdabyIbx+4L5eyLIwI
 Xv4+9xHjQNMrsBpqEPEQT/EQYtmqGZ25TT+e2NuwQ3yHHCs9MZtuRz9El6l++p6XT2m3
 gijDG64hjCvRmdhYMd8xing1D4rHY8SogjZ04o7N8Tq7v5Cv+hDFRO+3YVGtCH6vXrxw
 pFwznUkSN0JhMZTDI+thPek74xB7e9fitYgR8+sbgrcizPLWtEZH6zLBxrXrGqhmWNdV
 HTqIi75rCIz3ypyUboI2XVz7dranAOXvsXsRJ+wBtOcg8PJLNVezWWv0EYirZ8qhHMXV
 8Urw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343300; x=1797948100;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O0z2gh5vu8fLcY92M9/s/kCUbwnkUT+K/dkKigkMjVs=;
 b=PRr61g2ikp4llB0pMyF5/5ymtXgc93fnMZiQZIPEXbyNg+OA5p9OItMn/KtSUj/Uk+
 npV/C/6ZTnlrtogs4RyTaPL5h8lJHQ6OYWcGbN2M9kbCTSkvN6Fm7cbYCIXKtlVb/Q9O
 wfFnL7vaxqrMq7v+2O1sd1s1yY5xF09BjFOKYjOUlMIGTBnE+fAdEuGSc6uXdcTKEWD3
 +TsUKQmCzmTaXUlR3V2gwc26Huzv7V4nMcDI1lYubEvqV5zGxQtqGD4fkTj7VLIxr8dH
 pirdcMl5oeDZCp3goSPGFwcx8ohUqGQrVDeVgM4xjWIJIYIPna6ry3xrbrKah7CP06/3
 qRlA==
X-Gm-Message-State: AB4q+uFUpk4ZXEQzhzcPjY+yqcn8L36W6Nz9D4NZKUVHVjWS8xbpAEE9
 AGnCJvabSX1VWfxIqJeelFl4oL7+SWv/kYMMALBQoCWxd+gLN+O8BHJJH7UybEPvtjq1LFuB/eZ
 sPF5tl65ZUA==
X-Gm-Gg: AZFdTZeB33oWQL6WtWd66eMTewnTQUqf2jBwGZQtD5CZ4dgaMCHwlMZofNvnYvNva0t
 uTjXvHyb2ufCCpaaQQkAFk3/FzrvIkkjpv9G41OPKqE1TrwCjhfbPRxZhD7v/Tbi6e+tpk010eG
 SJsOgN0AVhlE8PdrAak/w7QRRG9fXMyz3xuKDDdgpzFmOUrGa7rvGYnUihJOcRgqSWwxUIxZ+F7
 vGNmPeQrga9+GgZKBlIh1dB7Pgpq4caOw1JcfcilLvVwPWcxbqYe+WE9n7ixClMZ2WBkxRRXnqV
 IykH6hkTS3JVLW2bkR8qgymuXiv2vpFI8+LBgMxLvM2LDiAqcC9KeERg4XIZ9zgUc6f1sBsrn/S
 r5YzYfKcGrUwiLB1NEMnCP+amseVOJHa8cLhOfdKj7LQ5D0F97e0iLtU1yE79ykmMD0g4CzZRGf
 /e7o7MFT21mieWSTHa2FbMrZ2uBRiWu6vWCWZ6vKPbOrfihIM/EZca4eYlFQxMyneBPkfTixbxc
 b04aZ0FqeSNTN+bUzybV8lWEhCDClnaANRF+yuWkpAN35t3acnMIa68vodxtRT6C82QqzrC/jQd
 XEOSkfWG1aK8fJAnPf5rj7uHCN9oXEfI0b4o1yv6lnXe5Umhn6bYuTwwHfHwllCE9Nsz4no=
X-Received: by 2002:a2e:bea2:0:b0:3b0:205e:f42c with SMTP id
 38308e7fff4ca-3b87454aebemr8106481fa.5.1797343300316; 
 Tue, 15 Dec 2026 06:01:40 -0800 (PST)
Received: from localhost.localdomain ([81.166.38.67])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b8d757b84csm4323611fa.1.2026.12.15.06.01.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:01:39 -0800 (PST)
From: =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 2/5] accel/tcg: Recheck for clean pages under the TLB lock in
 notdirty_write
Date: Tue, 15 Dec 2026 15:00:53 +0100
Message-ID: <20261215140056.23902-3-oleavr@frida.re>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215140056.23902-1-oleavr@frida.re>
References: <20261215140056.23902-1-oleavr@frida.re>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=2a00:1450:4864:20::22b;
 envelope-from=oleavr@frida.re; helo=mail-lj1-x22b.google.com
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

notdirty_write() drops TLB_NOTDIRTY from the writer's entry if the page
was dirty when it checked.  If another vCPU translated code from the
page since then, its tlb_protect_code() has already flagged the entry,
and dropping the flag lets later stores bypass invalidation.

Test the page again under the TLB lock before dropping the flag.

Signed-off-by: Ole André Vadla Ravnås <oleavr@frida.re>
---
 accel/tcg/cputlb.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index de56e05..7513f7c 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -916,7 +916,7 @@ static inline void tlb_set_dirty1_locked(CPUTLBEntry *tlb_entry,
 
 /* update the TLB corresponding to virtual page vaddr
    so that it is no longer dirty */
-static void tlb_set_dirty(CPUState *cpu, vaddr addr)
+static void tlb_set_dirty(CPUState *cpu, vaddr addr, ram_addr_t ram_addr)
 {
     int mmu_idx;
 
@@ -924,6 +924,15 @@ static void tlb_set_dirty(CPUState *cpu, vaddr addr)
 
     addr &= TARGET_PAGE_MASK;
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
+    /*
+     * Another vCPU may have translated code in the page since the caller
+     * found it dirty.  tlb_protect_code() clears the dirty flag before it
+     * takes our lock, so testing again under the lock cannot miss that.
+     */
+    if (physical_memory_is_clean(ram_addr)) {
+        qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+        return;
+    }
     for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
         tlb_set_dirty1_locked(tlb_entry(cpu, mmu_idx, addr), addr);
     }
@@ -1324,7 +1333,7 @@ static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
     /* We remove the notdirty callback only if the code has been flushed. */
     if (!physical_memory_is_clean(ram_addr)) {
         trace_memory_notdirty_set_dirty(mem_vaddr);
-        tlb_set_dirty(cpu, mem_vaddr);
+        tlb_set_dirty(cpu, mem_vaddr, ram_addr);
     }
 }
 
-- 
2.56.0


