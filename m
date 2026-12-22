Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971A6606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ksn4p+Xe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAV-0005v5-DX; Mon, 21 Dec 2026 19:55:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9b-0004oF-Ao
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:00 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9Z-0002la-C5
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:59 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3bb73409ab1so129976a91.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900896; x=1798505696; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XmWrfBlbYI5h68uo85tFTzCL470cXYEFKXcnzghIt9o=;
 b=Ksn4p+Xen4WqOGx3gf08hm2Zs96Cff531nBrQAWEktpl78YRvSWNhDNGz3qsfqjLcL
 2pTMGhAoxPoYMhg4kWVJgnnBM32LZRiz69aZboHzrKQH6DL1UIxY/LGDuuZjUGYwi6Z5
 HTFlvaQaJMoXOM7SaXmtntkA6LlS2uv0S0zGc6cJ5B068AKB5qiv29j/HDH5l3jzwv3r
 POLekkYa9G8WDAt50hiBYbdEwYxTY8SP8QBWm00KoIWRBASaIl4HZPwo+wkLomtW5BTq
 02pO6m18F/OrHy4KKuSn165CtuetdhEKiYZZibENlo0HWRGJHbHlAGQPDI6Ne6OCNhjw
 cTGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900896; x=1798505696;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XmWrfBlbYI5h68uo85tFTzCL470cXYEFKXcnzghIt9o=;
 b=bojKwrdnU3NGoMqAF+5j0a4hf8v/lg8w7dhMIrUJpX6lSiXVmxU/wIlaoUecf5lYPm
 Qz40ME6lSYfso/IRu8SQ6jTUTyqkYmxblMao6fthBpbdc1M20Uqq/jo/UJ7VXAr8oXy9
 sId0zoM/vIaT/WT8+8fZdGzyuiye8pMgmg5dzh4R1Orzifak6+87pGtFCg0tFj23VW5c
 GjFD9qrFfxzDihE8e1JLWdTM/QuK35pd8CO3/KQ190PkRV7uqzzJ8LEbwm7332NMTv1S
 OvHp+XWfflyVtsRildq1sQpZylbWfq/SCSyonr4HQaFVLZo7SZp1OfC/m0Jx3ZUUyemZ
 3cYg==
X-Gm-Message-State: AB4q+uFTlHrU2T02YE2VLoJQQ/GZiP384xAmLOJbZXJzY0IAeuuLG+GZ
 1Ew2fLWzaZe1e4uT2+0xIvtf9dV6noFCWtT0EZ7d1LeBmLyIvlj1OG1z0xpYljvL
X-Gm-Gg: AZFdTZeRjID3elfn3itF+MVMrdGuMsq6jHAdEpwNCG7BOV4OSFSyCMCkfZmUKPBqlRY
 zJw9EeKKKXKPzi0qFak8aRg18H7JDvGUId0VYnluBgwL+qAQ2OaVZUGQCyuGdeNkb2kRz+3fKVZ
 htkXIeN0HRezy381KvUtZsCkaL8ZuzU0RQilUadlxYX9c47wL4R/6AmnEud1UYF4V55V9au4p2c
 LcKBwNqcSt5R090w8o7XhJhzqrdAgHORM1MIJa3jvP6HCPPNDsQ/WjU6QxfsOs5+qZUAwQObgr2
 rGUOyx47/SnxHQ9MyE+kg9ViR3gvHw4AnqhF7whWP9aliaIFgXdYDFTGGKUjs3UlwcX4rJsp57G
 8xqiW7fdvV5F1bRG915Qqm8pbXIJro32lU239Gb4d/rb7WzApsuJgIAiT5URENbm+bwz1Lg5V6S
 7vz+qStKQ4oVuo41NpkTJ6U2zvx/7sXYMgxgkHreQCASe1x2uBzq1HdU4dmLIAo5VtiEDz8KtK5
 OKSAZRZwuahJu6QQB1v6aOWVpxbQ1LKPokjx98UxVdVRXAybNN4qvLTaOV200k6llDdrqNLMDpv
 YEZwQKwcH1u0AdU2aH4M4BurwyTsXnvc6LwAiOM1O5jCXf4rPENBqwcpWl9PF8klsoavvCD2bV7
 UuCqFhRsPxmgrZw==
X-Received: by 2002:a17:90b:442c:b0:3bb:96e5:4cc5 with SMTP id
 98e67ed59e1d1-3bbbb7d8c67mr421698a91.45.1797900895867; 
 Mon, 21 Dec 2026 16:54:55 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:55 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Rishab Pradeep <rishab@rispop.dev>,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Chris Elwood <christopher.elwood2024@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PULL 27/91] target/riscv: Apply pointer masking to SSPUSH/SSPOPCHK
 addresses
