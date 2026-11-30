Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE41606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2iZY/eI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsNF-0002Bt-QI; Sun, 29 Nov 2026 22:48:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN9-0002A0-Ny
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:13 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN7-00008B-6K
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:10 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso6518763a12.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010488; x=1796615288; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g6KENVDqtmqo+bMsjSjkr1OqVfmRX9iheoOssnuv6mE=;
 b=e2iZY/eI9bykuz+uWXKxTCHE6AeZdr/jBC653kcMWZIMuy17PUShiFAk1+8vmFaF4i
 WxYU7RGbhvQrpGPv7c1FimG4E756wIe+/mHLSz8UUDAkfAOAF0hOeTIVp1/qwmLmwG0T
 UpeE+YrHMMJ9vOEMD6C3RVWkExEVqUxdPrvbCFWprfU0aAIz0mqg32u6QIwN28luPDJJ
 giz6tkVqlolpnocl91CfSKuFgW8nkvj3U8IUEsRwITxHVw3/ocntiOamkbTPVnvpCGsU
 OlXJj6UE46GAaqLXrxauP8m05lsVHV4PYIotrBacm85qCkGGR95U5BFHw3OFEI1hYj/U
 0U4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010488; x=1796615288;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g6KENVDqtmqo+bMsjSjkr1OqVfmRX9iheoOssnuv6mE=;
 b=bgGD/ZMFUB51po39c0ABJhhT1+/PCSkKqFevNmafDsa91Y3uFRb4sVQrIA749JcTIr
 341Xq8/P+JXiWxuPjWsrKoShTchtl65rBEHiQcfCk1xP1TuLU13QVOn0LkjPg9jtchlA
 M90MD55YEcibt9PXfH2gAV3y2L02YnxpZkf1OzsfQj5Z9yEdUCyvokSxTzCJFMVPuuM1
 jf/iE3u6GxWpo7+wgijV1aHr8VMktQPFPpO1buYXTfDD/AFbT3lS9asf9IigQkIeOyAK
 bmpJTixiUA25RxBtcKH5C6p09fj6C1Lr4yFkwXm7OvM3dviACY3eCNq+loLYvGGeNiX6
 6wNw==
X-Gm-Message-State: APuU4Z9QnA9Q26MoCot6Qqib1TJ/P9ZqJv2JqefzL/0ZuG/2t91quVoq
 AJ2gnxukqwL66lyRsphc0BmRJq8+paQQPwdXX58fFDrjHTs/dXYjWBjUbhGfXJNp
X-Gm-Gg: AZFdTZfw9GKRsrDgV2+kojGQaXK0SWyFTQ0BdimLbHrytiflc1jpqHifGwsGCP2+pwh
 bDQLmUTGkm42hYxkLEdKpsB0kMmHp7uTgPkteYXJikef2SduPnbrmjeGJ1yObYyNfxbZ0qz+dgV
 d/advUx/qlcZ3h4GzYHExEhi7DOIYQ338K+Pf0XwgDCtRXucxQdwsqfHYwsZw95dQLxakuZHQc/
 nCfQOHWExoEsbx9rX8QM70y1UhOwq86ubOht3iiDZB23ZyKFOg6/vQZOX4JZpJlEnBz/nu+G/SN
 GoWN13B5uBeVq6o7VVU/GQlMYtqzu8Kd7CEj4KZF9vtkh7NXo/t6E9n6Hv55v5b8EdVZ3RP79wQ
 M07gUPGPDnGG2JnV0KLa+81h8cHgsCo8QSLxkHs6WkN3j8jCSz7dX10+gfdh+Lgzazzssfm8GOs
 ROtuPNzt9bW7IizIq8pC3KDP1j5858WQHTPswNd5xDZHu4aaAr39f6G5fIxuKlIFllcz3gxWRr0
 XaEf9S06Go3SiFyPcoIcOPMbJPqP4WoUj9Wby9O4Qg2nJ30ZqtKpA1ucuUL8jZwe4HzQpYYKU4L
 rI82B1XCjF+mbAHYpSOCnmIv0NeTMza8TYe/xQZEls+itXfeTpjANbF+oI9vi+nEacwh/ucjOvr
 shhM6QHGHw3tQedo2mzCsqKWxBlitIfw=
X-Received: by 2002:a17:90b:240e:b0:3b4:f260:72d8 with SMTP id
 98e67ed59e1d1-3b4f260760emr12762663a91.58.1796010487803; 
 Sun, 29 Nov 2026 19:48:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:48:04 +0000
Subject: [PATCH 8/8] hw/audio/ac97: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-8-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/audio/ac97.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/hw/audio/ac97.c b/hw/audio/ac97.c
index fd74c24..f87e77a 100644
--- a/hw/audio/ac97.c
+++ b/hw/audio/ac97.c
@@ -22,6 +22,7 @@
 #include "qemu/audio.h"
 #include "hw/pci/pci_device.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "migration/vmstate.h"
 #include "qemu/module.h"
 #include "system/dma.h"
@@ -1254,9 +1255,9 @@ static const MemoryRegionOps ac97_io_nabm_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void ac97_on_reset(DeviceState *dev)
+static void ac97_reset_hold(Object *obj, ResetType type)
 {
-    AC97LinkState *s = AC97(dev);
+    AC97LinkState *s = AC97(obj);
 
     reset_bm_regs(s, &s->bm_regs[0]);
     reset_bm_regs(s, &s->bm_regs[1]);
@@ -1294,7 +1295,7 @@ static void ac97_realize(PCIDevice *dev, Error **errp)
     pci_register_bar(&s->dev, 0, PCI_BASE_ADDRESS_SPACE_IO, &s->io_nam);
     pci_register_bar(&s->dev, 1, PCI_BASE_ADDRESS_SPACE_IO, &s->io_nabm);
 
-    ac97_on_reset(DEVICE(s));
+    ac97_reset_hold(OBJECT(s), RESET_TYPE_COLD);
 }
 
 static void ac97_exit(PCIDevice *dev)
@@ -1314,6 +1315,7 @@ static void ac97_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = ac97_realize;
     k->exit = ac97_exit;
@@ -1325,7 +1327,7 @@ static void ac97_class_init(ObjectClass *klass, const void *data)
     dc->desc = "Intel 82801AA AC97 Audio";
     dc->vmsd = &vmstate_ac97;
     device_class_set_props(dc, ac97_properties);
-    device_class_set_legacy_reset(dc, ac97_on_reset);
+    rc->phases.hold = ac97_reset_hold;
 }
 
 static const TypeInfo ac97_info = {

-- 
2.53.0


