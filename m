Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7607606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=frida-re.20260707.gappssmtp.com header.i=@frida-re.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gNa+yuDz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTAE-00070k-4L; Tue, 15 Dec 2026 09:05:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT68-0005VC-Rj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:47 -0500
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT65-0004iV-LK
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:43 -0500
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3b2069b8551so7698021fa.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=frida-re.20260707.gappssmtp.com; s=20260707; t=1797343300; x=1797948100;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9oOm28ZkrrTS3E31bkMRJcfUdnt00f2vlHcENBUkUpc=;
 b=gNa+yuDzcZRNr21VTHhunFAwm8QbDO5CD/BRHwGZaQRh1DGzW+NhNcAIGTVtvWHt8b
 Mjoqc3Ss5f6o87KY+jIbN3Oh5y6eikUjwj98B3qj4RyB+E+MT25IdUv7sdjbr9FSiRnV
 z9oDxaklOaI1LQY905ihL4rfxRKkZ+kxoa4kWhy+UQ/SxYtZPxV4KeiKXTcDw+HfgyRI
 FBrVQDt8xpemuWWglyOv+OHxxmpPb8FZYkJy9G8IPI3MM2w3dguTsIwWtm57o/O5wmHC
 P1tEf5oNZqgoBZMhdmPtVj/RSM+mHFa77QJHPYQBbMU7d4PhJxY5nLGFFsk1m56PZM8e
 U8tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343300; x=1797948100;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9oOm28ZkrrTS3E31bkMRJcfUdnt00f2vlHcENBUkUpc=;
 b=Yf61GzOxPU8IlFbMgJydPYP2zzp2QdMbK1Kl/PQpbpmx+2KudEQkhXrvrNAkebdHXA
 TnRi4v1ufaB8jTWNbww1S2EJ2Tz2uiSJJ1BItMQGXVs9amrU45CJlKaxnZqR1qNttCLL
 B4pVZptEuKa5MHM0XCJou+qVyZIrn+1NdTmv7uhgtqE4vAPeGWltoLkycE3GaoiXDgUX
 N7iES5AmQnWF3rB7KDM34O0UKzZGJ0Z4oupnaL/EojiiMlZ4+5K5u9c5WC6WOKGXC3UH
 zyxRKwpaCaGuMD7dbFbU1/CFpicmiTM46kXEuPmnIFS5RxZr+vQW7Ow868ComYPCJM8j
 y5Zg==
X-Gm-Message-State: AB4q+uHnLQwlTV2HqwAwYKReGEQPtduq7DLAuM4fN//HIYxIUMSIlUth
 SwkaVLrPfBo8ay8LUhIFs2NPRhSEYUPGfr/Qlu2+h8TJy8Z2am2+WIetMGKqHLMrRY71UnYa5bK
 TrXXIr4geTA==
X-Gm-Gg: AZFdTZca8yCITl/WP3yfvB6STAf1ocsoeks386C+yBef3hN9V1ROHzGIEra8Q3zlP+0
 chquw+eDPfzGA93Hl+TjOl0uK6l5UbdxQ7t5o5fNpjWcy3kKGC6AKGouyBPOw5OCwrsCl2R+y/1
 Fx7cGDX/FFkn26Jgw/H3dSg48ktTe0q482xqyUHEFJe4jjnTCK2wrfsOv/4kzhGW4l8dkJm+PRE
 4osJko1NGQM5wYZInQ3+m4TEHfNdJrzTvql2/bHoZjburnLWZ901+3ouBYxGVOunyBhGP9k7UfT
 o2FN99mbZCGyMKkICRR+HQrW9jzTFbQF9hV+tJTiuz5H9wIT8c3xmyU9vOv2+ChnRhnZwFDx+GK
 WBIPkcEf7GW182nb+voFYHjlO1CS4gABHDfPt+xc6vDuyWHPltmIDXBfeJY3eXscYyqCNwRreoK
 ERZV7ch0EjrCYh4JinUGKFEFBHx2UY0WZtrsiKIEvIhziwou57gCkixQ8gotVp29mTRUpVadHdB
 CGSQkfU97A5EAJPoFBBETrZBFYxcHSkNoCLrltF06mGwI/4CUqXp3jWUDqLHFA4rMc3sFgv6WdA
 qkHnFfEAIPU6XX1rZqKHv4Ybqy03JK6SrAMZUeZF46TItfxXar88wC1Hx3r3YzRB9xPB7+4=
X-Received: by 2002:a2e:a987:0:b0:3b0:4024:ee9e with SMTP id
 38308e7fff4ca-3b87504eecdmr8655731fa.19.1797343299392; 
 Tue, 15 Dec 2026 06:01:39 -0800 (PST)
Received: from localhost.localdomain ([81.166.38.67])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b8d757b84csm4323611fa.1.2026.12.15.06.01.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:01:38 -0800 (PST)
From: =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 1/5] accel/tcg: Test for clean pages under the TLB lock on fill
Date: Tue, 15 Dec 2026 15:00:52 +0100
Message-ID: <20261215140056.23902-2-oleavr@frida.re>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215140056.23902-1-oleavr@frida.re>
References: <20261215140056.23902-1-oleavr@frida.re>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=2a00:1450:4864:20::22a;
 envelope-from=oleavr@frida.re; helo=mail-lj1-x22a.google.com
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

tlb_set_page_full() decides whether a writable RAM page needs
TLB_NOTDIRTY before taking the TLB lock.  If another vCPU translates
code from the page in between, tlb_protect_code() clears the dirty flag
and flags existing entries before ours is installed, so the new entry
lets stores to the code page through without invalidating its TBs.

Do the test under the lock.  tlb_protect_code() clears the flag before
taking the lock to flag entries, so either the test sees the page clean
or the entry is installed by the time it is flagged.

Signed-off-by: Ole André Vadla Ravnås <oleavr@frida.re>
---
 accel/tcg/cputlb.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d79eae5..de56e05 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -999,7 +999,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     hwaddr iotlb, xlat, sz, paddr_page;
     vaddr addr_page;
     int asidx, wp_flags, prot;
-    bool is_ram, is_romd;
+    bool is_ram, is_romd, may_be_clean = false;
 
     assert_cpu_is_self_or_stopped(cpu);
 
@@ -1046,8 +1046,8 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
         if (prot & PAGE_WRITE) {
             if (section->readonly) {
                 write_flags |= TLB_DISCARD_WRITE;
-            } else if (physical_memory_is_clean(iotlb)) {
-                write_flags |= TLB_NOTDIRTY;
+            } else {
+                may_be_clean = true;
             }
         }
     } else {
@@ -1079,6 +1079,15 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
      */
     qemu_spin_lock(&tlb->c.lock);
 
+    /*
+     * tlb_protect_code() clears the dirty flag before it takes our lock to
+     * flag existing entries, so test it under the lock: either we see the
+     * page clean, or the entry is in place by the time it is flagged.
+     */
+    if (may_be_clean && physical_memory_is_clean(iotlb)) {
+        write_flags |= TLB_NOTDIRTY;
+    }
+
     /* Note that the tlb is no longer clean.  */
     tlb->c.dirty |= 1 << mmu_idx;
 
-- 
2.56.0


