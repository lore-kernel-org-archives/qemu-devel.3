Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7688B606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UQ2rMVVx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHq-0007Sz-4A; Fri, 11 Dec 2026 18:44:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGA-0004L3-Oz
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:51 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG9-0006qH-4V
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:42 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so1114647b3a.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032560; x=1797637360; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WjZDtShYASq9s9KeL6yvDYy2EKUjq/BXCuG0wLtf1gA=;
 b=UQ2rMVVx4owDZE5w7dI7i+H8VSuy6m+YpHiK5IfROsMwZPts1Z+bHPf1FnsrW9sEeA
 Ecz9OxoNRZbXgdXlcH3f+WYyQyV9mDj0BG3nmvquz6IRODzc7yyWshJU2R8O4x1d5r2i
 Y861ElJ3PVpLvvXWCDNSWnfH/9SrfXBV4jZjz81trnol+ez73cLIZZWj82xswkPgssjQ
 lKmUlzyBsqbCXspGAU9iOpHE7B5sVtwYpd/5EVQ78619uVp/YcQ75F8dXOskRFzzKib9
 VD7ffhiStjuSOLfc1a6fLPuJbU71ELaBGAQT4OQNiil0exF3RQIojduqXBAP5JG9RZ6T
 c7cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032560; x=1797637360;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WjZDtShYASq9s9KeL6yvDYy2EKUjq/BXCuG0wLtf1gA=;
 b=UBqL4QdAxrsN3KsjqyMs66GO2PFfZ3AzIQgRyru3R3M+qpTNjqLzsnFCI7iNEUNZLl
 UdBdyTZINRJThEqgH6K8cssNTEIkNzqAguLvpPVH+I1lwPt+1M4WWaleun+b7Z6quJvX
 YzfMQcOkGKNMJXb2erEFpiV6x+22gRMNAZ1RSeveaVGHC8ulafpkcQBGaqt5ijOZol5w
 XP0/WKOZbKNJcQurdMDqmZtdl8w6RUNtFDhfpqnxrvlvfNGzEtGJJ1KXCcXM3W9DRCLo
 cXPtHPQHo1vGegthZS0lQgAv9+E2armQ9UvAGyL58gIOz1qGWpbqR2cA3npLrF/Z66sM
 57CQ==
X-Gm-Message-State: AB4q+uE0GVh0qIiJbF0iFwL4xmHk8ZMcqFyhvs4x+ZDHwyVNMOaql0Dz
 iQM6lRM6CX1FxWnmDkyUuawsBvTdhvBTXzbwq0bP/UzqA/9NuuNRjhLOh1HVurZ6hTvIczI74w8
 AJVT5
X-Gm-Gg: AZFdTZevXUeOH28u3zLprgkhHR1fiZxzuQd2XYKvOAera47RGjwX9U2apqA3cMNuihM
 32qv4c80KdIz5qLymVIwYBUKBJSU9ZXZBVVj6KLzrwdM7pB6srPEoTKlZssVIMFUgah92JDhfVq
 7A7gK/snuy5kjdQ9IGtW1Gi1YOOQv/2g/lZppPbycdSiTC4IQOB7qiyBgxvvZBXNyEcjM5JVKku
 GTlm+ATuaKGJHmq3MMyqrLwUh6IAnv1c23iwcU+uJry6MWB/XxY4NkNjz23peGwIQ/oHD4OFNMD
 GAkHJybSy0xG2R+JfNF4FRgLAPXtUCTYnL6DNID9jGEp95hFYLPDD8+8bae0ZH8joytNq+S7BTC
 rUAakvJKtQwbnYeuJxXbYGD6ainTxZSc+vjVqSnx1U5a2qscxQ4bDTzxXGxwul98im07xRHLEqb
 Yy/ScgO2BZNNAaN7lRpabbNL6kJiRQKx0n72uAnxwTTq8gUzW4daF7CUEqpW4lv4yAeeBDRCKki
 wPIeIxpMGGKOj7BVIvVzoiHyzRJ9kEbO/3sB5Ds697JVop3H+qYLyX7Kuh3zkvdaff6KT0vadgN
 tRdJDDLVHi4+ij7NKk6r95+jLBH3hnIB4X5lXQ0vVZPRwjJ7hYRUrS0q/GHfH4/TsNIKh/N9
X-Received: by 2002:a17:90a:d603:b0:3b3:c04e:4b74 with SMTP id
 98e67ed59e1d1-3b8ba6d9b9amr3536160a91.15.1797032559578; 
 Fri, 11 Dec 2026 15:42:39 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.38
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:39 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 14/51] accel/tcg: Process IntervalTree entries in
 tlb_set_dirty
Date: Sat, 12 Dec 2026 10:41:25 +1100
Message-ID: <20261211234202.2345016-15-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the addr_write copy within an interval tree node.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 600dd8be08..f526b24c19 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1010,13 +1010,18 @@ static void tlb_set_dirty(CPUState *cpu, vaddr addr)
     addr &= TARGET_PAGE_MASK;
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
     for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
-        tlb_set_dirty1_locked(tlb_entry(cpu, mmu_idx, addr), addr);
-    }
+        CPUTLBDesc *desc = &cpu->neg.tlb.d[mmu_idx];
+        CPUTLBEntryTree *node;
 
-    for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
-        int k;
-        for (k = 0; k < CPU_VTLB_SIZE; k++) {
-            tlb_set_dirty1_locked(&cpu->neg.tlb.d[mmu_idx].vtable[k], addr);
+        tlb_set_dirty1_locked(tlb_entry(cpu, mmu_idx, addr), addr);
+
+        for (int k = 0; k < CPU_VTLB_SIZE; k++) {
+            tlb_set_dirty1_locked(&desc->vtable[k], addr);
+        }
+
+        node = tlbtree_lookup_addr(desc, addr);
+        if (node) {
+            tlb_set_dirty1_locked(&node->copy, addr);
         }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-- 
2.53.0


