Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B20606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oixa5ZFL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHm-00072H-Gl; Fri, 11 Dec 2026 18:44:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGv-0004wi-Sz
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:31 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGm-0001n9-B1
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:43:23 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so852046a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032598; x=1797637398; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oGBNdiBOiJ2Ai2eFYKlELugY489nyARQwSeKPclR8Qc=;
 b=oixa5ZFLns0+vNPg9UDLUwfelNP5oPSk8qpQHbtYIutkGZpExpCgCg40IEBqRUXipH
 9j+l8bKgXDp8ZKqhzyQKnaJt1sE/wO2v5DKvEWV2stoXcCTYBxLzIVmTnmDv0Qn7RtVQ
 nvf8nNv0sPwK+Xq9Vkc1Aalb8XZHOiqk8/raTVMcqivaFLs6KSTi2Q0SO751gXbAKnyv
 IN+LYHAfKP4J1pZs8N54OW/UGMAbEoqt4MxW92ju1rsz6Y9n8kribGP9E3Mwi3jbqnpG
 j94PyKbRB1xVXQ5DlHS/eHjtvACDH4zTXdEvTZQSIpReN+/f4UMD5MTr06F/FgmqkZrj
 i3qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032598; x=1797637398;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=oGBNdiBOiJ2Ai2eFYKlELugY489nyARQwSeKPclR8Qc=;
 b=16jByvh1fIloOG7yHVFVPTNSjpjG3DMrGciWsDUSgpr+6P2CT9kVsrPDb7+pEdkQiH
 MnnOmfgCBfjc/cFCmf2aPx8RAnNzjf/o7Y1vshjwUM50kGrgWmqVFrrVigM64S6TUcc6
 TgzHDN+vBYPRD71igT9KY158uZzIFskfyJ7zqKqAFYMX5QUrPoeUtm89t5FNydhvwPg0
 c5J16hQM1J7W0JiAoFAMsAnVSfu4gXWhRzss1kNMvEdh9eJuz8G8BjtDwJ7XviT2tO1Y
 aeSV01ZquX6xcWSMD9VcBxiQt+t0MycHTeKHtV32ucLOP00HvwrCgimQKeDBKWyFveX8
 dtPA==
X-Gm-Message-State: AB4q+uHT8Zq9xbR5q87nFGdQYDG5Sgop5kIC6qeANK2f2m9dkZEBJktL
 eIWQjF2ItiMalXtFnvni8l0FdBZs5X5rpad+ZuUYA44l36rqMpC92mwu5IliFKmZAEQlOl7zBiF
 3uN3V
X-Gm-Gg: AZFdTZcYEkbvI4Z8uf8d3DvZYnYBg4iAtRSe4lBx1pPbdW6d+zKNKze0I7MsXVHHlMc
 kecWphgyyogdt+GeFfh9iJ6UuZ9cpyoOZYJ7dGQxuMgjgE515ZFySfXcmy6Sy8gIQwgjftqxc07
 MMSOwm230ag72QT5UktaCIxonfwLvWdbpsdvLk+DvnARafd7W5IjFK5Jx9tjoWK8xyktzjxTpdL
 aAJnGh8vttOlkACZOlz+Wfl6dyn7Qu2s1bjxQyGKhl3Qg1dsgd63ArY8knUazoy0NnjYX5nLDCM
 hMoGhIflyDo7VUK/bmgn0kjZz5q81lV8W1e2IFW0BYL3Or0YMQP7mn/TutSG1jgn2Ci/GoXJz2w
 mVCVTbd6pXx7EH2metGRXAqhoQtAJVi5SHoObkl2b4U4jhNQQtc0f5c+6usvpAyZV1FqanMq6vb
 Laj/qRG1j2BTdl+WBAcVVIoi6AWn/NWLLAPDa+mtHqqvhAwCDGSYIVJ602mQ3/EPrdjndcbXg6I
 eWUZ8jzVfvUYQCR5Rh7JxNE6k0WtETy+3fWmCPgdYRSpm9PiXajFpKtZaGjhxKYQ9GQZA7/PsQW
 IlTVMOkNoO865sI/m4bYEuHHPdIdHbsfx44Fzx/fwDaZzs3p2XlaKk98/Z7oCV6xG2UD8T6k
X-Received: by 2002:a17:90b:4f4a:b0:3b0:9781:ee8b with SMTP id
 98e67ed59e1d1-3b8ba7fd131mr3678498a91.26.1797032597687; 
 Fri, 11 Dec 2026 15:43:17 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.43.16
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:43:17 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 32/51] target/hexagon: Convert to TCGCPUOps.tlb_fill_align
Date: Sat, 12 Dec 2026 10:41:43 +1100
Message-ID: <20261211234202.2345016-33-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1031.google.com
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/hexagon/cpu.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/target/hexagon/cpu.c b/target/hexagon/cpu.c
index 3575b31d19..2c6f690bfd 100644
--- a/target/hexagon/cpu.c
+++ b/target/hexagon/cpu.c
@@ -828,9 +828,10 @@ static const char *access_type_names[] = { "MMU_DATA_LOAD ", "MMU_DATA_STORE",
 static const char *mmu_idx_names[] = { "MMU_USER_IDX", "MMU_GUEST_IDX",
                                        "MMU_KERNEL_IDX" };
 
-static bool hexagon_tlb_fill(CPUState *cs, vaddr address, int size,
-                             MMUAccessType access_type, int mmu_idx, bool probe,
-                             uintptr_t retaddr)
+static bool hexagon_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                   vaddr address, MMUAccessType access_type,
+                                   int mmu_idx, MemOp memop, int size,
+                                   bool probe, uintptr_t retaddr)
 {
     CPUHexagonState *env = cpu_env(cs);
     int slot = 0;
@@ -851,8 +852,13 @@ static bool hexagon_tlb_fill(CPUState *cs, vaddr address, int size,
     if (ret) {
         if (!excp) {
             find_qemu_subpage(&address, &phys, page_size);
-            tlb_set_page(cs, address, phys, prot, mmu_idx, TARGET_PAGE_SIZE);
-            return ret;
+
+            memset(out, 0, sizeof(*out));
+            out->phys_addr = phys;
+            out->prot = prot;
+            out->lg_page_size = TARGET_PAGE_BITS;
+            out->attrs = MEMTXATTRS_UNSPECIFIED;
+            return true;
         }
         if (probe) {
             return false;
@@ -935,7 +941,7 @@ static const TCGCPUOps hexagon_tcg_ops = {
     .cpu_exec_interrupt = hexagon_cpu_exec_interrupt,
     .pointer_wrap = hexagon_pointer_wrap,
     .cpu_exec_reset = cpu_reset,
-    .tlb_fill = hexagon_tlb_fill,
+    .tlb_fill_align = hexagon_tlb_fill_align,
     .do_unaligned_access = hexagon_cpu_do_unaligned_access,
     .do_interrupt = hexagon_cpu_do_interrupt,
 #endif /* !CONFIG_USER_ONLY */
-- 
2.53.0


