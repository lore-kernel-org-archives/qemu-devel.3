Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4598A606A33C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HjCHWnAN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4jH-0003vY-NU; Thu, 03 Dec 2026 06:12:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iq-0003YS-Rs
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007cP-Am
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so10296090f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296283; x=1796901083; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K/G2ONmD3Y570mIhAlX3X2UVBRKi+6d4yPHVoF5QTc0=;
 b=HjCHWnANoCkAQSVTRdJ2CWGHI6l8UWiqwFJThGEA6eBnPV6BWH8pdOVsloH6/gNRfT
 0oEqqqU3rfZYwgX6JpGr8gyu3fasgJhVPsr4xvSVmYjTPmb5zXCtfd53fyYfgpkLysd1
 noREiuCEhICr5DcyBazQNqBPhpu7zkBMTSLDEHZaqpPj1WihoHBCRknE0EZ00aAoxrLj
 ebtwKiti15vHvBWlTsSykbuEv1UQE+OIiTC9Ct9osicR024e0nE6dO4MeDaRxvb8O2I/
 tmc2jaUfmzWAT3wTChOFLlsts67/bbPCiGs09ZAAtMrT4axzgD71G3DMF8486JIXfEUO
 piSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296283; x=1796901083;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K/G2ONmD3Y570mIhAlX3X2UVBRKi+6d4yPHVoF5QTc0=;
 b=AF7s/S6SFd/piv3Mw1kJxHssgX67oyIxY1g9WepAxFbX6NUon3uvebgT//mCNZoEmF
 m3Tr3pb40/2JuWydTSe6wIfiVG48lepih4tOkYYUx+kvgY26n00D9Aco2LZhIX1Zap15
 l9vgC5qYKyLsg6QGuaVOr+NvGqSrayQ9EnZtt7V0Q+dcc17dRSVvisUVOSZxcPHo+7tT
 1H21uX+f409Ja4DlesuxzYTNXHgBr/jt4oDR+qSAnRh8yVebH7xQisFNVPL5HbimId5i
 qUgRulJCK6wnZ9Lwvgw4kKQoLc1hdor0Cq4av/M7PkLk4hx4gfT9Tp0fe7H1ZRd/Sn+Q
 BtBA==
X-Forwarded-Encrypted: i=1;
 AL+hErHmHXqjz6KzElZrHG/betT+Y6zueJWkqXOg+mXGJ7R3Povb/A+JD2fkZ6VpARqJuuBDIgOhGhIokg9H@nongnu.org
X-Gm-Message-State: APuU4Z9alSSYPc8xtYIZ/49rSLaVgIkN3rsBDd8K7hurPuCcTW5EdTOw
 Hji6smn/ZnnM7UDasyCfqQeTzSwSiU+9YSNpy9ny4DSUgzT8shBGr/aoKQacv2UGpyKOgkRJFB0
 TMV+a
X-Gm-Gg: AZFdTZfNHFSd4PBQStQpyZbDVwCLj4n0NoZaCLi5e/33XGaZW6fCBfTPo2jBg/NvYt3
 v1G71b/+ujl1OPZV285BeNh+YCKFE01/ID2euFkUGjPNoCsr7yeBczaRFZq1KjHSUNpI1n0HwLS
 91zqg0K6SDLajQS8VTg2Lb5sqCKbEh9SRGtoqSD6i0wIKvU9fL3IyH3jpdPqCxlzggZwXXY5Q60
 lp6Izc/46IIpZ70IbTlQvOud2DnRZxu9Zrm4AL19++30Y/EStu5T5kaRVXvzWBza9wR8wySX2gu
 c1lX/a+nKhr5PLWzxKboDuKbPN53OPiLLkHLXwZUDPS4X/18dFBrznSwQ6Bej7/CZONC0ng+TFg
 0g9sRnCpB5om5/kBT40iF4FC1azzSLBYxNExOtG5JtEcl7291V3gBu3kq/q8IKZgE4wZ/Q7FsKX
 NalbkWs7ov1DF1ji59oKX3BVVWg9XTOVYB+kjRFDY8BKL1uHBF+aOjS1i8Iv80AoWcdAiulkv6e
 DC1sRKlU/iU7Yldg1p3KKz/pliLhYlMlRPazONbQ+YhiHFxkfbfk+reRSt2XNeBNIugI712Gv2X
 2LJO5cBCVsypcVen26GaGuPcqfocB8qZMxM1TA4msjiJBoDwWsTWLZq8faIHxJpPRJBiwXME08Z
 NxaD7A0ix7rXz0qfk+k75Sge2lsCWDOA9FDl29dQgriA/kY+UpMUSMRV1
