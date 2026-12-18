Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ED1606A68C
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HUqn7sde
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVb-00017C-1g; Fri, 18 Dec 2026 11:08:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV8-00010W-5h
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:17 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001eo-5y
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:09 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bc3442ac14so12635005e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610085; x=1798214885; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=n39z8k2Vikno3ruadcBKRgTX89+9hKkWuJooYmjOqec=;
 b=HUqn7sdeea2Y6SEJsodedhrTsnILYzCiOrkxmQ2b3avSfFijEaMazEqgeyhxvfNzal
 QJOQPwhFoRPdaTnpq7/nwEUAIzZmmr22IMqSD1IF0KqrZcJvut+8PiisPEyMOeYeKo09
 A8EEEExiNDFT2seJjysyYirr+Bbna6l7ZARX3a64G2oTma5/Ge+YRg0ChRGjUKPXUXtN
 QVExxiDVeIGVH6oIzsffRTL+EJwyKW1MjCgKtStc/5n0735qrC6/6jXfCjNX2/ZqLklM
 omuARWo3hvKFAiB+fmEaEYQoDDrWsPusGT3BEM9SjKHcWPH0T+z9X++tHHo+62u4YAUR
 lH0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610085; x=1798214885;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=n39z8k2Vikno3ruadcBKRgTX89+9hKkWuJooYmjOqec=;
 b=ZVNJxNquITj9tyuUbXS3Wi/774xcdWajcR9c9xR5Zd0J5XkfhzeL19g23w+Qh2AwtZ
 rMkh6ezd4Dn8chST9TWFaIn+wf3bcSUcCSdunEKvxGz5eGDFxtKNeUYfa4H1tQJFpgrm
 5NjbcajIWanbeP+PjSjX4gy2t9Wha/4eO46MFy3j0ma0KXuU5tkJhGAa6PTGq1/bmFwz
 b+gjWegtDQSjU/f0QE0CP2sI3k5DQ/MmQLgqRoVizv3eSbGiIxcuwv/tY+GUeXQ248ty
 lTtBsU7goU4UNcsjw6Fsy3HT4YKrylpYOffmK6a6Ljr6ardFdy2tBc3lXYsKb/mi5Wf2
 JrFA==
X-Gm-Message-State: AB4q+uFpArgprvswg1yZScCoiZKzDmdITObvNFs55JreGljl+EFH8Hy4
 yZP7OBFhMBuwvR9TenVQcGI6MFn9QVzJQQwnQB1ZyDLsv6RZZH7sDVOyc+xbEWVAjOW4gQ6HOoP
 RMocdiTs=
X-Gm-Gg: AZFdTZfvg/xAJcyb4ocUYoRi8cX4CC/cPLwXbuCtty9Cnk0uh8FkhQh4AQ8DK5wPzq5
 Wc7v2Q/nCaeTCrv0G41LUgbOm3b+4nfWph2/21fGxhPziIzNbtxj2OJ47nD7roVBCqXWuEX5puC
 GOAbIabAabcH5eCrncBiC5v+KLH9O31arAv2XaDtMMHMUzll645ck9e6ZFw/JSYSX7rgvzr7VrJ
 FLku18f9PSKfMdUZCHcU9l8uqLpU0sN0oYmRBFoEaMS/47h38Uu00/N3q9yanOf9DooLPsS5UIP
 7AXzE36ayw08Gkpvg3NqSbIuo2h4pFxBE+yTolh8SVNuOIMOzVHSoGoW2Xyu33RPu3+y1jzViUF
 DII2oSe5Qu66iZeRmIxFtc5QguFid7icxPbv3R4VGo6fOp0JRIeWtN6Och1ALyTI1ijfOvlelmP
 fdH/m0mUIznDJE0GXWmPbJDd0OtLT12qUp2G2uty0VUryorahLrbc5pg6rddukTIbX0crLBX7uT
 lVvmK1fgPHklZNDIjuKtOFUtDq4TBUIQJ8/85CRBrOo7IrEMRJ0/jjSgeQab9STWqYPJK4VDc4m
 nQt461b5Heqk1JKu4oPaeth5vLOSJaG6M3MRIBIzgwdWXyQakD4uLuRX2dKvDRBNJFMv+g0LFSx
 gHHaAfGFcTOJ+6hwsoVokqUB/ngM8Sl/45e0IQaLrJfaVwYxP+z+Lxss=
