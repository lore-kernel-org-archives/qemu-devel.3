Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C3E606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cK8benXH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrqQ-0005iz-LB; Sun, 29 Nov 2026 22:14:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqP-0005iK-1t
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:21 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqN-0005ph-Dr
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:20 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso74138895ad.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796008458; x=1796613258; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BNJUwgIfT3ZjLdURX2qvWRSedajqbZuxMvqKTjtwsIc=;
 b=cK8benXH3jTCYFXhvKwu5kZbOgyUPxeLoOxZdIyoRIxAuJqiFfsML5LyNxWTjKuSYO
 +tKgO5h3lsm18b/5jEhL8i7hI7cvm5ZAstqynxWPpfxXkOW1dsOGddEybvDkRQXgRJt0
 tCdKs6C0/ItIA5u7UC7AfjYeiBO7DdfN8fFOvBGCCruz5lTWqP4XYneJ5XINiod7QdXz
 sUdnIuXJPLJSbe742tcQvsmOdKZhVGRUXgEUofnhOhAAWz4BQTBA+XLg8eyaK136S4vK
 yxeaZn0GHzTApHbSJoP6lDXPda8qHzOQBIu2twYqDLmKaqKzWNR/N1F7EK5AGeGjN/XL
 RoRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796008458; x=1796613258;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BNJUwgIfT3ZjLdURX2qvWRSedajqbZuxMvqKTjtwsIc=;
 b=X4vHVEDM8cnCOljLRmAnS+bFsVf8esbG1cRHtkQYzNP7UalN6O0IiBg1+0ho6X61xO
 sdU/z1nCW8F13nren7e4rOIij9VsA0HYTiMaYSpQSLmXsh4dzS96193KItYHlrK5E1Gt
 yh6nx5fb5igUuUsQd+zE53DGaT3cvKC2f1VAkQpPFbC6mGO556l7ckHLqoavr165Sdz/
 tDU1YV/tOipjvhPZ6yfF2JllSzr41QqT8fhNzRbIaNKzsLA1vnq3P8xem1k6dEuzv5AD
 NHy6aav697dVIoMsbBvb0/YYUFkyUD4wmtq9rHYXojSgBeeuPLaAmr2SCK+7cZyS6WWl
 iD/A==
X-Gm-Message-State: APuU4Z+2WvXIDkFItXQmgq5gxveM28GlLGbVvOVkAkV4IuehgM1vzdCb
 GNv39v78xC6UvwZkH6NqxSOo5WU/QXqNDzJoO0YUF4I9DX0RwGVOBs1vKtA0rv0a
X-Gm-Gg: AZFdTZfTkyn7Y2F+66qPc1TEqiq+fusjeKPPQIhV9fx7COEic7xNQMZFFA4uU2qWPDL
 WewW4pzFiMtJI8TYQFnnaHf4moqzPUcFjkmQpjy4yzxXujTQYlehqAIgg2lsIQE8V1GMFUtFHvM
 dYE3NmLqfj3xxFWt8EtnbpeCcYJ0fq99UaDb9oX1NQND423EYEmQEHPO78JgxZdQNHZiqqLgYGY
 JzgY16iaXWddIcWdzs9C8Ay/Lxsbl8cISYOKrJY1uviNZQBiYBn5n3rOuBpGmnJ5OF0wrTL+B6v
 x+4DgLyasmtIAQWuKO4529yfiz8Rp+ZbY+ZCRDU3Rhm1nbV5C19fRuRawyrQgCJqxapBJr5crew
 I2wfayrx87cPc82wVYTCqMa6xsSD0lFqKJeuMl6kvV9hx/aIT2Ja8CqUFignVC870St29suWMwJ
 HmHxlPcWM7+P1j/lXEUVekZRxZ3H+ul6+aEW5yTxL1RSTkZ9Jkv2WNoQmgsXWc/FG/3tAz4qQex
 rNzwo4psWmXElrH2Vg+zeAimXLnpXJznDdkwidZmBfD84m/36E+1ajbu9K+Zc7Ie7l/vnFAEdhn
 w14kFBMlw7jqkk9lg0i253a4Lj7JWRjHIh3P6CV7iiMTbu4G7HXTQ2GQfeVfXCF2rUFj/7zyIWJ
 Z4M86p+rLGNCM9XTZA/K9yrE1WDNVq+I=
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id
 98e67ed59e1d1-3b4f457a24amr18322199a91.9.1796008458024; 
 Sun, 29 Nov 2026 19:14:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40578d771sm51761615a91.1.2026.11.29.19.14.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:14:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:14:12 +0000
Subject: [PATCH 3/4] hw/s390x/ipl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-s390x-resettable-v1-3-84ae89a7bc53@gmail.com>
References: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
In-Reply-To: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>, qemu-s390x@nongnu.org, 
 Farhan Ali <alifm@linux.ibm.com>, Jared Rossi <jrossi@linux.ibm.com>, 
 Zhuoying Cai <zycai@linux.ibm.com>, Joshua Daley <jdaley@linux.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/s390x/ipl.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
index fe107af..d30c475 100644
--- a/hw/s390x/ipl.c
+++ b/hw/s390x/ipl.c
@@ -21,6 +21,7 @@
 #include "elf.h"
 #include "hw/core/loader.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/boards.h"
 #include "hw/s390x/virtio-ccw.h"
 #include "hw/s390x/vfio-ccw.h"
@@ -938,9 +939,9 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
     s390_ipl_prepare_qipl(cpu);
 }
 
-static void s390_ipl_reset(DeviceState *dev)
+static void s390_ipl_reset_hold(Object *obj, ResetType type)
 {
-    S390IPLState *ipl = S390_IPL(dev);
+    S390IPLState *ipl = S390_IPL(obj);
 
     if (ipl->reset_type != S390_RESET_REIPL) {
         ipl->iplb_valid = false;
@@ -951,10 +952,11 @@ static void s390_ipl_reset(DeviceState *dev)
 static void s390_ipl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = s390_ipl_realize;
     device_class_set_props(dc, s390_ipl_properties);
-    device_class_set_legacy_reset(dc, s390_ipl_reset);
+    rc->phases.hold = s390_ipl_reset_hold;
     dc->vmsd = &vmstate_ipl;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     /* Reason: Loads the ROMs and thus can only be used one time - internally */

-- 
2.53.0


