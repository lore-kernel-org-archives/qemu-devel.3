Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019B2606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YunmM16h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAGZ-0004UH-9r; Fri, 11 Dec 2026 18:43:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGQ-0004OJ-Fu
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:58 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGM-0007pq-7h
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:56 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b5e1644e2fso734135a91.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032573; x=1797637373; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pZtonxuDpmrWuCZWlGM3ODRXKK8Sb6LIEDWrruLPoMg=;
 b=YunmM16hGESRttyNq/p/kf5vh9pmalwTXOYGpic3vi3dHxkSkR+81+2QBFghrVksJa
 pRcJ4g04bc8ET4oZUB/0oqAJbbSsQ02taTkGCy5DTg5+KqBGZB2oKZgetaEm3KfWu8NS
 CARAb8nstsJJFXCZxpPXfuG0uMArfV312NWzml+KIP3u4wsfKPz/jbU/ZQZOGpubFjLT
 muk0FbNW9DY97QpPS8NjjLLP8EqTVHl5Itvws4U5XRpfYZaQf7qDUw8KhC7+g+VgYrKr
 Ta/SyYXn3qZMQMpDjEqSxcdhfb8yiW8glTog9dZeqLL+2FXB181sKCe/YeMDKvKFlXD7
 CWNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032573; x=1797637373;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pZtonxuDpmrWuCZWlGM3ODRXKK8Sb6LIEDWrruLPoMg=;
 b=Z5ksqRrxIlZU6JD5gOOWIIZOGP/NAGTbf3OghAXNT2kw9uB4InKwyZbVz9CVGUF76A
 Iv0siE6inD7HNTKA57F4xse5hevberYeBLkfONaC4fuiy1jtQXNSQkyAnCOicn9l3Hvi
 seLPy4xTa5Ne9m/iMcodRTdV1zEjwDyfiqINw9OrfF+vICnhL5GY4mxgrI4d8zWYPstH
 MdgLB3UXvgWEHnDLqfQPg1oFUifUJifckQSbWfPgZJEMx08UVRYfzLn1x4YCf6x4/30x
 qAX8Yxr2sDjXgVrv6kK6AUfZMg0XkoLAcpYWlSMSOzq0EuVT7NNw4TW3lPBFN3GCx17b
 F6pw==
X-Gm-Message-State: AB4q+uG7EpKZYZFRVjx8o2tRJVxEUuEawq2QIEzwXMahT8w2yaZebBJ1
 /zEOczHue9J9xgu8BGEFldRgywX+Ilu+WTQVp1BIo3HNdjehj4PqGB9DsO5Ap/MqUzVofaf1Q2r
 IWKZ8
X-Gm-Gg: AZFdTZdiBUswYvrRz+CofX/PXRy4ebjo69+8WY7TTg32Q4nhwr82ZkS00qHL1TFMaMa
 3kRJY/2hSXC+4NZwX8WRUMp7aeFCIxYxsjzhBB60AqVR7H/M0EKkwJ+h6abomD4VKo6VY41JaOW
 ERDqv64oW8PL0SAdiMmd5Fu+FYT8HaD+Yivef6A2s/QfK3WyhCkBAmmQFAhntpeFfaIL5PLvBE7
 la+QZETyzCv34IttRZc6XchtKaXa5PcLeXINE3FLyA+JnFylB+ARQq7jvajMJUnfTuKHHtUqNp/
 QgfP1bkWTGPzk971trgoZtvstGCgYd/drXsqgs0Qx67Bwqw0oUKwqItK4L6C/3QwKTXWFicyNcy
 W+UtcICKboqWa2ClONvC7rNzKj9Aj7WualATcysJn3k4Blsc3w93DyrwimIVspuWlhr6jDyabaO
 xFqNLqsBnCo5VSOMIoJUBxND2T3DKiaWJ1Ws5eporRWoAYZtHPRWW3w5wW35wXDliADivg5U9Fn
 fOcx3GRANXQd6vtNyiLJi+KyyNtjKwHe4kGGjw/P6jtYjhXMzii7CfaaaoiPxdS4gEfXBLjesd6
 pgssnTI41GSMk53rpYLpJHURKuPqdOOh95g1csjwhrgOkbhdLOGbqNzJB8BP6OoGN5vu7oTx
X-Received: by 2002:a17:90a:1617:b0:3b8:bc19:ba83 with SMTP id
 98e67ed59e1d1-3b8bc19bac3mr2479110a91.14.1797032572782; 
 Fri, 11 Dec 2026 15:42:52 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.51
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:52 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 20/51] include/exec/tlb-common: Move CPUTLBEntryFull from
 hw/core/cpu.h
Date: Sat, 12 Dec 2026 10:41:31 +1100
Message-ID: <20261211234202.2345016-21-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1030.google.com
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

CPUTLBEntryFull structures are no longer directly included within
the CPUState structure.  Move the structure definition out of cpu.h
to reduce visibility.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h | 64 +++++++++++++++++++++++++++++++++++++++
 include/hw/core/cpu.h     | 64 ---------------------------------------
 2 files changed, 64 insertions(+), 64 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index 03b5a8ffc7..0a6a0a2924 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -53,4 +53,68 @@ typedef struct CPUTLBDescFast {
     CPUTLBEntry *table;
 } CPUTLBDescFast QEMU_ALIGNED(2 * sizeof(void *));
 
