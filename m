Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFB7606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLoQBKoa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsNF-0002B8-7d; Sun, 29 Nov 2026 22:48:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN4-000290-66
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:06 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN2-00087A-3W
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:05 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so4262807a91.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010482; x=1796615282; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6b30Wn1G7gvucwF/yXJkJ9Ajc6z9OQ6nZBJZ1YxS13c=;
 b=lLoQBKoa99Z+y+1stcYvr3zm3jexXULCt7X6wTnCPfxEfy0dCAcNUhWllagFtlE9W3
 7uM7767VoNt+7ya7+RyhKjZsn+Zq/X0oIYy0rvk41s0wZd+sGHPE/kmoB9QGhPNBo29H
 Ovwv8hLaJlv9h6L0mODyWk096impYsS0GkONjUc15ndjx0aNJt56OrR7ZH2LtlvG6VSO
 bsG16Bl37zslFVTdXI3D2uGOCCvRUwK1k06FKCfsC5yzc9XNomvVrNj9sS3KdisCBUcQ
 GOiBsUrsNTycjjGp3fY07xCdMgHAGFwl50KO7+3VfNenLikvdnO7GtypMI9Io/DJ8+Jy
 UpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010482; x=1796615282;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6b30Wn1G7gvucwF/yXJkJ9Ajc6z9OQ6nZBJZ1YxS13c=;
 b=NYEtWLaGUXrk+3Q4NWW4zROb4i0SzUEoHdnGwm9T9NVkCH7jgngSg7xhrQpGFd1VGw
 x7pEOeBCce4HC/JAvyAVSw9AKSVXkepjJfJGnsRMYVd8sLqF/VoztWuN5RSXvlcs5jwg
 pQpJPUbIccInUeX7TYyP+f+2rBP3cd3nvpFHwKYhKkOrW6/TGbhl6fLUXCG5vZY6Payk
 mF12Y8QRWPH5rSXqcUQU3PMTN+u/u7sgmS+Ld0mlaVCfdNI3oA0WNCWatKQLUuH9HWJU
 LYy3juZCsr9dsp2kxFMJ3e2SSp45sM4IFNEdnodDHspiKyFIua4EZIQ8ElNtRG4E+YVL
 0Aww==
X-Gm-Message-State: APuU4Z/eiXt9begrC5oYiksWoaoZfd/+nb1ZRJYzb4KPiORwzZuslQ3t
 32/Ho5iwYj/91Q1ltvKBI57Q2eIsODQ/Usi1q0T83pQNMtblge8uml5X
X-Gm-Gg: AZFdTZcWRGy7OzOMufE1ledC+8VhCWUQn82imE8Lea2mbEsVFEPGc/ylZG+pqz6oPjn
 BnuIIkEDVFAF6H1v3hp5L42AyxQ9gJG/RP6634n98OApSqX77Lf+EzuPcvfBNgw7IykoCmudmQV
 9w+eOdOfgbXxTDQS/2lhoRdziAnJs7v2sxRZNKkuRNpfabITgbVRQdG0bZaPJNfBqofGyV75Brg
 +Y8N9PEzheraOmgl287zCAmA913R8rWkiYK9I6ndSysCph46j6C77qy+Zg308bbIjuaxJwSbcoQ
 mS2Q7Cz13zXp5cwT8c9e0E+4yZAPgMdyMAXaDalA8yq0e+HCdpvpvbtYOoLuPGiV2wZ+RRx8ve7
 c9YFbWf/UqmL3f53+2g+FLnr8YJwic7JpivPvHzp+8dVrmrbTbymU9TnRxzQa75zzsXoEWecg8L
 qs83sg18Iv2DvS2B+0eyBSsdMAjcN7PMIlXGWdzehl8Np48bMY4CeuyK3Ms4E4KnRhjxzq1OCSj
 cPTcnL0uk6WgyD1UM1XGU8ZfohAK8K6Yd68vleNnMMcsxEhXNlbBn2w4x1sRcUldeMrPw52RppI
 vnjCbxoTTS9QlqfjwR+BGF1VREhXzwc7Q5yWg7Xm+3h0a284C+j5LT88v+GmCfJ/HEPrPvb9OY5
 I8A/mw6dQpZQiTbGwCajyWq/D1t2H5kc=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id
 98e67ed59e1d1-3b41cb3e4b9mr25577638a91.58.1796010482561; 
 Sun, 29 Nov 2026 19:48:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:47:57 +0000
Subject: [PATCH 1/8] hw/audio/via-ac97: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-1-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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
 hw/audio/via-ac97.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/audio/via-ac97.c b/hw/audio/via-ac97.c
index 9d61283..f2b4cf0 100644
--- a/hw/audio/via-ac97.c
+++ b/hw/audio/via-ac97.c
@@ -13,6 +13,7 @@
 
 #include "qemu/osdep.h"
 #include "qemu/log.h"
+#include "hw/core/resettable.h"
 #include "hw/isa/vt82c686.h"
 #include "ac97.h"
 #include "trace.h"
@@ -414,9 +415,9 @@ static const MemoryRegionOps midi_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void via_ac97_reset(DeviceState *dev)
+static void via_ac97_reset_hold(Object *obj, ResetType type)
 {
-    ViaAC97State *s = VIA_AC97(dev);
+    ViaAC97State *s = VIA_AC97(obj);
 
     codec_reset(s);
 }
@@ -466,6 +467,7 @@ static void via_ac97_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = via_ac97_realize;
     k->exit = via_ac97_exit;
@@ -476,7 +478,7 @@ static void via_ac97_class_init(ObjectClass *klass, const void *data)
     device_class_set_props(dc, via_ac97_properties);
     set_bit(DEVICE_CATEGORY_SOUND, dc->categories);
     dc->desc = "VIA AC97";
-    device_class_set_legacy_reset(dc, via_ac97_reset);
+    rc->phases.hold = via_ac97_reset_hold;
     /* Reason: Part of a south bridge chip */
     dc->user_creatable = false;
 }

-- 
2.53.0


