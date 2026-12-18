Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A178606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xLD6oCk5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWC-0003GD-Vi; Fri, 18 Dec 2026 11:09:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUt-0000tk-I3
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:58 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUr-0000bA-G3
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:55 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so6909215e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610072; x=1798214872; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B5zOMcccjiOp2IGCZNmrKQa/Ab1Tc9k/9N0lXkz53qs=;
 b=xLD6oCk56JRY9f/w/RdNQ6Azu92y947356ZN/JqUotbQDd2msjM9ozPsZptsslHi6j
 BhHcRn10LfhoNuZwPbjINqGf1HlcQzTMfulks3RB2Bkm6XBV5Yxag7LBtzeTvvWH7GLO
 TGSxMT/FnkKNCXUseR+GQyKoFCi6DLUP8WPPjrZgsfwcu3gaeCi1lxKwXZzab1L564yS
 K0IQgehhB9rHtqRF6Q8b/ofrq2zUPhukQcb10q+o4Kez465rfi/SfeA1NyOBVQ+ih+XL
 EL5+IT6SCxl46iQr+Yq/oQQ51hMDdcpqX2pEZiP3FtO2guIVkyxrtuVFNuP8UkiE152S
 IHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610072; x=1798214872;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B5zOMcccjiOp2IGCZNmrKQa/Ab1Tc9k/9N0lXkz53qs=;
 b=0Xub9QSDx5gyqNi/8/feMV8SOat9Pf6XmhPIO/JH9In/LL1uQny1LacTtKCGYmwG2f
 O6xgFAK+x4rYF7SpIZGKMZbW0BERjgJ1NvkM6hmsypGeUcrsgyD0xBqoMLraOW0rEBS+
 of3F+rBauQyLSaCmT4LCzuLCV2R1OOyqJmtxLPq4K3fWLTNbwf+rchzyZC7dup/QOArM
 b5nnZSuNLvLLejtFePjqQJvvpk4oiFW/mMQbYwCURWVgiRepg3umPTZOP85i+KA5U3Ih
 v2Tar+wq1YzGF3qXGbU+JAHJ7ttUjpPTO3PCbxroomucKoVyanLhblrUBV3DGv4ls6d7
 GCEA==
X-Gm-Message-State: AB4q+uGHG6GB/lOmXBqb3+IP7mjE2EezK7cqg440L6fWZjPS8oC5kYGN
 WDEUXe7XqtEWRRmq6ds9uwnvPUYLOUu1vjR6FcjAt1RKjoHDZo0DDavy4v9VgmBa/hjP85iVZ4S
 OxP/Tw3c=
X-Gm-Gg: AZFdTZfzt7Q3+3Pz1sii6atsjehmc7v3aF7no5boOwjPAwm/ZVVjGbe1QlFs5H/huoj
 LjT6ybn0h/jwbD0H3MX7qHfkM14n1ew7RXjcfEOhgWrSrQqxp7KqFjC0FhtHj4dwBii85f9wM57
 /pdgtfzOgbTBadTIujLfv/VpHB8/n9Hk0t4cZDLpU6puYU2yxTSY3WBQu1tpcRTvywiAnQMoCS4
 tN0v9un+alL57b0Y5E3lfD/U0nUaU5BT4PFrZGWHDGxmlWh12lSphkHwbvtZCsGEqXlj1BjHlJW
 Eg1rTSC0EobhX6s0A02JOAT6KDo1NfzEIE3TwK5xIeY90B9BToQBqF6vJhGOLSupO22dIgoicVp
 gKnxErFZq8PfxOC9Rx7yomh+4DcOwJvcCvBgqx9rPQlVTtV/qi1OIMhxBN1hUx8mClUc2zIu//P
 koNiB1ZEr9rADABTi9XNd1k9xCe4chUyX1frOgu3reZm/k6aDvjDsq4zNS5jRYrrVEhzDElGJfe
 eUmWikno8Cxb+SOx4AjHhh2+WX+kIXxAPIwUKqFxW+5Xv/WtSXjDkBtcSjE6brdkZmJk0BExl3y
 pDL8MKTETQd/HRV5bRpwAC+gfvmEboeedJKhMCVr6ACpXUKzUuThILF8DlZ4n4IBSRUzze75TwO
 IaYtAIXGXWbJxoo+vEO9ARovoYWq9bRC0ObN2gDYoNQRTTAD0+i95WOI=
X-Received: by 2002:a05:600c:3e11:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bdaddcd5ccmr6944865e9.4.1797610071840; 
 Fri, 18 Dec 2026 08:07:51 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.51
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:51 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 15/42] hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR
 and GICR_INMIR0
Date: Fri, 18 Dec 2026 16:07:09 +0000
Message-ID: <20261218160736.656188-16-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32e.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xudong Zhang <boxzxd@gmail.com>

When GICD_CTLR.DS == 0, Non-secure writes to GICD_INMIR<n> and GICR_INMIR0
cleared Secure Group 0 / Secure Group 1 NMI bits instead of treating them as
WI. Mask Non-secure writes by Group 1 Non-secure bits per Arm IHI 0069H.b
§12.9.18 and §12.11.17.

Cc: qemu-stable@nongnu.org
Fixes: 44ed1e4b9a4d ("hw/intc/arm_gicv3: Implement GICD_INMIR")
Fixes: 7c79d98d2e4d ("hw/intc/arm_gicv3_redist: Implement GICR_INMIR0")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5094
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261203111104.3402089-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv3_dist.c   | 7 +++++--
 hw/intc/arm_gicv3_redist.c | 6 +++---
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/hw/intc/arm_gicv3_dist.c b/hw/intc/arm_gicv3_dist.c
index a7d10ed9493..daf3836c0c7 100644
--- a/hw/intc/arm_gicv3_dist.c
+++ b/hw/intc/arm_gicv3_dist.c
@@ -103,12 +103,15 @@ static void gicd_write_bitmap_reg(GICv3State *s, MemTxAttrs attrs,
      * of its group.
      */
     int irq = offset * 8;
+    uint32_t mask;
+    uint32_t *ptr;
 
     if (irq < GIC_INTERNAL || irq >= s->num_irq) {
         return;
     }
-    val &= mask_group_and_nsacr(s, attrs, maskfn, irq);
-    *gic_bmp_ptr32(bmp, irq) = val;
+    mask = mask_group_and_nsacr(s, attrs, maskfn, irq);
+    ptr = gic_bmp_ptr32(bmp, irq);
+    *ptr = (*ptr & ~mask) | (val & mask);
     gicv3_update(s, irq, 32);
 }
 
diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 23a2f8a9b12..9a572636af5 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -38,9 +38,9 @@ static int gicr_ns_access(GICv3CPUState *cs, int irq)
 static void gicr_write_bitmap_reg(GICv3CPUState *cs, MemTxAttrs attrs,
                                   uint32_t *reg, uint32_t val)
 {
-    /* Helper routine to implement writing to a "set" register */
-    val &= mask_group(cs, attrs);
-    *reg = val;
+    /* Helper routine to implement writing to a read/write bitmap register */
+    uint32_t mask = mask_group(cs, attrs);
+    *reg = (*reg & ~mask) | (val & mask);
     gicv3_redist_update(cs);
 }
 
-- 
2.43.0


