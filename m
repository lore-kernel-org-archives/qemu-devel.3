Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D712C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2J7NFy/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC2-0004AU-Kc; Mon, 21 Dec 2026 19:57:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBk-00041P-Bw
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:12 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBi-0003hU-DV
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:12 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so87627b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901029; x=1798505829; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wsEgnPVYsU3CmaEusM1vmH76cJEpZLjP3Sp+TLK05/c=;
 b=u2J7NFy/FhcuKgl9PxhRqzYc2tYGQbhwFgX1w6uo1ZssGnBZ4nJtJxGmkIE4zNJD6U
 awsiBxbWzil6h1QURkwo7tHCk7kuD6l8EGGwAGnF7v87otRtajuleQTBPmAROBi4jMrg
 bYT72n36FcayByp/sCf//SFiKt9/p9bOq5dKE3v9OdZqVoadHgCmu0eJyYT2aZtVzVCY
 3R5IuHc8ixvbioiMB5Fz/XsaUeJ/0X7f9+ek3h86yHZmop0C5eKLpB8lsIYarjsBO+MV
 ulA8ETDmhD/LpSl9Y30Q+tZvpTWY4t/xE3gElHcLZoiY2vtpVMeTJDQ9x/OBY0WNwzBF
 5PQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901029; x=1798505829;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wsEgnPVYsU3CmaEusM1vmH76cJEpZLjP3Sp+TLK05/c=;
 b=Um4O9zBaaUHJraaiNII2zEgwsIEtL0DaKJhMyP2OHXtUetFXaLBVeJbu1dB9OuIU2X
 i7+egf1PPl7Cs3Fb56yaQGe95/Arm3hsXlUGSzCV3zLAjmQ4L2/uaV+30EceLv/QQWJC
 0w9lKbRCy/CyG+uEcdS/8Xa/gEqVCHLKsXl5G0NXr/M+lD7VQeyX3+Cf3DoYXzZIJ+Q6
 TTSV3fcG4wwV+2a7P+K6h70BxzXycUHmNvVHtXxyq95SvxXUfJyOEeSkwEDGFv0jpZ6D
 i2fSolqjwhjdRDnFUDa8poIIPVPsQh50h1o7pKR4F5UGg3gk+m73DogSgU5/Luw4zU9U
 j9ag==
X-Gm-Message-State: AB4q+uGV5nfGiFvY99aInqTfcq/2x9vkwEFW/Mgr2CcEhvLBLf2QBISM
 r88uVNn/ZCzjBIJ6kbEGg74TKh63h+sdBWGnbXVYK843xu6254jKK0RBv4dBQxmj
X-Gm-Gg: AZFdTZfclHfsRWe+97FyGz8qir9XgC904kesWl9sBunDl2pYRwwz/SYbUvdJ2vVV8u1
 82d5KR6cIC9zqNMMaCt6LWhForeaQwrMP+QCKO6sfvoogHdbrUCEWpX9Kh0KYUE5ZIkUCaRDZi+
 nWwzzQoapLoGdPYJpbbfTtRlwgCliOZR+fzy9KjynbFwtWDeSLN/HlRijmAEfzKOlDgdwhYt+0Z
 gpfVM8ep0DvXQhtlaCurQB4chFLyJ6oVwbtYUkvmpaMiHMFGdX7fO76/D8x5KHVeJYQo+femmWo
 xH8cIHD4/uQE2P2FhfUAsF+KrVXCrFOHpZmbpgy6q/IJBgDMvkb0aoSybK3U33yfBflwvg1kLSk
 4NSz0j1JvSpYh6f1Mo5UO8HX4LiG6u2t39cgscaPMSXUY/tGPFMYjfjc1yKxzNoIzin2AR7lSOS
 aNVDgC7VSQD8kygUHsE/2xEXJfaX9tjQWIpL1EO8kDNBBMb/Iw+4xDtJa5is1kd/IP30FWqd6/F
 FZf2+Xpkm2LJrp+LRfJPiaOg6EzhFCDTfgUrgFHodD4Vsn4sPIoCFiwzdcjY3bomSG1tmbJztl+
 vwzg4iQQlSZ3vd/LZJCV5EwnFTS0mvAfFZF7kH+4yz33JeBjyhwIwtoJ1qqtjl3Lzv3a
X-Received: by 2002:a05:6a00:1743:b0:8a3:23c1:c0e3 with SMTP id
 d2e1a72fcca58-8f274e3a67cmr323421b3a.59.1797901028952; 
 Mon, 21 Dec 2026 16:57:08 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:08 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: WX Chen <wxchen0913@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 76/91] target/riscv: use gen_goto_tb for vsetvli
Date: Tue, 22 Dec 2026 10:51:07 +1000
Message-ID: <20261222005122.284896-77-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42f.google.com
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

From: WX Chen <wxchen0913@gmail.com>

This patch uses gen_goto_tb() to reduce the overhead of the
unconditional lookup_and_goto_ptr() exit currently generated
for vsetvli.

