Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BCF606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I66T5fbk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlyF-0006CQ-Jt; Wed, 16 Dec 2026 05:10:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xdly7-00068l-QA
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:10:45 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xdly5-0001x5-RW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:10:43 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38a2a394335so2546406eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797415836; x=1798020636; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GOWwQpk1vnbPYkzny8AX+QHLvSgH5H5llPGn8ZX2xak=;
 b=I66T5fbk7cZbtdHG/72zGi0lX1zCQjWSb6w75cQXX02KNCF8R/1wEqID4WNM/Fp/vA
 D7R6TgXK/JerjY6cYEMIHkeyzmta1Axxd6GjKyILJ9yhRZBmdIIqIXLQsfC5eROhHV30
 4kdNhNN4C4Ca5Dhv13b1jOk26VCzP9ab3pJOur5kirCfnRz6jnvomFLuDIy8vnCHlo+Z
 kWbZijZSO5mxwgazYCd+2btHJVR1pSMFfrx/GHor3lkN1Paod00SFPfAv27C3Twy1rl7
 a+heRxpPMEUNWzdqMrxQhGrmsnj6pv5Isj8hquN/+U2ztJbCworP3HJC1yRqq0iQ3pSw
 BnSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415836; x=1798020636;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GOWwQpk1vnbPYkzny8AX+QHLvSgH5H5llPGn8ZX2xak=;
 b=gd/15yp4aAUtwdjUwbPNMreN/Y6tVuigNchq5L/+TlcahH5+YgHgdyW3t3nllr1Jpr
 H80ONI4G21/p8Nez+vPmwOTL8tVu4LULuzc9a/mP3iiO+qyAXBlVNOCo8NpAw0rKT25V
 X5cAbF0z3JB3NJ+lW2tJRTl5djdKhct6mGmycnZ4Es9EMt+gW5IAdUBf87qlX0hNR3/u
 IOtJn+EVrHRcB894eY6EctrHJ8utV3wa5MdYLzffcJpq/GQFl2Nc46iBU5gOe4pp3kNH
 V2vUVA5xKtNNtDv9LBQuRTFS96mDTECo9GO9nk1ZCPfsoLjPZnjQwFkue/2UuEFov9yq
 ykeA==
X-Gm-Message-State: AB4q+uHkQvFzzC/vBz1T5RF98tsjZGE8s68CUJfEULUOJyKeDej/09FQ
 NR5rr5uMmqfLXbAFDPqjvmXp8vmK34UcjxwYN3hnLAG2mEBs3Ac3K8UQ2sUa5r+0
X-Gm-Gg: AZFdTZe1lepXMDBfQTilbslXJp2NY9yW/Jab73b57lZ1BRghk/GgLyjbTJF+nCHTJX8
 YDzpTV+Llgu0L2rKhRnTNVWGtt/9LVYRciW4aJSlT/UwyKABAFglDz32WYOANGSGHVh+SLTmdod
 X0umHx+D5aSahYnhLkmlhRFm5t8DBpRSpEudjjKCoHQXMOfb/6fI9cKZHZ45RCvg6d0FWrP4HLZ
 KZ/QWpjeAyW7ZM7npJ8rwmjvDEkC8zqUoemt7US0hL4T5XXGKLjTHBAnnDl+OrntV9fl1SXaRsh
 K+y+LEuIEqM7oZDr48y4onW92LNzstze6Z1odgZ9b318C1zjegbWV/WhLOmHsqzgdx0PB8YJMSZ
 kYbo4gKgTgPQK5BywZXG/wquyZ3pGwlUd2SJCcxyqZdOo4p3vrxhtDCJ9X1rzjZcNUi6/VH6JMc
 ZSDNy/PkHNbjz05Yw+58J7MA0tDtp+DV0sUWw2PT0yvi7ieZbdva1dEbv86mE4IzEcnj1Ca4/dH
 MACv3Rw5sDigOo+IcdPe2OXVs/R08r6L80tlawp7DIlTVEMplZ2s8IO4XXFs9izr6qualrJiSSb
 2VVOnRISN1FlZlTh9uzC35xxFZ8NKER7MYnsMiXySK9hNZ8Q7hzOe5nP5sRogJHhmFjj9KaiemY
 n6d8Y
X-Received: by 2002:a05:7300:aca6:b0:386:acf5:b4b5 with SMTP id
 5a478bee46e88-38a577bd3e8mr2044877eec.23.1797415835613; 
 Wed, 16 Dec 2026 02:10:35 -0800 (PST)
Received: from localhost.localdomain ([202.55.186.124])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419cb30dsm10847312eec.5.2026.12.16.02.10.31
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 02:10:35 -0800 (PST)
From: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-stable@nongnu.org, visitorckw@gmail.com,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Subject: [PATCH] hw/riscv/cv1800b: Fix timebase frequency to match device tree
Date: Wed, 16 Dec 2026 18:08:55 +0800
Message-ID: <20261216100855.34564-1-munkhuu0825@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=munkhuu0825@gmail.com; helo=mail-dy1-x1332.google.com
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While looking into the implementation of Milk-V Duo I found that its
timebase frequency 10MHz does not match the Linux timebase frequency
25MHz.

https://github.com/torvalds/linux/blob/master/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi

Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
---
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


