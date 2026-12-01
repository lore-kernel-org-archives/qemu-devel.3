Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32156606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HGosN7L/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQLL-0005V1-D6; Tue, 01 Dec 2026 11:04:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJy-0000j5-UQ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:12 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJv-0006Ot-RP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:10 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f020d0169eso59606665ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140986; x=1796745786; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=13EDeSlqL+uDdFeVdgBxRhVf48/WQPHEtPKc2q+8Kao=;
 b=HGosN7L/5F+1MY4gu2rNROKzKifi4X8ms34+mMo2lv6TC6/83LWDJWoRRk3g5Ij6IB
 kx8oefToL4vvKfhu229IQBAoKcGTWfRHcr+/NnuxoJ/uyqHhCHHIiYLS8EZtPHusxLfa
 MrQ/P9CxJy4bBaXd9CyxRJ/UvRpdsMBqtZQlXLMdXJM92lo7iDYs3cU67xkoxJraaa2O
 W9l1S09gAfPHYu4B6panB6yqtKeO77FwEmB3TAIC2G5bmPCqtIdBJoDlmNoSb/VAhvpP
 LkzsuhFylI1ywiV8Lh85F6UKAB0jUvzDTczG9KOIlwgQgCCXcTbs/Fw4iFO/pAdXtuP2
 wI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140986; x=1796745786;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=13EDeSlqL+uDdFeVdgBxRhVf48/WQPHEtPKc2q+8Kao=;
 b=TEb/HNoTVUTGfEn0cvXbUyseXvKg4YJqHSuUK32yDZT8sb2i1pCFXzRnTfP5C1Uadg
 jEos3wiKpFtYYr40bUVQV4UdBU2k+sRf78ZLkUnk3ceX7ovJ3cOTznnC7+uWVLuhoDSU
 dknVQ2n060BW/dE4yqv+kSuBVsLg1SUKi32ULi2HpkAgiKYjJZdkpoiES4srSBPhJbcX
 Ze3jM2V/narcRP6o9nhV/WgqzWq95aWsC+iv5bVmeLSNOSIXOx4JLvPbUCOp6rQc3S/t
 79LjqOeyqsMYqtG5v/N+8sdHhbDJkqoOEl0LPIP2pRFXgkR6rWtmWWs+zgMGSlM1BOES
 Ge/Q==
X-Gm-Message-State: APuU4Z9ZgCjM6DD8OUppZ7/LBzmv6GO+LM3favzh7KlyGrRevvK+1U84
 579d9vlvFDoXj1hHUO0P8l+dXfUEv8cZ50XCGOYGulpbVBQXGenvr73qNI+cbidd8TraO6IsGEB
 0qOxmEU2N2gBe7knRwLnIVweN+RBCyZBTa2nowOXj9QRI5vS7mf3Dq+afDZY0cpEcW8B8UPZ7Wg
 e9P9gPRwiJIk8lsOlBEKKbmXU8BnEjryFBfDkwvz4=
X-Gm-Gg: AZFdTZcx6vTTde2F+zkWF1Y6GK5m5wcYIJsC6aicrZpP1czd9596cYOPhAD5SPQIttr
 oFuhA0pmfo37Au+CwLZRQPnLT42HoFtG0Sj9dENnZPBXBl9L6MiU8FPeTvaYsg3yaQoYlqlKPsC
 Zq2ttMOPa8WIbtiSLr3SlHE7oDw2ZfiSKbpTvCJo/hgYCuKRM7LdfZd7SOLDjTt7R6Z2Y9gw+nh
 qwT2yNp6Bn24zxsJ+Kq6/DVZd7YDczFkpMcKrKSbqs8x2HIUDJYuETx4dnhKNtaCAT+FVxFJuJV
 YA1thgdD/7Mu+KHi6MZdPWZ9bN7O9drO9zeMFlLwhjnAgVokv2eMrpPtWgkoFRLtDg6RJAuCaFW
 y27WU2kGpWPHabfhhYkg/AS6jmJyyMZX6qgNPdgKv+UAwSJUJf3apu+7CYWeSWAqSDPTkyrXqY+
 UxndZMzz7A313RrSBgzF6pu0eAqe1hJ1ilSEwfvXkmoUC3LTPMBkGmT9g17VZhM1PDBEP63iEid
 SgMNllGEwLJhH5b8Yxc+ducd0yluO4Q/XU5XOIr5BSypwZmb+vSzSc837KjbTuyKISUlC9RRozi
 p1GzAQwlRqBDd/uaJxloAzWO9dkEUDxixnEGIGxFlV8+ztTyT3BC1iSBkGLdY5tg5CPAyYMgnPh
 n/3+GOZ6iAtB+4AE1ZDc3gXSlRA60kCzrk5r2yuUBMp/A7eOCEo1vsWbGq5E6NfUVRHNXDIv8xO
 Nw64nIFCQSnODO7Q==
X-Received: by 2002:a17:902:cf0b:b0:2ed:4c7a:31e4 with SMTP id
 d9443c01a7336-2f03ef59365mr378301445ad.1.1796140984772; 
 Tue, 01 Dec 2026 08:03:04 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.03.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:03:04 -0800 (PST)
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
Subject: [PATCH v1 37/38] disas/riscv: Support Zvfbdota32f extension
Date: Wed,  2 Dec 2026 00:00:57 +0800
Message-ID: <20261201160100.1911581-38-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x635.google.com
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

Adds support to disassemble Zvfbdota32f instructions.
- vfbdota.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 1 +
 disas/riscv.c        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index 58f6ddac35a..779fc26a27c 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -538,6 +538,7 @@ OP(vdivu_vv, "vdivu.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vdivu_vx, "vdivu.vx", rv_codec_v_r, rv_fmt_vd_vs2_rs1_vm)
 OP(vfadd_vf, "vfadd.vf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
 OP(vfadd_vv, "vfadd.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
+OP(vfbdota_vv, "vfbdota.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
 OP(vfclass_v, "vfclass.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfcvt_f_x_v, "vfcvt.f.x.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfcvt_f_xu_v, "vfcvt.f.xu.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index a124cbb4bbe..8330ba34a30 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2647,6 +2647,7 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 36: return &op_vfwdota_vv;
                 case 38: return &op_vfqwdota_vv;
                 case 39: return &op_vfqwdota_alt_vv;
+                case 43: return &op_vfbdota_vv;
                 case 44: return &op_vfwbdota_vv;
                 case 46: return &op_vfqwbdota_vv;
                 case 47: return &op_vfqwbdota_alt_vv;
-- 
2.43.0


