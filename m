Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83253606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nyTlCPZG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGM-0004Kv-3q; Fri, 11 Dec 2026 18:42:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG1-0004IU-Ro
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:33 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFz-00062M-Px
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:33 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so886160b3a.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032549; x=1797637349; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AnRn4/i27bhvHalycgiWdy4+A+oIb4kv8FGjnvqpDpU=;
 b=nyTlCPZGrFH1A6YbiI8tal5ubTqpjLFy+TnZxgXUDwczuNvZgokNSwgvOvU+yE49mT
 yBOK6WywwxDNu2vspeUL0ewJZZHmcb1lDcvPSHsHrqcXXR+rzcgz4YNlVqoJeisxPG9r
 4coaT24uQrTAxgSJqW4LjnIeek5n+rwyjKUtkmi6NwX/SaRLhldGLRYYYPSEAoykrSDn
 z4PHdnoe6oThmcY2wiziGxMPRUVujK8MSSNtBt5agBpESbNyfq6nq7/HAgiAy5BklEiD
 h5XM/OWql2C3MhHJ0x9bfwk8yUgXg8ixRsy0LX/24RKJcOSsGYZWtXZ/7v9XpJUyBIE8
 ijpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032549; x=1797637349;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AnRn4/i27bhvHalycgiWdy4+A+oIb4kv8FGjnvqpDpU=;
 b=CqvgAAK5mCdXMymtT9MRvqxjBLVsMuzdqczEY/FSh1vTYWz2KdN/XlXcFL5JktPIOM
 xvR8zi6kO5t7DpDEMNfeJpgpDZCsEA4EsctCW4abMyw//iIrhzsy1P/2QTWRQ/2PsS+D
 lYWv4u2q57rm3KLMlGwNsb7hbfP9HxULaJZzGPJ3q7GV4RJXTiEL1kaeuwS3nNQgOCQu
 FXkoGwEkn1AreyGXXQZUNS3FO5L1V2sHZELSeR6TxnCNprZHcE0HghiAOJJWfTHerq99
 NSevgoIGV1gUjr5PSVuV6DLdkSjl9CRTnV+BZ9LdCkmfRuk853/FRZ2bqHJyCfT7+gl0
 /IAA==
X-Gm-Message-State: AB4q+uFxhomzxbOfI1+yWBwwfasOS8ie08HnAH/5OFultllgRvn7LUeG
 yYq3LIwRPpzeAZPi6+0NDX37sJ6RIhafpqEYsXq7qALJaU4zjB76iGn6QNIpgDTZVhCmiu34T/t
 ygtpl
X-Gm-Gg: AZFdTZd6wgtyoeIznnAG6vacXkWxdBIq4ujcM6hhmeLC6bhHo4EA9mjPYkNBFevehR1
 eQ/oFPuftDUb2FDL9r6EvFR9FM2TCxL8r46utVl8ocq52bMZdbcTTRmutyJwNIWt3VkT6fYoSqg
 DjcGK+f3K/zoNF7Tdl4FLN0GIV5ydaoxkTqC7ThTOxrATCQ3fX9RxMKE1hoNDRMEsNMEJwIXaiv
 mWgE1XsU/zjIY/5Koq4ZbVIN5hQA9t+cJUFVLZM8VE3RplgGczlxMqhE36J1YU6tEJDWc0e6rC1
 ElXkJ7jcklp1p/BQj7ukwyL3g+JRVsnvyCdTSWEuA/p8lV144bCjZbuLQHauqQVxbW7L3c8NYIQ
 NLEUCOtxQxW+S05VfcFjyZGJV3WljO/40KFw5Zh0XSfy5xdwIgYlAbPgEKnVFQdTV+G/DFzEkPh
 43J5eOlvHBmgwfPAV75E467VAwvM2XfXDYjkTuB6AjePtauxQBiuel6SwNrlnymNadqV9lVRTvG
 mtxqhvYjorXTekY8+k1ZfMLBMXSdW9YhdTbiqDh3W7B98xAA9DNUeQu1QOwzWXP1vJyjNi1RpHS
 1DGGrIuurAB7jn1wg4d7Q7z9QVoeJbmzT1SUZ5Y8Wb+wfqSr/1KRMf9S8lZI6sZwWpoMoUGi
X-Received: by 2002:a17:90b:2dcd:b0:3ac:9772:8da3 with SMTP id
 98e67ed59e1d1-3b8ba810b9amr3555420a91.31.1797032549122; 
 Fri, 11 Dec 2026 15:42:29 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.27
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:28 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 09/51] accel/tcg: Add IntervalTreeRoot to CPUTLBDesc
Date: Sat, 12 Dec 2026 10:41:20 +1100
Message-ID: <20261211234202.2345016-10-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x434.google.com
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

Add the data structures for tracking softmmu pages via
a balanced interval tree.  So far, only initialize and
destroy the data structure.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h |  3 +++
 accel/tcg/cputlb.c    | 11 +++++++++++
 2 files changed, 14 insertions(+)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 5b7c330047..695da862fd 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -35,6 +35,7 @@
 #include "qemu/queue.h"
 #include "qemu/lockcnt.h"
 #include "qemu/thread.h"
+#include "qemu/interval-tree.h"
 #include "qom/object.h"
 
 typedef int (*WriteCoreDumpFunction)(const void *buf, size_t size,
@@ -304,6 +305,8 @@ typedef struct CPUTLBDesc {
     CPUTLBEntry vtable[CPU_VTLB_SIZE];
     CPUTLBEntryFull vfulltlb[CPU_VTLB_SIZE];
     CPUTLBEntryFull *fulltlb;
+    /* All active tlb entries for this address space. */
+    IntervalTreeRoot iroot;
 } CPUTLBDesc;
 
 /*
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 817d01ad69..71f25170bd 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -71,6 +71,13 @@ QEMU_BUILD_BUG_ON(sizeof(vaddr) > sizeof(run_on_cpu_data));
 
 #define ALL_MMUIDX_BITS ((1 << NB_MMU_MODES) - 1)
 
+/* Extra data required to manage CPUTLBEntryFull within an interval tree. */
+typedef struct CPUTLBEntryTree {
+    IntervalTreeNode itree;
+    CPUTLBEntryFull full;
+    CPUTLBEntry copy;
+} CPUTLBEntryTree;
+
 static inline size_t tlb_n_entries(CPUTLBDescFast *fast)
 {
     return (fast->mask >> CPU_TLB_ENTRY_BITS) + 1;
@@ -276,6 +283,7 @@ static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
     desc->large_page_mask = -1;
     desc->vindex = 0;
     memset(desc->vtable, -1, sizeof(desc->vtable));
+    interval_tree_free_nodes(&desc->iroot, offsetof(CPUTLBEntryTree, itree));
 }
 
 static void tlb_flush_one_mmuidx_locked(CPUState *cpu, int mmu_idx,
@@ -297,6 +305,7 @@ static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
     fast->mask = (n_entries - 1) << CPU_TLB_ENTRY_BITS;
     fast->table = g_new(CPUTLBEntry, n_entries);
     desc->fulltlb = g_new(CPUTLBEntryFull, n_entries);
+    memset(&desc->iroot, 0, sizeof(desc->iroot));
     tlb_mmu_flush_locked(desc, fast);
 }
 
@@ -336,6 +345,8 @@ void tlb_destroy(CPUState *cpu)
 
         g_free(fast->table);
         g_free(desc->fulltlb);
+        interval_tree_free_nodes(&cpu->neg.tlb.d[i].iroot,
+                                 offsetof(CPUTLBEntryTree, itree));
     }
 }
 
-- 
2.53.0


