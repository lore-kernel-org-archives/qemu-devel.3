Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8596606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jcu7F4o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dfMXNAQ8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKH0-0007dX-Mi; Thu, 17 Dec 2026 17:48:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeIQ1-0000zf-NW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:49:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeIPr-0000JV-OZ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:49:36 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJaavc224338
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 20:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=6Kz0Y3OyAZC
 2YVlmdcZGX/eNcki0/ps8rWTjKGGBvWc=; b=Jcu7F4o4/sORN9YmRheq+a4C6mC
 nMOWKoVZN1XzEeOCENefRB5Ehnsj0Xk5vmOvoKuUSONW8faAaNOR8r/oElTgBmfM
 i8jzOwWmr5nkfU2k0mkuJ3QqGXuXVbUneBMDJYfmctClmEOukX5mMUj3uaKfxfAe
 YDOTeS0EjPSNGjO/vyBn8CCwrFj0nDfNwXjIuzVkZiHU2zGIFLA1iT8t9C8R5qkE
 o//h+4CN0qRTR+Zmt2codGOg61oLk75WVHcYWNS+3q4SDoAZY2BEFhJVA6tNsgKN
 Hc3+dVIpUJgn2zWTeYNahgnMTNNtLk8JIakhyQXU8aThkSjyxQJC0gVenjQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69pj0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 20:49:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-560292e4c75so23620761cf.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 12:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797540549; x=1798145349; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6Kz0Y3OyAZC2YVlmdcZGX/eNcki0/ps8rWTjKGGBvWc=;
 b=dfMXNAQ83BeJJqER9jnf5+VUZTh3pb+RnFs9V60hyopOo5y7ImTdVVSxq2IZV757f3
 H+e/1tP0jt7YZIEC/w6zs6CxaXUP2oxvU/e2HS0++rrxymm+zqNezhh8+SAWT5L/B5Vf
 3IHrjjawFfuR5bdtE0iNh9cGcdjFDamWJZE57qAEWaryCY8NdM+ylI5RNs+9FY2GhRzj
 a8CV3tuC4DEKnSWCeq1plXlIn+sp1kS8j0x4Dg9rncQwq3oAWwO+bwBs0IId9NIYtET5
 9WQdNPTWXcBe5HgzArdcMXR0FR2AJjbtrh0QdGWYbBTelUd3G+7uuYwRSpvvxdwM++4k
 R8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797540549; x=1798145349;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6Kz0Y3OyAZC2YVlmdcZGX/eNcki0/ps8rWTjKGGBvWc=;
 b=iKFwj8iWsfQVfzkH4rfbfX43t5CxhtwJSjfXinYzbjY+3ElaKF4wj8QOo7OZSapnBC
 8E091NkPeCjUjfqGZEpeaXuWpNUcBz/9dRIHT3bDolYFbj2D45CFsIMnIRnwngF+TEr3
 ryZFLWP41LwSqo15xgMXs7fxJRl+oqUUKvIhoINBQ98euOkFswnCv2ALyIHLgVWCZ7Bi
 BC0IxPRwxcY342AX6WlLv+crrlg1tYwnVjcoevD8j03ZBw8WTuXORUrHFWQ/qxBu8enl
 AxDabIqEjbQt8BdexxrnjMClBuEuAEw4IdcUKjv3Un/NXbbIMRIxwTLkQRUvhmagMyRz
 tBaw==
X-Gm-Message-State: AB4q+uHQZcCIO46Ox/+X/DvP+8rSABIj0z74Ka3+yjaao4PQV0vzLH82
 Ayw2Vp0kuvsdarWRmDtGzI5/JsltKQpMKuAcNELZoR7nCPdlzPuv9bzOPyQ4PEPvR+nFhvpapkG
 p959ElxSLP6fFSz57WopQPLAnjArtHwR7ockCQKunXLz+HEHyx+AVNbFuZXm+ffOX3w==