X-Received: by 2002:a5d:4dcc:0:b0:493:d5f0:4e68 with SMTP id
 ffacd0b85a97d-4abb45c819bmr66084902f8f.36.1796296282730; 
 Thu, 03 Dec 2026 03:11:22 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:22 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 03/77] hw/intc/arm_gicv5: Fix various errors in register
 definitions
Date: Thu,  3 Dec 2026 11:10:04 +0000
Message-ID: <20261203111118.1380524-4-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UPPERCASE_50_75=0.008 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The register definitions for the GIC IRS have some mistakes.  Luckily
these are all in definitions for registers we don't currently
implement, so the errors are currently harmless.  Correct them now,
before we try to make use of them.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 28ef3e71e3f..bbe141da1a3 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -198,7 +198,7 @@ REG64(IRS_VPE_DBR, 0x248)
     FIELD(IRS_VPE_DBR, REQ_DB, 62, 1)
     FIELD(IRS_VPE_DBR, DBV, 63, 1)
 
-REG32(IRS_VPE_HPPIR, 0x250)
+REG64(IRS_VPE_HPPIR, 0x250)
     FIELD(IRS_VPE_HPPIR, ID, 0, 24)
     FIELD(IRS_VPE_HPPIR, TYPE, 29, 3)
     FIELD(IRS_VPE_HPPIR, HPPIV, 32, 1)
@@ -260,7 +260,7 @@ REG32(IRS_MEC_IDR, 0x340)
     FIELD(IRS_MEC_IDR, MECIDSIZE, 0, 4)
 
 REG32(IRS_MEC_MECID_R, 0x344)
-    FIELD(IRS_MEC_MICID_R, MECID, 0, 16)
+    FIELD(IRS_MEC_MECID_R, MECID, 0, 16)
 
 REG32(IRS_MPAM_IDR, 0x380)
     FIELD(IRS_MPAM_IDR, PARTID_MAX, 0, 16)
@@ -268,10 +268,10 @@ REG32(IRS_MPAM_IDR, 0x380)
     FIELD(IRS_MPAM_IDR, HAS_MPAM_SP, 24, 1)
 
 REG32(IRS_MPAM_PARTID_R, 0x384)
-    FIELD(IRS_MPAM_IDR, PARTID, 0, 16)
-    FIELD(IRS_MPAM_IDR, PMG, 16, 8)
-    FIELD(IRS_MPAM_IDR, MPAM_SP, 24, 2)
-    FIELD(IRS_MPAM_IDR, IDLE, 31, 1)
+    FIELD(IRS_MPAM_PARTID, PARTID, 0, 16)
+    FIELD(IRS_MPAM_PARTID, PMG, 16, 8)
+    FIELD(IRS_MPAM_PARTID, MPAM_SP, 24, 2)
+    FIELD(IRS_MPAM_PARTID, IDLE, 31, 1)
 
 REG64(IRS_SWERR_STATUSR, 0x3c0)
     FIELD(IRS_SWERR_STATUSR, V, 0, 1)
@@ -288,7 +288,7 @@ REG64(IRS_SWERR_SYNDROMER0, 0x3c8)
     FIELD(IRS_SWERR_SYNDROMER0, VIRTUAL, 63, 1)
 
 REG64(IRS_SWERR_SYNDROMER1, 0x3d0)
-    FIELD(IRS_SWERR_SYNDROMER2, ADDR, 3, 53)
+    FIELD(IRS_SWERR_SYNDROMER1, ADDR, 3, 53)
 
 REG32(IRS_IDREGS, 0xffd0)
 REG32(IRS_DEVARCH, 0xffbc)
-- 
2.43.0


