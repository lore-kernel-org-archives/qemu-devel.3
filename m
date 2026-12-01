Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9AA606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhauN8n7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSZc-0007N7-9R; Tue, 01 Dec 2026 13:27:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZY-0007Il-La
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:25 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZV-0002Wy-Dy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:24 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so6448329a91.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796149639; x=1796754439; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cTp0jRfYU/8TVAVKGBsIh5HKHAR6Ac0pgA8LgrSPQ/4=;
 b=HhauN8n7gQ5exzTBuw0odFVcrMBODXVYlSangmXb7YFf7+NIzBTSEYmAj53xgrcf7i
 oRERetpZ7miMNxtZBhTNb+u9VjiUAVefE20wx1d/dcfdzWi3mzj2J7prrGn7Se4kDpEJ
 NXN66sSzmoX/D9EJpaZc7VGolL9yKLbQmJNfTjcAJUcr/CtTaTRzyCi+JIIV3jeaWjYJ
 g3LBi78LJYJGZkzl6O58nTHoz0zIRuIIynQRUvtm3hyfKG80DfzlZbH69umkcn6UPWa6
 Gn3qeEnrh8dfkUHlI9lSVbPZx7z2cc96dk4w7fxpr/I3mqFWGCnXt+wSQE7D3S6RCEvb
 GaQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796149639; x=1796754439;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cTp0jRfYU/8TVAVKGBsIh5HKHAR6Ac0pgA8LgrSPQ/4=;
 b=fqehA0SncLyz4ORGjnFGAz8b9A7zXaP4JvHJ2Co41/TPDSFj6VWaTbQfByskOyC8CD
 Dz+3jNh/gxCxb6/tvAbI8STthd0RDpNhMvBTXW/wTbHFP5XEnMBMYcH+oAU9F3l3AqDz
 N/bn6dlNlJ7tIRkBvNcDHGBEw9Vq6mi+2fBti1ukpaBsOX7AfUWfc94int3ktrI7qysV
 9f5hOAD4WzfA4LkykpS7thZjBI9IsaDJZixqYtVFd2GGJiJ/0hwnCH6VVqVQVoXyt+hm
 rOF4QGpHlIVdthULfwiI9p2wI9x5F7WdCggMzzBaPwcTzcgLygZeWwhHL2Qbf0e9hdXi
 j3HQ==
X-Gm-Message-State: APuU4Z/yL8C3PxxIZPIl2Z9yIjaQomRrVaFR0AF6RS5iJbb93Vs/Hnyz
 UXgt6NnSE2q4wMAhP88JJrXvAOWtY1DW7VnWMyEljiFvKPa7s4I6hvdo
X-Gm-Gg: AZFdTZd16tLPiBlW/OCfx+8PCmpmkAVSgo9q6rQ6S3rMCz66PXqGhYR5mSHpMOkzjuB
 kkm+ABMBhf3Y/Nsa4/Fx6srQokSkCk7iLmmPF58G48xlXJcqN6thLUxQiIyQ1pTzZ8gp06GYJsq
 lm9SPr+Sv9cu7XZh0/UQSWrvko6wbEScZIB7G5Hb7PtUoCt2Y80uIiOcuuSvJgqSDRvsScElTwW
 wapkEDYqaWlkxYkRY56bimdMplmBqN9W5xAYdeMfLCX0qQJz3N6DxCbhplisR1buda8t3+4yNnw
 BceLmGyHY52kmI1F4xFihy9xeTHfAF879+orpCRv9BXWb+I+WZ2WLXJUuaNrIIg/TbqsVwdxXBX
 I/ASXkrA2zqdoRQEVb9K7VgGfHMq3+qQckvLAIB5hFY5+ZVSBKaRmmzIhRHuYDVqguWH8caKhJ0
 lK/27NT6HRRAW+DKArsCb+9MUH3AHm67IRGI5jPf0V+ge6zzyuBnP8N2oT3CUICBXQ6nQXluyde
 mL7U1qaYsuoiAMMSMpnE9kI410A0uTQ9hZFDevVfOK7BiHyreLkbFQWfQKNCK9g5se7hMd3pJmp
 M1IgrMWqCRcQV3EwTohEKMIBg6hlh/N//TmY8Qd0lqYB1BmRDcTcbOTHuab4BMP24u5Bp98Qo+j
 SnM5BggiVVGizxDtDW6Z1AoBkHuQNDxM=
X-Received: by 2002:a17:90b:4b8b:b0:3b3:b9e4:e3ed with SMTP id
 98e67ed59e1d1-3b41cb47a0cmr35580895a91.63.1796149638835; 
 Tue, 01 Dec 2026 10:27:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b217a5bsm28981101a91.0.2026.12.01.10.27.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:27:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:27:16 +0000
Subject: [PATCH 1/4] hw/i386/amd_iommu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-resettable-v1-1-b814eea0bed1@gmail.com>
References: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
In-Reply-To: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
amdvi_sysbus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/amd_iommu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
index be4b9b2..ad0e5bf 100644
--- a/hw/i386/amd_iommu.c
+++ b/hw/i386/amd_iommu.c
@@ -2607,9 +2607,9 @@ static void amdvi_pci_realize(PCIDevice *pdev, Error **errp)
             AMDVI_PA_SIZE_52 | AMDVI_GVA_SIZE_48 | AMDVI_VA_SIZE_64);
 }
 
-static void amdvi_sysbus_reset(DeviceState *dev)
+static void amdvi_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    AMDVIState *s = AMD_IOMMU_DEVICE(dev);
+    AMDVIState *s = AMD_IOMMU_DEVICE(obj);
 
     msi_reset(&s->pci->dev);
     amdvi_init(s);
@@ -2833,8 +2833,9 @@ static void amdvi_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     X86IOMMUClass *dc_class = X86_IOMMU_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, amdvi_sysbus_reset);
+    rc->phases.hold = amdvi_sysbus_reset_hold;
     dc->vmsd = &vmstate_amdvi_sysbus;
     dc->hotpluggable = false;
     dc_class->realize = amdvi_sysbus_realize;

-- 
2.53.0


