Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BCD606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nLAvjtaj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAL4-00009x-UR; Fri, 11 Dec 2026 18:47:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKX-0007l4-1g
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:15 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAKM-0003Ny-Hy
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:47:06 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso773004a12.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032819; x=1797637619; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9EeUS3bQvwas1n2SlqYSvVFj+2+XwFo/+dF2QNN/9bU=;
 b=nLAvjtajU7eMADm/uHcG5BniXLajTC/P0U589jOVSYwpZcWaLQt+jGGeSeOlPeZU+d
 Tf7ufmoI+8L+SYxe73qKPrMMzm/Q5OFIQY9CoDy/WuX6ZvTDktnkLajNmViRLZLa4xcv
 YlVEd5G+qUyAy+9pyRnSjoM067nVGXdXVsCMNljpbf18JI7UiPhRbhwU0RKydR3ILS9h
 nGAqVYGqVdh25p9jlFWOobMh2ydrx7SpmJ/y0Tux62vSNW1GZybGm/oCvqGPgoeov7O1
 OJoDl6HCMEFpO67FlPp7PeW2wC7zFu9K7vpLuvnJtSNqX3+0xbUbT09NCBSo5vx+yOdk
 V8qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032819; x=1797637619;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9EeUS3bQvwas1n2SlqYSvVFj+2+XwFo/+dF2QNN/9bU=;
 b=jQiQHT9hlGNauW8UUcsFzPC1UKV6ZVtv2hiDN0/HNrfIWApUkQMPzOfNz+w1w0I1w/
 hhcOZV5wv53P8rkLjYbHYu1aMqkaXBEtuqq9jrjYhlY3GFgRzxcQTBWcuiIwmL+8YKNX
 8/TDpITybu+fYVfBSBNhAftpZXLUXrTBAXHCntvgjP/+pGqAr+oYlAHD5o6ApJyywyEI
 PlA6U3G6NLG2gbeN8NEUTAqHetPWyOK3pW3ktva7bFGyHw7urPpa/83IzxVc28arsjo6
 xq4d3LFbvPMh8a9Ylrl20pZEbHHznpCchkz2lIlKX7wteZNQQBb/2Up4EiGIcJbE9fVt
 xmGw==
X-Gm-Message-State: AB4q+uHXhgCDUSIavis1tUJOheI6MU8ZWDDIXizlJ4a86tyCGhkzbocq
 JeVj193kXfn1dOWej6mJ+BaiJlYEdk/isPMygA9paoq5yCGY0QUWHvBYfVouLEQkFWEU7+OvWT3
 yrCzW
X-Gm-Gg: AZFdTZfftdNSv90BamXSAKmIqIlMTMUNSsDC8gvi1ANODqM3PgHuCb/uQ7WPWmPnaVk
 eby12/3xzyHMRphzwTxFa7MORrtgT2/GZJl3eS+TRpiD9OhZSCDhqvbvx0hIRTYZYVoRrq1mg4B
 4ZPQ0gCckI8nUAyduos8sBXMm9lbs9xVtsejKoD2thUtNDr5cV0CJcTVl9iy7lcIEkIOIfLxXH7
 YwqI2J4LS05nGSeWZQVPe6RPLbJ1k7CNzTDe7vbUNIspbwdjdMR90vT+XMSa9KS/g5lNItir9xF
 8f6xRQnMz3r+A4H33Kw2hZoSqJg558kPh3QOCOcFBU5cQsrsvYntoYddZvDALtTfFHZv0suGAMy
 6ASx8AHxpxJYuR4banWwpAEhfM72v+MaTZb5ThGQaqAovVFRhua8XsJ6bFuFJo+grRznB7dHzCd
 iZDCmFhXZqhnOq5SIcAxoWyiHoAxHtZ9RHerXrFs93QNVSSt/i+0mI0EBQvvJHcyJ36iMJeZA3+
 W7cdX+oe3JCUtyLe+CX9HoEgIQZ5tDqtYcGO/quJUMfUvSYTc6IgsljoWLgiLyDlfzHwGjTEHcO
 vwJToeMtyLPUrpaq7YIBkRc5niCWjTmcxWFp1+c6qFdWA0tbQ9vjUJYdY8cwzLQ6zBS+UKseDw=
 =
X-Received: by 2002:a17:90b:37c5:b0:3ac:9c37:942e with SMTP id
 98e67ed59e1d1-3b8ba83887emr3355620a91.49.1797032819165; 
 Fri, 11 Dec 2026 15:46:59 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4c2b03sm5791545a91.8.2026.12.11.15.46.57
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:46:58 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 49/51] accel/tcg: Unexport tlb_set_page*
Date: Sat, 12 Dec 2026 10:42:00 +1100
Message-ID: <20261211234202.2345016-50-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x534.google.com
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

