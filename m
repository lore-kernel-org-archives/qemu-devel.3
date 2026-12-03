Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EA0606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHrSKC/7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzRa-0002Iq-0o; Thu, 03 Dec 2026 00:33:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRY-0002Gx-6K
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:20 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzRV-0001s0-EV
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:33:19 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so2846142a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275996; x=1796880796; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/qLgRLqAtzzj7SCwZOKS1JnjP/f/ETAL9PSakTGoNAY=;
 b=eHrSKC/7L4+aB7B/c8RzVGByWjmOKSMKKekmMiKAb3zvDPrgkv43bhKuj2FV+6oGMx
 rXCUmM2Dnpc/9X8w/SC+9hPLg+LW9iAnb67NabDqYFgIMd8cnXBY5k//+smiFmdjROHN
 6TW8GH+BIekEP5k4AOsqF7VFMtK/2OSJt21pcba5zXUa0qH7WpOpbzfwVuMEQNE9KxKc
 y6oWbJRzeil6Bo7eufDt7FfvVV8nVxRIWMgYWK8cp3/GQZ+Dccxl/aXLnUIdw9//F1va
 9Jfev7DfdBTSZGX8gxKMRoagoby3OWDdLYk7Tn0GZklKRQYLq1pR2U3SAfZBFiM2yKjz
 /u+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275996; x=1796880796;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/qLgRLqAtzzj7SCwZOKS1JnjP/f/ETAL9PSakTGoNAY=;
 b=Me8qH+Ya6P9V0L9OLVdkRznr7lxdtNGoBuCdInlpBfjgx1oFM2EKz5flEgUQJb6jvl
 INKdv2cGNqXSxFKRNLgsJRhvsMtFwWE02uCnGjXwIMjKttyZKhZbIM/4WwXNgF/vDOqG
 06OwenUCqpj8DH/uYrjrhi8St0S7l/jH5U3BqwJjeDvsIob+1uy9VVD6yRIUu28neaGC
 tUCY2bs615GiEl4FZn4/yMVjk/oSmNLGcU1g+uF2i5s6ihpmVVGJpEgkwp+rSbPSqanw
 NjXxEfAtsGkOmXKuucjeQaWsam1ESGbbjxQT77eiQHhNE8bj4Gv+rcV7UjWzF9S1P5Dw
 3ZXQ==
X-Gm-Message-State: APuU4Z+v4KieP09Hf75djQJZX16NnSzhYcKBhPbVkyhyUYiRaKIop5TQ
 xFuCWVhHdUE0uaoh/ZmgWYELxDy5tilZrOK25n+0alKlfIvdS0K594l3
X-Gm-Gg: AZFdTZc37vZ23KFyK23IHIs2gIvDpSaXTfb/53En78RLqc6YQfNRMYnj9cMBmlOqpwZ
 SjHWCTk2+BH0OaoDLk3l+14x2Th4hlL5cL7zeZXdOAnUtVBdlwVcsJXROw22Vmb1HGqoFXKA5jb
 qEiC90Bi2BY4HWKsOq1cXQq0nAr22gH6IGNlca6/a6H3vl0QTh+wpYDnMmbeKhnLRrLzXajAyK1
 YrAcun9zmBxTHLgS4O/eebmz9tBQyD3MriG0Vv621IhIPgIl8pb1AEDSPK7evjgRIURSUH9hrTe
 /R/on4+I2SffGasBXGjVzH2bEPpNgtAffDmJt6HGaElGM8ZiRuhc2NaRycBZoY64oFNtgbZc/xX
 ZEgzfp9fO4tlK9fzsU2RPO4PHkRwSbgaKjxf4QUAiHqoTI05NqFA7f8vCWICdQW+8iMee9NpV3x
 UHv58k7e5gEbGqPP0LwAGTnhWlUNs/zhB5aY9qihc+IBNYmjXFAj1Yt2bAALqPmX944txQdETGV
 2QBQJeMYEaqAFwD3PFGWmxWeb2q2jhZ4kdGYzSCE8r2i/Us6/K8olvkfOGdUSIjihf43PQTNtqj
 75ilN7tTy66NDZEzTqym+GKNalDfUleXmPDhOBqbjMiK3cJHf1/qfGotVe+4fkeC/GGePq8qFcC
 79R0sBLPepsB9vjcIy7ANmTKDaTEJ1Ng=
X-Received: by 2002:a17:90b:2cce:b0:3b0:a7b5:c046 with SMTP id
 98e67ed59e1d1-3b41c9759cbmr43852557a91.54.1796275995830; 
 Wed, 02 Dec 2026 21:33:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm32286403a91.3.2026.12.02.21.33.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:33:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:33:10 +0000
Subject: [PATCH 4/7] hw/intc/grlib_irqmp: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-misc-arch-v1-4-d4a494311707@gmail.com>
References: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
In-Reply-To: <20261203-reset-intc-misc-arch-v1-0-d4a494311707@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 David Hildenbrand <david@kernel.org>, Jason Herne <jjherne@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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

Convert grlib_irqmp from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/grlib_irqmp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/grlib_irqmp.c b/hw/intc/grlib_irqmp.c
index 050be4d462..fbf5a2578d 100644
--- a/hw/intc/grlib_irqmp.c
+++ b/hw/intc/grlib_irqmp.c
@@ -337,9 +337,9 @@ static const MemoryRegionOps grlib_irqmp_ops = {
     },
 };
 
-static void grlib_irqmp_reset(DeviceState *d)
+static void grlib_irqmp_hold_reset(Object *obj, ResetType type)
 {
-    IRQMP *irqmp = GRLIB_IRQMP(d);
+    IRQMP *irqmp = GRLIB_IRQMP(obj);
     assert(irqmp->state != NULL);
 
     memset(irqmp->state, 0, sizeof *irqmp->state);
@@ -383,9 +383,10 @@ static const Property grlib_irqmp_properties[] = {
 static void grlib_irqmp_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = grlib_irqmp_realize;
-    device_class_set_legacy_reset(dc, grlib_irqmp_reset);
+    rc->phases.hold = grlib_irqmp_hold_reset;
     device_class_set_props(dc, grlib_irqmp_properties);
 }
 

-- 
2.53.0


