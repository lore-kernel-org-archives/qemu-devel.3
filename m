Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C29F606A320
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tltQGMw6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe2WT-0000Yi-B6; Wed, 16 Dec 2026 22:51:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xe2WR-0000Xx-4u
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:51:15 -0500
Received: from mail-pj2-x09.google.com ([2607:f8b0:4864:39::9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xe2WP-0001Tg-Bj
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:51:14 -0500
Received: by mail-pj2-x09.google.com with SMTP id
 d9443c01a7336-2f47db694b9so1345585ad.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797479472; x=1798084272; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9hPXtIJ8gyaPncTXQZzbqOibeySDA1inA96aAxhDHxA=;
 b=tltQGMw60xfV+MDJ6yVjk6qozITF5w/pBiyy2LEXd0PGyYzS1sMD0mBr7MgJQV5CmS
 IGVQ6prAuYnCY2G70vDxAdHJrSHHFYbQlvRRE/E/Hr8mS5E7SJsM/UPZj/3hl4Qmfpag
 TnYxyafGccthFF6pjkPpcQKv7SzBCC3HG6NEIAARWtusIS/jZB4Z3JFgWTxNTe9ULVs1
 NqV44eg4++GYZ40+27uuC/QILw5iTnd+e0QwioLJNMs+Pb3V7RvuB3AhNQUMV4LInwFC
 b4FkhdtUI4jnQFDJlgSNfbWVLySKaBbaC4vSPhtiZwStqyTSfVliMzopqcYomkXq5ds7
 d3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797479472; x=1798084272;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9hPXtIJ8gyaPncTXQZzbqOibeySDA1inA96aAxhDHxA=;
 b=pj+l8RwlYRH+U5AUKKKcGrAZlotWLsmFCj3MKblx8809F+gi10gLK5NX8mWcdhQL2W
 e8RQbmbPZPYMAfa4v2zBNPJepOxsB3knfsnLf2v7hRjI9NurcbW7nQab7aWmtbDLgEBq
 ZsrQKZja85KoVZXNpJe2wNB6UWRMBcuz2tJi0iG/4fkouhNP3yWbdSM+32ITe4T0bdM9
 YcohLcMstn1oy8pGhT93bc10ISojIbRUoyO5BPiJu8jV0bOIjx1p1iDyTJ/eutT5RQJ/
 4ju6F17GHMFfihXuVVImCMc/V/u/tqDpeO0fuN8/0kBiYEGmlmp74eU4GDj7zQSOBN4X
 65/A==
X-Forwarded-Encrypted: i=1;
 AL+hErFM78+81IR+1lI1OL1JpXlFh0jNBp/uwrGQgy4g36xPnxYm8Lbjk12auq6SdzvHWzoxTkKDUwKji/S/@nongnu.org
X-Gm-Message-State: AB4q+uF6dsJ3elMazVU0X3h4nTpKy39mYQ/FlwsKPdnWZqzQCN0w29Sj
 ysohrKUpc7EXEOJCply39KOZKePWRas6tDhtGditiKntJUl0E67FG0Eu
X-Gm-Gg: AZFdTZfq3Fq7g+rYzMRa4HPCS93isrKJcmQwSLwOAPFdsvkhyy097IG5V+PIOefb8H5
 fKBqpDQ6HmcZlGxiN2V1iGHuPqbgadnZ/81WqxYuZZZzxX/ibRIDG8ZIvFmlsL7punesW1I5EVD
 y6DASKe+UELkJCoHsKrCGZ4+Pn3uiSme13DOMmTcjFSYBIU2rN1CJHU7XAiVrzgYlxjaJs/ieej
 XSM+wwQjP6spwuoSwcJIjfeE4lf/fo/dDYG+snGq2u4tBJLGZ46zkws2TMYNL8CDMIWnvMn6GJc
 NR/AfEGjLvdK7clJBrMyeA9VPxnwQerLAH3rouaKvNlqtWNlrGwY2Rzbmdhe4WHkFyH6pGJiO75
 qquKte5BKVL7gJtUgp/ldY4en5xJ+S2uwjxXfrDx5dIuHnW0DEA4lf/Pdu6DmsM/X/NRxrCXhbs
 DpPdf/AMdp843qjPCX2P2aVgdBvspA7zF6HX+mwaDEs+4CbVkSazmb9coDQSmPRn+to9/CE/Ww0
 LzOwFV95s7l43thn8Fpa0VGwrPB2Y+eEsZBpZdUoQ4NKfZgYskRnXlLookyZURAxK83moyWNxCH
 JG68pPhWDakCes1VsJoiU4hYOZ19j0nOK/HTcNM9Qzvt0KaCvPkeXSrNFeZb2Dy1R8lwnVPyDMG
 tXg==
X-Received: by 2002:a17:903:238d:b0:2e9:95c0:7c50 with SMTP id
 d9443c01a7336-2f548dc0a33mr4089655ad.71.1797479471324; 
 Wed, 16 Dec 2026 19:51:11 -0800 (PST)
Received: from Dell-WorkStation.localdomain ([123.150.5.13])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5332fc90bsm23516565ad.21.2026.12.16.19.51.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 19:51:10 -0800 (PST)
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
Subject: [PATCH 1/2] hw/riscv/iommu: Extract MSI PTE fetching
Date: Thu, 17 Dec 2026 11:50:17 +0800
Message-ID: <20261217035018.358966-2-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217035018.358966-1-fritchleybohrer@gmail.com>
References: <20261217035018.358966-1-fritchleybohrer@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
into a separate helper. This allows the MSI PTE parsing logic to be
reused by register-based debug translation requests without delivering
an interrupt.

No functional change intended.

Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
---
 hw/riscv/riscv-iommu.c | 75 +++++++++++++++++++++++++-----------------
 1 file changed, 45 insertions(+), 30 deletions(-)

diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 0e69707..df5e491 100644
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


