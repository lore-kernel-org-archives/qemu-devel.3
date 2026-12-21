Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7696A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbfN11bI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfUMg-0006oz-Su; Sun, 20 Dec 2026 22:47:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfUMW-0006nZ-5K
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 22:47:05 -0500
Received: from mail-pj2-x09.google.com ([2607:f8b0:4864:39::9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfUMP-00087T-2g
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 22:46:55 -0500
Received: by mail-pj2-x09.google.com with SMTP id
 98e67ed59e1d1-3b9893509f3so1706287a91.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 19:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797824812; x=1798429612; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lJAdxu74qcLu8VIQe6gjNhWn8osoFQdun2SLwojjAOw=;
 b=vbfN11bIvIFyQTFSZ9h0faOw8MXfitdeM9EypT+3hCqAXSPk0SnJatxerCJOo8i5km
 fqHPssJBFzNQmDknCncLUuKE5W8Xa3rnRhBxD+uWkGtuqND3yGVZbJKhte4qPGzIm7Oy
 qEKkH/3TmzuH6dsl8WSlU4tHJqlWumENj9LBkTZMqQyTqVpiNaMpOHZ9l97Qls5XIbKr
 M+6SjCHRo3bELRBjHTWBebBW1yP2SmouGqUHrZ3u2PNUEV5a/3Ke6g9uQDmTb16W8t1B
 oKBbQwVQPXQ8TH/Sf5V6I7mK3FhY1M8YE/hWKS7QSLbK525CZzWukr9ghXcfQ0r1a4EH
 sPQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797824812; x=1798429612;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lJAdxu74qcLu8VIQe6gjNhWn8osoFQdun2SLwojjAOw=;
 b=DOeckROK4xn2FgMZCEeeL4VY8nuzeRv0S7E2i//nq3dNmirgQuRSclFyAspw1+B+0j
 8WkqEU9Sv+IhUlUsFcDUUx2ohDh+j0MgtYRoZCI43yqPpifyM275VtY0DfHJHefl/eff
 mfpIX3/8DMedbWiDl7t27z8br6Clju8+rhhqqsgTQAg+vpe+9TFh4WI19QpABxUeX4ql
 8yPUEHieQiFknM//mZvLtmLTLLHqqhwiayYG0FMuaPAN7XUDStbndRm9nmyIX8yeN+0I
 7gvt/ja6ThEVfHh0kqvUcCGPoIlU5TgXiEeW7TK9wt/Wewyjpp0ot8xwgNuVcnhEZeba
 M0iw==
X-Forwarded-Encrypted: i=1;
 AL+hErGNkSJSf3Xpi2LfyvaKlow92YWF7d1gNqxqQSyVpsM+mQ6mZ8bhsV4ifiw8LrhOv4LoGmDa/ZBuPpN9@nongnu.org
X-Gm-Message-State: AB4q+uGUUTkSbpRggPCypQXYHLPv7SSxvHiE1p7AiZ+hJiM8+nktfWQM
 KRR6sOEnOmtX/GdYWDAsuAcTgKSualFhK2nIZC6KNcKJLlK/zK3KzLkU
X-Gm-Gg: AZFdTZckzOu5tf2r/Tuv2QgJGtxtKCULXASp72AuiTAMmssi7lINKrYXtzq9ys39ByS
 u8ZQUYC6Hbn/ZbvZ99Bq0NBCSKHX7kGlplWLl3OvQQkHBaHOED9NsrHFsuATBuqN1S65GiPdrUW
 oGrQX+LB//g9+oD6FVctzWkR3RrpBEYakme5qUQ8CyhEjwma3n3hduroaLcxAdWs1bDoBZa7+Tl
 WFQd6vMJHiKcWx9lhxIup9KyVwwLJ7Yvgccoa42JzriAXKdBsL+A5DtLG9REc6R6vldJdqFTXRb
 o9M8lwABpSE6ZrSYdpjjGYdu/wnyRHO54A1gYRWbgfRsqQ28AvmwBQFYO5I+HVgrNm5V/DgDTJO
 UqhWedjNDXNW1q9p4oOfuVpKkaarWgV87qNTRbNXSZJCpF1y9hRNUbSz/qfB9Wg6qxF6mN7UiWg
 vuL+kWqAHc1UVUhBmQKs1wLDv7b/tWktJ6YgKu3cmPqJH+TKvSmpn6Cs3+ES6kzHmeMsNGpvCkr
 GxxcAEs1Vec0itngZTp2ACwmRmlmgIwE4N5uFdPI0IDuUdK5q5GBN2ucqR/qgJNLvR5+H0S1rAM
 SRpQ8PGqJonkUx3QVSwsNzHxlJWiRX9X4aJdAU9EgIpvagmVL1pz8dyHrRPXepYpV9gGifCT8aa
 iN47Jb+v8bfNcy7Aa7if0uWukYAJiT5/tT0nsPclPwqlz
X-Received: by 2002:a17:90b:1346:b0:3bb:887d:699d with SMTP id
 98e67ed59e1d1-3bb887d6e38mr1414390a91.65.1797824811683; 
 Sun, 20 Dec 2026 19:46:51 -0800 (PST)
Received: from Dell-WorkStation.localdomain
 (111-243-104-247.dynamic-ip.hinet.net. [111.243.104.247])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm9960649a91.3.2026.12.20.19.46.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:46:51 -0800 (PST)
From: Zephyr Li <fritchleybohrer@gmail.com>
To: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org,
 Zephyr Li <fritchleybohrer@gmail.com>
Subject: [PATCH v2 1/2] hw/riscv/iommu: Extract MSI PTE fetching
Date: Mon, 21 Dec 2026 11:46:15 +0800
Message-ID: <20261221034616.383731-2-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221034616.383731-1-fritchleybohrer@gmail.com>
References: <20261221034616.383731-1-fritchleybohrer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::9;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x09.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
into a separate helper. This allows the MSI PTE parsing logic to be
reused by register-based debug translation requests without delivering
an interrupt.

No functional change intended.

Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 hw/riscv/riscv-iommu.c | 75 +++++++++++++++++++++++++-----------------
 1 file changed, 45 insertions(+), 30 deletions(-)

diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 5209ed2..7577041 100644
--- a/hw/riscv/riscv-iommu.c
+++ b/hw/riscv/riscv-iommu.c
@@ -641,43 +641,37 @@ static void riscv_iommu_report_fault(RISCVIOMMUState *s,
     riscv_iommu_fault(s, &ev);
 }
 
-/* Redirect MSI write for given GPA. */
-static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
-    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
-    unsigned size, MemTxAttrs attrs)
+/* Fetch and validate an MSI PTE, leaving fault reporting to the caller. */
+static MemTxResult riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
+    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t pte[2], int *cause)
 {
     MemTxResult res;
     dma_addr_t addr;
     uint64_t intn;
     size_t offset;
-    uint32_t n190;
-    uint64_t pte[2];
-    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
-    int cause;
 
     /* Interrupt File Number */
     intn = riscv_iommu_pext_u64(PPN_DOWN(gpa), ctx->msi_addr_mask);
-    offset = intn * sizeof(pte);
+    offset = intn * 2 * sizeof(*pte);
 
     /* fetch MSI PTE */
     addr = PPN_PHYS(get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_PPN));
     if (addr & offset) {
         /* Interrupt file number out of range */
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
-        goto err;
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
+        return MEMTX_ACCESS_ERROR;
     }
 
     addr |= offset;
