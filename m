Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F0B606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YHZXON8Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWE-0003W6-TB; Fri, 18 Dec 2026 11:09:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV8-00010Y-HM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:19 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001Tc-51
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:10 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so21288665e9.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610082; x=1798214882; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=S9rozga09d1ns61fXu/ufI6HB2M21Y+uqf8B0GT3yo0=;
 b=YHZXON8ZXOIek1+64/cmKdhNC/H+DOXXOpeL+bodebPh8OgQ4Np9HmajVuFIN4PYDX
 8PIhXYz5mQwshSGwVk1yoxDuN+8yFetTj6Uufb0XXEal3KNl6IYL4xEhqT0+9SmGU83b
 Yqy7GevHcvnM/071TKdxIFrLFwXb0e4RBizWJoF7XJQSNDruwP09n8JRqi4QoQuaV9W4
 uO7uZwsu2SiGZ5KjsGUaxzTm8tr5OUA72E/GPxKHmSsu5MtiRXnd/2R8Zikp41U6AdXT
 37XM3jfE3By824mRFCbDwMvg7XjT090FgMDfuWcb0gONSWkw9xuemqFzfarYb5ePmbf9
 Sl0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610082; x=1798214882;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=S9rozga09d1ns61fXu/ufI6HB2M21Y+uqf8B0GT3yo0=;
 b=gCuK8iJYMIZ2dHTgvPbeTBuRCe0GR8R2SPsfJVkXu6WDtYJ43EJX2E2i66FoOSlpaz
 6wG7Vo8J72UeCKgPwhNWvcIZ5JvHeMD8kOW4ZjDCKQut2YvgUBHMOJ38zkzPdTk9I2wV
 5xgRPHu+dt8LAVuNGO0nq0pLdtHm9rUwpFxGIk67zvYl791chl0I5L+jGoakA22qrg9z
 xWQyUso3LWJsQMwwrRsOsYmXdNJJx+13Q2QNB89z71TqyxZBp8SFKRulN4JLWBGYK1D0
 qxNacSaSiFXJ1rx7FdpV3XqXSb/F8B1o9z91c2MNWsu0CzLUMVgSBidzwZeOyiWeNiun
 OyJA==
X-Gm-Message-State: AB4q+uGVNYxtiiB1du4G4vrtX+q/Qip+phIpzhlY2kay5skI+pj8c/sS
 XgpYHPsxyhBPM7xij+V2NmVVhiE64XoO1B120RaPeTn84oA13sqBlnFdRlSktEz2fV8m1nfxTGK
 aR1FbCPA=
X-Gm-Gg: AZFdTZdBcliH2yuWfk15FvjiWmzaJt9FtpOn3kd7tAOrROobRNlNqbPO8Jp2L53zpeI
 UEZWkaCzbthoPkQe1XsLVIxaCi6WiPGpjVy1v5CAl0iiSOZU5CBH5U2dCZrZaHamR5NfwpFC0Jd
 DARP3SwLl5ZDmwShpNNkrY9r7C3iMn9ykJbbWQcYsdi3Sd5y1mF3LqtAYQl5P0pP0uf9PxJrf53
 XLyQCrmsf9vnhrc7aRpKqYFS8ZaXLev/viAaHlXPLt0TGgtz/o95AClA8yO38XCYozbpYc2jKud
 PDO2JCUFfsZ3sOnWsVIFD8ZqccMy3gaIeTVUfCh1cjG1YoNlw4/UtciBHmyU5CLcL9H8dmFK1dB
 PAyYZB4VIWWsO82KfeUxTKPwi6NJNSOKrb0jNGD3Q1fjjsi2pudgle1zHVZkedV/gSTnst11FkC
 gF3HenTqhvsZTi0mOqR1CnvdUEPm1fWZTqvb5URKs3PJdud5bGs94QW8ebwd7yDWLyN5CwtQQWJ
 n11BGkDI+YlkBLoqbDXlCbtPKplZWANNgghKhOOlUUyDJfrI1Qwn6gv5JIqR5iZdr+SGv5VnYWW
 w3NL2oQ+Nurc+I6qzCDHElm3JfZrYs8CnJc5oRfUwCs2m8M0+QC0L7APGdnKFqHVYAli+hB9Dnj
 nvXSNL5rRE0VWUevN8o9p2l/nwwLRuVLo7qbqQKZE1PG0WWf204Iv1Dw=