X-Received: by 2002:a05:600c:8b32:b0:4bb:6847:791f with SMTP id
 5b1f17b1804b1-4bda5f440f0mr47213145e9.7.1797610085525; 
 Fri, 18 Dec 2026 08:08:05 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.04
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:04 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 29/42] hw/arm/smmuv3: Guard command queue register writes
Date: Fri, 18 Dec 2026 16:07:23 +0000
Message-ID: <20261218160736.656188-30-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32b.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Tang <tangtao1634@phytium.com.cn>

Ignore writes to CMDQ_BASE and CMDQ_CONS while CMDQEN is set. This is
permitted in SMMUv3.1 and earlier and required in SMMUv3.2 and later.

Mask reserved CMDQ_BASE bits on 64-bit writes and writes to either
32-bit half. Use the high-half mask for writes to CMDQ_BASE + 4.

Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Message-id: 20261215034315.2845346-6-tangtao1634@phytium.com.cn
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/arm/smmuv3-common.h |  1 +
 hw/arm/smmuv3.c                | 30 ++++++++++++++++++++++++++++--
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/include/hw/arm/smmuv3-common.h b/include/hw/arm/smmuv3-common.h
index d6f506cc668..e4dea9ea3de 100644
--- a/include/hw/arm/smmuv3-common.h
+++ b/include/hw/arm/smmuv3-common.h
@@ -412,6 +412,7 @@ REG32(EVENTQ_IRQ_CFG2,     0xbc)
 #define A_IDREGS           0xfd0
 
 #define SMMU_STRTAB_BASE_RESERVED       0x40FFFFFFFFFFFFC0
+#define SMMU_QUEUE_BASE_RESERVED        0x40FFFFFFFFFFFFFF
 
 /* Commands */
 
diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index f3e77098f6c..5a606e9abc9 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -1625,7 +1625,13 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
         s->strtab_base = data & SMMU_STRTAB_BASE_RESERVED;
         return MEMTX_OK;
     case A_CMDQ_BASE:
-        s->cmdq.base = data;
+        if (smmuv3_cmdq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "CMDQ_BASE write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        s->cmdq.base = data & SMMU_QUEUE_BASE_RESERVED;
         s->cmdq.log2size = extract64(s->cmdq.base, 0, 5);
         if (s->cmdq.log2size > SMMU_CMDQS) {
             s->cmdq.log2size = SMMU_CMDQS;
@@ -1744,13 +1750,27 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
         }
         break;
     case A_CMDQ_BASE: /* 64b */
+        if (smmuv3_cmdq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "CMDQ_BASE write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        data &= SMMU_QUEUE_BASE_RESERVED;
         s->cmdq.base = deposit64(s->cmdq.base, 0, 32, data);
         s->cmdq.log2size = extract64(s->cmdq.base, 0, 5);
         if (s->cmdq.log2size > SMMU_CMDQS) {
             s->cmdq.log2size = SMMU_CMDQS;
         }
         break;
-    case A_CMDQ_BASE + 4: /* 64b */
+    case A_CMDQ_BASE + 4:
+        if (smmuv3_cmdq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "CMDQ_BASE + 4 write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        data &= SMMU_QUEUE_BASE_RESERVED >> 32;
         s->cmdq.base = deposit64(s->cmdq.base, 32, 32, data);
         break;
     case A_CMDQ_PROD:
@@ -1758,6 +1778,12 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
         smmuv3_cmdq_consume(s, &local_err);
         break;
     case A_CMDQ_CONS:
+        if (smmuv3_cmdq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "CMDQ_CONS write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
         s->cmdq.cons = data;
         break;
     case A_EVENTQ_BASE: /* 64b */
-- 
2.43.0


