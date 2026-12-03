Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F26606A332
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPF1ercj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyZf-0006oB-79; Wed, 02 Dec 2026 23:37:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZZ-0006mR-5b
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:37:33 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZX-0003gV-DV
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:37:32 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2e9ae391a05so4137825ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272650; x=1796877450; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7+sb4Q4nn7yPiFvOoR0r6pTZSzizQSCA4p5ATDV4BKA=;
 b=MPF1ercjcg22ZfXcZ6YtHuorJXZz8rQsA/iGVR+fAms6MQyr/u1BdGnXd7yMzMs8Tz
 jB+aNnrn0THlhoCtY48ZxFP2OAciwyyULAjWGy7proEnYRsUUmFoLWUrlJ/19dNqCfyX
 TTzzPna7zPV30H2FIQoXBvwpFAD9nchCFNTMXFMmW5r5Ohq4GXo87vKElRXTCscfhg+v
 EzpM4skS1M+7DKbMij9eSxKFYRVF3CZcGFivrkfjOSTimIWigyK2/lTud/VJzwrJ1uNA
 gDpI+QCXzpfgDharkFg8lPQCAai8tOao89nMZ4WU3sjBR9Y36FLzEUFdqDZ3jr0UbzE8
 lzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272650; x=1796877450;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7+sb4Q4nn7yPiFvOoR0r6pTZSzizQSCA4p5ATDV4BKA=;
 b=tEFcQQ93e4Z5ioW+94QYmLH7ez9vVmFQqV1yXsIx6FS6JtUHe9duIxyB6ZPjyyZdtI
 vPo2WgY456pT15yW82rhRbcyb5UNNAcC8ulHYlWjg+eCH/LIPNLRxwC678x6CeIDve/2
 eRJWHNcP5J2SKRdtZ0AwgJMQhA6riJc6w9sArN/dncVnDqvom1ZIkvTLxvU6+zZFIJGK
 sRk6eBKvFqM1/6kJ0XK1j/iLUS2tM9ETXMhWAxeFPgshohTJztxHRvnXSw9S8r+kdyc3
 NsuhA3xxkToPjVPLDS/rI/wzrZxRLXGsnkAjzhPCzpjuhKA208LO5GQOdQ3ki3WN8gO9
 +EOQ==
X-Gm-Message-State: APuU4Z97NLrb4uUI0v4SVQOASMTOaVxjMM017dZAF5pO/WNM0dHDW8vT
 PRBqLdfpealN/ZFW6A4/Zqjb4NHtQOFC6p5M8JKYXciLQiQXf6VKL3ig
X-Gm-Gg: AZFdTZf6UnQIYAyHNkFEob/O6MKxJNNTUf6TJ1uYCrkbaUrjpi9kCjFsaoKT34XKqY9
 /zORQBGPomEEc81o3v9pt8yl+XGVTtlABSeRWEJkbfbrUKb/ZIsZZxgj7+FihNY3sxCOhJ2pATP
 3hi93XvBg8MFi9wsycg20415D8RFq++zDLv4MiR0Lnt+tWOInTB1Yz8fDLtLVafDKo4J7cEJoWb
 ab3b8ESRHkXY3yZgdQ96YU9Zd2QqwziHMQEcZYwolfV5tc2K5C+cQf3K2U0s+ZZbS+pAgw6Gcs6
 sjlOjvA8l6AC9o89gjHzLUZJulnOyZ+1sSIoMg2yPeYi8kTsRQh8Pmj5N4nUmW401Q5iqWT0Fmf
 dYam/J0Tsa3cIDFpSeBpQX0HB1hjH8Lsd6zs7BclBbomypxck5Ea9FgRnVkfdXXIdDqxurBcyYe
 ot7nQAJPnLp5IrwLsatxyEYNGzQw1p6Blgx4ilnLoihYnMX5KMghbCa42EEKZIldHhZgXqKdbqN
 8xnf7z+bFQrRqIgvOyzOFvd1RdyQHtanI43UDJ6SzqXxwwyVnA5G8BbWixlDSlSUY66FPng8hz0
 mqB1nFwQQRlsE+kMEhZ/h88TRQjDlsxb81mAGGLAGHNDNBSC6B/zIYycr/swHkD139OpqWgm84l
 b23XQKF2eDKYFhTDehB9g71Iz+aSEB01nIEkoQF/OOjrwUOjwEV/s
X-Received: by 2002:a17:903:144b:b0:2dd:c100:2521 with SMTP id
 d9443c01a7336-2f197114086mr6269315ad.42.1796272649829; 
 Wed, 02 Dec 2026 20:37:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1276c5sm221629735ad.67.2026.12.02.20.37.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:37:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:37:27 +0000
Subject: [PATCH 2/2] hw/timer/imx_gpt: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-imx-v1-2-c786c111f364@gmail.com>
References: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
In-Reply-To: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/imx_gpt.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/imx_gpt.c b/hw/timer/imx_gpt.c
index 22fc8203bf..99763b20a2 100644
--- a/hw/timer/imx_gpt.c
+++ b/hw/timer/imx_gpt.c
@@ -386,9 +386,9 @@ static void imx_gpt_soft_reset(DeviceState *dev)
     imx_gpt_reset_common(s, true);
 }
 
-static void imx_gpt_reset(DeviceState *dev)
+static void imx_gpt_hold_reset(Object *obj, ResetType type)
 {
-    IMXGPTState *s = IMX_GPT(dev);
+    IMXGPTState *s = IMX_GPT(obj);
     imx_gpt_reset_common(s, false);
 }
 
@@ -546,9 +546,10 @@ static const Property imx_timer_gpt_properties[] = {
 static void imx_gpt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_gpt_realize;
-    device_class_set_legacy_reset(dc, imx_gpt_reset);
+    rc->phases.hold = imx_gpt_hold_reset;
     device_class_set_props(dc, imx_timer_gpt_properties);
     dc->vmsd = &vmstate_imx_timer_gpt;
     dc->desc = "i.MX general timer";

-- 
2.53.0


