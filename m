Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383E7606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 02:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIrR/KRx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xekEr-0004Ps-Ie; Fri, 18 Dec 2026 21:32:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEl-0004Oj-NI
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 21:31:56 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xekEj-00081u-St
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 21:31:55 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f55eda5cfbso8907355ad.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 18:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797647512; x=1798252312; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rpzKwHTvVEQjUyIvDL2xOOL+3c0NBbb3myRiOxdnGnA=;
 b=fIrR/KRxGHA6mFsXhK9CPB/RPp5ckMtvY1/2+NbSKE3SD+qDVmnk841pkuOjqz98Z6
 k1jDAWKgUFCbb2Gcv6+jszby70+bZcxWw/g39mvIywJ2yknMY3MWZHkLodGoSB4H/8Yh
 KAfYb5EjaZbr6aQJ3ZNMzzRNfn3za+5J51A3fTDT/HZTGn2qcYqIn2g3SQ16EhzkE2f4
 yAi9re9a4b76aBAnt6Z33xye+gUIc2GSJayvxUp1yqOD107oLh1ZV+6/+QqLmbGtESik
 1sj0w9sqfOe4ZUVTlYT9BqvWB6pIGhDsa8/PBEpo19bCI2COLl9h2hVfbadye1jzKWed
 yIEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797647512; x=1798252312;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rpzKwHTvVEQjUyIvDL2xOOL+3c0NBbb3myRiOxdnGnA=;
 b=TynGV7yyLm7/iFy57cFh2q7NVx5KQPMArZKS3LucAQFZAAoOVvANHvmdCxHI4CdQ0Z
 dR3LQNbudAUohuZKRRzpbhL0aHIUaTlTH5txN7GPSlzIXv/87kllotrQiPxEGC4x5ovg
 3GA/AV/cvObupu5KaiTELJwNiFZpG7NX/MLIvCWbdDwmogV29oEo2wJNmSvNKfFE3RV0
 bglF5PtLYRXUfLM/VOCrw2KKHo9x2J3TgFOtqewR232PNhj6/ePc1wvBKP2+Qf4e1sHu
 7PYqYDgI9ZnKgoi647SZJ6j7LnEe7WWMxNQMjLrocrB6vygLHd3hoKE6/xMwc2aCOxC9
 0rFg==
X-Gm-Message-State: AB4q+uGFVtt6ta3N0DdNSBMR+PqZZ+6BKPlBtEGEaPGotf+8etJ12VLy
 EhEOIinB7xlZtRok2Uj3oldPeUcrX9Hrw6FgvZapcMGL0pQZiXQjiTQKSL3dZ3S9
X-Gm-Gg: AZFdTZdHfwojZDWv1ejt4Td33B0gD4T0P9uYgVSipgxi/LxKoazFf1ZHYkeHzpxeOho
 LB8aaqAqwM+nK3PxIhgRWqLE8HlzEwTACQGGmjeLmuX5ckZ2HG1GkZNPOzOIA5vgqI7y4Cp6Afl
 6KUjI7yNOoJDt/zAHeYr17WL0Hn/ceAbRZBJCox6OEy68iQoiiqpC4dWlQMrEAoBgWUloyQm7OW
 W/p3+oD6zgEPcMMXX/To4r8aCDe9mRRGMq1lqochMVjHQGKwVef1nShzvL9aunvhfwnTzdMvzQg
 HLSCOH2mUt5yh7mHi0PKGahlP4hGgT0xX7aPrK7Qckwg4EcyJUoxGUyOVhIYas8NzWYyDoM03IQ
 EgZv3GglKJEYBJBZqkZb/GmQ7m3/2zfdjdPNIMuxpZMhfMoRmWIU5oYe55NgrhTAlMa5uQWgTLO
 st0DreqR8rErYzMj4wyyq57LDb+7h5epG5fnSGlyL8OManVgK60PRjbFoPa9mZ9r3kVRW5lGK8/
 Jc72SoU85QuIV2a+ps5lI8YbuI9BDePOqgw1UnTP37GwBUBOAPXF6e/BEsMzhDUOctq3m9nfBNC
 BatomCadc04PE95ByrNl6lWwx2nVB2/6EBZCQMZpl+C4P9m7eTYoL3Z2FinuysrGNU88QQ==
X-Received: by 2002:a17:902:c40c:b0:2f3:fd5a:8d3 with SMTP id
 d9443c01a7336-2f58cfdb361mr2708415ad.67.1797647511803; 
 Fri, 18 Dec 2026 18:31:51 -0800 (PST)
