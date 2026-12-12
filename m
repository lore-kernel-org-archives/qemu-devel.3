Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DDE606A329
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mLI298Qa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcOss-0003oq-ON; Sat, 12 Dec 2026 10:19:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsk-0003j5-29; Sat, 12 Dec 2026 10:19:30 -0500
Received: from [115.124.30.118] (helo=out30-118.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsc-0007uF-NW; Sat, 12 Dec 2026 10:19:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797088751; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=ryhO3ixseWtQpiWVuAYPTXivSNiZ5azemfSeN3z1leM=;
 b=mLI298QaGjCCsHy2mge7zb208l+Jm1b/dRb+3/Zl8eYTpYffq9HJ03j3HzDdaSzb3kWwDQyzinxW/OFBOfuRGVU9DD+Ov11M4nPqdGQ8m67BpWLaYTxDoV1QjVhggGOnS1lz3mG5Hzbz2t1STz/b7WJ7TXcxxP4OCPgPcmpNQxI=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R181e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033040069076;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XH0D3vT_1797088749; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XH0D3vT_1797088749 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 12 Dec 2026 23:19:10 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v9 5/9] disas/riscv: Decode Smsd CSRs and fence instructions
Date: Sat, 12 Dec 2026 23:18:42 +0800
Message-Id: <c83260df4abe0e8479c0e0519bacfb4bc77ddb1d.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
References: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.118 (deferred)
Received-SPF: pass client-ip=115.124.30.118;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-118.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the current OP descriptions and opcode pointers for the two
instructions. Name mmpt (0x382) and msdcfg (0x74e).

Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
---
 disas/riscv-op.c.inc | 2 ++
 disas/riscv.c        | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index 425473ee61..d9f045f067 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -367,8 +367,10 @@ OP(lw, "lw", rv_codec_i, rv_fmt_rd_offset_rs1)
 OP(lwu, "lwu", rv_codec_i, rv_fmt_rd_offset_rs1)
 OP(max, "max", rv_codec_r, rv_fmt_rd_rs1_rs2)
 OP(maxu, "maxu", rv_codec_r, rv_fmt_rd_rs1_rs2)
+OP(mfence_pa, "mfence.pa", rv_codec_r, rv_fmt_rs1_rs2)
 OP(min, "min", rv_codec_r, rv_fmt_rd_rs1_rs2)
 OP(minu, "minu", rv_codec_r, rv_fmt_rd_rs1_rs2)
+OP(minval_pa, "minval.pa", rv_codec_r, rv_fmt_rs1_rs2)
 OP(mnret, "mnret", rv_codec_none, rv_fmt_none)
 OP(mop_r, "mop.r", rv_codec_mop_r, rv_fmt_mop_r)
 OP(mop_rr, "mop.rr", rv_codec_mop_rr, rv_fmt_mop_rr)
diff --git a/disas/riscv.c b/disas/riscv.c
index ca0d6e90b3..64f566bfd8 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -759,7 +759,7 @@ static const char *csr_name(int csrno)
     case 0x0344: return "mip";
     case 0x0380: return "mbase";
     case 0x0381: return "mbound";
-    case 0x0382: return "mibase";
+    case 0x0382: return "mmpt";
     case 0x0383: return "mibound";
     case 0x0384: return "mdbase";
     case 0x0385: return "mdbound";
@@ -843,6 +843,7 @@ static const char *csr_name(int csrno)
     case 0x03ed: return "pmpaddr61";
     case 0x03ee: return "pmpaddr62";
     case 0x03ef: return "pmpaddr63";
+    case 0x074e: return "msdcfg";
     case 0x0780: return "mtohost";
     case 0x0781: return "mfromhost";
     case 0x0782: return "mreset";
@@ -2554,6 +2555,8 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                     case 64: return &op_mret;
                     }
                     break;
+                case 800: return &op_mfence_pa;
+                case 864: return &op_minval_pa;
                 case 1792:
                     switch ((inst >> 15) & 0b1111111111) {
                     case 64: return &op_mnret;
-- 
2.43.0