-    res = dma_memory_read(s->target_as, addr, &pte, sizeof(pte),
-            MEMTXATTRS_UNSPECIFIED);
+    res = dma_memory_read(s->target_as, addr, pte, 2 * sizeof(*pte),
+                          MEMTXATTRS_UNSPECIFIED);
     if (res != MEMTX_OK) {
         if (res == MEMTX_DECODE_ERROR) {
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
         } else {
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
         }
-        goto err;
+        return res;
     }
 
     le64_to_cpus(&pte[0]);
@@ -690,9 +684,8 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
          * defined.". We'll abort with cause = 262 for this
          * case too.
          */
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
-        goto err;
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
+        return MEMTX_ACCESS_ERROR;
     }
 
     switch (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M)) {
@@ -713,11 +706,40 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
          * In other words, bits 62:54 and 9:3 of pte[0] are reserved.
          */
         if (pte[0] & (GENMASK_ULL(62, 54) | GENMASK_ULL(9, 3))) {
-            res = MEMTX_DECODE_ERROR;
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
-            goto err;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
+            return MEMTX_DECODE_ERROR;
         }
+        break;
+    case RISCV_IOMMU_MSI_PTE_M_MRIF:
+        break;
+    default:
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
+        return MEMTX_ACCESS_ERROR;
+    }
 
+    return MEMTX_OK;
+}
+
+/* Redirect MSI write for given GPA. */
+static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
+    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
+    unsigned size, MemTxAttrs attrs)
+{
+    MemTxResult res;
+    dma_addr_t addr;
+    uint64_t intn;
+    uint32_t n190;
+    uint64_t pte[2];
+    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
+    int cause;
+
+    res = riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause);
+    if (res != MEMTX_OK) {
+        goto err;
+    }
+
+    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) ==
+        RISCV_IOMMU_MSI_PTE_M_BASIC) {
         /* MSI Pass-through mode */
         addr = PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN));
 
@@ -732,13 +754,6 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
         }
 
         return MEMTX_OK;
-    case RISCV_IOMMU_MSI_PTE_M_MRIF:
-        /* MRIF mode, continue. */
-        break;
-    default:
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
-        goto err;
     }
 
     /*
-- 
2.43.0


