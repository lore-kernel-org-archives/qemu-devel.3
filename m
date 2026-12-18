Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BFC606A695
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqnG1hEX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXPc-0000CP-6I; Fri, 18 Dec 2026 07:50:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xeXPS-000050-Ky
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:50:06 -0500
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xeXPO-0008Sn-U2
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:50:04 -0500
Received: by mail-dy2-x07.google.com with SMTP id
 5a478bee46e88-3117f9b9e64so36176eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 04:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797598201; x=1798203001; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q54jx6XQ5CwknordxzEjLpe346gh2b2Vw65Lmg5VPlU=;
 b=xqnG1hEX+wm/lthHNDNvc5/EVKa4x8XDv0BGW+U3JbkpsEwcjQn0gu8qH+p8na/UQ/
 lS1yGNbPyHedCOjNXIV7D5lJaa3ceYw6GdSDFoofwGo6Ysh9rPHks1YPTTk8aZ6KfgIX
 dCGXNzDC3a8bxpNLLER3T/rJY8nENyTwpzsS374I6aLsxdpK85qAD3eQgRKiBxQYFxXv
 JtDwlqajRZPZLsiIGjY+0DlgK9FnA9HIDZJnA3w/5ytFjRWeEJUBiPiLsNWaES63HqRG
 t4i2Yezxa1du6KuuprKMNcAcvjejHo9obAkvORDn4bgcZtOEqfgWrp/xV8UCSkbjzPRb
 PJ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598201; x=1798203001;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q54jx6XQ5CwknordxzEjLpe346gh2b2Vw65Lmg5VPlU=;
 b=vFzpGtgANw2+wpP5O8eMkIbpmjWUJa09Kp9G+RjbNe+ye+7tBQ0DA9wXUDJOFvM7pQ
 miN1jxVCdvKYbzX8Az/kMQusP71ZL5wrhCrfovA3+g9b72FX9xd3VY/z31EzO8NRh6jH
 Q2tv5Yie+iz5Iacojima3aSRE7y9IayXVP0xXiGLoHmrswzOcyFRj4zmcCPh78f+TDdj
 zhE+rYTbPua81xE3zwUCpcUCpaDbq0/qwy+gE9JB3CyEWxxqUqNFFQBiV05aaCZlOXnX
 umYszFlbZeLvSBquCwslWjOTM7EQfjA+Ru3zRv6zQZAsnIQJlQup4p6fiYpkpYZcivPD
 Y/Jw==
X-Gm-Message-State: AB4q+uFkxud0Z++kgyuv39tiEGL9Ul9fLozgGguAqGZYCX8EFtpEXR2+
 iagOFNyHShVuMIztov6J+iW1kUxT01FRr/WnR/3TOvfMrHTG4DEHN2VQ03dwy3NFXiHZKppU+BA
 =
X-Gm-Gg: AZFdTZfIjIrGotYNfzMbaku4X6Domh3GfHrR0Tf0xykGQ2lcC8lFelE5X2qt5YTPKoe
 JIHYO19hiS/sf9hU3FuJTG6sSgEZgtOTpuk3e0eBmffIUPOYuGvm4L9tgQWxfGf/olCzRZTFcHW
 xVnd6yEu04g0Px6DCPHO7MQhwGCrA+vLu4d64i8VmR3U/B6TqWnxEMHnq8RYQngJO7DLipZHJSQ
 O91dWG0E5N5Os6MBvgDct5/xNDpvHxa9mX3cP0kHDKpxeLyjovJfHOSqdgNeM5HyBEfBWWcwyJb
 tT3fMufQIhviyFgLrmYn7MaMIB/j+oN+y7W3PanRRzKNY2TmXeW/ng1+hD5DLd+hF0zxRHnWj/4
 DH1RwazVGUR474lJ9V7ikPHyQjsv0PdNOb+y6mcvHmJVvPPTjWQshm+0Dk/DlAsHat7vEP+XIm0
 MebwztJTyYkJ/Fb2Q7cfTRenmbho51gUddno6dqL7XciNKYZSjILNvT/bei5o//1H91qz4BeKjy
 xpC95Xk1wINqkK59OYMgCPUX4aozwm5ODptZqM5wpchPXtu613oSWvWHqs2J/JeYFdqZau+KzwF
 6hvpPHA8Jbew+rvo9T/BL0BTxnvDcS5jtIYXkl2HCcyjAT+kIV2xi1SoqU2g+CmzezUWgdtx1dl
 gHg==
X-Received: by 2002:a05:7300:b90b:b0:386:6c8e:b4f7 with SMTP id
 5a478bee46e88-38a7263a5f1mr7438090eec.12.1797598200846; 
 Fri, 18 Dec 2026 04:50:00 -0800 (PST)
Received: from world ([108.181.4.107]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a5a05ec8dsm21673110eec.21.2026.12.18.04.49.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:50:00 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: qemu-devel@nongnu.org
Cc: Zixin Wang <w1355457260@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH] hw/sd: sdhci: allow ADMA without SDMA capability
Date: Fri, 18 Dec 2026 04:49:49 -0800
Message-ID: <20261218124949.382031-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:36::7;
 envelope-from=w1355457260@gmail.com; helo=mail-dy2-x07.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SDHCI capabilities register can advertise ADMA1/ADMA2 without
advertising SDMA.  sdhci_write() currently clears SDHC_TRNS_DMA whenever
the SDMA capability bit is missing, so an ADMA-only controller can never
enable DMA even though the selected DMA engine is supported.  The
transfer dispatcher also enters the SDMA path without checking the SDMA
capability, unlike the ADMA1/ADMA2 paths.

Accept a SDHC_TRNS_DMA write when any DMA engine is advertised, and
reject an SDMA transfer when the SDMA capability bit is clear.

This is needed by controllers that advertise ADMA2 without SDMA, such
as the SpacemiT K3 SDHCI (capareg 0x112834b4: ADMA2 set, SDMA clear),
whose U-Boot port uses ADMA2 to load the next boot stage.

Link: https://lore.kernel.org/qemu-devel/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/
Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 hw/sd/sdhci.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index f33e2cec9b..78bde7b7d8 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -1036,6 +1036,11 @@ static void sdhci_data_transfer(void *opaque)
     if (s->trnmod & SDHC_TRNS_DMA) {
         switch (sdhci_get_dma_type(s)) {
         case SDHC_CTRL_SDMA:
+            if (!(s->capareg & R_SDHC_CAPAB_SDMA_MASK)) {
+                trace_sdhci_error("SDMA not supported");
+                break;
+            }
+
             sdhci_sdma_transfer(s);
             break;
         case SDHC_CTRL_ADMA1_32:
@@ -1328,7 +1333,9 @@ sdhci_write(void *opaque, hwaddr offset, uint64_t val, unsigned size)
          * DMA can be enabled only if it is supported as indicated by
          * capabilities register
          */
-        if (!(s->capareg & R_SDHC_CAPAB_SDMA_MASK)) {
+        if (!(s->capareg & (R_SDHC_CAPAB_SDMA_MASK |
+                            R_SDHC_CAPAB_ADMA1_MASK |
+                            R_SDHC_CAPAB_ADMA2_MASK))) {
             value &= ~SDHC_TRNS_DMA;
         }
 
-- 
2.56.1


