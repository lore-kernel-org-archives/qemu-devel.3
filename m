Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B5B606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTQiupqR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWd-0004kZ-1v; Fri, 04 Dec 2026 00:08:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWO-0004f0-QO
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:49 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWB-0002Dc-03
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:38 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b413997581so394232a91.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360852; x=1796965652; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OfHnVuziO8nxQdIhHUxP8xAdXl6/REFDDKgNMvxJHdk=;
 b=dTQiupqRiOH88O5jbAwBa3tcDX0CXLDhWkwFvOunKOsWkcE3rC1uzmPKTix95Y8+M6
 wboFLZMYtEz8lekURR3GgcCAo3euqwqcMhq/+rCro1pq/prGJ0cV9DJoahPN3DgK79m7
 67FMIJF0xFjlB0YKxHS+B+bUTBGuZFbk/pIid03rhuW4oVRt2URfYUsWkkBRdudBjyH8
 e+ZRUVH9bGMQI1y2fZsIsEQJNcktRRrLlVAqyUpV1XjoXlbm1FRMl7qjIT7vJ6AkrXBR
 MziH/yLpxgyDMhrL6yWHKT6Nu2GEUwpVzx5twC2Y/0nWqdm7YZ/Q7V/H2RvZYrquzm9w
 js2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360852; x=1796965652;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OfHnVuziO8nxQdIhHUxP8xAdXl6/REFDDKgNMvxJHdk=;
 b=2qtlPBZqX5RaipK3rb2tickFGWhZQlyMOf8Fw6Y0jshb8xbQJG/P2rcTfxKp9xnNfv
 XFNF/9wa4DN7kj96l/Nu+kgJeKxCW5C9BWb4xsbcanENdn0dY63qhiI7Z9sW17u2mT/x
 4bO6B0S7atWXO8YHbHuqYjlYG8O/0w+L9fdHwIPU0Qd8NHNjcdd/sRT8O13bMnjDrzX1
 fEY5KUn82RO102NbUcLlaT0yxed/Yj7/PeJogYoeEl6fjZtPAvJSj77aZ60jBXJgpZo/
 qIqi67BKN9yGF2Q50x+ho/SDh6ydOv3aCAsS/8Qx45KDfd2HE/X7Y+CqGqajsoiIwnY/
 RYYw==
X-Gm-Message-State: APuU4Z9XQZuz5JdQHUyGbHgjgWIYr6j7Md8E1PW9oPwskQEeHiWoRIZQ
 wNwyb2uUmiNEMr4Zk0eJn1xU6GsKUcD4Rt7lR4PxZAXRftx5EBcBDBtd8KeikAsgobo=
X-Gm-Gg: AZFdTZdxzAHAN5OGE2l5gB526zz6XohAB6ULB8QGKNqmYQDc3NWqQIGk3kFRFAIXXlC
 0MaTkcDq3SlwcGw8GIv13aQROcYBXnmvs2N9zG2LkjfsWIPHvUxJ2bi+A7e/++H0rVDvZm36Lcc
 AGOIRHufQCV/moOuVfoX/xfqgmIgfrZs3TZUiAg2KD5y2zSSANaurNK7hPUZsjnr3dahgSLYIQf
 HEB5FfHuIVFfKtv7qofDdltnNaGQw2k7xFHCeg9CmOfzh1v8udYJRrFAhPPOL8IR74jtPIunA/2
 4lBxdKD24tn6dKKpIjpw0T5M4zS+Fhl+ebemLjGEUKf/ghnPMVjXP34A/M+KPnsRpG8Xc3NQKXt
 A6ybJIp26+QHZNqyDMZDszUsP3AOHKP9W5QKvHDVN0qWLfLS7VYdGVvEyOP9V7rz7U3ejtamC0q
 49sKz/1RAOKiVJQz1+SNr/VoMsiDq9CSeLKnLDgfFrF+zX5NqExbvbHw5ngXiD4IXy1Amw2VxZM
 M2MwnKTEz50NO+E6wcp+648U+9x7k04FRtu/PNKQShrnkVEG3RUKUVMto+XQ8oD5nq1gG1r5g2P
 Lso3m3rIgyK+C6tkl6f7jygf5+TM5uFRtto2qPAjLn2fC4RUxDVwE6MAC+tXr9Kfx6wNHJ06R1E
 +n5cB5TvGtQQmbKAA1MXXwFITjsQK9ncY
X-Received: by 2002:a17:90b:28cd:b0:3b4:f23:43f8 with SMTP id
 98e67ed59e1d1-3b5e063db66mr630080a91.20.1796360851918; 
 Thu, 03 Dec 2026 21:07:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:26 +0000
Subject: [PATCH 01/13] hw/misc/a9scu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-1-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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

Convert hw/misc/a9scu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/a9scu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/a9scu.c b/hw/misc/a9scu.c
index d5eb985044..108b3e9dd2 100644
--- a/hw/misc/a9scu.c
+++ b/hw/misc/a9scu.c
@@ -91,9 +91,9 @@ static const MemoryRegionOps a9_scu_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void a9_scu_reset(DeviceState *dev)
+static void a9_scu_hold_reset(Object *obj, ResetType type)
 {
-    A9SCUState *s = A9_SCU(dev);
+    A9SCUState *s = A9_SCU(obj);
     s->control = 0;
 }
 
@@ -130,10 +130,11 @@ static const Property a9_scu_properties[] = {
 static void a9_scu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, a9_scu_properties);
     dc->vmsd = &vmstate_a9_scu;
-    device_class_set_legacy_reset(dc, a9_scu_reset);
+    rc->phases.hold = a9_scu_hold_reset;
     dc->realize = a9_scu_realize;
 }
 

-- 
2.53.0