Received: from [127.0.1.1] ([14.19.74.200]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212a89sm2179295ad.24.2026.12.18.18.31.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:31:51 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 19 Dec 2026 10:27:11 +0800
Subject: [PATCH 1/5] target/riscv: add RVTSO memory ordering for
 floating-point memory accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-fix-riscv-memory-ordering-20261211-v1-1-f14e5172d1bb@gmail.com>
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Tao Tang <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647502; l=3659;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=+Y5mLR1NEN27g0OMyDyMsgOu6cefnKEzWUVz5nbLO90=;
 b=wqY7PNxBCm1ag0IuyUsei79yuWAPWAFNPh5t1/EhEjmyCSJKohdgnj7Poupma874cKV5Oc4bn
 7E/c0AIpbWmAeondWvalXI7JQafgG0W+Vw7qa7DGt9FxO/dZm8gAPP/
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x629.google.com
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

The RISC-V Ztso extension provides default memory ordering of:
    R -> R,  R -> W,  W -> W,  without W -> R,
but trans_flw, trans_fsw, trans_fld, trans_fsd, trans_flh and trans_fsh
currently lack the ordering listed above. This may not satisfy the guest
requirements on hosts with weak memory ordering.
This patch adds the above ordering in these functions.

Reviewed-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvd.c.inc   |  9 +++++++++
 target/riscv/tcg/insn_trans/trans_rvf.c.inc   | 10 ++++++++++
 target/riscv/tcg/insn_trans/trans_rvzfh.c.inc |  8 ++++++++
 3 files changed, 27 insertions(+)

diff --git a/target/riscv/tcg/insn_trans/trans_rvd.c.inc b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
index 1be2bee9465d9d0cdc5195bf0ca37d7c542d09ed..462169002d29e4f3614772f479c6500ec0b78748 100644
--- a/target/riscv/tcg/insn_trans/trans_rvd.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvd.c.inc
@@ -69,6 +69,10 @@ static bool trans_fld(DisasContext *ctx, arg_fld *a)
     addr = get_address(ctx, a->rs1, a->imm);
     tcg_gen_qemu_ld_i64(cpu_fpr[a->rd], addr, ctx->mem_idx, memop);
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     mark_fs_dirty(ctx);
     return true;
 }
@@ -95,6 +99,11 @@ static bool trans_fsd(DisasContext *ctx, arg_fsd *a)
 
     decode_save_opc(ctx, 0);
     addr = get_address(ctx, a->rs1, a->imm);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
     return true;
 }
diff --git a/target/riscv/tcg/insn_trans/trans_rvf.c.inc b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
index 636dec1664dea9a80d88d9c1c78f55339c517eb8..45563c624b4a14308687207947596f96233e7738 100644
--- a/target/riscv/tcg/insn_trans/trans_rvf.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvf.c.inc
@@ -60,6 +60,11 @@ static bool trans_flw(DisasContext *ctx, arg_flw *a)
     addr = get_address(ctx, a->rs1, a->imm);
     dest = cpu_fpr[a->rd];
     tcg_gen_qemu_ld_i64(dest, addr, ctx->mem_idx, memop);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     gen_nanbox_s(dest, dest);
 
     mark_fs_dirty(ctx);
@@ -84,6 +89,11 @@ static bool trans_fsw(DisasContext *ctx, arg_fsw *a)
 
     decode_save_opc(ctx, 0);
     addr = get_address(ctx, a->rs1, a->imm);
+
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], addr, ctx->mem_idx, memop);
     return true;
 }
diff --git a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
index 4af717ce54caefa1c0fe4e148d781f2990b74d85..88a94d74c970c898dab910c7edc4e21bdad09564 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzfh.c.inc
@@ -65,6 +65,10 @@ static bool trans_flh(DisasContext *ctx, arg_flh *a)
     tcg_gen_qemu_ld_i64(dest, t0, ctx->mem_idx, memop);
     gen_nanbox_h(dest, dest);
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
+    }
+
     mark_fs_dirty(ctx);
     return true;
 }
@@ -89,6 +93,10 @@ static bool trans_fsh(DisasContext *ctx, arg_fsh *a)
         t0 = temp;
     }
 
+    if (ctx->ztso) {
+        tcg_gen_mb(TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_STRL);
+    }
+
     tcg_gen_qemu_st_i64(cpu_fpr[a->rs2], t0, ctx->mem_idx, memop);
 
     return true;

-- 
2.48.1