When translating vsetvli, the immediate vtype provides information
that can be used to optimize the exit generated by do_vsetvl().

For the vsetvli forms optimized by this patch, the immediate vtype and
existing state update flow determine the other relevant translation state.
Only VL_EQ_VLMAX can vary with AVL. This patch therefore uses separate
jump slots depending on whether the returned VL equals VLMAX,
enabling direct TB linking after vsetvli.

The register-vtype vsetvl instruction retains the existing lookup
path, as its vtype is not known at translation time.

The package benchmarks measure build time with the RISC-V cc1 compiler running under QEMU,
while the dedicated workload repeatedly executes two vsetvli instructions,
alternating between VL = VLMAX and VL < VLMAX.

benchmark result:
Dedicated workload:
| Workload | QEMU | Runs | Median (s) | Min–max (s) | Wall change (s) | Wall change | Wall / baseline |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| vsetvli-chain | baseline | 5 | 2.154520 | 2.145543–2.173475 | 0.000000 | 0.00% | 1.000x |
| vsetvli-chain | candidate | 5 | 0.492811 | 0.489481–0.499191 | -1.661710 | -77.13% | 0.229x |

Perf of dedicated workload:
| Workload | QEMU | Event | Samples | Symbol | Symbol samples | Overhead |
| --- | --- | --- | ---: | --- | ---: | ---: |
| vsetvli-chain | baseline | cycles:u | 2151 | `helper_lookup_tb_ptr` | 2007 | 93.58%|
| vsetvli-chain | candidate | cycles:u | 482 | `helper_lookup_tb_ptr` | 0 | 0.00% |

Package build benchmark
| Package | QEMU | Runs | Median wall (s) | Min–max (s) | Stddev (s) | Wall change | Wall / baseline |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| lz4 | candidate | 3 | 79.506 | 79.000–80.063 | 0.532 | -1.25% | 0.987x |
| zlib | candidate | 3 | 45.474 | 45.426–45.476 | 0.028 | -0.44% | 0.996x |
| sqlite | candidate | 3 | 278.771 | 278.470–278.962 | 0.248 | -1.07% | 0.989x |

Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261111-research-vsetvli-direct-chain-20261104-v3-1-8d3a18474a68@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 30 +++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index a1807cc911c8..985734926c42 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -191,7 +191,8 @@ static bool require_noover(const int8_t dst, const int8_t dst_lmul,
     return !is_overlapped(dst, dst_size, src, src_size);
 }
 
-static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2)
+static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2,
+                      uint32_t vtype, bool vtype_is_imm)
 {
     TCGv s1, dst;
 
@@ -215,8 +216,27 @@ static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2)
     gen_set_gpr(s, rd, dst);
     finalize_rvv_inst(s);
 
-    gen_update_pc(s, s->cur_insn_len);
-    lookup_and_goto_ptr(s);
+    if (!vtype_is_imm || (rd == 0 && rs1 == 0)) {
+        gen_update_pc(s, s->cur_insn_len);
+        lookup_and_goto_ptr(s);
+    } else {
+        uint32_t vsew = FIELD_EX32(vtype, VTYPE, VSEW);
+        int8_t lmul = sextract32(FIELD_EX32(vtype, VTYPE, VLMUL), 0, 3);
+        uint32_t vlmax = vext_get_vlmax(s->cfg_ptr->vlenb, vsew, lmul);
+
+        if (rs1 == 0 || (vlmax << vsew) < 8) {
+            gen_goto_tb(s, 0, s->cur_insn_len);
+        } else {
+            target_ulong pc_save = s->pc_save;
+            TCGLabel *not_vlmax = gen_new_label();
+
+            tcg_gen_brcondi_tl(TCG_COND_NE, dst, vlmax, not_vlmax);
+            gen_goto_tb(s, 0, s->cur_insn_len);
+            s->pc_save = pc_save;
+            gen_set_label(not_vlmax);
+            gen_goto_tb(s, 1, s->cur_insn_len);
+        }
+    }
     s->base.is_jmp = DISAS_NORETURN;
     return true;
 }
@@ -243,13 +263,13 @@ static bool do_vsetivli(DisasContext *s, int rd, TCGv s1, TCGv s2)
 static bool trans_vsetvl(DisasContext *s, arg_vsetvl *a)
 {
     TCGv s2 = get_gpr(s, a->rs2, EXT_ZERO);
-    return do_vsetvl(s, a->rd, a->rs1, s2);
+    return do_vsetvl(s, a->rd, a->rs1, s2, 0, false);
 }
 
 static bool trans_vsetvli(DisasContext *s, arg_vsetvli *a)
 {
     TCGv s2 = tcg_constant_tl(a->zimm);
-    return do_vsetvl(s, a->rd, a->rs1, s2);
+    return do_vsetvl(s, a->rd, a->rs1, s2, a->zimm, true);
 }
 
 static bool trans_vsetivli(DisasContext *s, arg_vsetivli *a)
-- 
2.56.1


