Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2151606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VmRlt3pT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAb-0006bh-KJ; Mon, 21 Dec 2026 19:56:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9a-0004oD-LU
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:00 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9W-0002V5-PF
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:57 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so194176b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900892; x=1798505692; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LKhZOOMvQLMPIwnvfJbRN51HQzs9z7vOpPLCGceNYyo=;
 b=VmRlt3pTxGAuRqrWuPS6XvnLxxswMgJAginlzRXFUHlPy0NLmfCNMWAprgdc4rXorP
 VQaG+KWyPZnrIOSUzHbDpCVE4wESxBp/okyclZL5BAgLM0YJjUgc7dyjWW3I5oi3kAUh
 60JnuzxWa5irYdxKzen2XUyoQF9tks8bY7Pf12YNDdqiBXznGYkiC0UXdYbbaOmAEHyO
 a/uHJh4S/GfkOMG287rWI37wGf7uNtidDL3L00R7uUfiJNomIL17VCBFoEMNAty234Fp
 SCyVJ+DW6ELH0iX+kumcEXM8tqnBJJZoRFDb3aHSjHi5dQH7V/OMP54h8h9P0TV0uzCn
 PD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900892; x=1798505692;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LKhZOOMvQLMPIwnvfJbRN51HQzs9z7vOpPLCGceNYyo=;
 b=xykG6SsQnCKzlcvAiVX1VRgmbGAGjwyi1VwoF3Dgx22OUQ33wHj0y/+MNrPoeOsVTK
 boiop/SZnP+NnR6GPpKSG1gnDiKAR/q/8GM5raURzKfONNkPZibDeIuzMyB8cMJzf6wC
 7hgPiMufazpJ4NCy98ICIJsDJbM9VC2SmwBRDqj2hW4ZipK2gv1z0IdRQI9sRkCuv3xY
 xsz0fBE2sFuXTv4gW/HBD8bmvO2Ohq1htYwixrS6qylnP2/OKVNxRmd9ZML0H7C/YPOT
 nQvNFQ86XKunUOXv/qxhcMcyaG18DYOMjhkOpdl1ITbGuElnHEx2Y8fUm/q0obzKLgzW
 2sHA==
X-Gm-Message-State: AB4q+uFYZXTZUnLI1wXS9aiSYzzsVxLZPdLoXz+OKTahbQk7WkTTgDw8
 9iq+YZ0M2OnObYsOoMiWfDQirST0f3eYZSDcM8aB6ipW2VDBFzrO4FYlCHEh1ze2
X-Gm-Gg: AZFdTZcbom6mbY7Bm6IfKDdPiszSoJckobNCXfSOpwUpYSvmT3VkTo3S+2cTqKVHqAM
 XuAqOqbJ5fvMluihCSIlsShaPIRtiWUcTF4QF12wLoHuVGnJYDfAqs7DzR2HC/6QEZGS0CP+0hD
 Ksh/VWc/AR7BhrWYkebqcqXr4HsXSkeG4Rt36tnHULK83Q71Hmcyt+TgBdMyrpF4ZfmF9EZdIzx
 wim+DXzhrd6yONIpNB5VA0b4atmu+KiF0QFFX8ra6gK8HhdrBTF6Js+lsGJPescjISsm4mQo/TX
 y55hc9juXjmak3RjYDhBdLMKA1sWY0wIcGm9OyUe49FE2HyyDfp47xL/lmXS9IRfcgdVCKj5J1O
 wrsn5ZmQofbqb9Z8LuzbGEQETI83ofDeikwnxgZkt1eEobA1LOvtqEYK6hQGJmggMKb2gRDOVIa
 UjB+D9ndivZ/k/1eLuiUF3SCOxxmpzlTPzgikJHFViph0mgOWHsVgkIh8Qq5puIRwjNH7a7j4gv
 4btr+Si1gevhDmH7vxj/CZ1vW2bcNihAYXMPBGmfEK3XbMbjbRvfhLPOPzutrpzwGnpNLk8ySob
 HqwTJTR1alAfnb8HPB0EomHEZpCMb/340S2hiqzayzU50Z50Jcz4tcH61Phjm7Di8Lnd
X-Received: by 2002:a05:6a00:f97:b0:8f2:458c:4995 with SMTP id
 d2e1a72fcca58-8f274e39607mr330949b3a.52.1797900892499; 
 Mon, 21 Dec 2026 16:54:52 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:52 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Rishab Pradeep <rishab@rispop.dev>,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Chris Elwood <christopher.elwood2024@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 26/91] target/riscv: Factor out pointer-masking address
 adjustment
Date: Tue, 22 Dec 2026 10:50:17 +1000
Message-ID: <20261222005122.284896-27-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x429.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rishab Pradeep <rishab@rispop.dev>

Move the addr_xl/addr_signed extract, which applies address-width
truncation and the pointer-masking ignore transformation, out of
get_address() and get_address_indexed() into a new helper,
gen_pm_adjust_addr(), so it can be applied to addresses that are not
formed from a GPR. No functional change.

Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
Co-developed-by: Chris Elwood <christopher.elwood2024@gmail.com>
Signed-off-by: Chris Elwood <christopher.elwood2024@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261108064641.179764-2-rishab@rispop.dev>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/translate.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
index 79b0f444efbd..72d36764d879 100644
--- a/target/riscv/tcg/translate.c
+++ b/target/riscv/tcg/translate.c
@@ -654,6 +654,15 @@ static void gen_jal(DisasContext *ctx, int rd, target_ulong imm)
     ctx->base.is_jmp = DISAS_NORETURN;
 }
 
+static void gen_pm_adjust_addr(DisasContext *ctx, TCGv dest, TCGv src)
+{
+    if (ctx->addr_signed) {
+        tcg_gen_sextract_tl(dest, src, 0, ctx->addr_xl);
+    } else {
+        tcg_gen_extract_tl(dest, src, 0, ctx->addr_xl);
+    }
+}
+
 /* Compute a canonical address from a register plus offset. */
 static TCGv get_address(DisasContext *ctx, int rs1, int imm)
 {
@@ -661,11 +670,7 @@ static TCGv get_address(DisasContext *ctx, int rs1, int imm)
     TCGv src1 = get_gpr(ctx, rs1, EXT_NONE);
 
     tcg_gen_addi_tl(addr, src1, imm);
-    if (ctx->addr_signed) {
-        tcg_gen_sextract_tl(addr, addr, 0, ctx->addr_xl);
-    } else {
-        tcg_gen_extract_tl(addr, addr, 0, ctx->addr_xl);
-    }
+    gen_pm_adjust_addr(ctx, addr, addr);
 
     return addr;
 }
@@ -677,11 +682,7 @@ static TCGv get_address_indexed(DisasContext *ctx, int rs1, TCGv offs)
     TCGv src1 = get_gpr(ctx, rs1, EXT_NONE);
 
     tcg_gen_add_tl(addr, src1, offs);
-    if (ctx->addr_signed) {
-        tcg_gen_sextract_tl(addr, addr, 0, ctx->addr_xl);
-    } else {
-        tcg_gen_extract_tl(addr, addr, 0, ctx->addr_xl);
-    }
+    gen_pm_adjust_addr(ctx, addr, addr);
 
     return addr;
 }
-- 
2.56.1


