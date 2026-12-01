Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DA4606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WJmQZAh9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKD-0001Gq-SP; Tue, 01 Dec 2026 11:03:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJX-0008GJ-JX
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:53 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJW-00057s-1g
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:43 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so73238845ad.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140961; x=1796745761; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T35NvzoLbOfDvWeYqE7cc1AuHOcsGqzNMLynHJ3OKI8=;
 b=WJmQZAh9QfrrriPhui9AqS/nLm9g54wgU/m85XfkfB37g6Fzy+MX7an9Rrz6rQSFtt
 /lXMU+QG1q92NFS8I40Ubt9qk8uDpFPsHmZgEhfE39F2hvuW4m9aOcVCyL1dYq691Tif
 zRTrf1sTuNOR3eEkbRp4suV4nDFHqptyH4px6jfwCGy9Dru5+01zyGGvaK0wrTX0tsIV
 dyzJEyIQR2khGfgOHW4zC8oR0rgtmafdJgzVgIPedyO4KbQdqTTyzEbAwlQC4qThHXsH
 Lc+Jde2bBeXgAR/vC/M6u6MU+xg0adJbPc/w+tyzE2gejWtsBGQEDUKaZ/jEwxSaLEWC
 qlpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140961; x=1796745761;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T35NvzoLbOfDvWeYqE7cc1AuHOcsGqzNMLynHJ3OKI8=;
 b=vC4xWqZSEO8NPd33LByU9Q8rWdILdzCBJZh5Gqk5K1IX7WUiS+BGEndsuyBRNem4aQ
 PW2gQdiwZJqfBHNj0IJRtIJwHfATtbmJ9ZZSrZ35tlEYIpwjZb4fm6/aQaw8pE41lxVK
 CaW+myJOituYXGeG319MVeWgnR7aRrd86dFG3Q6TSDf3xXFfRAiysXrL6gp94llSkBKn
 9gWZxAAylK9lVEgjpUWvtQrWcZAHekhf2bgRKJgrG/DncAs3tzbgfgqiP/7M/4D7QuQp
 lSpI9NJxbhG8M+q8PwCVamJSt2s/6f92dY/RRNe4u6c64bsx5NWVK2PJoGgjdEqxEaQw
 OvZg==
X-Gm-Message-State: APuU4Z8g16iybolsLXPpez+qLdfNdkaaOW5GhjARSc61OqlVvuZSD7Fn
 AzdW9w3qkM8m9DuFf4yGfcXz9R6p+265MHmEuc4om1qojnwlIVI6gYEWCZ+IQocFM1Lz2/kep5x
 o6RiPBDs5md9ufPPXKYDbiDM7XPLg9mTS1bHpEBuXTAEYhv255z7WPRSwdM6lX/XRyT3uJrC3rK
 q79K8YRapdCbkFf4lhJQHDraHTFsI6QAHQmcXi0/w=
X-Gm-Gg: AZFdTZcOAMQo3FBT+OpNHnFLyuHib/6rxUsiU211GpFUsmMvR44/LcvNpmu2EVoCZ0d
 uRUz48pUriht3BiCU7UdYuDyIpCbPjA3olknFkd9gWuqXyPlCfYYs7Q6Yj3SMBY9CncpaNKkI1k
 /3IgeE99IuFfIjt0EYqjd9OZm1MhxqpV/aHZrQYdWDVsvbgBK7FphVTQtkcB5CjBhpZhYWaOJTv
 NqMXdWbbWmV3G4Uhc2WT1ScvS3fFW9RikC7jvx3ronyeKQIBQHgDlyTXJwABw9MX4D2yG/0zILp
 TZJa2KtQcT/KILR+YppmZrfWecgU+EMU3gsUzkebuiKAoWWgRk1FB8l35bPJOEsWq16ofvTUtoV
 i4Y8anDaggd53PwOMGTHWTeTwbknuoiinvscR8HbZCn+JQ7gdpHczxb32v7UrffY6vv+s4F0ctt
 xYVgkUrNmA6viGAwH67JXy4ZdBwJHsmwDcgN7c3i9WS2w3tAhqOr8fbwzZebgr9jm38C2gVPKNu
 Oc29G8HNjA1INGGKKFvZTYIfDjNXsLklL/wYgyU/3CqwQI2aW5+3MUQhHwDowGWPfUP1wDS9rQi
 8RaAlvUx/gPhnPw7RiLSSY+5WBmVSrsc8PU+6zus3Ng8EAfgidLJSYNCHJnzfHkU7CAZh9Z90eF
 flUHqoOEUUPhHqWLJur/j5bZoAi4dXEo6oAfOsVHfkun2XoIlIvk+UieE3MlPRBS2y/v0HHq+88
 3dscf1kSxbrugqLQ==
X-Received: by 2002:a17:903:b0e:b0:2e8:e17d:c8c3 with SMTP id
 d9443c01a7336-2f03f1da4e5mr365228245ad.62.1796140960473; 
 Tue, 01 Dec 2026 08:02:40 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:40 -0800 (PST)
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
Subject: [PATCH v1 29/38] disas/riscv: Support Zvfwbdota16bf extension
Date: Wed,  2 Dec 2026 00:00:49 +0800
Message-ID: <20261201160100.1911581-30-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds support to disassemble Zvfwbdota16bf instructions.
- vfwbdota.vv

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 1 +
 disas/riscv.c        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index bb01ebb8a6c..b24ffb45d8e 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -608,6 +608,7 @@ OP(vfwadd_vf, "vfwadd.vf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
 OP(vfwadd_vv, "vfwadd.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfwadd_wf, "vfwadd.wf", rv_codec_v_r, rv_fmt_vd_vs2_fs1_vm)
 OP(vfwadd_wv, "vfwadd.wv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
+OP(vfwbdota_vv, "vfwbdota.vv", rv_codec_v_r_ci, rv_fmt_vd_vs2_vs1_ci_vm)
 OP(vfwcvt_f_f_v, "vfwcvt.f.f.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfwcvt_f_x_v, "vfwcvt.f.x.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfwcvt_f_xu_v, "vfwcvt.f.xu.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index 0534b8f4d64..af41c2204f5 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2647,6 +2647,7 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 36: return &op_vfwdota_vv;
                 case 38: return &op_vfqwdota_vv;
                 case 39: return &op_vfqwdota_alt_vv;
+                case 44: return &op_vfwbdota_vv;
                 }
             }
             if (((inst >> 25) & 1) == 1 && ((inst >> 12) & 0b111) == 2) {
-- 
2.43.0