X-Gm-Gg: AZFdTZfaksQDsVENV9kFF1TtKT6PoxG2NYW3ZW8FtZ7TmAPZogbHx4VqglpseYakx4Y
 8g3xkEp/dNYLEfxg4c7B/5GYfsryMFLrTm39XMITZyiIMH42o+1gPJG2vMgtL682DxmUH+gXezX
 kuFt4YLWqNvSCKppEJ3lahwLAmJFMPEmPnYmE2nKYQ6UU8YU1JiGkiHux3Wk+0N1wUgUWfPSzcz
 ArNH+g8DiXr3RuhcNXj9z0u+UE9OK5xo8p48VSJj1zM3j9RTOrfF/Dd2bUymPvf0OY1AbkWtosM
 Vc1MWdlEQs50W/vjVVCIPvKH2iueBBpxaWU8+DHmlL79LQZ9mUb+dxDEIo35q6j+hS7KSkEziZv
 7mlS9lijJP+X0/AfdKv/aFoPH6EX53CQ9Eai4E+/tt5fFmyyShYrQLFi+BAwPlh37uAwlaImqEz
 oVwRfL/laSJHoX7VuuiXYhgHGWNZIdYaKDe1m5ByT0FVQF53YZXIRA
X-Received: by 2002:ac8:5fc2:0:b0:55c:6662:8f2e with SMTP id
 d75a77b69052e-56050a34859mr54748151cf.30.1797540548561; 
 Thu, 17 Dec 2026 12:49:08 -0800 (PST)
X-Received: by 2002:ac8:5fc2:0:b0:55c:6662:8f2e with SMTP id
 d75a77b69052e-56050a34859mr54747411cf.30.1797540547901; 
 Thu, 17 Dec 2026 12:49:07 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e0b170dsm53356281cf.18.2026.12.17.12.49.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:49:06 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 hongzhibo@bytedance.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>
Subject: [PATCH v2 1/2] target/riscv/tcg: Add support for Zibi extension
Date: Thu, 17 Dec 2026 17:48:53 -0300
Message-ID: <20261217204855.14749-2-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217204855.14749-1-daniel.barboza@oss.qualcomm.com>
References: <20261217204855.14749-1-daniel.barboza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfXzos12oh35RLO
 45Q2K/5DkzMLBiiw+xhlcGNIIUqK66QMyFhpFwp+XY5CKzlb9fId00Drwa/inj5+Fzl85TA2SND
 Hw1KynCwkMSsb9pwScnI9hhNh/zN0iSw7IaWOUcK6NTdi5HDS8zI5dSEp/rhoYol8/SS0plLDei
 Sx1X1MB/mXJ7ZweROkeBSR3+4vOAkj4QoCAhYwpfo3WnLSzWtVzIkyCC8ucfeEWQ+I1jb/lV0BH
 22KOUITd9Sz9ekPFuygj5RVIJzMKPm+X7H05X/Zbj3rDtLOE1KoE3y3KCCQN2m8rfpDVVZyjnko
 ZNWF181Z3HXJ+MMFEG+pMtNawVd3OYmv8m7Lxtn0UxXMI98AYR/pKE3pDdgcTX381dWtTkFthcg
 z1B9B1xiWXclJc4cUrUUr0QcD35RtH6VyFMRPk/OfhOHUKOottLjiWNzXCSmvAynywiAGHI/3SH
 Hcu0to/y1dVh6GT5zyQ==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b244ac5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=968KyxNXAAAA:8
 a=EUspDBNiAAAA:8 a=C_z4cdsXmN70pDrPBB0A:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX7FPl8tSLFSIO
 ig0lAOGhKl1Agm+fry/O0HBnX6LnHZznrRpym6M5xCtucDp4ts73VzWijRg9D2ycvk87WJPC91u
 BFO9kQoZSDSA2upFa6ant9opAvL4JTM=
X-Proofpoint-ORIG-GUID: SSy0kHPEdi7zq_9nZF9XqKT_K8NqnDpZ
X-Proofpoint-GUID: SSy0kHPEdi7zq_9nZF9XqKT_K8NqnDpZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhibo Hong <hongzhibo@bytedance.com>

Zibi, "Branch with Immediate", has been ratified on December 2026.  Time
to add TCG support for it.

The translation code has been heavily inspired by the existing branch
code, i.e. gen_branch(), to inherit all the existing support.  There's a
chance to put everything into a single common helper to be shared
between zibi and other branch insns.  Something for a future follow-up.

