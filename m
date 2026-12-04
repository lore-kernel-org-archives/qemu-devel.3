Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6251606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJcV/Ue4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLX4-0004t6-T4; Fri, 04 Dec 2026 00:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWV-0004iG-Hk
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:55 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWQ-0002H9-Lp
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:54 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so292147a91.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360863; x=1796965663; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XbBvtM42XLYdjQRANRjM0/Vxo4i5zF7m4FBI79I21uI=;
 b=QJcV/Ue4uf6VzuovMhcePAlJeCo8Wbf1i0ZaNomGp3sVRKYAJ0bwGdd1BMA5P5YYLZ
 igGQYvV+X8OEV+MbJ2DR58duWwMo9v8VkdwMzFEC5euNmdVh88D2qpcGr9+a4kSvoPFn
 Wh7XR/4lDv/r0c4gPWGFCyq28qAIgRfYcjq0gABTP2OGgPaidN5UxAyNMd2EGShbNBGH
 cmlEfawNbSJFtCWZM2Pb20Lw9b8dYKpUQmDXVgQY5dAxMGxAdvsk9VGloVUSIQ00pm2U
 Psbuzs3pH0IRe9mdpwS73u1jWT7biQvYl/i/dMj1OppOeXV0eVNw2bCEoTriMIR9c9qg
 Ishw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360863; x=1796965663;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XbBvtM42XLYdjQRANRjM0/Vxo4i5zF7m4FBI79I21uI=;
 b=Do23qKv9CmMgnFk59i1BjavAAWoI82l3T/0Gn3bMjxngeF56+Fn+v3Bce9FaKpDjn5
 +xzO2xx5dkBIXOgXJ/wFGY5QT/eRYBC/GyBBZj4eX3XLXl/1jjpkun/Fa9a8KjLKM1Qo
 2s11GQ3zCqWEXYn62JVwLUqwXM9GBWJXqv0Jx56CirxundipIZZVRgfOcwuceyfN9cYg
 LyExwJTGBP14qLe+omLVih5HZH0fSgZFWRw8SSzNyHbMfh9wSugN46OR5b0L1iyA8B1z
 Uny/R+8TNTaK55sbEnWg9UwKTb/zHH2LOTq0wJVg9lC0KAp5CMARIIsZBs93ZRZ6go1N
 X5Gw==
X-Gm-Message-State: APuU4Z+ztFrKn8C7NmHhDVRJNhUPSwYQllz3aQFi1zsSxUUZcMtoM29H
 SnyuM0cZap9vAY0PNv2pvoocRMutLS1hRzaSsEMVcPVRb8pRM5AjQ9R1vR/CIVOAJs0=
X-Gm-Gg: AZFdTZdul/8aea+07v+AhpyV0Ed92MkqYrppZBKzyEnUX0yLn5QuT9GttpvsBlfUZSP
 JGgyMQ6SS18gkXFz7U/seR3q/fBsLUmuZmg8FD9S5OVf3/6vTFzeKmtNLjx+L3Ypv7QXktqcFV4
 uSHdy9oxpXnVlTREiD1lix6uVWGUUMsVS1BwEW+HbvRnaujppLbIryXLNO0RcsNhoEFE6q2tsUm
 3Qnt5ALzcnFN/7qEOi452w2c9xeWtA1BhL1bOrhtX2wxzRpQLGhlggrE02Hj2vCs75rr9hQ2QGD
 g7uw+1pn4H5DJLwr5KQhgZ7rlNAazKbvLC7H0NwRhvFeuhvxXCcKlhLeXILTxrHQH0eotb69IPs
 3NLLbSoTg3cstTx0JSsT34wgO5mLagoIzzTQR1WvVlLCs/CjqWfVehGtz291vWwTvh2yaxAEY4H
 g7a23T5RjmVGwf3s8CpvsPSlt7GCKIVuZXAZ3a1S4o2mGZwERz9mSWjsf9/CyvH7wnH28n4CBxC
 p8xwt7+BwFGZBpgHpNiPXPgaq+B4/GeHdrgJuO/G4d/JqBib2t0xx87uIwGNcAxa9cwalKwVJuU
 aMxVPEyevyb/xy76UdKaWDJ1iEinSYmHPVRayvzCDm3cNSzYSFVJIPi4aiTMoWj4KNtpKIRYlvf
 i8eL5QmYZhB8EOaagHHr78j7Rx6MKgco=
X-Received: by 2002:a17:90b:3807:b0:3b5:32db:11b with SMTP id
 98e67ed59e1d1-3b5e0658b61mr800145a91.22.1796360863156; 
 Thu, 03 Dec 2026 21:07:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:38 +0000
Subject: [PATCH 13/13] hw/misc/tz-ppc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-13-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/tz-ppc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/tz-ppc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/tz-ppc.c b/hw/misc/tz-ppc.c
index 6f820430ee..6f40677160 100644
--- a/hw/misc/tz-ppc.c
+++ b/hw/misc/tz-ppc.c
@@ -214,9 +214,9 @@ static const MemoryRegionOps tz_ppc_dummy_ops = {
     .valid.accepts = tz_ppc_dummy_accepts,
 };
 
-static void tz_ppc_reset(DeviceState *dev)
+static void tz_ppc_hold_reset(Object *obj, ResetType type)
 {
-    TZPPC *s = TZ_PPC(dev);
+    TZPPC *s = TZ_PPC(obj);
 
     trace_tz_ppc_reset();
     s->cfg_sec_resp = false;
@@ -328,10 +328,11 @@ static const Property tz_ppc_properties[] = {
 static void tz_ppc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tz_ppc_realize;
     dc->vmsd = &tz_ppc_vmstate;
-    device_class_set_legacy_reset(dc, tz_ppc_reset);
+    rc->phases.hold = tz_ppc_hold_reset;
     device_class_set_props(dc, tz_ppc_properties);
 }
 

-- 
2.53.0


