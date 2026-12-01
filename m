Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AA8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=CILY/fWS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQJq-0000QN-Qi; Tue, 01 Dec 2026 11:03:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJG-0007zg-5b
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:28 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJC-0003f9-94
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:24 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so69942805ad.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140941; x=1796745741; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WCgOJs/dxur+AhMfYCCpDLYCbXVgsn0hhhU65yKgzC0=;
 b=CILY/fWSO0oM2ulxrZ6WtWzRpFx6rx/8KC10otblgFy34MquEDSI6x6MjQr8tuFBJS
 jOcTvYuhgqoVi9mKCRbYS16Ny4PRAS0V1FAadhXvHxDTvIh8vqPTkpqGKfEGDAPjZhce
 mxInKRigqro176/AWf8SW0xbORaawnJNGuDtwXqUhQeQXQni1KL9vQiuq82/dbuEqfpG
 +20hdse4G02WRJnWNO6wy2rctHPp+KhWNl8mXa5EmfdRmZJWgqv2XOQfhxbeHvG5EyB5
 9KJbw0rvQCBp8i9SE+GQ46IG5r+kADIiEYLC1Bl0Ji0CGImy5iPdjxTgNq6lVBZMefot
 MsFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140941; x=1796745741;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WCgOJs/dxur+AhMfYCCpDLYCbXVgsn0hhhU65yKgzC0=;
 b=bN9ViJTODlW44C3lx54EC4jkjEoU0DU7RMVYKtCFc6L7EJvHA+iC/hj6gR7TqjKpDI
 2v6XWzUOLm2TVyK8erAme5nAa9WJvHnDF//nt5ZQjLgrhP9GSxFirpoYK+/6edRYoWe8
 GeKBXEGQYIlucVoPHHROcPZGlZn3TOTXrTj8gy1kacGUQzvn0c5QsxbVirqLSeQHbbh5
 tPcVSMjr31hWDlc8x3fSpolTHS+/ry7UurqhMIPNmGgZ5FTuAYLd/SzQg94XDa69swlw
 acCixDDvULntCZHpxNqkzG1gKomNYN3Son/0Ln0MooM0dP2MxeRvzMXEzLaTvDLiDJsA
 76zA==
X-Gm-Message-State: APuU4Z9LDx6OB9JNcDrHkWPAZISZpxV2rYtn790t2YVeZhc1RJGAAVzj
 9dMcf8qE9fFYLI6cQsLfXk+tA6Wy4ldIMU9MsECj6naXvRApd4kwi1rdazjQEs+fiRv85ePZncO
 tCIdk3md8yVDCvCd8b0NMW4wTu2Qt7n1cjhlv1EOSsfRGGdj55d6NsJO16gHSSXoCoY3wDVGIQa
 DD98qvzAuCi7Ko9+xZFw5mks5H5bKJlr6iMBP48MY=
X-Gm-Gg: AZFdTZdgIlYtYGwURpfIH7LZb+dRCHJDoiUUo2ARP9lGc+79XtrKaWAPGNes/i6vSR8
 iMOifu1R926A9WPetDAJUrNNTaBuVRcuSMFHD9EprDdXX8xEuz72bD0ksd2h9T4VHDWfrlYV6tO
 8YHdLqxnUbGTvwhfkphvlIdUpUDvXOHek7FhpTsWOtthva0y08KNtikF8dkZPXpRtoZN6PJhwmN
 fdVRdKVbo1xu9HOKhOGd5HUpydQNlPQaMLYNq2ce34n7+Ph+AUxc7OGrVgnTn+aSSwacWtll6Xn
 dDQgisvrIgXCR5l4ofHbvLQDsiHh+YyVYZmni2GrF0UoTPYUkLyzAivbdmXCzg4vE6k+/76hfXC
 wMEBUaHC0p2FsPkvxnS5TfWcQ1AzGUFMq12XawI7bZTlGnOEpTR5cVYdoK2sd8AM+rplAPXeBXd
 VbXJT+mSUG4BphSChleM4ZmQbX8keHgSevi4hOpnbzdjqdWNuXKaxMQ/4bGgbiAVidisMbEgufo
 DDlCN8YiBn6luXdza0bh2sA/KGNtrsgDWqufTLBRLT2tWyWbvDZ6w7hPAxIP3Ajm2QFYD2sQJm1
 qXDvSeiB6oSZuCFXlBNLrdQuL4tJD0y9fVRhgOvydQMJvVVFqJsideh+sZA+E3n0YH1GC9hGJ5O
 loRbBZaZoBTD2pcyyw+ePXmQVLrIhnllhy+6ePODuHq4IWG8vpc8hG1GnjMxUm1kfpWbUJm9dsZ
 7NXgREEHv7kqLck9w=