Signed-off-by: Zhibo Hong <hongzhibo@bytedance.com>
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 disas/riscv-op.c.inc                          |  2 +
 disas/riscv.c                                 | 13 +++
 disas/riscv.h                                 |  2 +
 target/riscv/cpu.c                            |  1 +
 target/riscv/cpu_cfg_fields.h.inc             |  1 +
 target/riscv/insn32.decode                    |  8 ++
 .../riscv/tcg/insn_trans/trans_rvzibi.c.inc   | 86 +++++++++++++++++++
 target/riscv/tcg/translate.c                  |  6 ++
 8 files changed, 119 insertions(+)
 create mode 100644 target/riscv/tcg/insn_trans/trans_rvzibi.c.inc

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index 425473ee61..94eb3deecc 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -73,6 +73,7 @@ OP(auipc, "auipc", rv_codec_u, rv_fmt_rd_uoffset)
 OP(bclr, "bclr", rv_codec_r, rv_fmt_rd_rs1_rs2)
 OP(bclri, "bclri", rv_codec_i_sh7, rv_fmt_rd_rs1_imm)
 OP(beq, "beq", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_beq)
+OP(beqi, "beqi", rv_codec_bi, rv_fmt_rs1_imm1_offset)
 OP(beqz, "beqz", rv_codec_illegal, rv_fmt_rs1_offset)
 OP(bext, "bext", rv_codec_r, rv_fmt_rd_rs1_rs2)
 OP(bexti, "bexti", rv_codec_i_sh7, rv_fmt_rd_rs1_imm)
@@ -87,6 +88,7 @@ OP(blt, "blt", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_blt)
 OP(bltu, "bltu", rv_codec_sb, rv_fmt_rs1_rs2_offset)
 OP(bltz, "bltz", rv_codec_illegal, rv_fmt_rs1_offset)
 OP(bne, "bne", rv_codec_sb, rv_fmt_rs1_rs2_offset, rvcp_bne)
+OP(bnei, "bnei", rv_codec_bi, rv_fmt_rs1_imm1_offset)
 OP(bnez, "bnez", rv_codec_illegal, rv_fmt_rs1_offset)
 OP(brev8, "brev8", rv_codec_r, rv_fmt_rd_rs1)
 OP(bset, "bset", rv_codec_r, rv_fmt_rd_rs1_rs2)
diff --git a/disas/riscv.c b/disas/riscv.c
index ca0d6e90b3..39c10eb58f 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -623,6 +623,12 @@ static uint32_t operand_imml(rv_inst inst)
     return extract32(inst, 20, 6);
 }
 
