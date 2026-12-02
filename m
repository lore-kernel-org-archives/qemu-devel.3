Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502CF606A68A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHi/CfFl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYg3M-0003Uc-Aw; Wed, 02 Dec 2026 03:51:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3K-0003UM-Th
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:02 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3I-0000tL-0n
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:01 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f07a960666so99145365ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796201458; x=1796806258; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m6gjkPMG5SmQ9EnfBchusVwE5+FSjMqhCbTkE4egN7I=;
 b=sHi/CfFlNPsv+13skIh44QvLiyLT2wjxx6IP71ArRZ1G7gE+DQkDF8JROGEPoH2dRI
 MG+iShmoWzQUUlT7vSESYjp6rWINy3vp/+zbJ/m6uotUo+WrOliOS7Miz2zOrzeFBwWc
 7Ta6W3sMIHBUk3lmnA7CMNnAIQy5q2+mPy7Zae8Y8RDBtnJJY5HTpfwxanhXVYWk9v3H
 ua8cIA8kSMZE8IM6mUCIXz4hNODlAPr9C3WKXm7zlqn0bBbuzTJQvTMj3idTp1GM6KlK
 JNV0jWnZXvDD0BHY6RiD8zqULvGSC9O92Ge5b8k/RFxsT2zFPHyI/BK5N6st4JXIQpxU
 c4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201458; x=1796806258;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=m6gjkPMG5SmQ9EnfBchusVwE5+FSjMqhCbTkE4egN7I=;
 b=2ZdNkjWBxcZdeMlTGzvivwpeIlLE7fm710B65lZXNIyzzq8K31b+nTNY50XZRlXz2J
 q/F+ztztoNmHkymCoDbg78GeIih3D9GVpAbT+ag21Fj3J4twJSK0Etxxpto9lofhcXoE
 PWugWR4ldWjAeHWkL3Hpl84GIAbnzzuQNFIq9DQP8p3Sj5OsKF6vYYcsfJXGgjIgPsrf
 ivq+AmGvEKsWiuZ5jf/Sbj2rQBvY+/w4Vdw0NSRf64B89luJEGBBrHSmaBQVtBuPHdkY
 Ch5plGFk/5qYs6oVu/V/1c/pW5trgNYb1HuEFPCdIGpEnCts8Hz6d7F9VQRUMyNqV5zB
 JYmQ==
X-Gm-Message-State: APuU4Z/g93MGQx1nqUTKT2X0mZ2fa/VFtuUh2mdQNfVaevhx76qxNqPd
 IYvaB3Tzzaq1JJ++g+mlloZsttj1WLw4iJy9Ow3rSV6pYZMcMK/O26vL85w/8rPu
X-Gm-Gg: AZFdTZe09hCHt7Io+KeJ7d8tDkG2etEsptcNWVFVsfhPTeEoplCAfkY6Un91QUdp2SM
 4Pw4k/l2GX7c8ByrfqLzRMD0ZTiPak5xOHpwoJgxcUTvkWm7dWBnExAe4/Ei2xAqQv5S+flS+cy
 fH1jjK6za6dn0V64YOt7tEeRIq0oTLGemurhx9hPTwnBqQvKzsdi8knzwKmf5cFtIMz/8LOgwq4
 oaoe7tX2d80JyxnDEZrSShZNxdQT1yFScTYzBpNHo5o7LSpx+kg8pQ5p/SnzZtYjno3leXAoJZ/
 4kCwuTqgyRw6vzmAjbQcRFu7bVe1h5UA893HyaEIipj3FJU7yofCDqg4HS6szsXrxMG+RHWlLPT
 ZV2ddzwzZ72bxmqGJcJnzJmP37F1oWST3yypDa4iptCX+RV66W42jq81Ri6XbForANy6R0R+zBE
 w+JQhYTcZMjb7UYj0Iejn2kcoAmb4oHfXnD8E+xbBCywiGgb8omeyoOHF4vcI1o+5KprDMH77/5
 lyEIHaS7uZxWkpnAXHTvANhSDxXlqpwfohtYCK95acu3gImC+v73Kw2Wj75MKgUAHgUOiNFuFg6
 kXtC8m5n0ZxpdQ3kEXM9ZnuRkgZdiszVmcEXAQHJTFv9gBiE98fVPewi1oyMpYcfY5e5ae7k3h9
 doWBDVKQaGbCP3bH7BlkVXtK1nqpGbdE=
X-Received: by 2002:a17:902:e845:b0:2ed:379:159f with SMTP id
 d9443c01a7336-2f03f0fcd59mr378748695ad.20.1796201458555; 
 Wed, 02 Dec 2026 00:50:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f06c02a92esm178906645ad.40.2026.12.02.00.50.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:50:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:50:51 +0000
Subject: [PATCH v2 1/4] hw/i386/amd_iommu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-i386-resettable-v2-1-b13c9f632711@gmail.com>
References: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
In-Reply-To: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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
Resettable interface by implementing the exit phase in
amdvi_sysbus_reset_exit(), as recommended by docs/devel/reset.rst
for IOMMUs.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/amd_iommu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
index be4b9b2..56c4b7c 100644
--- a/hw/i386/amd_iommu.c
+++ b/hw/i386/amd_iommu.c
@@ -2607,9 +2607,9 @@ static void amdvi_pci_realize(PCIDevice *pdev, Error **errp)
             AMDVI_PA_SIZE_52 | AMDVI_GVA_SIZE_48 | AMDVI_VA_SIZE_64);
 }
 
-static void amdvi_sysbus_reset(DeviceState *dev)
+static void amdvi_sysbus_reset_exit(Object *obj, ResetType type)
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
+    rc->phases.exit = amdvi_sysbus_reset_exit;
     dc->vmsd = &vmstate_amdvi_sysbus;
     dc->hotpluggable = false;
     dc_class->realize = amdvi_sysbus_realize;

-- 
2.53.0


