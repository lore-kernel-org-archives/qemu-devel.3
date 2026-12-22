Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B91606A6B1
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVq2peau
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBB-0001bV-3s; Mon, 21 Dec 2026 19:56:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAw-0000H4-PH
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:22 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAu-0005q0-I6
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:22 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso174139b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900979; x=1798505779; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M5wiHLuDI1OELQdBF2r4hCP0cz8tcsHB1Y6NXuU5b1k=;
 b=IVq2peauuN3F9imZXaGhV8B3PDDXuQMq98PvYKaId2eE42L/LnuA4LDI8yJmslnlTa
 NAZlmPd39byGRlOtPUPCBXkesKJIOHjb0ZCx9PS1aYHSbY3XOmtQgk47BztQbfn+tTlW
 f3Smth2hg4k2b8ymaB12/e55lsFkHx9CRRW77oQk38xKH9/9tp/hUc/9HouyDXOux9OF
 1pwlde128yYPapnDrAqoAIkFyQoiySS4o3umwk/WdpXhSeZS8qB1YtwDoD8oXkPdzU9O
 UO3ncPkKJqM2qJXPHhUowMW5GjgnnuC3HyzmW4i/Ltwgv91iZVcmkjqFckiOm/ixUihJ
 kcDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900979; x=1798505779;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M5wiHLuDI1OELQdBF2r4hCP0cz8tcsHB1Y6NXuU5b1k=;
 b=CZH3Imng6MpfdPh7dGRCM1zlDjLBNe6QNToBjaChHnwBFh3xrzqLPEn9VHlt2jEAJc
 YYhP3Rky8ql/hoIhhZRxdyJucdrRWZbPCRNJNJI1jUHHcjpsbz3LKOtEBKku8y4Xq6xU
 LdBII2nHMpnpA11t8FHkkBIcFHLCpheWxY+9KArFSdGCfoSw1FzTsk6Q0LN6Meyx9/jw
 ouqYnGvh0rquYLIpSxfxL+rhOUldVmlAM5hk6t6h+Ziq045uAyarCTiMZNHPXFzLvCQK
 p4xeQ1Cdw63/KlGK3wlilEI6/T3tXX6oPpS3ob0XV0ioJGwud+VD1yQqaw/SZwbEKTUD
 I4Pg==
X-Gm-Message-State: AB4q+uHmdtGBceZaphBmKyQEB3uHgNNaJ3iMxYn/HJk7Gowz9xzR4Oiu
 IDpReE03EvDwOeRIfBlPA2424eeNG/REOUxlAMV2xEnNmPK0NUbGSPkSelaXFySC
X-Gm-Gg: AZFdTZdgoYCqbLohKKyS1juWNGwWu61jutjkTe9/f4ixgeDDQJjSsqffiRaxeQYaifp
 u7+RDNE2kcOIwiwzKhVsloBZZpCR79Z8KJh1NhsavlfI2fGcrz4asYM1KgcS4FjTrpdKz7hisdO
 0PXT38LHJMcxSuMf1c2nmxFYYM/Pn9LQ6bciPDZlBZ3PXgFQyYyDkl6uLiTlSn+VvoyfQVLbrTh
 3mXAuNDssj0KecuWV35+JrnBdGzADbK/FgKlWZVJ7Nz5yLH7/Rfas57KlCd2AmCLwtiRHPotYnb
 0NbuLPRAyRfiF4h7XtL8xgJqCL60E7uDMnutUpz/yt9ekOE37mtK2DOHbDBRIS7uBR99dbmbdZe
 HMownZ7apFNL8EuTm9BWpVkYkGP/ns8vbHeSNlJEGEYjpzID7VygeK3ig+AfgAu7sdk+y2IZ0yq
 Bps+CDJldknWrscb7ZkYlkHeaueRnrHZeJtnBTKTQQ54U8nPvJhdeBLf/GZ4Z99Oyl5THk53BHT
 H/sDabHG/SrH+TXHQt2vz+0OH/eH0OQ7sX6YSVHEKJ8f+AdTz5ZO/djFuMzT2yEgVhuf+IgOFRV
 JIU7DLB5mvwl3uLetgOUooceRq9hWrKZPDcXYs6WZJJoOjJBB03Kpy1nMezbZ95NuG5E
X-Received: by 2002:a05:6a00:2d05:b0:8e0:7478:9a49 with SMTP id
 d2e1a72fcca58-8f274dc5f15mr284704b3a.13.1797900978995; 
 Mon, 21 Dec 2026 16:56:18 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:18 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 58/91] target/riscv/tcg/csr.c: add mseccfgh CSR
