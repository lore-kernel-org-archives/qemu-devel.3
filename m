Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A332606A335
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNuvBAe9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz57-0007Ac-Ij; Thu, 03 Dec 2026 00:10:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4p-00076v-9m
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4l-00061q-2A
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:49 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b5489c6b26so2834555a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274585; x=1796879385; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LWykjLP1OfuqeSD7qM7qb+ni4yZEDx7AbZWor/Gg970=;
 b=uNuvBAe9Wis91D5cinl7DMdxyFy9Q7bCilbAlTxpXcI/LMMzkfFsodfpdd/uRH2AEk
 J/+xskq9/GmgtxdRXlV6PPPs45a0VWBA99ByvsQgFem5iVOt0yMHCOKeEPFEniBbU753
 wG+EJfUdbORSVDZioHC2yFamqXOrU7EE+xoStdl83RqhMQj6jPPYOvsJgW9/CX3c0r50
 LG1h6TgstWZbnhr4UqUzy7pwJj67ujyNOvWh4n8ONanZn93vKXa5vasqYHyPtiF4dZJ3
 zGwe8Ig9UWeqIiJjYFtFSMpGn855FQWMsOqJ63twFSl1fj38Lph3m4PcB/FuOjUCrZgB
 rSqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274585; x=1796879385;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LWykjLP1OfuqeSD7qM7qb+ni4yZEDx7AbZWor/Gg970=;
 b=hBckTWI/n/ZltW/+BuC41C6FSlwl9R4xGaYyDBK2elk082Lqkk+ZVPs8crQxbfUr2g
 k3rHZOsAEG4qDWCkNsZ2DV3rKbmnqnUQ/taf7VmvSOWNafnSxwQWhceLUJAEqUPBqRCa
 juoZG684iMN7D3iQfQRqTl7TRlWGTrD9aUGa+wwBI59pJEBWllFlga7LceHwzgnK+JsM
 JfRQS2WykRueGmT5OVJ+zPGfhBo4OqUI5JO4ZeOT0xdwptx66OjDSSrTEgtPQ+89NERm
 mmQOY/6MJLntcL4Kes1SwvcjfI+e2R05zjPTdOP9GY0fHwL28tFj2MkR15Zg5z6P/TH/
 LAWQ==
X-Gm-Message-State: APuU4Z+ON3ecMyumshitXQoSgxbIIfmpoBAaAdWjDCKhx4HqN4hZ8a9a
 mpDx6twbJPdj60Wf0mNMPOtnX13tmk0m7+35TzfJCaHRIohgqVuXS/sr
X-Gm-Gg: AZFdTZcbwioByo9uRP8n0dsSXiedcSZf/wbYPo1kAGALskBmAn04W2mcyLRW7ixW8AX
 IhbX84UzjrBwvnfbobVTO4RgyLouJEDSpdNc0ZbVgY+uZ+1L3jIx8D9rs+VIXEmU8je4j7NZ2d5
 59hzLhRbmI/mfWT8g7z0fEPGe6IDZ4oGzubGy6Yc0eiERMifpi73QIXhXP7UHkImd6+9a3hfUPS
 bfY6Ct2c88fvz6ZYEXscs5kRXQyQGZFDY4BFcwFEwCeUL+4zt1fL/IZ3WTaRlcJ3IW0oVJ0GQl/
 vrLCbhmBumcW0+fAaVHfILoTzN7kpDTnFQTCZic6pt3OIw+3T97RwpW+ChSznOwpAqBdXOcsDw2
 gApzJVsmLR6IF6FN/akKHTqgRIwslub32tq420T5J96ew+WTD3pYELhp2IM4rwQkX5IHVX9BjP0
 HqpFzjhBfzftyR4391NhqWXQRMM9d869HZXtl9/ROxXZazbw2+PMmXPVdwHCc7SKheRh69CL3RV
 M60bTAwjKjMAKbrFJrPvXlUKKicyoNQUJqOhlMgudyf3dCgnO2bemPQ4AUJFvlcm/1FokTea5Ey
 yk6O+LjPuZ8IGNTA5xt/FNeyWmJZogT0yGlJz2n9NHD+O+gwKPt6G6xVe6SXzWX4VflU3rbKPgN
 xORljOX+bswnZDbavovwQABzhK5Wcwvs=
X-Received: by 2002:a17:90b:3f0e:b0:3b3:fc1f:a5c1 with SMTP id
 98e67ed59e1d1-3b41c8fed40mr43789018a91.28.1796274585342; 
 Wed, 02 Dec 2026 21:09:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:42 +0000
Subject: [PATCH 1/4] hw/intc/armv7m_nvic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-1-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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

Convert armv7m_nvic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/armv7m_nvic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/armv7m_nvic.c b/hw/intc/armv7m_nvic.c
index 1f7209f6b6..b31949be86 100644
--- a/hw/intc/armv7m_nvic.c
+++ b/hw/intc/armv7m_nvic.c
@@ -2650,10 +2650,10 @@ static const Property props_nvic[] = {
     DEFINE_PROP_UINT8("num-prio-bits", NVICState, num_prio_bits, 0),
 };
 
-static void armv7m_nvic_reset(DeviceState *dev)
+static void armv7m_nvic_hold_reset(Object *obj, ResetType type)
 {
     int resetprio;
-    NVICState *s = NVIC(dev);
+    NVICState *s = NVIC(obj);
 
     memset(s->vectors, 0, sizeof(s->vectors));
     memset(s->sec_vectors, 0, sizeof(s->sec_vectors));
@@ -2809,10 +2809,11 @@ static void armv7m_nvic_instance_init(Object *obj)
 static void armv7m_nvic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd  = &vmstate_nvic;
     device_class_set_props(dc, props_nvic);
-    device_class_set_legacy_reset(dc, armv7m_nvic_reset);
+    rc->phases.hold = armv7m_nvic_hold_reset;
     dc->realize = armv7m_nvic_realize;
 }
 

-- 
2.53.0


