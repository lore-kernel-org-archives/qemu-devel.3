Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06651606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCtX+NZ7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLiB-0006pm-4z; Fri, 04 Dec 2026 00:19:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi9-0006ne-3n
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:57 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLhs-0006gn-Up
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:43 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f1b2d7ffa9so4468975ad.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361579; x=1796966379; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f/fEUilB5SeEz62u6SS6OiIYfEjDUOX3JhgG79SldyU=;
 b=FCtX+NZ77RLbyAGRy1BAa03ShS2AhdrEPy0r/xTQFzjeElqOA5893zSEF8KhNh/6f7
 Qs8QUFeh+CNW3x83yHiDycgfPGsAK0ku43PZPA+oFTNiLmoIGkZnQ2LWqTeXGyu64xyU
 8rrRbdvtEKUp02Iw4Mkj/2X+haewaMFcIubWhLq2OAhc79eYAKeMrRUGUGS389oGzgZu
 gMsEwLREfVL9bLeiAXKjYknYfl9Mdkqd6Q3ZJw57vCu6BGnetdTyK+gEy97ec0D6P86D
 5q0Uz8dxbrj8OV3+WKJIJktZ/54NvAYEDRuHQv94Meq68yQlzijmQpBd+XEUnFNB/yn+
 +IHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361579; x=1796966379;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=f/fEUilB5SeEz62u6SS6OiIYfEjDUOX3JhgG79SldyU=;
 b=rAGhy5bMxtKE0AyrmZzNK1neZaxiEsuqL4ssV9sYQHHOyPQDsT23LP4dewuh9nQoOL
 a4dkngW6fmt9RrWdHM6Vnr1//5Q1JtC5/lonGrFs1YVQ6UOqnED0cZJbv5NizAQcS6gP
 tlsjAlFl4CmNGU5drHAaTyY965qxOpnE4wD4EhzDxmuiu1TpjVd2AwQLJ8kbNO6DXxW9
 +HcHc4mjZF9luqV7tUFN6MXi09P09xSp+6Z0YEtMfTFRTkKxemb6221OENr+4JjYTy9q
 YfLL+j47erk461AtIhO1A2sckSRoZarqziSl/0Mi3Ml40P8MQMsZOavDgd+qz/lHH7jn
 CoDg==
X-Gm-Message-State: APuU4Z8T855wRHUNz0H4o6o6mEWMJPfXeVSqQXSsWe56hTUKXeCQPZZK
 gxnUEaf/NIXm8JpUb1baZHkV/PQR5goXUalLQo4YhlD88Rz8mPOlIrNl
X-Gm-Gg: AZFdTZcUfCzELEKVV1phsaMYczDEZL7dnyK9nYNQvR+UZyRfuqPIZQvvfXhA7AuBLe1
 Cogd6/gfoIbUMPrNVhkdcuu2AsH+/0IYb0PpImUw2thLEftfnmTUhX/D7JyMEVfWePpqtTGcM72
 TyZI981WyyfJeHKMGT96VwdYTFDXMIhJBm3W+fbnHHLRG9ElC2svKo9xrPQaZTb7a0OEmYoew2S
 bRWDvpaLSSQvN2Oe30cPKKPrLdfyZwtHEHhnZ/4K3TaAiEOzhy7miPLBbsE6BWDIct8fvYwQPV3
 Mn33a6UZ3cj6MfkBY2od6LjxhOWYGoEieqmAGl57rW0l3eFCVWzuFzU8xqKoN736ZeuUIcY/K1+
 cM7yaqbdmju9X/5cOATofqiIfOQlIg80DfidTnVSjdbyENo2+F1gEouD/9n9Ot3qVW/IA9AZjZp
 4aLWahxr9TZmBjlDCjfgU9PKXYstE72P4E4Zs9PJkfX75+rMX9KGS20IV2hLYCaenNnGy0D9W08
 RCWdek1HgGvLULtl7IA+Y+QtNDA90rGrVgCvxRqa3myR/UVVWpx5jiY7Vpein5giQSt05syLUtW
 QRMAFE/ax9zujF6Nq/s+LE67ZlJmAeKkyvhvyTJhqC3Wj+mK81GnxCile7GBCEgpaqYc8rnWOq8
 n3EDOWWlZnwTp2kenKZQGBwaO6BPo0quyjPopwIoNEfm0EnYCyEFS
X-Received: by 2002:a17:903:2b0c:b0:2ee:1fab:158f with SMTP id
 d9443c01a7336-2f1ba1daad4mr8778215ad.43.1796361578908; 
 Thu, 03 Dec 2026 21:19:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:35 +0000
Subject: [PATCH 2/8] hw/misc/allwinner-h3-ccu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-2-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Convert hw/misc/allwinner-h3-ccu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-h3-ccu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-h3-ccu.c b/hw/misc/allwinner-h3-ccu.c
index ac5ae01acc..12d61c6292 100644
--- a/hw/misc/allwinner-h3-ccu.c
+++ b/hw/misc/allwinner-h3-ccu.c
@@ -163,9 +163,9 @@ static const MemoryRegionOps allwinner_h3_ccu_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_h3_ccu_reset(DeviceState *dev)
+static void allwinner_h3_ccu_hold_reset(Object *obj, ResetType type)
 {
-    AwH3ClockCtlState *s = AW_H3_CCU(dev);
+    AwH3ClockCtlState *s = AW_H3_CCU(obj);
 
     /* Set default values for registers */
     s->regs[REG_INDEX(REG_PLL_CPUX)] = REG_PLL_CPUX_RST;
@@ -221,8 +221,9 @@ static const VMStateDescription allwinner_h3_ccu_vmstate = {
 static void allwinner_h3_ccu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_h3_ccu_reset);
+    rc->phases.hold = allwinner_h3_ccu_hold_reset;
     dc->vmsd = &allwinner_h3_ccu_vmstate;
 }
 

-- 
2.53.0


