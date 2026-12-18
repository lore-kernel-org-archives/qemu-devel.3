Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E041B606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WryfQKzW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVg-0001do-0x; Fri, 18 Dec 2026 11:08:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV8-00010b-VO
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:19 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001i3-UN
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:10 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so5856685e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610086; x=1798214886; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Pd5G8aqc9ilt0nnm7k4ebLFFUGYh0KSWLmtXPE5womU=;
 b=WryfQKzW2LHjgt2M+lS+sPTzPAt++eldxaPZekmpBKnpzchdqp0rm0D43LNdeZTdDn
 UGlL9PxDFbP9j4abV3n+iOW2MYL+Fj6LRzCS2h3Hpq1vSOvrI04mXcOKq6wdv4DNyku9
 yHe4XnVAaoO41ojC9JZbI75UTqDhlMzpehG5K7pNFMDwdDP7e2Zz9yVqWNUmz5sMCYif
 f6rz+29WkjA/GbTAGkfN6drmMjXOqdV+5bcVOqUkuWk3JmoVZLs3d2e0ggTxzVLjgVD9
 YNRF9cuk33lWRtHsSBfsPudu6vO/yB/2xwozKyirljU0JWp7qwEwyg7utBfSwimpMtf8
 Roew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610086; x=1798214886;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Pd5G8aqc9ilt0nnm7k4ebLFFUGYh0KSWLmtXPE5womU=;
 b=jzs5cFRPA2tRTi0GwD6qeWlJPu8KBXLwfRpCyivnkQEeU7XoT+0P0I+PcnBtjqtSqh
 s5rYWW7QHi1H6WTRIaVHEKT/8RTWeClOC7kqT+4oPt96J+B2s7moQaiJX4kjh2lOUPn6
 xCjnjIJUf0p9X1nYj/m3MKnS576nCLeKSpTZP5rLyPt4Ro9QUKVckgzRMzlTkfmLRR1C
 kgmQgJZPVUSxfDWC+C172EUyvMRK66C690JkFnztsFCEq9LsIsF7h5GNNgws6zL9PIS2
 11bCfppxR/u1fvFIfYLnZc6c3pQyxZHDuPITiyNmUZocyf1JsCflEZWCYLGOQpkeFoZG
 NeNQ==
X-Gm-Message-State: AB4q+uF9PJzAo2E2d/VLbuPLb/RYCeJnXW5mRixZGObw7WmVqgnHoOEo
 eLi+/Aoq0CWUmGzUCAcGlGERiX3CwB5gxYhVawcCZ5PXCVLlGz64TcV8y4F03fUr85TN7PgS8Lf
 /zY+B+cE=
X-Gm-Gg: AZFdTZey2FrRj5BkeSvsHbQ8b72depOApc+4t1999qq/yoN30Eca1xLToIEQW7XPPXr
 SPw9Da7uywwpXt87pVX65k7KBno/xCk4FnRzOcm2yTofK32Y+//iW7UTM7wFiHSNur5rRhAkacZ
 1J5A/dpzwlah7i+0lM2u5V/T3BE3VS59x7RqiIg8A8q5QhVmkpLFZs9ehaLViC//COirjMmthlM
 3FlPK6YZBaiFxHApXJOC4U1JqT19KQ/Ia22JStIuzto/U9aUTRMSf1f6HVJyr6GpZvI+09FboH6
 dX1+CIhoWJX5VpH729j3a1+GBoRX91FgR+vyE2JIAE0PHU73p7nwW6LoRWLfGE4IhAE7DoQKLbP
 9IzUkr+0s8ZO6v20qPSQxJiNDwDnp+RhHPi2kKGP8bbnDCikw6LiQoHjs+mYrwZusy4T677enLR
 qXTrss7d8pUT4TQGVmvDTgffzkUbaBFsI5m9dCH3hJWdpmtkojJzkgCfTBD0CbKYoKH31gj490R
 OntTfRIOTYCWpgxCCOIWRb6EFlbvsEzLTHCM9u3iTD5McwuNT1+CHEb+NS/D2pSvu7GlRWsbkNW
 UfF328+CMKIPwNsP18CnnLO2j52+aIoIrEP7KFXb9Ki3eFoENn1vmg4D6BVTONrS6wX5TXN3GBT
 9HFRQ0Zvl3hBcuIUloQcwOKmHlYKKLG3K4PO/FYfUJNUhTmR5/7WeX7o=
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id
 5b1f17b1804b1-4bdaddfe684mr6819705e9.17.1797610086409; 
 Fri, 18 Dec 2026 08:08:06 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.05
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:05 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 30/42] hw/arm/smmuv3: Guard event queue register writes
Date: Fri, 18 Dec 2026 16:07:24 +0000
Message-ID: <20261218160736.656188-31-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32c.google.com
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

