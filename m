Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3AF606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 05:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbAYYqTH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZiJX-0000vl-0l; Sat, 05 Dec 2026 00:28:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xZiJV-0000vE-0Z
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 00:28:01 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xZiJT-0003pk-7B
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 00:28:00 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so952640b3a.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 21:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796448478; x=1797053278; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nkNhX4Rfzjst87afnaMI7AemDJFy9zr+zL9jb5KJX+Y=;
 b=rbAYYqTH+iQMkmwQ1WRRp3z0+JHM2ZC7pZJNNQ/f25EoYQVHfLxzeLDtZzBPVQ6AtO
 re45QlWbmBch3+ufute9+pBZlXHmfbBGMfXkZTZ4zV3Wbc56xCm0EKOqrfEr2bCJawY2
 ZjwfOrROOG5m6eOBkKXPmtJi7ff6w5pr6A8DF9LjiwBSsdTw50bPJy8UyoY0n+dtUNar
 f6QwrabEV/S/NsNKyu9bdHsUXhAgzPrD6kaRIm2tECaVZ0YlTQshh93GbCfhQmYikr/r
 noFSrbXbvWLLmdSFXjB8j0gW2F/FZwSPnzch0OTm8D83t+f053K1D76qAwApYC2VWBM2
 lz9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796448478; x=1797053278;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=nkNhX4Rfzjst87afnaMI7AemDJFy9zr+zL9jb5KJX+Y=;
 b=FyA97etcyNQeJluLkGvs/hWYb7yNgg2LDoUq2jcYv37qtVnCKvNrLIJunX0/WBNLDo
 KuYvZv8reN1nTgL9vmPYXQth+zNkysIxe9CypYZ2uhThd1zjS8NytTCdNTHxevtPXw40
 MLFkWyvLU/XQeYdpm7Dnf79sU8iswCbF7z24vkYt1ip0xvxr2jFPPJGDlfyAQy/kf5ak
 oodDt0UZ0K+yVIgwAme8AdYK02yN+n3HYtpL60dHsBL40em2OxxQguD/6Jva8DQYsehQ
 IqbGqYPoXpZVxsbY+ILnseFNFmd857EhuKRiRd3lZfsab5eHZHk5ee2Xn8yFhZ69//aw
 HNtQ==
X-Gm-Message-State: APuU4Z93XeH7YHL+NuL3B1DR5188RUwchd24A6i1uTYQJkuGrJJ0R3Tp
 Ihp+mmwK5lIroeG/XOy53nEdUVwRIoL8xKPOl4EidQSCWq+mCRJya161
X-Gm-Gg: AZFdTZfkkRe1cXGZWgLftkouOjllzP5RJh5wRTLuJNh+PZI1Aw/wulJocFYjQqD7DJP
 drjCmrX1p+H+XZc8VvMnyvCKsEdggZP85KXFl5ZDRryWxTlBXlcnTstYbE1i0J0qaKzjz3mrXsQ
 YU+yTaqm38Sa9/X9cLB4c9V5W2oLGsDMkfp1p3ijtpPB9cym2GDqEU4ytY7UUo4Jh+fAHEc34OU
 isQq2azX6q0qp9AhWX6Rkg0/RMgZ+5umvPERhJjJ8hGR2pLgfUGnBEslssuMhlK79xFXhpwyy5R
 2tW6M2oxX/Xez2rkXaRmXagVyy8DR86oP/JhyiBLOHejkDv9oM+OrXyiFG+XnGIxHRfR9RHBNDF
 Q5/v/vmZAKdLddUuIh/SqSTHoiLwYLbSOWN1PjcTfvByDte9uj8PHbI6/qwm+Bca3iPOCQTqkEg
 qan8yQWCYASL1cktDexzfK5NE/Y+KMo81Tc23kmJGrAHLDkqaTg7FoXmPtbZV55oEqQ52v82Zj6
 2QzDqSmArkkiHO1O224rwzHLKnaEHh86ck+vCF8yFZtRZWhGHzIUdySGB/3sapEDEkuhNjZVezH
 veqjnStOmt/aApqdnbIuztoV0tjj6BSpJWmEKPlYKEpt1ajGC+zFEzfXV4WLyh6WVEfFHfqyrZH
 2F+xurHDIUYm1HNHqQQ==
X-Received: by 2002:a05:6a00:bc83:b0:8e0:b9e:e280 with SMTP id
 d2e1a72fcca58-8e00b9ee8afmr145303b3a.55.1796448477573; 
 Fri, 04 Dec 2026 21:27:57 -0800 (PST)
Received: from [127.0.1.1]
 (ec2-18-140-115-243.ap-southeast-1.compute.amazonaws.com. [18.140.115.243])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de127cae46sm2776811b3a.24.2026.12.04.21.27.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 21:27:57 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 05 Dec 2026 13:27:43 +0800
Subject: [PATCH] target/riscv: add RVTSO memory ordering for floating-point
 memory accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-fix-rvtso-float-ldst-v1-1-732e67e99e9b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAM6gE2sC/x3MywrDIBCF4VcJs+6Al6hjX6V0YXRshJAUDaEQ8
 u61XX5wzn9C41q4wX04ofJRWtnWDnkbIM5hfTGW1A1KKCuVMJjLB+uxtw3zsoUdl9R2TORJKxq
 tZw/9+q7cd//s49k9hcY41bDG+RcTxMm7qHXUJImzkcFFMkqPLihin60l4SYD1/UFyyYoLqEAA
 AA=
X-Change-ID: 20261205-fix-rvtso-float-ldst-d898328469e9
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796448471; l=3762;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=D943vvpHlLWDgmxvoeyMTnSXcDwiy89+QeX9/8Wg9WA=;
 b=TsuEEsSwwJGrbZ9IzUA4whsW0bBfYhxTh26Bydrr5wa+iUmXD6N0qPTyZrhtiWjCqYGoidIMp
 WOHHmwyz33IDNF77VD+q1eDaHv3yH9kT+p/5zgwQm0TlCvcnNJs5DxD
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=wxchen0913@gmail.com; helo=mail-pf1-x42e.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V Ztso extension provides default memory ordering of:
    R -> R,  R -> W,  W -> W,  without W -> R,
but trans_flw, trans_fsw, trans_fld, trans_fsd, trans_flh and trans_fsh
currently lack the ordering listed above. This may not satisfy the guest
requirements on hosts with weak memory ordering.
This patch adds the above ordering in these functions.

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

---
base-commit: 08ed97c33c3818ef51a7c852347a28e9f66807b5
change-id: 20261205-fix-rvtso-float-ldst-d898328469e9

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


