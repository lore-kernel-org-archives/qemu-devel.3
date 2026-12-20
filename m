Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBD2606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 07:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oakc3mlc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfBIt-00075z-VD; Sun, 20 Dec 2026 02:25:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xfBIq-00075F-4p
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 02:25:56 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xfBIn-0006hS-9w
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 02:25:54 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso1733589a12.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 23:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797751552; x=1798356352; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZUfOzwmIAx7ybtVf6p/eisS+wuLaOpLDF6074THZF84=;
 b=Oakc3mlcw4OX1uwmSy3Qp4hyXBxVzmVwVH/PL49fkm19B9Db0Se/UaDk9SR2hsdIg5
 GPgSMGuxTA+he/d/YoN41zGdoaGnlARMWnnhwR1hGI7LG8gIuD1JbsA1lwduN5r1lA7S
 7vRxqenROEgzjCu5nWaJqCJ1yadpX82q/urJMSsvSGBGVot532tvVIrEKnIVIv8X2KLC
 Bh98xZv6RnRJDgZ7fNuPI2omf8IZO37dLD1dJnrczbOIvJR88ZlPr2p4FGbjOKLvENli
 ysxEvQKWxBjKlCKX9gTXIYsTz56INlB7QvpWJsQK50UhwGks8wpu7H3TFXt3k1ak6aIg
 Snog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797751552; x=1798356352;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZUfOzwmIAx7ybtVf6p/eisS+wuLaOpLDF6074THZF84=;
 b=DkdD4AKS3G7fhHGVeQOejULL959KFCpgwUAH2h4HJtxHkF0uwgMVJqMwLpSSDepmyX
 /xVOLd+kuTZvL27Ywd/YssANKKd7P+S/fAt9xERDR8jFQIl/H4888kMjUBa24M/KEcL9
 cy3E6AA2i5N5iY3cIHsYGNfiQf3ggIPIbIPxjFxOluPPbobuRtWJ4fng42b9lyPhEpzv
 PS6I3xOiAS1vodbd0ZoiYQntEXDofOPx9Eah+/7z8qsXzw/Z02UtXfGy5lFKeo3b3e7v
 sLGqq5BmAUAVwpjRnyyaIbBKnoAcDCC3vIuxtVkNAgnk2lOn0RGcSx2aOg+iSzTf3RdB
 Y+ag==
X-Gm-Message-State: AB4q+uHrmJ1R6h70jBeHhyyPtOmz8fB0dsqAh77KIjjivGab/4uOVgrK
 KJw+TIUuj2fkqPHp89x1hy8dKTGFELzlZpu9bmOs+yt78LRzRdEH1QgkT9ZLwPrs
X-Gm-Gg: AZFdTZcthZ652ZYz3IUfr9S6kX8frRzKTMKHNuBZn/7xbjR4JhuDGRwwkMZWT6O1zYU
 7/OaGsEDY7G4v66vCRPNPIUi3wOslToRDh4ie8Wy2IbDCFDOzQ9RG6NNYw+Mc76ACmZE28+5rlf
 NCsaJO35xCaMJ/C2pklzlx57+PiSurbk5FeB3wphakNUqPymIl25NWGIKZOTD2r8VptFsm+h0je
 il34JLFs3631t/rLoszgFFpriqXYIvrN01M/vwJrFcbOrnKPCOOdMdSnPfDN14douLl7dylRyF9
 gP34tDySkar/OIdH7fr8QjrF2aD8tH0uv3rlfOiCmZ6TtRFeSMBMumeCoe5BaQrzFW1Yet+De+E
 YYU2tuCRYAGgCMX5TwhWyZxtrX0rImws6Tdk2KxZmNqD+NEVV3z/JhTCD58D0dgEcaW2TOhv0fZ
 SbdzNxhlXoVnjm69TZgcdMPb17AtkxheamlqKBH+DT4xpZ/q1P+74rYFoA0T1E1A/+y61E3+jnv
 t6IF/S5ET7oaBnCe/SwLmRJwfjgfu0u1DuI0HRwd3fQQYXwGhtVXaDV7R7g8HHNeZT/7MRoY6nP
 xDRcaFsBqmm3nhHJQqdvKhWpB1UVYK/k8HakQ01nn7d2n9rC6TYVQUi9dMrYEewR6JY7x0JrYYm
 okxar
X-Received: by 2002:a17:90b:1c05:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b9b696c57emr2744468a91.53.1797751551706; 
 Sat, 19 Dec 2026 23:25:51 -0800 (PST)
Received: from localhost.localdomain ([162.4.129.192])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a52db2esm21553765ad.76.2026.12.19.23.25.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 19 Dec 2026 23:25:51 -0800 (PST)
From: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-stable@nongnu.org, visitorckw@gmail.com,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Subject: [PATCH v2] hw/riscv/cv1800b: Fix timebase frequency to match device
 tree
Date: Sun, 20 Dec 2026 15:25:42 +0800
Message-ID: <20261220072542.22321-1-munkhuu0825@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=munkhuu0825@gmail.com; helo=mail-pg1-x530.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The default timebase frequency 10MHz does not match the Linux timebase
frequency 25MHz.

Link: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi?h=v7.3
Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
Changes in v2:
- Removed milkv-duo from message
- Included link to specific linux version
- Added Reviewed-by tags

v1: https://lore.kernel.org/qemu-devel/20261216100855.34564-1-munkhuu0825@gmail.com/

 hw/riscv/cv1800b.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/riscv/cv1800b.c b/hw/riscv/cv1800b.c
index 9386c40de8..7fd971966d 100644
--- a/hw/riscv/cv1800b.c
+++ b/hw/riscv/cv1800b.c
@@ -19,6 +19,8 @@
 #include "hw/sd/sdhci.h"
 #include "hw/misc/unimp.h"
 
+#define CV1800B_ACLINT_TIMEBASE_FREQ 25000000
+
 const MemMapEntry cv1800b_memmap[] = {
     [CV1800B_DEV_TOP_MISC]     = { 0x03000000,      0x1000 },
     [CV1800B_DEV_PINMUX]       = { 0x03001000,      0x1000 },
@@ -79,7 +81,7 @@ static void cv1800b_soc_realize(DeviceState *dev, Error **errp)
                                RISCV_ACLINT_DEFAULT_MTIMER_SIZE,
                                0, num_harts, RISCV_ACLINT_DEFAULT_MTIMECMP,
                                RISCV_ACLINT_DEFAULT_MTIME,
-                               RISCV_ACLINT_DEFAULT_TIMEBASE_FREQ, true);
+                               CV1800B_ACLINT_TIMEBASE_FREQ, true);
 
     plic_hart_config = riscv_plic_hart_config_string(num_harts);
     s->plic = sifive_plic_create(
-- 
2.50.1 (Apple Git-155)