X-Received: by 2002:a17:902:f54c:b0:2ed:2176:2455 with SMTP id
 d9443c01a7336-2f03f15f6c6mr351385675ad.38.1796140938958; 
 Tue, 01 Dec 2026 08:02:18 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:18 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>
Subject: [PATCH v1 22/38] disas/riscv: Support Zvqwbdota8i extension
Date: Wed,  2 Dec 2026 00:00:42 +0800
Message-ID: <20261201160100.1911581-23-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support to disassemble Zvqwbdota8i instructions.
- vqwbdotau.vv
- vqwbdotas.vv

Zvbdota instructions encode the batch-column immediate (ci) in rs2[2:0]
and the vs2 base-register group in rs2[7:3].
Add rv_codec_v_r_ci that splits rs2 into dec->rs2 (base register) and
dec->imm (ci), and add rv_fmt_vd_vs2_vs1_ci_vm to print them separately.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 2 ++
 disas/riscv.c        | 9 +++++++++
 disas/riscv.h        | 2 ++
 3 files changed, 13 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index 5ba29f52976..bb01ebb8a6c 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -773,6 +773,8 @@ OP(vnsrl_wx, "vnsrl.wx", rv_codec_v_r, rv_fmt_vd_vs2_rs1_vm)
 OP(vor_vi, "vor.vi", rv_codec_v_i, rv_fmt_vd_vs2_imm_vm)
 OP(vor_vv, "vor.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vor_vx, "vor.vx", rv_codec_v_r, rv_fmt_vd_vs2_rs1_vm)
+OP(vqwbdotas_vv, "vqwbdotas.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
+OP(vqwbdotau_vv, "vqwbdotau.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
 OP(vqwdotas_vv, "vqwdotas.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vqwdotau_vv, "vqwdotau.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vredand_vs, "vredand.vs", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index 0f609cc06b4..0534b8f4d64 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2638,6 +2638,8 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 switch ((inst >> 26) & 0b111111) {
                 case 38: return &op_vqwdotau_vv;
                 case 39: return &op_vqwdotas_vv;
+                case 46: return &op_vqwbdotau_vv;
+                case 47: return &op_vqwbdotas_vv;
                 }
             }
             if (((inst >> 12) & 0b111) == 1) {
@@ -2999,6 +3001,13 @@ static void decode_inst_operands(rv_decode *dec, rv_isa isa,
         dec->rs2 = operand_rs2(inst);
         dec->vm = operand_vm(inst);
         break;
+    case rv_codec_v_r_ci:
+        dec->rd = operand_rd(inst);
+        dec->rs1 = operand_rs1(inst);
+        dec->rs2 = operand_rs2(inst) & ~0x7;
+        dec->imm = (operand_rs2(inst) & 0x7) << 3;
+        dec->vm = operand_vm(inst);
+        break;
     case rv_codec_v_ldst:
         dec->rd = operand_rd(inst);
         dec->rs1 = operand_rs1(inst);
diff --git a/disas/riscv.h b/disas/riscv.h
index 4f1ffc4ae02..34050583c96 100644
--- a/disas/riscv.h
+++ b/disas/riscv.h
@@ -138,6 +138,7 @@ typedef enum {
     rv_codec_k_bs,
     rv_codec_k_rnum,
     rv_codec_v_r,
+    rv_codec_v_r_ci,
     rv_codec_v_ldst,
     rv_codec_v_i,
     rv_codec_v_i_u,
@@ -254,6 +255,7 @@ typedef struct {
 #define rv_fmt_vd_vs2_vs1             "O\tD,F,E"
 #define rv_fmt_vd_vs2_vs1_vl          "O\tD,F,El"
 #define rv_fmt_vd_vs2_vs1_vm          "O\tD,F,Em"
+#define rv_fmt_vd_vs2_vs1_ci_vm       "O\tD,F,E,im"
 #define rv_fmt_vd_vs2_rs1_vl          "O\tD,F,1l"
 #define rv_fmt_vd_vs2_fs1_vl          "O\tD,F,4l"
 #define rv_fmt_vd_vs2_rs1_vm          "O\tD,F,1m"
-- 
2.43.0


