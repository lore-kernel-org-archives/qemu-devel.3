Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E07F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Hw5wLcwo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQL8-0004G7-Pa; Tue, 01 Dec 2026 11:04:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJq-0000TW-Ae
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:02 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJo-0006NL-Jt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:02 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso57888145ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140979; x=1796745779; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ehs1P5BYM4EpDSc/flVconG6YV2Ue2tqiULWrTyy1Rw=;
 b=Hw5wLcwoiXuMSLHvFonR70aGlZmklGsbhlF0zrF2iWTvRoefodxfT+Sx0Xi/XB6U9T
 YGTVHWko+PemdOP+NoeFtdfeC6fZHWVZT6mBBhPHS9lon0xQjrtshB1oJuiYRUKHfPwN
 W87IVYUq3J0pD3yfrt+xPwppeTPn+roudXqSbPFrkFe/UHYvFj3D5LXCAVyoH8BwVHRd
 oUqAi47LJ4eZN1OszF1cnAUct51lB3lApRjbQNNFMAnGhwa7060ioagFDbvislR63wfg
 MpmVuIgm1M7BtrsytOlUhVOiCCH0S8asotW/4qr9/Um2vKOsQId3TEEmJ99s0a7creEQ
 h/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140979; x=1796745779;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ehs1P5BYM4EpDSc/flVconG6YV2Ue2tqiULWrTyy1Rw=;
 b=fomWkTgN8cGIfqvXl35vBaJiJfab0P1bscBvuhBKgHfKbcpVuFzjIB9p1adswjcCAL
 uN1U8utiUDO1uFSMa+GIALfpnwzyDYR8TYUyRU3m8tF6PKstFcWA0LAloNTDISMW1gQf
 NcHRE/mgu2bRuCG5FtWvByPjx+a5yFznfmjDIqzQFKBTZSIAyJgpLCS+vK410ngsEIHy
 n6r9z37ihBN5WUhibBzEyHnmcFqlXcWma1FHuNGHwH6NHlKVQe6CZ+hjNJJWTdQNRlvW
 9JRnRAEUkJ8nRlos2FgaSMwaRIw5Bi0BSN25fu1elf08cn1YdM5ySCJlg10fqp1i+9en
 b8Cg==
X-Gm-Message-State: APuU4Z9uUsUAUsXylCE1lAoDiXdB+wm3hhZ0+hy2hFwqldP9q6jlIcyT
 BItFeeKJyZNzySxgR4mHkrACx4fQEQZi5ouWUFUOstZG08MZ1zgybU69BCDGfjcpJrN9Yqs1GHU
 lDIkW0324SNrxBPg1vF6+LWPdxMHzvi1ilr6JOIfVBIUTxpT1o0mIwIGBlKwiu6lTWErogXWHrU
 T5qI1VJnoFidiSkDDNi90QsZKWv9j71ZvEkMeD6wg=
X-Gm-Gg: AZFdTZfgqJ3KUsYhddBm0OnIXO/wSqdep34lc3qOIcqOWZJTC5/SaHKGxfWKWwUysg5
 s5On5TlRWA26oZwLgxOPenunO5ZGuRX5vkL84Mr9Kjz3pONwrMGlXeCaGsmSzPRfYtpjqCctfUG
 i/nEegB+oiURSiSS9+Hl9yGdLJbiD9q4Thuz1vS/QavmswCVzjINF/3hE6Vpaa3WrrMCFYhvA7O
 6Z/me8Gy7Cy25E8fBrwoNp9cJ0gBQjeITZDMRYdrqh4L6ks76+P6hGolDx6FgIkG1bwvygnNCSq
 5KS8vdURYNbcKIA1CPFO3/8sZ0ArT1sbegKOSL9/a9h88a27X4WxU7Z+jTO66ULDc6N28S13vrN
 DoMgschw+iPruPjzqFCEmDWzXGuazZSIRZ3Av8Viz86tm+bt0pNLQECBM18TBW7JF5S1o4i9WT6
 yG3J3fsY1QZG4knAhQLtK06qVb/KDS5SAwJbfhamVZC9ht2XGTQEst6sa3oeunYPf5ECsuVgu8P
 /HWH+ZpEgErrcvCLsuqajy+wFKm8GHSwzq2SHPIUvZoY9awoNlTBlc2kdYQsbWufmKygc6h6Yue
 wEqsM41VYEA77230NlTPIjrxijWfAMIFjPK/QkYdzw1Mkm7V0hQ3tLp9uyo03VhUPX2L1y+6FZs
 vMK1Xg5xMIyDMQ1AKoXhFxMApfgUZ3pA4jmSZlMRmWLHjvuKTJRracNepdYW2SsRorCs9kGObq/
 DPagF3l4E8jfvUnA==
X-Received: by 2002:a17:902:ec87:b0:2ef:da34:7575 with SMTP id
 d9443c01a7336-2f0f4d08cd5mr207591665ad.69.1796140978914; 
 Tue, 01 Dec 2026 08:02:58 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:58 -0800 (PST)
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
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 35/38] target/riscv: Add implied rules for Zvfbdota32f
 extension
Date: Wed,  2 Dec 2026 00:00:55 +0800
Message-ID: <20261201160100.1911581-36-max.chou@sifive.com>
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

Add implied rules to enable the implied extensions of Zvfbdota32f
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 6a3875f61f0..9a1c20006b7 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2926,6 +2926,15 @@ static RISCVCPUImpliedExtsRule ZVFQWBDOTA8F_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVFBDOTA32F_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvfbdota32f),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32f),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVFWBDOTA16BF_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvfwbdota16bf),
     .implied_multi_exts = {
@@ -3154,6 +3163,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVE64D_IMPLIED,
     &ZVE64F_IMPLIED,
     &ZVE64X_IMPLIED,
+    &ZVFBDOTA32F_IMPLIED,
     &ZVFBFA_IMPLIED,
     &ZVFBFMIN_IMPLIED,
     &ZVFBFWMA_IMPLIED,
-- 
2.43.0