Date: Tue, 22 Dec 2026 10:50:18 +1000
Message-ID: <20261222005122.284896-28-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=alistair23@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rishab Pradeep <rishab@rispop.dev>

SSPUSH and SSPOPCHK form their effective address from ssp rather than
a GPR, so they bypass get_address() and the pointer-masking ignore
transformation is never applied. With pointer masking enabled, a
tagged ssp raises a store/AMO page fault, while SSAMOSWAP through the
same tagged pointer succeeds.

The Privileged Architecture Specification, Section 17.1.2.6 ("Memory
Accesses Subject to Pointer Masking"), applies the ignore
transformation to the effective address of explicit memory accesses.
SSPUSH and SSPOPCHK perform explicit store and load accesses at ssp,
so that address must be masked.

Apply gen_pm_adjust_addr() to the ssp-derived address. ssp itself is
still written back unmasked, and the SSPOPCHK comparison of the loaded
value against rs1 is unchanged.

Fixes: 4d501a7a7fb4 ("target/riscv: Update address modify functions to take into account pointer masking")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4758
Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Co-developed-by: Chris Elwood <christopher.elwood2024@gmail.com>
Signed-off-by: Chris Elwood <christopher.elwood2024@gmail.com>
Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261108064641.179764-3-rishab@rispop.dev>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/insn_trans/trans_rvzicfiss.c.inc | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvzicfiss.c.inc b/target/riscv/tcg/insn_trans/trans_rvzicfiss.c.inc
index d47a9f9c7d22..c2dddcc8bb20 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzicfiss.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzicfiss.c.inc
@@ -29,6 +29,7 @@ static bool trans_sspopchk(DisasContext *ctx, arg_sspopchk *a)
     }
 
     TCGv addr = tcg_temp_new();
+    TCGv maddr = tcg_temp_new();
     TCGLabel *skip = gen_new_label();
     uint32_t tmp = (get_xl(ctx) == MXL_RV64) ? 8 : 4;
     TCGv data = tcg_temp_new();
@@ -36,8 +37,9 @@ static bool trans_sspopchk(DisasContext *ctx, arg_sspopchk *a)
     TCGv_i64 wide_addr = tcg_temp_new_i64();
     tcg_gen_ld_i64(wide_addr, tcg_env, offsetof(CPURISCVState, ssp));
     tcg_gen_trunc_i64_tl(addr, wide_addr);
+    gen_pm_adjust_addr(ctx, maddr, addr);
     decode_save_opc(ctx, RISCV_UW2_ALWAYS_STORE_AMO);
-    tcg_gen_qemu_ld_tl(data, addr, SS_MMU_INDEX(ctx),
+    tcg_gen_qemu_ld_tl(data, maddr, SS_MMU_INDEX(ctx),
                        mxl_memop(ctx) | MO_ALIGN);
     TCGv rs1 = get_gpr(ctx, a->rs1, EXT_NONE);
     tcg_gen_brcond_tl(TCG_COND_EQ, data, rs1, skip);
@@ -60,6 +62,7 @@ static bool trans_sspush(DisasContext *ctx, arg_sspush *a)
     }
 
     TCGv addr = tcg_temp_new();
+    TCGv maddr = tcg_temp_new();
     int tmp = (get_xl(ctx) == MXL_RV64) ? -8 : -4;
     TCGv data = get_gpr(ctx, a->rs2, EXT_NONE);
     TCGv_i64 wide_addr = tcg_temp_new_i64();
@@ -67,7 +70,8 @@ static bool trans_sspush(DisasContext *ctx, arg_sspush *a)
     tcg_gen_ld_i64(wide_addr, tcg_env, offsetof(CPURISCVState, ssp));
     tcg_gen_trunc_i64_tl(addr, wide_addr);
     tcg_gen_addi_tl(addr, addr, tmp);
-    tcg_gen_qemu_st_tl(data, addr, SS_MMU_INDEX(ctx),
+    gen_pm_adjust_addr(ctx, maddr, addr);
+    tcg_gen_qemu_st_tl(data, maddr, SS_MMU_INDEX(ctx),
                        mxl_memop(ctx) | MO_ALIGN);
     tcg_gen_ext_tl_i64(wide_addr, addr);
     tcg_gen_st_i64(wide_addr, tcg_env, offsetof(CPURISCVState, ssp));
-- 
2.56.1


