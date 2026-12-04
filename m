Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB500606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ub/holv+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM0k-0004sg-BN; Fri, 04 Dec 2026 00:39:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0j-0004sF-15
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:09 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0h-0001t3-8v
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:08 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so3802865ad.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362746; x=1796967546; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8RbCBXDQoHhOOEQFhwTJKbdHGRk6pG/zkGzbH+jYE5E=;
 b=ub/holv+joy5ifuM5vS/b0qMiBJUTWSP9vyIGjgoVAR8AzWZlMa39QP9ophW1fK+Ds
 Tv1AmzEKGC9AR1lb0VpJ+XcYl6r1DDrrwa1UfQUBrH7HIhh9zO8bRz7aeQUDuxCt4dCV
 Rgu+yZ4XHWLWOFL8xZatNKxnvrXmTGi8SHqqy0MzvWhyxlo5t6KQenuKeilLk0PKCnAq
 zdW5ZWsyFokuyseYwM1u3Fj/hmUfeaSeMG1jjmkcKcqxs0/3wwsb4/j8RSybn9ksyqQy
 wwpw0AU7KHeK2lDfH+xjW3Uvcr00EnRzugk0IyvVFDK/E0vFMYi/QWjPdRdNoFsLjLpP
 /CcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362746; x=1796967546;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8RbCBXDQoHhOOEQFhwTJKbdHGRk6pG/zkGzbH+jYE5E=;
 b=JOh5iMHDkTLVglYW43XnsK7YrvHScpB3Hk0RD965gaVaAfZ8ypfV4cGRjL/vDV87fH
 nZbe54nM20BCRK2A6SZ8TLs9vpOz/n2RlFyVDCUJKmg8fUhYvZhz8tGYi/sT/0iA3KeH
 zHlLeXxQH/OG+dXYFfIf9a90/j3BMyVKycZXAA6s3XhztB9klgGQjp8mOxnmwl/xVgic
 RpyChqswe5RMllnSgEjfT5hVSnV1DpUA0o7hq4JBESlj2XO1c28RDam0A64BDxdXPiRn
 hjH1pEfgA8JgrMB+EcQC/96cqxGkl6WSWumtqsQE3WY2BgRt1N0oYY1pnXoagOovdWMa
 k1sw==
X-Gm-Message-State: APuU4Z+T6YVQjm+9ZvLXx9DWbBlyx220nsj1ie8Kjw3KMHgKym9xeBdB
 MZSgFb5jBRz+Fmez0ppAaw0ulAs74r/Rbk40Er8UFw68l0RU+y8s3bQcRM1PcT79niM=
X-Gm-Gg: AZFdTZcNTD7I2Vnn3V9dRdAEnOuwBZh4wcO8N7ufHUC8Fal9M4zaCch4VUIIblBuPE+
 CKLssgSnZyCWngdVLDSO0pcHkJIPgR6eiKKLlmPVzq0x/2v+gp3ptMOS/1iY4qjDjC/O1ivRraB
 +BNPdKFoO6c9SF99By6qkv7jWrr+CG4wOL1D1+kD2XmPapQVSANGSEhJdO+J7FMpeGKkm8mOMOw
 XRlFs7Wgqsjbj7RWZle7RKdrzmobLA9Zv0mTdJnTiccqPoqifhVirvFzixytheZhn6+IQzaV8bN
 1P++wPRj3iV6wPOpeVdL2cdz8LXqRsgFfwNDg+yv9xTmQTGmmnzFiNCkRSR4wt32V286bRf7UF4
 lCjaXtUdG+NRYm+raLDZjYKypVeqhMJE/LlIim47hy459RmwzwkBmrhB9bgYcSTEiLn4GIrKMvv
 b2SLjwsOQCcdo1ir5IOtgIrQkQiLoSTALloMHO3EYeKkE1br8m/Qe+w4sdisGt2mPpz3cz35xRi
 twqu1c5ri6KGJpUHMHVu5QP1aM+jIQ7zueRo3CVX3woxOnlojxdg2hInMs8RaXYSwoijZNjCGBv
 KSgCG0S6Ub99lSVM8f/4SNpAN7h51BTFczvuFOh6rkzwMGgGQ20WJlRgIWerWVKrs0K20+6mQov
 rrNgJ8evpRdrY7loxHXv9L7w3H/yIU1gQ
X-Received: by 2002:a17:903:2f82:b0:2df:ad58:cf54 with SMTP id
 d9443c01a7336-2f1ba125735mr8448895ad.34.1796362745806; 
 Thu, 03 Dec 2026 21:39:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791d29dsm4914605ad.37.2026.12.03.21.39.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:39:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:39:03 +0000
Subject: [PATCH 6/6] hw/misc/applesmc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-sparc-legacy-v1-6-3a86120ae537@gmail.com>
References: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
In-Reply-To: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Michael Rolnik <mrolnik@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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

Convert hw/misc/applesmc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/applesmc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/applesmc.c b/hw/misc/applesmc.c
index d004e8b443..ab3d74e5ec 100644
--- a/hw/misc/applesmc.c
+++ b/hw/misc/applesmc.c
@@ -266,9 +266,9 @@ static void applesmc_add_key(AppleSMCState *s, const char *key,
     QLIST_INSERT_HEAD(&s->data_def, def, node);
 }
 
-static void qdev_applesmc_isa_reset(DeviceState *dev)
+static void qdev_applesmc_isa_hold_reset(Object *obj, ResetType type)
 {
-    AppleSMCState *s = APPLE_SMC(dev);
+    AppleSMCState *s = APPLE_SMC(obj);
 
     s->status = 0x00;
     s->status_1e = 0x00;
@@ -378,11 +378,12 @@ static void build_applesmc_aml(AcpiDevAmlIf *adev, Aml *scope)
 static void qdev_applesmc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     AcpiDevAmlIfClass *adevc = ACPI_DEV_AML_IF_CLASS(klass);
 
     dc->realize = applesmc_isa_realize;
     dc->unrealize = applesmc_unrealize;
-    device_class_set_legacy_reset(dc, qdev_applesmc_isa_reset);
+    rc->phases.hold = qdev_applesmc_isa_hold_reset;
     device_class_set_props(dc, applesmc_isa_properties);
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     adevc->build_dev_aml = build_applesmc_aml;

-- 
2.53.0