Date: Tue, 22 Dec 2026 10:50:49 +1000
Message-ID: <20261222005122.284896-59-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x430.google.com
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

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

Even though the mseccfgh CSR is a read-only zero the spec requires its
existence for RV32.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4680
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-16-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c                  | 32 +++++++++++++++++++++++++
 tests/tcg/riscv32/test-mseccfg-bits-1.S | 15 +++++++++++-
 2 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 429d7093a948..b4288b557651 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -805,6 +805,15 @@ static RISCVException have_mseccfg(CPURISCVState *env, int csrno)
     return RISCV_EXCP_ILLEGAL_INST;
 }
 
+static RISCVException have_mseccfgh(CPURISCVState *env, int csrno)
+{
+    if (riscv_cpu_mxl(env) != MXL_RV32) {
+        return RISCV_EXCP_ILLEGAL_INST;
+    }
+
+    return have_mseccfg(env, csrno);
+}
+
 static RISCVException debug(CPURISCVState *env, int csrno)
 {
     if (riscv_cpu_cfg(env)->debug || riscv_cpu_cfg(env)->ext_sdtrig) {
@@ -5762,6 +5771,26 @@ static RISCVException write_mseccfg(CPURISCVState *env, int csrno,
     return RISCV_EXCP_NONE;
 }
 
+static RISCVException read_mseccfgh(CPURISCVState *env, int csrno,
+                                    target_ulong *val)
+{
+    /*
+     * The higher half of mseccfg has only PMM.  The spec says:
+     *  "The PMM field is read-only zero for RV32".
+     * Ergo mseccfgh is always 0.
+     */
+    *val = 0;
+
+    return RISCV_EXCP_NONE;
+}
+
+static RISCVException write_mseccfgh(CPURISCVState *env, int csrno,
+                                     target_ulong val, uintptr_t ra)
+{
+    /* See read_mseccfgh().  */
+    return RISCV_EXCP_NONE;
+}
+
 static RISCVException read_pmpcfg(CPURISCVState *env, int csrno,
                                   target_ulong *val)
 {
@@ -6665,6 +6694,9 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
     /* Physical Memory Protection */
     [CSR_MSECCFG]    = { "mseccfg",   have_mseccfg, read_mseccfg, write_mseccfg,
                          .min_priv_ver = PRIV_VERSION_1_11_0           },
+    [CSR_MSECCFGH]    = { "mseccfgh", have_mseccfgh,
+                          read_mseccfgh, write_mseccfgh,
+                          .min_priv_ver = PRIV_VERSION_1_11_0           },
     [CSR_PMPCFG0]    = { "pmpcfg0",   pmp, read_pmpcfg,  write_pmpcfg  },
     [CSR_PMPCFG1]    = { "pmpcfg1",   pmp, read_pmpcfg,  write_pmpcfg  },
     [CSR_PMPCFG2]    = { "pmpcfg2",   pmp, read_pmpcfg,  write_pmpcfg  },
diff --git a/tests/tcg/riscv32/test-mseccfg-bits-1.S b/tests/tcg/riscv32/test-mseccfg-bits-1.S
index ffa88f5f2f7c..01c29577e13e 100644
--- a/tests/tcg/riscv32/test-mseccfg-bits-1.S
+++ b/tests/tcg/riscv32/test-mseccfg-bits-1.S
@@ -1,5 +1,6 @@
 /*
- * Verify mseccfg bits USEED, SSEED, MLPE and WPRI.
+ * Verify mseccfg bits USEED, SSEED, MLPE and WPRI.  Also verifies
+ * if mseccfgh exists and it's read-only zero.
  *
  * With "rv32,u=off,h=off,s=off,zkr=on,zicfilp=off" we expect no
  * bits being written in mseccfg.
@@ -11,6 +12,7 @@
  */
 
 #define CSR_MSECCFG 0x747
+#define CSR_MSECCFGH 0x757
 
 .option norvc
 	.text
@@ -38,6 +40,17 @@ _start:
 	andi	t3, t3, 7	// USEED, SSEED, MLPE -> bits 1, 2, 3
 	bnez	t3, _fail
 
+	/*
+	 * mseccfgh reads the higher half of mseccfg, which contains
+	 * only mseccfg.PMM.  This bit is read-only zero in RV32,
+	 * thus mseccfgh must be always zeroed.  Write a full 1s
+	 * mask in it and verify.
+	 */
+	li	t0, -1
+	csrw	CSR_MSECCFGH, t0
+	csrr	t0, CSR_MSECCFGH
+	bnez	t0, _fail
+
 	j	_pass
 
 trap:
-- 
2.56.1


