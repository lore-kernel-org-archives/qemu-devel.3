Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413D0606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUox46LM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLX3-0004rH-K6; Fri, 04 Dec 2026 00:08:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWV-0004hq-6o
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:55 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWO-0002GW-4U
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:51 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so3948775ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360861; x=1796965661; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dmYNDIJYprgg0iHfbD3MrpvxsNNMjaDkQ4iFQY4XL50=;
 b=WUox46LMdb9eZgmxsAu/AO72nhcPx1Ynl3EPHa6Hf9L9vdHR6gghc7qSieTpsg0TBb
 WpGOO3yUeAyvzBihoUu5GHmXtt1T1rUK3VMIyICxvkG/3cZ18Wl/PIg7y2PSKT8EYSmt
 40mmD/1KCiZSuSOZvotqDnz0a/1p3AohAGg3QpBVexfnBEcsEmqf9yuqj2VL1KFJU+az
 GJZ9k+AnL2zodO1atBLDcwa5RLt6qFt+Lsm8Qe2lxdt46lRnINHrxPnSQnZVoPcpcKew
 zoWx+oWzXmDiAUIfnDgBrI6d9Oy4OISwhC4Kklz6XGX4l43zHRN6VtqxezfyJ6oTj7P0
 /g+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360861; x=1796965661;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dmYNDIJYprgg0iHfbD3MrpvxsNNMjaDkQ4iFQY4XL50=;
 b=iUc4iMS27rZSv/YDCnpUZeX4UIUKTlFRlWMzsMh9ptsXdgJeOTf1702HS16D5i7khO
 HHSQNO9TdNr24usI7h0BqiM1+vbbhNA0qNlnAKNGei5I1pwKdjx/BfbwZSQ0ckcxOzp7
 RRTbr4J8Up62LaqT4E03hpUvXCJs6krquXVYae4evUh+EV0TyoQSFOfu78fZwVEk9aE7
 4nnHet1GzBoBl7CfsJuZ48Qr1WnnhoW/ZCGaL9IwVPFbdDoXJe3K/cq5o3rq8kkTKo1s
 S+6acwfn3okGSKD0HhMJin3jfEnnh7poaFabxSP6sXkZnuzc2jt8SQROm82EYKbGcWEP
 uxcA==
X-Gm-Message-State: APuU4Z/9iOrOsCVKxLbRzoqP6TqgaFNlJqbIKIKimbJqauCVUp/GLYPE
 S3C6PPpoY2ht1hH3bbo24CNrH14PuGH7ClpBTk0IfAuy7SKx3WOKUcs0lDs8MO3n3wM=
X-Gm-Gg: AZFdTZfjlupF50Ad7NRdGxdLDJb3a36Va7y+OQ7dM6dLakuV+0WTuCnSUB3CNAuMHIf
 JKZtdCgbOrpGtd+JKtK8IBSw6fhKvZkJVvuDRFC6ZtIAOZBzZ3Ty1k8/klMqHEMamv9ZqJHN2Zx
 4v21TwL2sSvsABKuZuifZggVDHq/ZpX6vm8gtoYhZH71Xiywkbzx9fZo5EOsyQtOAS2P/CliXYW
 dmEoRLAl5yRrUqmYp/P6hHldIFV7OCxH8CbSxXGpsFzAy8KbA85p3gy1AI+PCh6jDFXQdwcUs2i
 6f02Bji/hstuBGRVm9qi+QMFM++upyHIXojGhkExnNEv/jLEWyVVCf3+dF/tm+oIffDWDhQAYlG
 dKmgHU5LL8Q3BauAnvCz1m/bJ4pHYX3Qz56hF3UQxHv3gcaMdzPZAMFJzBNfse7Z4+InvEAp0w5
 BtE1DF4x9oOe7WmeTIfVj8V1IG6gMDHdWMDyBCpac9TbUcoy10lDWvZQjitwS1A/BQ/11uWWalw
 WGTy5vkxL/VHl5n5yRuUF4984T6++tWCgKB4lt0mkYt1Ha0gcQYFpBx7kLkJKBMXMIRqGFcH5VH
 Qhr7nJdNJx6sMXzQPMLkxPipLwXREs21k8pZAH0DsZoeyF98fofYt8UatrOVH6U87SuZ+jdr4hl
 Fw0Yrt+ztEOYhqxnrptM7Y4vdZyG37Ug=
X-Received: by 2002:a17:90b:4cc9:b0:3ab:413:49b6 with SMTP id
 98e67ed59e1d1-3b5e06241bcmr746610a91.41.1796360861173; 
 Thu, 03 Dec 2026 21:07:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:37 +0000
Subject: [PATCH 12/13] hw/misc/tz-msc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-12-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/tz-msc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/tz-msc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/tz-msc.c b/hw/misc/tz-msc.c
index 9d9fc072ff..e47511f272 100644
--- a/hw/misc/tz-msc.c
+++ b/hw/misc/tz-msc.c
@@ -212,9 +212,9 @@ static const MemoryRegionOps tz_msc_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void tz_msc_reset(DeviceState *dev)
+static void tz_msc_hold_reset(Object *obj, ResetType type)
 {
-    TZMSC *s = TZ_MSC(dev);
+    TZMSC *s = TZ_MSC(obj);
 
     trace_tz_msc_reset();
     s->cfg_sec_resp = false;
@@ -288,10 +288,11 @@ static const Property tz_msc_properties[] = {
 static void tz_msc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tz_msc_realize;
     dc->vmsd = &tz_msc_vmstate;
-    device_class_set_legacy_reset(dc, tz_msc_reset);
+    rc->phases.hold = tz_msc_hold_reset;
     device_class_set_props(dc, tz_msc_properties);
 }
 

-- 
2.53.0