Ignore writes to EVENTQ_BASE and EVENTQ_PROD while EVENTQEN is set.
This is permitted in SMMUv3.1 and earlier and required in SMMUv3.2 and
later.

Mask reserved EVENTQ_BASE bits on 64-bit writes and writes to either
32-bit half. Use the high-half mask for writes to EVENTQ_BASE + 4.

The model does not advertise MSI support. Make EVENTQ_IRQ_CFG0/1/2 read
as zero and ignore writes, including accesses to both halves of CFG0.

Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Message-id: 20261215034315.2845346-7-tangtao1634@phytium.com.cn
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/arm/smmuv3.c | 49 ++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index 5a606e9abc9..96fefd4b85a 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -1638,14 +1638,19 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
         }
         return MEMTX_OK;
     case A_EVENTQ_BASE:
-        s->eventq.base = data;
+        if (smmuv3_eventq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "EVENTQ_BASE write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        s->eventq.base = data & SMMU_QUEUE_BASE_RESERVED;
         s->eventq.log2size = extract64(s->eventq.base, 0, 5);
         if (s->eventq.log2size > SMMU_EVENTQS) {
             s->eventq.log2size = SMMU_EVENTQS;
         }
         return MEMTX_OK;
     case A_EVENTQ_IRQ_CFG0:
-        s->eventq_irq_cfg0 = data;
         return MEMTX_OK;
     default:
         qemu_log_mask(LOG_UNIMP,
@@ -1787,6 +1792,13 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
         s->cmdq.cons = data;
         break;
     case A_EVENTQ_BASE: /* 64b */
+        if (smmuv3_eventq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "EVENTQ_BASE write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        data &= SMMU_QUEUE_BASE_RESERVED;
         s->eventq.base = deposit64(s->eventq.base, 0, 32, data);
         s->eventq.log2size = extract64(s->eventq.base, 0, 5);
         if (s->eventq.log2size > SMMU_EVENTQS) {
@@ -1794,26 +1806,32 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
         }
         break;
     case A_EVENTQ_BASE + 4:
+        if (smmuv3_eventq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "EVENTQ_BASE + 4 write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        data &= SMMU_QUEUE_BASE_RESERVED >> 32;
         s->eventq.base = deposit64(s->eventq.base, 32, 32, data);
         break;
     case A_EVENTQ_PROD:
+        if (smmuv3_eventq_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "EVENTQ_PROD write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
         s->eventq.prod = data;
         break;
     case A_EVENTQ_CONS:
         s->eventq.cons = data;
         break;
-    case A_EVENTQ_IRQ_CFG0: /* 64b */
-        s->eventq_irq_cfg0 = deposit64(s->eventq_irq_cfg0, 0, 32, data);
-        break;
+    case A_EVENTQ_IRQ_CFG0:
     case A_EVENTQ_IRQ_CFG0 + 4:
-        s->eventq_irq_cfg0 = deposit64(s->eventq_irq_cfg0, 32, 32, data);
-        break;
     case A_EVENTQ_IRQ_CFG1:
-        s->eventq_irq_cfg1 = data;
-        break;
     case A_EVENTQ_IRQ_CFG2:
-        s->eventq_irq_cfg2 = data;
-        break;
+        return MEMTX_OK;
     default:
         qemu_log_mask(LOG_UNIMP,
                       "%s Unexpected 32-bit access to 0x%"PRIx64" (WI)\n",
@@ -1869,6 +1887,9 @@ static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
     case A_EVENTQ_BASE:
         *data = s->eventq.base;
         return MEMTX_OK;
+    case A_EVENTQ_IRQ_CFG0:
+        *data = 0;
+        return MEMTX_OK;
     default:
         *data = 0;
         qemu_log_mask(LOG_UNIMP,
@@ -1961,6 +1982,12 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
     case A_EVENTQ_CONS:
         *data = s->eventq.cons;
         return MEMTX_OK;
+    case A_EVENTQ_IRQ_CFG0:
+    case A_EVENTQ_IRQ_CFG0 + 4:
+    case A_EVENTQ_IRQ_CFG1:
+    case A_EVENTQ_IRQ_CFG2:
+        *data = 0;
+        return MEMTX_OK;
     default:
         *data = 0;
         qemu_log_mask(LOG_UNIMP,
-- 
2.43.0


