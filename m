Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7774D606A33D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=LoVwpQle
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQIn-0007QF-K6; Tue, 01 Dec 2026 11:01:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIQ-0007ID-PV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:34 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIO-0008G6-Qk
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:34 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f03920c477so99981825ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140891; x=1796745691; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KvJrJkQYbrS6+k4m2nDJYmj2xeHkojNwhXMVRNkv1WY=;
 b=LoVwpQleWV7rCPbUV+OJ8QjdLLE0u1Ia2JyT9jSiWEEgk6NNPeIdmL75NNv3MGSk2r
 AzetFxph+psfGe+MqePPMVD+0/0COmQyZgHlIPGDat82afgH8olG0mWi69C3sxVZ97jF
 GDS+Q8oeiOxsoAFavHUIVpdK1ee5orx9XOlTs81WJ/y2U8gfg+pCfJgKItVVyt6DJq9u
 SiUKD7Rs/iFZZ0oe8zmLk7GjpmYADwPlOqDkVvrZBe2LpEH/w+NS2OmNmK0X0LQCyrNl
 VeY9b1vIMyDg8bwVC5YqQtBKTUUdP8xV84Fi0LqA2RsTnWFPi53oEq0uJp0R7H44tV3x
 k3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140891; x=1796745691;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KvJrJkQYbrS6+k4m2nDJYmj2xeHkojNwhXMVRNkv1WY=;
 b=mrrJOOnHJK1nkwdZ7AmIN4moGbUfP+9KbROozRz8SQDoBCSl5nO1CcMnebdGEFSCyf
 aW5HV8ObT2Jy/7uPzOFi3TkahpFvtNI1OSsCIbBc+8pCnpgs6N3u9Luisw1HdLOrgBXj
 ju18xyjbezHZJ4d82FqTyMObuWbspXQ7nBrhvYK6gl2ZJF+mPtxgNPDZmw0kqQCGunf2
 Tdr3o/YyqqlCruiynEnDFXmBwbUGbm2gZoS6TeL1hABYPR+8avro771UOg2f8zGerqFc
 VBGM23vDoP3f8+wVTIE+RQplBBvhOyVK93WfnoG0Hnw+v3ggzELNZw3gfuoq39eqy3iT
 VXew==
X-Gm-Message-State: APuU4Z+1wKueVAKNO19g2+c5tx49zXx1/Z37d8fnNIuRfB9lH5pMfq3o
 yEnqY+pai0wK8HtAd1MakKNT8abLs9Up/bGNwWEQZ4fC22oqEhRPf3t72MPDTS+BxfBglDlXz8M
 q7gP/PKhD9lNd2GFzladBkftpPIPKbvDtEx1LJcCFeFu1nTOLyj11gDI6wQDkyx2H7YRe8uQHiY
 LcmozHNiVCLxCeV9VBnQLmOobjczWg24xpBF/4iiU=
X-Gm-Gg: AZFdTZdts3ffxSX8ftXp4/VoorbIfuXTw+MgrUvTm5z9zGakML8VLLO8VW6sOcYV55L
 4dw61RtLB1gUCsA/iopAUmIzQXDepFW8IpGBmmarSRTxjaFdanZRw/Uc7dLpYYVsMOEL0bqSxWl
 u+rd3I7wE2MVXTMCAVQ69wr5aN5DMGXPCNrn7wsy5x5pSVvEqUk6qQV7a/0FQtSbQDpdD0uDLBV
 QSZTHj/3+a/LsxwuoFCab1w8qKIoVcPcrDn7R+8IO1VVcEusdiDrsxLvGAsbiJKVVJ+BLCUkZ6+
 l3Oo0boSyfpdToSnHdsMSdjrayaddKPDtFeE5fe2uuKtc2SS29L0EnCiF4wed+YvRrk283saPtt
 fz3bAkao2rxfCXQDvEZpMqCjI69imDq98cHNBjIkf8+d1Pll4HEla6TDHKREd6fyNEuUmNhY+2w
 9ssaHhgfJdqZeYBLI6e1sfo2inmywGPWZnXstqFdbHrEufhOldUTqm2cL3UFFq7YeoAZ1eUMweL
 KwVnsvfQDA4ZSHZkD4UXcntPKJfkYp4hI+xkCFs0TT6vVEeeS7ZemIK4T+dlorirNfnBstpNCEn
 SBoyE5yS+D357LvGPRR7emXZoPwpFHB9x/PebkiRMYJjwdvq1QfAIIXq36Q2IJq10CTQ9COdr9V
 CUI5YOPiUj9kCMvYx9Br1xxVoJFgZ9IxTD2fsbwJ9C7Y1p+jC5EoIkifwZZmwLjijqwJRBZFTrw
 csYbbv4Mzh88YNGA==
X-Received: by 2002:a17:903:32c3:b0:2f0:6576:280f with SMTP id
 d9443c01a7336-2f065762a04mr418483675ad.19.1796140890814; 
 Tue, 01 Dec 2026 08:01:30 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:30 -0800 (PST)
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
Subject: [PATCH v1 07/38] disas/riscv: Support Zvqwdota8i extension
Date: Wed,  2 Dec 2026 00:00:27 +0800
Message-ID: <20261201160100.1911581-8-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x629.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support of Zvqwdota8i extensions:
- vqwdotau.vv
- vqwdotas.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 2 ++
 disas/riscv.c        | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index 425473ee61b..ec767ccbf8b 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -770,6 +770,8 @@ OP(vnsrl_wx, "vnsrl.wx", rv_codec_v_r, rv_fmt_vd_vs2_rs1_vm)
 OP(vor_vi, "vor.vi", rv_codec_v_i, rv_fmt_vd_vs2_imm_vm)
 OP(vor_vv, "vor.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vor_vx, "vor.vx", rv_codec_v_r, rv_fmt_vd_vs2_rs1_vm)
+OP(vqwdotas_vv, "vqwdotas.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
+OP(vqwdotau_vv, "vqwdotau.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vredand_vs, "vredand.vs", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vredmax_vs, "vredmax.vs", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vredmaxu_vs, "vredmaxu.vs", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index ca0d6e90b37..2acded0c915 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2634,6 +2634,12 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
             }
             break;
         case 29:
+            if (((inst >> 12) & 0b111) == 0) {
+                switch ((inst >> 26) & 0b111111) {
+                case 38: return &op_vqwdotau_vv;
+                case 39: return &op_vqwdotas_vv;
+                }
+            }
             if (((inst >> 25) & 1) == 1 && ((inst >> 12) & 0b111) == 2) {
                 switch ((inst >> 26) & 0b111111) {
                 case 32: return &op_vsm3me_vv;
-- 
2.43.0