X-Received: by 2002:a05:600c:698d:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bd9df451f0mr98293635e9.1.1797610082533; 
 Fri, 18 Dec 2026 08:08:02 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.01
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:01 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 26/42] hw/arm/smmuv3: Make GERROR_IRQ_CFG registers RES0
 without MSI
Date: Fri, 18 Dec 2026 16:07:20 +0000
Message-ID: <20261218160736.656188-27-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x333.google.com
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

The SMMUv3 model does not advertise MSI support, but writes to
GERROR_IRQ_CFG0/1/2 were stored and could be read back. These registers
must be RES0 when SMMU_IDR0.MSI is zero.

Make GERROR_IRQ_CFG0/1/2 read as zero and ignore writes. This includes
both 64-bit accesses to GERROR_IRQ_CFG0 and accesses to its individual
32-bit halves.

Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Mostafa Saleh <smostafa@google.com>
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Message-id: 20261215034315.2845346-3-tangtao1634@phytium.com.cn
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/arm/smmuv3.c | 24 +++++-------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index 62773995388..212632177f2 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -1613,7 +1613,6 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
 {
     switch (offset) {
     case A_GERROR_IRQ_CFG0:
-        s->gerror_irq_cfg0 = data;
         return MEMTX_OK;
     case A_STRTAB_BASE:
         s->strtab_base = data;
@@ -1678,18 +1677,11 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
          */
         smmuv3_cmdq_consume(s, &local_err);
         break;
-    case A_GERROR_IRQ_CFG0: /* 64b */
-        s->gerror_irq_cfg0 = deposit64(s->gerror_irq_cfg0, 0, 32, data);
-        break;
+    case A_GERROR_IRQ_CFG0:
     case A_GERROR_IRQ_CFG0 + 4:
-        s->gerror_irq_cfg0 = deposit64(s->gerror_irq_cfg0, 32, 32, data);
-        break;
     case A_GERROR_IRQ_CFG1:
-        s->gerror_irq_cfg1 = data;
-        break;
     case A_GERROR_IRQ_CFG2:
-        s->gerror_irq_cfg2 = data;
-        break;
+        return MEMTX_OK;
     case A_GBPA:
         /*
          * If UPDATE is not set, the write is ignored. This is the only
@@ -1810,7 +1802,7 @@ static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
 {
     switch (offset) {
     case A_GERROR_IRQ_CFG0:
-        *data = s->gerror_irq_cfg0;
+        *data = 0;
         return MEMTX_OK;
     case A_STRTAB_BASE:
         *data = s->strtab_base;
@@ -1874,17 +1866,11 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
     case A_GERRORN:
         *data = s->gerrorn;
         return MEMTX_OK;
-    case A_GERROR_IRQ_CFG0: /* 64b */
-        *data = extract64(s->gerror_irq_cfg0, 0, 32);
-        return MEMTX_OK;
+    case A_GERROR_IRQ_CFG0:
     case A_GERROR_IRQ_CFG0 + 4:
-        *data = extract64(s->gerror_irq_cfg0, 32, 32);
-        return MEMTX_OK;
     case A_GERROR_IRQ_CFG1:
-        *data = s->gerror_irq_cfg1;
-        return MEMTX_OK;
     case A_GERROR_IRQ_CFG2:
-        *data = s->gerror_irq_cfg2;
+        *data = 0;
         return MEMTX_OK;
     case A_STRTAB_BASE: /* 64b */
         *data = extract64(s->strtab_base, 0, 32);
-- 
2.43.0