+static int32_t operand_bi(rv_inst inst)
+{
+    uint32_t cimm = extract32(inst, 20, 5);
+    return cimm == 0 ? -1 : cimm;
+}
+
 static uint32_t calculate_stack_adj(rv_isa isa, uint32_t rlist, uint32_t spimm)
 {
     int xlen_bytes_log2 = isa == rv64 ? 3 : 2;
@@ -2502,6 +2508,8 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
             switch ((inst >> 12) & 0b111) {
             case 0: return &op_beq;
             case 1: return &op_bne;
+            case 2: return &op_beqi;
+            case 3: return &op_bnei;
             case 4: return &op_blt;
             case 5: return &op_bge;
             case 6: return &op_bltu;
@@ -3105,6 +3113,11 @@ static void decode_inst_operands(rv_decode *dec, rv_isa isa,
         dec->rs2 = operand_rs2(inst);
         dec->imm = operand_mop_rr_imm(inst);
         break;
+    case rv_codec_bi:
+        dec->rs1 = operand_rs1(inst);
+        dec->imm = operand_sbimm12(inst);
+        dec->imm1 = operand_bi(inst);
+        break;
     default:
         g_assert_not_reached();
     }
diff --git a/disas/riscv.h b/disas/riscv.h
index 4f1ffc4ae0..799d236f8e 100644
--- a/disas/riscv.h
+++ b/disas/riscv.h
@@ -163,6 +163,7 @@ typedef enum {
     rv_codec_cmop_ss,
     rv_codec_mop_r,
     rv_codec_mop_rr,
+    rv_codec_bi,
 } rv_codec;
 
 /* structures */
@@ -291,5 +292,6 @@ typedef struct {
 #define rv_fmt_cmop                   "O.i"
 #define rv_fmt_mop_r                  "O.i\t0,1"
 #define rv_fmt_mop_rr                 "O.i\t0,1,2"
+#define rv_fmt_rs1_imm1_offset        "O\t1,j,o"
 
 #endif /* DISAS_RISCV_H */
diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 68ccd67acd..a0fb3c23d8 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -163,6 +163,7 @@ static void riscv_cpu_cfg_merge(RISCVCPUConfig *dest, const RISCVCPUConfig *src)
  * instead.
  */
 const RISCVIsaExtData isa_edata_arr[] = {
+    ISA_EXT_DATA_ENTRY(zibi, PRIV_VERSION_1_13_0, ext_zibi),
     ISA_INTERNAL_EXT_DATA_ENTRY(zic64b, PRIV_VERSION_1_12_0, ext_zic64b),
     ISA_EXT_DATA_ENTRY(zicbom, PRIV_VERSION_1_12_0, ext_zicbom),
     ISA_EXT_DATA_ENTRY(zicbop, PRIV_VERSION_1_12_0, ext_zicbop),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 85fc3ad8bb..12c5d33e00 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -30,6 +30,7 @@ BOOL_FIELD(ext_zks)
 BOOL_FIELD(ext_zksed)
 BOOL_FIELD(ext_zksh)
 BOOL_FIELD(ext_zkt)
+BOOL_FIELD(ext_zibi)
 BOOL_FIELD(ext_zifencei)
 BOOL_FIELD(ext_zicntr)
 BOOL_FIELD(ext_zicsr)
diff --git a/target/riscv/insn32.decode b/target/riscv/insn32.decode
index 795badc8a7..6805047e11 100644
--- a/target/riscv/insn32.decode
+++ b/target/riscv/insn32.decode
@@ -40,6 +40,7 @@
 %imm_z6   26:1 15:5
 %imm_mop5 30:1 26:2 20:2
 %imm_mop3 30:1 26:2
+%imm_bi   20:5                   !function=ex_bi
 
 # Argument sets:
 &empty
@@ -60,6 +61,7 @@
 &k_aes     shamt rs2 rs1 rd
 &mop5 imm rd rs1
 &mop3 imm rd rs1 rs2
+&bi   imm imm2 rs1
 
 # Formats 32:
 @r       .......   ..... ..... ... ..... ....... &r                %rs2 %rs1 %rd
@@ -111,6 +113,8 @@
 # Formats 128:
 @sh6       ...... ...... ..... ... ..... ....... &shift shamt=%sh6 %rs1 %rd
 
+@bi      ....... ..... ... .. ... ..... ....... &bi imm=%imm_b imm2=%imm_bi rs1=%rs1
+
 # *** Privileged Instructions ***
 ecall       000000000000     00000 000 00000 1110011
 ebreak      000000000001     00000 000 00000 1110011
@@ -1097,3 +1101,7 @@ vwabda_vv     111101 . ..... ..... 000 ..... 1010111 @r_vm
 vwabda_vx     111101 . ..... ..... 100 ..... 1010111 @r_vm
 vwabdau_vv    111110 . ..... ..... 000 ..... 1010111 @r_vm
 vwabdau_vx    111110 . ..... ..... 100 ..... 1010111 @r_vm
+
+# *** Zibi Extension ***
+beqi       ....... ..... ..... 010 ..... 1100011 @bi
+bnei       ....... ..... ..... 011 ..... 1100011 @bi
diff --git a/target/riscv/tcg/insn_trans/trans_rvzibi.c.inc b/target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
new file mode 100644
index 0000000000..7110599a21
--- /dev/null
+++ b/target/riscv/tcg/insn_trans/trans_rvzibi.c.inc
@@ -0,0 +1,86 @@
+/*
+ * RISC-V translation routines for the Zibi Extension.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define REQUIRE_ZIBI(ctx) do {                  \
+    if (!ctx->cfg_ptr->ext_zibi) {              \
+        return false;                           \
+    }                                           \
+} while (0)
+
+static bool gen_immediate_branch(DisasContext *ctx, arg_bi *a, TCGCond cond)
+{
+    TCGLabel *l = gen_new_label();
+    TCGv src1 = get_gpr(ctx, a->rs1, EXT_SIGN);
+    TCGv imm2 = tcg_constant_tl(a->imm2);
+    target_ulong orig_pc_save = ctx->pc_save;
+
+    if (get_xl(ctx) == MXL_RV128) {
+        TCGv src1h = get_gprh(ctx, a->rs1);
+        TCGv imm2h = tcg_constant_tl(a->imm2 >= 0 ? 0 : -1);
+        TCGv tmp = tcg_temp_new();
+
+        cond = gen_compare_i128(false, tmp, src1, src1h, imm2, imm2h, cond);
+        tcg_gen_brcondi_tl(cond, tmp, 0, l);
+    } else {
+        tcg_gen_brcond_tl(cond, src1, imm2, l);
+    }
+
+#ifndef CONFIG_USER_ONLY
+    if (ctx->cfg_ptr->ext_smctr || ctx->cfg_ptr->ext_ssctr) {
+        TCGv type = tcg_constant_tl(CTRDATA_TYPE_NONTAKEN_BRANCH);
+        TCGv dest = tcg_temp_new();
+        TCGv src = tcg_temp_new();
+
+        gen_pc_plus_diff(src, ctx, 0);
+        gen_pc_plus_diff(dest, ctx, ctx->cur_insn_len);
+        gen_helper_ctr_add_entry(tcg_env, src, dest, type);
+    }
+#endif
+
+    gen_goto_tb(ctx, 1, ctx->cur_insn_len);
+    ctx->pc_save = orig_pc_save;
+
+    gen_set_label(l); /* branch taken */
+
+    if (!riscv_cpu_allow_16bit_insn(ctx->cfg_ptr,
+                                    ctx->priv_ver,
+                                    ctx->misa_ext) &&
+        (a->imm & 0x3)) {
+        /* misaligned */
+        TCGv target_pc = tcg_temp_new();
+        gen_pc_plus_diff(target_pc, ctx, a->imm);
+        gen_exception_inst_addr_mis(ctx, target_pc);
+    } else {
+#ifndef CONFIG_USER_ONLY
+        if (ctx->cfg_ptr->ext_smctr || ctx->cfg_ptr->ext_ssctr) {
+            TCGv type = tcg_constant_tl(CTRDATA_TYPE_TAKEN_BRANCH);
+            TCGv dest = tcg_temp_new();
+            TCGv src = tcg_temp_new();
+
+            gen_pc_plus_diff(src, ctx, 0);
+            gen_pc_plus_diff(dest, ctx, a->imm);
+            gen_helper_ctr_add_entry(tcg_env, src, dest, type);
+        }
+#endif
+        gen_goto_tb(ctx, 0, a->imm);
+    }
+    ctx->pc_save = -1;
+    ctx->base.is_jmp = DISAS_NORETURN;
+
+    return true;
+}
+
+static bool trans_beqi(DisasContext *ctx, arg_beqi *a)
+{
+    REQUIRE_ZIBI(ctx);
+    return gen_immediate_branch(ctx, a, TCG_COND_EQ);
+}
+
+static bool trans_bnei(DisasContext *ctx, arg_bnei *a)
+{
+    REQUIRE_ZIBI(ctx);
+    return gen_immediate_branch(ctx, a, TCG_COND_NE);
+}
diff --git a/target/riscv/tcg/translate.c b/target/riscv/tcg/translate.c
index fdf9c39bef..11ff0387ac 100644
--- a/target/riscv/tcg/translate.c
+++ b/target/riscv/tcg/translate.c
@@ -870,6 +870,11 @@ static int ex_rvc_shiftri(DisasContext *ctx, int imm)
     return imm;
 }
 
+static int ex_bi(DisasContext *ctx, int imm)
+{
+    return imm == 0 ? -1 : imm;
+}
+
 /* Include the auto-generated decoder for 32 bit insn */
 #include "decode-insn32.c.inc"
 
@@ -1233,6 +1238,7 @@ static uint32_t opcode_at(DisasContextBase *dcbase, target_ulong pc)
 #include "insn_trans/trans_xmips.c.inc"
 #include "insn_trans/trans_xlrbr.c.inc"
 #include "insn_trans/trans_xsf.c.inc"
+#include "insn_trans/trans_rvzibi.c.inc"
 
 /* Include the auto-generated decoder for 16 bit insn */
 #include "decode-insn16.c.inc"
-- 
2.43.0