The new tlb_fill_align hook returns page data via structure
rather than by function call, so we can make tlb_set_page_full
be local to cputlb.c.  There are no users of tlb_set_page
or tlb_set_page_with_attrs, so those can be eliminated.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/cputlb.h | 59 -------------------------------------------
 accel/tcg/cputlb.c    | 27 ++------------------
 2 files changed, 2 insertions(+), 84 deletions(-)

diff --git a/include/exec/cputlb.h b/include/exec/cputlb.h
index f7f7020382..60763b4b00 100644
--- a/include/exec/cputlb.h
+++ b/include/exec/cputlb.h
@@ -32,65 +32,6 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length);
 void tlb_reset_dirty_range_all(ram_addr_t start, ram_addr_t length);
 #endif
 
-/**
- * tlb_set_page_full:
- * @cpu: CPU context
- * @mmu_idx: mmu index of the tlb to modify
- * @addr: virtual address of the entry to add
- * @full: the details of the tlb entry
- *
- * Add an entry to @cpu tlb index @mmu_idx.  All of the fields of
- * @full must be filled, except for xlat_offset & section, and
- * constitute the complete description of the translated page.
- *
- * This is generally called by the target tlb_fill function after
- * having performed a successful page table walk to find the physical
- * address and attributes for the translation.
- *
- * At most one entry for a given virtual address is permitted. Only a
- * single TARGET_PAGE_SIZE region is mapped; @full->lg_page_size is only
- * used by tlb_flush_page.
- */
-void tlb_set_page_full(CPUState *cpu, int mmu_idx, vaddr addr,
-                       CPUTLBEntryFull *full);
-
-/**
- * tlb_set_page_with_attrs:
- * @cpu: CPU to add this TLB entry for
- * @addr: virtual address of page to add entry for
- * @paddr: physical address of the page
- * @attrs: memory transaction attributes
- * @prot: access permissions (PAGE_READ/PAGE_WRITE/PAGE_EXEC bits)
- * @mmu_idx: MMU index to insert TLB entry for
- * @size: size of the page in bytes
- *
- * Add an entry to this CPU's TLB (a mapping from virtual address
- * @addr to physical address @paddr) with the specified memory
- * transaction attributes. This is generally called by the target CPU
- * specific code after it has been called through the tlb_fill()
- * entry point and performed a successful page table walk to find
- * the physical address and attributes for the virtual address
- * which provoked the TLB miss.
- *
- * At most one entry for a given virtual address is permitted. Only a
- * single TARGET_PAGE_SIZE region is mapped; the supplied @size is only
- * used by tlb_flush_page.
- */
-void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
-                             hwaddr paddr, MemTxAttrs attrs,
-                             int prot, int mmu_idx, vaddr size);
-
-/**
- * tlb_set_page:
- *
- * This function is equivalent to calling tlb_set_page_with_attrs()
- * with an @attrs argument of MEMTXATTRS_UNSPECIFIED. It's provided
- * as a convenience for CPUs which don't use memory transaction attributes.
- */
-void tlb_set_page(CPUState *cpu, vaddr addr,
-                  hwaddr paddr, int prot,
-                  int mmu_idx, vaddr size);
-
 #if defined(CONFIG_TCG) && !defined(CONFIG_USER_ONLY)
 /**
  * tlb_flush_page:
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 271894122c..4d9cd8006c 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -997,8 +997,8 @@ static inline void tlb_set_compare(CPUTLBEntryFull *full, CPUTLBEntry *ent,
  * Called from TCG-generated code, which is under an RCU read-side
  * critical section.
  */
-void tlb_set_page_full(CPUState *cpu, int mmu_idx,
-                       vaddr addr, CPUTLBEntryFull *full)
+static void tlb_set_page_full(CPUState *cpu, int mmu_idx,
+                              vaddr addr, CPUTLBEntryFull *full)
 {
     CPUTLB *tlb = &cpu->neg.tlb;
     CPUTLBDesc *desc = &tlb->d[mmu_idx];
@@ -1145,29 +1145,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     qemu_spin_unlock(&tlb->c.lock);
 }
 
-void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
-                             hwaddr paddr, MemTxAttrs attrs, int prot,
-                             int mmu_idx, vaddr size)
-{
-    CPUTLBEntryFull full = {
-        .phys_addr = paddr,
-        .attrs = attrs,
-        .prot = prot,
-        .lg_page_size = ctz64(size)
-    };
-
-    assert(is_power_of_2(size));
-    tlb_set_page_full(cpu, mmu_idx, addr, &full);
-}
-
-void tlb_set_page(CPUState *cpu, vaddr addr,
-                  hwaddr paddr, int prot,
-                  int mmu_idx, vaddr size)
-{
-    tlb_set_page_with_attrs(cpu, addr, paddr, MEMTXATTRS_UNSPECIFIED,
-                            prot, mmu_idx, size);
-}
-
 /**
  * tlb_hit_page: return true if page aligned @addr is a hit against the
  * TLB entry @tlb_addr
-- 
2.53.0


