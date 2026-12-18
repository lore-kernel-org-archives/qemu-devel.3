Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1551F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Og4ABOX5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWD-0003MF-MP; Fri, 18 Dec 2026 11:09:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV4-0000zI-49
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:06 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUw-0000zn-Bb
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:00 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so18451295e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610076; x=1798214876; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9thCv9WbAJHhUgRNchujEwMLp5Oh6XMN99h76OiVtDE=;
 b=Og4ABOX53Caq9Tf+k7Ff0onBXRkTYgaf6XjnySJ4UfszogRlxBgcOt4wTbTWA6zaL8
 Z54anCgTFe8hXT+BXWhvh7YfCGrtbZDpPi4dt5JmlVXKZIbN3OrXnxnYlhCkwbuZc7JN
 gc3Mprhv2EQlV3BFZiED7bvR0EUiDk/F7d8qa1P4msaa2gpCmGaUhWtmmwHZKVhsb5jD
 lA5SoXLPAfEKnuBER017FGJFtMAeSy5H1AGOX2MeVOcM2Uolay8i8mKIbTn1GILN2kfk
 LJZKyLMG+g3RoAj0+9U4YAgtIOwFX1KFxh+t4MAH045qfEG2tSSveW7qpB7DMSZ8f1JK
 f5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610076; x=1798214876;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9thCv9WbAJHhUgRNchujEwMLp5Oh6XMN99h76OiVtDE=;
 b=0GD8o589h4V3xsqYv0z/6N+ic8EPAHP5NQhS1FNuXgoTeYrxsc48hkLz+0f5Q/aWnL
 A/TL3kvE8WZpqQjiT/99L8GcvDeijpB7/hblRShAMmGzKcFtiA0OOfJWOX0MWhdGmV+N
 lD7pMAlltXDN5c+OP341/EshWW6b7nRcYwm/pWbQRUOwXax7ZukPtNkIXx41E7OS/ZzM
 cEMqkaW9zjzrppjWndnoOLVxk8SiTUQFpYknMd5r4ggWvu7pw0zmwvqU4SeGmUoP28RN
 WyE6w+JgfW50cSo3AqCjT7A3HUxksFWOKje53mdeqwHtVOunMQNdjnENMw8lcYApzgCG
 DD8g==
X-Gm-Message-State: AB4q+uE9hc2HxsKuZeOqIwknqywWQ0d3/1ZiI/06OEMUZsIPd8P/Hts0
 KOgiR4aQQj/mH5AGaftOZNBvL3MdL5BuDTGwbr7btmyHxeNBG1ClG4RQj7XrZb7S9m/Eo+YGTE0
 DScgT4cs=
X-Gm-Gg: AZFdTZczxSbvCMiiRjpcZ/jy6JQ2M6JdQwETxx0aENVDSj/12wvI/uJkzC/5LwA9PPl
 i2zSqm8p33AD2nNRoJye2pdfQzGeylFgXzeWz+N1qTdhKRxiqu7ufJKNtbgXwCcjVNm3Nc0TV8V
 1TcG0eOpX9sjzB2iyMIB84xCjFgLFmJYRRuZTuFVTkyMye/ZVp+BXbN4UMoZgIUkMwMXS2HuxDc
 jZi2+EsSIAxI+leO95jBSN5s8YDAM8iWGKuUNfL3F1PN+g13nNIsP1uzWJUQd5MgUk2VQPXDBZw
 I1OgUzGw7UHjKQDE6ky31XoVZ2uIRHg2GG6GUS8IyAkcCfez9d2jXWpfet62WD/2k2Ro1Z0G5hi
 A7zBKGMg3mprFXte08efyHHtUkTLemqFOHswWI1JLgBDfuSLtf+7W2OE+cmFnmvMpvG4clTEYnk
 8DIw/QoRjJzQb6xwDcWSOvlkz2Wa9oysrFad31LLIl3adtom2DRRagumwSx2wn2T06l3d8SuEQd
 xf0/x43dpezrUD5T3dD+ts4sEndmjKvn8zkY2qPxwXOEl0Ilqvl/HdBTj9dxUTZEb3Hvvqv4Bxx
 Z8OPO1xJ1YbQ6ntSQl21RAeuaW3G4+wVEX5bUG12u2ZBVfBcI4WM1DIv057lMSLY0A2Nh6YWwNa
 iBtcpr5LkGQiw0+3VzDX1MfmyayGjiRQ8rfJun+lS2kMaTHwjDSkNsWW3
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id
 5b1f17b1804b1-4bd9e0baff6mr106515645e9.16.1797610076441; 
 Fri, 18 Dec 2026 08:07:56 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.55
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:55 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 19/42] hw/i2c/omap_i2c: Remove omap_i2c_bus() helper
Date: Fri, 18 Dec 2026 16:07:13 +0000
Message-ID: <20261218160736.656188-20-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x331.google.com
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Last omap_i2c_bus() caller was removed in 2406e1e79f76
("hw/arm: Remove 'n800' and 'n810' machines"), remove.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-id: 20261216142901.61930-3-philmd@oss.qualcomm.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/arm/omap.h | 2 --
 hw/i2c/omap_i2c.c     | 6 ------
 2 files changed, 8 deletions(-)

diff --git a/include/hw/arm/omap.h b/include/hw/arm/omap.h
index 86438166cea..9f744ac5e41 100644
--- a/include/hw/arm/omap.h
+++ b/include/hw/arm/omap.h
@@ -311,8 +311,6 @@ void omap_mmc_set_clk(DeviceState *dev, omap_clk clk);
 
 
 /* omap_i2c.c */
-I2CBus *omap_i2c_bus(DeviceState *omap_i2c);
-
 struct omap_mpu_state_s {
     ARMCPU *cpu;
 
diff --git a/hw/i2c/omap_i2c.c b/hw/i2c/omap_i2c.c
index d6e28a1a899..22bbefadb49 100644
--- a/hw/i2c/omap_i2c.c
+++ b/hw/i2c/omap_i2c.c
@@ -542,10 +542,4 @@ static void omap_i2c_register_types(void)
     type_register_static(&omap_i2c_info);
 }
 
-I2CBus *omap_i2c_bus(DeviceState *omap_i2c)
-{
-    OMAPI2CState *s = OMAP_I2C(omap_i2c);
-    return s->bus;
-}
-
 type_init(omap_i2c_register_types)
-- 
2.43.0


