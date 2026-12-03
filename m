Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6475A606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o9D/qnd8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4j4-0003hx-1O; Thu, 03 Dec 2026 06:11:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0003Xz-QB
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:31 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ij-0007YN-MQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:29 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-491846221ffso12364970f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296282; x=1796901082; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8PKg1p5vr/jhE0joz3wboL6zPDoGHy5UxWItMIPdX8A=;
 b=o9D/qnd8FTTl8hahAhSm2Banq4YUp4X1hcDn8vdR8RVOy0EKzyyEGOpBQvN4dwPp2H
 z2YDkZ6MM0AHeqgvZID/TLNiT17h70tU+KDGBq/h1ddWk+ixyjorZgDqnS/t2qwn+PM8
 Ls5re3yvNUIMomY8fD/WwoktmElo7RinZ/1aRaDGy2pVwAS9TcFW//Z2tjV2JPAwaLnI
 Ips4I/VTI+RIRAD/EaMmBkytlKALgyepTHmIJITATatt1eXu3neB36uGno4Myp0YISCM
 Wilos1Ls5YL/Co/WU9FqHnqjzOo6Qm6kEc47NPe9OgfVHqMJ3uhHiPMqx2XDMRUQZSlI
 aMMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296282; x=1796901082;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8PKg1p5vr/jhE0joz3wboL6zPDoGHy5UxWItMIPdX8A=;
 b=n+PFsPEfI7itpJ8wB1lO2XfMFdY184+FoNkQUew3XxbEx0pUyGArYgxzxPQRmihLRs
 7dXlWjZ89zm6sAxAINKhyyeVqaoYLQDjtV+UbJjlBjg9jVBCOA0dW5lDtmptE3Skw15E
 v1Oev51KKDALjdFcwoT5COuIWtschco3GXpFsjUAnJTq9qutwgGtQ8+EQuYcXubrlv9H
 lvc0/+AkF7dw73QaQAbkjCycgNDiY1Fta92/sV2gSJds4/iIW+jOpsuKb8NPFzDw37Im
 TqJD97hVJ/n0elbFI8/rr1bjU8yDVXR9Z5nUG0WVbYVGpzoTNoEFv1479PAuS9THt9QU
 hXrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMjjf8IYXhHsgZp1XZlJzxKGMXsYClqlZCfLiu9K7Mk3BwGDyIEr00ZVy4Amz9S8Fl3lvrO+jPJywW@nongnu.org
X-Gm-Message-State: APuU4Z8/ZVTFR7Z6S9BIwxK/0wYoRQGNlOgtzoZSrgpIaJDAJ5DBsanq
 87rneXjcI1kRb2BEvUlagVU+ZsLSlxinP8cOIX8cx7MS5ixd10EU9K4qD1mfI1jMtLG/RB+RHpf
 Y0MYJ
X-Gm-Gg: AZFdTZcN1wuyCn87YpMT7joRmXpiu/nZBOcfELm2Sxs17tsEivrR89XeQhwyb3HHt+1
 7vxLGcd+CmjkTOMkcHPcwc9mD+3y+uUmAzgxZP92BiaVvSwfrYXtleiioM6zKzRP3UO0Q69LwYE
 TrKo0KI5NGZerUf/vfzxEQc3PY7FmfQB1tNiUHlUy3S7fiqqUHBV5dPbfk0euEanys1A91wyDlZ
 ndvzjSJZ9DOEYb4MTKYf8kIskCnHqpjkQ7JhGdHxPkO+YkPR7VCaYcbu0rE4aio+1qsAZ+5jwNF
 eTgNlHqvnonomVsLtFrLGgX/8+UkUc0Oi/BAORY/DEokwBLZx0ModTbxaRQdx8vIpr+6/LVZl/Y
 W1lTSkYDwtIEJ4IDnhS6otV+5VazWIHe4U2J8wfiJ9t54WeyhB1Ss966U6YaBXnG0U48Vkemqtr
 +08+EuyMtEEaH/Z/H28QCTC9qrnAJpt7yPNCO1zb92pKmcikK83P0aG0gsYV6QtMLm51TKJqunc
 uqyyMyumZsuH/fo36UyYx4m51Q44gOx+NSxEAG5E5990q/1BrV4ioJVd1u4a6lxvs3bwHnYbvdZ
 XVXzLueWyzVah7ihGaDCBVBC5ARQLEAcEieCgQT+Y6QE57GTqXwPRU9AreHUwFc49dI+14484Qg
 Xx7u8fp0oJtFTy8vSOB1rYajsh9VM1ktXeA==
X-Received: by 2002:a05:6000:200f:b0:4c3:5e14:c4 with SMTP id
 ffacd0b85a97d-4c35e14011amr29873279f8f.11.1796296281862; 
 Thu, 03 Dec 2026 03:11:21 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:21 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 02/77] hw/intc/arm_gicv5: Fix type of "id" in hashtable
 foreach fns
Date: Thu,  3 Dec 2026 11:10:03 +0000
Message-ID: <20261203111118.1380524-3-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x432.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lpi_cache_get_hppi() and irs_clean_lpi_cache_entry() are both
functions that we pass to g_hash_table_foreach() to iterate over the
LPI cache hashtable.  They both get the interrupt ID with "uint64_t
id = GPOINTER_TO_INT(key)".  This isn't the right type: interrupt IDs
are 32 bits and the gicv5 code uses uint32_t for them as a general
rule.  The use of uint64_t here has no harmful effects, but we should
use uint32_t as it matches both how the hash key was set and how we
use the variable within these functions.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 5a923eae6cf..28ef3e71e3f 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -389,7 +389,7 @@ typedef struct GetHPPIUserData {
 
 static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
 {
-    uint64_t id = GPOINTER_TO_INT(key);
+    uint32_t id = GPOINTER_TO_INT(key);
     uint32_t l2_iste = GPOINTER_TO_INT(value);
     uint32_t prio, iaffid;
     GetHPPIUserData *ud = user_data;
@@ -1260,7 +1260,7 @@ static gboolean irs_clean_lpi_cache_entry(gpointer key, gpointer value,
     /* Drop this entry from the LPI cache, writing it back to guest memory. */
     CleanLPICacheUserData *ud = user_data;
     hwaddr l2_iste_addr;
-    uint64_t id = GPOINTER_TO_INT(key);
+    uint32_t id = GPOINTER_TO_INT(key);
     uint32_t l2_iste = GPOINTER_TO_INT(value);
 
     if (!get_l2_iste_addr(ud->cs, ud->cfg, id, &l2_iste_addr) ||
-- 
2.43.0