+/*
+ * The full TLB entry, which is not accessed by generated TCG code,
+ * so the layout is not as critical as that of CPUTLBEntry. This is
+ * also why we don't want to combine the two structs.
+ */
+struct CPUTLBEntryFull {
+    /*
+     * @xlat_offset: TARGET_PAGE_BITS aligned offset which must be added to
+     * the virtual address to obtain:
+     *   + the ram_addr_t of the target RAM (if the physical section
+     *     number is PHYS_SECTION_NOTDIRTY or PHYS_SECTION_ROM)
+     *   + the offset within the target MemoryRegion (otherwise)
+     */
+    hwaddr xlat_offset;
+
+    /* @section contains physical section. */
+    MemoryRegionSection *section;
+
+    /*
+     * @phys_addr contains the physical address in the address space
+     * given by cpu_asidx_from_attrs(cpu, @attrs).
+     */
+    hwaddr phys_addr;
+
+    /* @attrs contains the memory transaction attributes for the page. */
+    MemTxAttrs attrs;
+
+    /* @prot contains the complete protections for the page. */
+    uint8_t prot;
+
+    /* @lg_page_size contains the log2 of the page size. */
+    uint8_t lg_page_size;
+
+    /* Additional tlb flags requested by tlb_fill. */
+    uint8_t tlb_fill_flags;
+
+    /*
+     * Additional tlb flags for use by the slow path. If non-zero,
+     * the corresponding CPUTLBEntry comparator must have TLB_FORCE_SLOW.
+     */
+    uint8_t slow_flags[MMU_ACCESS_COUNT];
+
+    /*
+     * Allow target-specific additions to this structure.
+     * This may be used to cache items from the guest cpu
+     * page tables for later use by the implementation.
+     */
+    union {
+        /*
+         * Cache the attrs and shareability fields from the page table entry.
+         *
+         * For ARMMMUIdx_Stage2*, pte_attrs is the S2 descriptor bits [5:2].
+         * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
+         * For shareability and guarded, as in the SH and GP fields respectively
+         * of the VMSAv8-64 PTEs.
+         */
+        struct {
+            uint8_t pte_attrs;
+            uint8_t shareability;
+            bool guarded;
+        } arm;
+    } extra;
+};
+
 #endif /* EXEC_TLB_COMMON_H */
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index e3b23f516b..ace4649d0e 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -214,70 +214,6 @@ struct CPUClass {
 #define NB_MMU_MODES 22
 typedef uint32_t MMUIdxMap;
 
-/*
- * The full TLB entry, which is not accessed by generated TCG code,
- * so the layout is not as critical as that of CPUTLBEntry. This is
- * also why we don't want to combine the two structs.
- */
-struct CPUTLBEntryFull {
-    /*
-     * @xlat_offset: TARGET_PAGE_BITS aligned offset which must be added to
-     * the virtual address to obtain:
-     *   + the ram_addr_t of the target RAM (if the physical section
-     *     number is PHYS_SECTION_NOTDIRTY or PHYS_SECTION_ROM)
-     *   + the offset within the target MemoryRegion (otherwise)
-     */
-    hwaddr xlat_offset;
-
-    /* @section contains physical section. */
-    MemoryRegionSection *section;
-
-    /*
-     * @phys_addr contains the physical address in the address space
-     * given by cpu_asidx_from_attrs(cpu, @attrs).
-     */
-    hwaddr phys_addr;
-
-    /* @attrs contains the memory transaction attributes for the page. */
-    MemTxAttrs attrs;
-
-    /* @prot contains the complete protections for the page. */
-    uint8_t prot;
-
-    /* @lg_page_size contains the log2 of the page size. */
-    uint8_t lg_page_size;
-
-    /* Additional tlb flags requested by tlb_fill. */
-    uint8_t tlb_fill_flags;
-
-    /*
-     * Additional tlb flags for use by the slow path. If non-zero,
-     * the corresponding CPUTLBEntry comparator must have TLB_FORCE_SLOW.
-     */
-    uint8_t slow_flags[MMU_ACCESS_COUNT];
-
-    /*
-     * Allow target-specific additions to this structure.
-     * This may be used to cache items from the guest cpu
-     * page tables for later use by the implementation.
-     */
-    union {
-        /*
-         * Cache the attrs and shareability fields from the page table entry.
-         *
-         * For ARMMMUIdx_Stage2*, pte_attrs is the S2 descriptor bits [5:2].
-         * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
-         * For shareability and guarded, as in the SH and GP fields respectively
-         * of the VMSAv8-64 PTEs.
-         */
-        struct {
-            uint8_t pte_attrs;
-            uint8_t shareability;
-            bool guarded;
-        } arm;
-    } extra;
-};
-
 /*
  * Data elements that are per MMU mode, minus the bits accessed by
  * the TCG fast path.
-- 
2.53.0


