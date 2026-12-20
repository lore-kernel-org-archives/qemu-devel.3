Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1256B606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qouyKTR3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf7UA-0003Ea-KU; Sat, 19 Dec 2026 22:21:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7U2-0003DN-2p
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:21:15 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7U0-00012m-AI
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:21:13 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3282db206d3so8095735eec.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 19:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797736871; x=1798341671; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kqamvbpVdgA2J0EM2fFO2D5ZJRAhsx7uFUjTbCkGGS4=;
 b=qouyKTR3H5MU+Juld5DRzqOcNUNPTm17miZ7FEyCdzmUsKvXqqvHY7MGxHGbHhr8G2
 +pwJPzjVoqQBGYQphcZ5fVZsyPe26qaAp2LJjmYT/CQ9BL2clsjFyyyeiX6Lt/1vUOOb
 rEmWgZPiSTWavnqG+KxpmbEhdARaoRmHAdpcvp0B4KY3eZGNjJPIUw9M9thXAZs1j1ua
 KYzytrtH25gR+9/TZZy3O4FWi8rpwvVOPgbKbKNzdPEhSXlJXC/WwKu+EEUcPUeb7omn
 s2GXeo7XIYDT5BFRj52WbuGwpRD3am8lT6y27qh5p/jHDzD+Q2ns9MHCTbhEHJB/gzfr
 b0ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797736871; x=1798341671;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kqamvbpVdgA2J0EM2fFO2D5ZJRAhsx7uFUjTbCkGGS4=;
 b=YwLc/YBxPMooTFkBdTnUYsH1qbjVQNIl1WxB0TWT2F4yF3HQ91DLcpw3u5t/9Rr+9H
 AC66shrecm3HjgQR3mG6dSwxIsVUxLYe6r+kdEXagmqQNv4SRa4IX9yhUAeBENWjob72
 YSIjyHyG1QiiZvJ36ot8igreQBbncMKcdGreGh2sdoXvNGaV1QzClm5pHQZ+f2fvmnaw
 5fNIIeGF850gEEmHXs7SLCz6BqyvPoqIh9M9nbnZFeNPI0TtQOWgIM4CQmhhPhYm+jSQ
 LOQ3IvyzfQPfwVQJojSV6Th0QBQzz5ckm81ZPYiBuRqFf9+wwYHHmSKgxNBh5gvR2eiw
 87lA==
X-Gm-Message-State: AB4q+uHZU36ss4UCSaJFsk/M4KKzTnddlFgmsrctIfKCxrziW48hqVfO
 mZKAna+co/dijxISmF9ZSpWou/48iUrXERr7bxSQT4xPgZ4tPZQsnsdmkiSZTzIW5P0=
X-Gm-Gg: AZFdTZftU7Lqqh+HHFzUlQ5/jBjyqcZshr5C3K9WlpWlkw6dXbrMkR0W22cBF0KMYcB
 gHcWFXZcfZl9nMmmCtHBIWFBedwmjubBruR+QZiiq/RExVMbmU9jin5X+lTRJzS+Ged7tR916nC
 vvzejUMnOfxhOkKo0MdS+oFq7Pqn6SVnts37ZknQMsB4jAwzRRWXEA4h14uQ6z/q7so2TbdOAp8
 qHmto0W/Knng8V10kaMgQu+hl4UM4BESZV3W3zkgvW2zFxdEJ6nNXMwRwThTGk0megl3d+rfohG
 fyoWtEx/JbIvE/qso3UDMKfAYXHbIYRy0kDmp35xWyKZoC9ew9jcSBd4V7Q1aAIXUQ0clBgepR2
 CtnOHyqsah/hA388nhzCncT9jiG/2Nu5mMjRafZPlT44GkeHY9bumu+uXRoe7x0aqpIimsOcTwj
 r6rnwzJOkCPctKRAZp42KRP4YT+5VS9gtsyfKN/qT56lLGnxB4TkWbord4j4kbepTTCbBfyrj1F
 LkQR+NbnJY4yfgjV6I0E/92K4Z71VZrdBx2camDdfNWwDmG+ZaVOD+TbY4+t/C95T0fLTPhRV0v
 wqssEIk5eVwmGq7Cugk734mGNE7cQEJ+/g6KP8ZyXfUfC62DUDDul1fLWLRyCJLIZD5k2qlTP0x
 U2ezXaNw=
X-Received: by 2002:a05:7300:72cf:b0:38a:b4f3:1e48 with SMTP id
 5a478bee46e88-38ab4f325b4mr309586eec.2.1797736870608; 
 Sat, 19 Dec 2026 19:21:10 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a363e7csm11027467eec.17.2026.12.19.19.21.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 19:21:10 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	peter.maydell@linaro.org
Subject: [PATCH] hw/intc/arm_gicv3: Reject Secure ICC_SGI1R_EL1 to Group 0
 when DS=0
Date: Sun, 20 Dec 2026 11:21:06 +0800
Message-ID: <20261220032106.3586260-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

In icc_generate_sgi(), a GICV3_G1 request is already converted to
GICV3_G0 whenever GICD_CTLR.DS == 1. Any GICV3_G1 request reaching
gicv3_redist_send_sgi() is therefore in a two-security-state (DS == 0)
configuration.

Per Arm IHI 0069 Table 4-15 and Table 8-14, when DS == 0:
- Non-secure ICC_ASGI1R_EL1 (ns == true, grp == GICV3_G1) may target a
  Secure Group 0 SGI subject to GICR_NSACR checks;
- Secure ICC_SGI1R_EL1 (ns == false, grp == GICV3_G1) must not be
  forwarded to a Secure Group 0 SGI.

gicv3_redist_send_sgi() unconditionally coerced grp == GICV3_G1 to
GICV3_G0 when irqgrp == GICV3_G0, allowing Secure ICC_SGI1R_EL1 writes
to pend Secure Group 0 SGIs under DS == 0. Gate the coercion on ns.

Fixes: b1a0eb777d93 ("hw/intc/arm_gicv3: Implement CPU i/f SGI generation registers")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5228
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gicv3_redist.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 96cac30..9de64a2 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -1165,11 +1165,14 @@ void gicv3_redist_send_sgi(GICv3CPUState *cs, int grp, int irq, bool ns)
     /* Update redistributor state for a generated SGI */
     int irqgrp = gicv3_irq_group(cs->gic, cs, irq);
 
-    /* If we are asked for a Secure Group 1 SGI and it's actually
-     * configured as Secure Group 0 this is OK (subject to the usual
-     * NSACR checks).
+    /*
+     * Non-secure ICC_ASGI1R_EL1 requests (ns && grp == GICV3_G1) may target a
+     * Secure Group 0 SGI subject to the GICR_NSACR check below (IHI 0069
+     * Table 4-15 / Table 8-14). Secure ICC_SGI1R_EL1 targeting a Group 0 SGI
+     * is only forwarded when GICD_CTLR.DS == 1, which icc_generate_sgi() has
+     * already converted to GICV3_G0.
      */
-    if (grp == GICV3_G1 && irqgrp == GICV3_G0) {
+    if (ns && grp == GICV3_G1 && irqgrp == GICV3_G0) {
         grp = GICV3_G0;
     }
 
-- 
2.43.0


