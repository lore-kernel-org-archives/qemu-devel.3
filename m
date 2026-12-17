Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F197606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kuERFpmE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKne-0003ux-GY; Thu, 17 Dec 2026 18:22:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnc-0003t9-Fl
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:12 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnX-0008Hm-PZ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:12 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so9370235e9.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549726; x=1798154526; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=d/QRFhUcz4RnIhL+r/wjEBvW9u1hwf6/RqjY++VLmQM=;
 b=kuERFpmEOIK/dtcb4Edlrbb+wMyM3jcoM4OkPNiTu/TraCzfBE3oFzBel6u6xBNOp3
 Ffq97cYsR5XG4euDRPhkE1RfnUjIw8j6rPs96fjtfvBo1QufytZdoaUAjDmjVOD7jEdq
 ZO/R8nnnlzrl7Uf9OI0RC38AjAkp/xPOyv6iSwLYLwvkH/qxjd1rOLWqoK95rE4Ch7LI
 KDhJ0nZ+/hUNRdTQ+lg9vxh3cYOpYy4MM2n2W8CjXA8GizubtBsdNAappRikowmbSmip
 a3EOjV0XGZVm0lEnCz0k5J4zPyil07GmlCBgEgzco+VFI8mLcr4ur5v7XkRhCD9VSZfa
 KXig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549726; x=1798154526;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d/QRFhUcz4RnIhL+r/wjEBvW9u1hwf6/RqjY++VLmQM=;
 b=jCfZq3pNw3rZmGYuE1djcR4S3pEI8ygJMCY9uROMIlhyYPUw2U5axRFAR6opapbBuC
 vqZCfplbKPrvFSWC/n1GXHPhVw5cTATmMzMLO0tvhJnOfzN7LORVGd+joSLC5jm202vu
 cz2E3b/P0om1Pwtcmo2kr5WIECN7UNJLfSvJvCRL+3fKUN6cWBEGspfYSdbFhzjPc+wq
 n59tHrZptETPsCpPcgwEiNxDH317IYDtYJVXIpotWjB0+mt4IRgag8tBfj/MuzmcnsyU
 lL7h1/4Xy8Zzyx8H4tCCD42J8B1lHgiW+ZA71Z+I012MMXBAB+bL2PxhSbu4EH9no4Na
 FPjA==
X-Gm-Message-State: AB4q+uEByO8qv/bvPKaVSE+IIfE4SMn3nm9iUOEg0EITAs70EZ76/c7+
 Fv62JtNMXSiTuCewJWW5LCg2Clj+nvmFT+T4Yi9t6rsFq6B9F9oFWPDiUpebVQwQvuM=
X-Gm-Gg: AZFdTZeH/SVgPeLbnwEU5OE13vGlrfB4T4Emlmv9Zwg47ojG9ICHaVqHLOBMgqbZleV
 rnvBlQqbFMePxrGP8wPBgFOcxrFt+pSeCFJByvlIcsnjS+eFX7md0y4hBmmmCVQdGYe5unXjCIr
 5TnlMa8f6mrgnogRMYDzYY055b2+v7UgEcZmamemJlYubfOZMFPrLgVlVu7uhPxcPV+kIUfmoJv
 2aKT+2R5kPcR6qiyDVVVlW04Xvvqt2taLVtL8JkqOXVkTBPfEehQVNv5V5nfRHheYKlEXOqbb5Y
 5h7pl79x16SpuHBuSnXOwmfbqV10/ecEGUY3WU81Kdy5222CxAiyaWFmFMp9QPK8k5r/yBoqRH9
 XBA2KYnE0eZAVLHeYNnbS5M3kP37y6t+MmRjNItq8GzkFWhEV9A1yCpVrhpT//AdoMsxDhqNzbv
 DIFCoWIrlz1jHkKOY5IX0eajtkOXXxkj1CKs85Z/hzhcEmekhj8JPUl0GxQeOhD2ku/I4b+RY1U
 eHME7nm9haERgdMcsgi4JmmAHQo4p6QEfn4uyOG8VE8CBsvIV+w1y8IoSd6YH2HsbHRGJ6E0/Dr
 vpmXuipWAe1v+fj5al+4+jqObkji6OS9+y4KiT8SMykLjh7NFJ0tzqTqY2e0HCPk+cJ8PfE=
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5585 with SMTP id
 5b1f17b1804b1-4bd9e0b0e20mr54854555e9.6.1797549725639; 
 Thu, 17 Dec 2026 15:22:05 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3704aaasm23768295e9.1.2026.12.17.15.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:04 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EFA905F9F8;
 Thu, 17 Dec 2026 23:22:03 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 4/9] accel/tcg: match WP/notdirty_write order in
 atomic_mmu_lookup
Date: Thu, 17 Dec 2026 23:21:57 +0000
Message-ID: <20261217232203.679653-5-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under the new store_guard regime we could end up trying to lock pages
twice via tb_check_watchpoint()->tb_phys_invalidate() which would
assert. By dealing with the watchpoint first (which matches the
behaviour of probe_access) they can be released again before we go
through the SMC check.

This still leaves the cross-page mmu_lookup potentially causing the
same issue due to processing both checks in page order.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 accel/tcg/cputlb.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d79eae58df8..a9823b21216 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1837,10 +1837,6 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 
     hostaddr = (void *)((uintptr_t)addr + tlbe->addend);
 
-    if (unlikely(tlb_addr & TLB_NOTDIRTY)) {
-        notdirty_write(cpu, addr, size, full, retaddr);
-    }
-
     if (unlikely(tlb_addr & TLB_WATCHPOINT)) {
         int wp_flags = 0;
 
@@ -1854,6 +1850,10 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
                              full->attrs, wp_flags, retaddr);
     }
 
+    if (unlikely(tlb_addr & TLB_NOTDIRTY)) {
+        notdirty_write(cpu, addr, size, full, retaddr);
+    }
+
     return hostaddr;
 
  stop_the_world:
-- 
2.47.3


