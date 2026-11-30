Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD1D606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5uE82nB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsNO-0002Bz-1D; Sun, 29 Nov 2026 22:48:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN6-00029U-Az
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:09 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN4-0008KZ-IQ
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:08 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8a05b210703so4620902b3a.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010485; x=1796615285; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hRU/7qRy7fDYtmyGNZLJ6viJup36b9rHHTPAY5J8UxA=;
 b=D5uE82nBkBiDWtZKch+6y63pDP1YFF26o74jVWVbroAqWnyY/PpGMB+528TN5AHAMo
 qpjlKAFqX4G48AyPXrQdKQHVDAMvVAvCBwi8kosXelXoD3sj3awcN4E2qScbB1AgEyID
 Nl9JbGlZ59jL3UpM9Tt3gBn2Jl4SZIPyzNMi3A3804+UG6RyKzyFHAgHqb312chb0L9W
 TLuZJg/8va+HZpDPlW0qhJDVRGdmTNCgjRPjbHVeN8uEAaC1QYSKAHtKtaw//3bZUukU
 ygO1TQbWJWi9U4Xbr+6LU3qxNRpUYhm5Bl5FHtDuewSGohy2xSuA3g6izVgC3l7T3IjM
 dgNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010485; x=1796615285;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hRU/7qRy7fDYtmyGNZLJ6viJup36b9rHHTPAY5J8UxA=;
 b=rpGmiUbRe5/6jKVnH88QOpremms8yE0haOd4HBAB1PKAuTraAZ28075ZrbagUHIKpl
 GwBAYnNrJrA9EOJ4uErENsAyRy6M7Wd/Ko3CoxyZIaoUmOaAS6OByP8Qw4nm8jfvTmig
 FL1hFudBsQdhKpMeXMHRbH8DX0SSP7yrEdxYZsXeF1vadjbt6t14yIZIfeGrBbwL6ebF
 xM798nOMw8BZE8Cld9YKrmQRgAwfSBz4WC9xv5WV3LTsQdG3X5+HeJEsBkTJ72i0FqnT
 2Myw7qWofmESj0dBUmKitpbStLyFd8KiVGQfVa+qJwg6To3dHQVSPtPlrzf4atxxeB/q
 dAKw==
X-Gm-Message-State: APuU4Z9qUJvM0RZQkMAnnEq5GGOGyGiyHFMBoanFJATitKPfmq4R5nup
 aK8vLFN9iDyiJQZLNVcJ3o+WZZqH3AHwiGn981YE8h75+IByXhY8zPr1
X-Gm-Gg: AZFdTZfsDL6F3EdZhPLesuzV1Hq9V/siOeFWOLnSifpoJ2avaT0b6JR3c19bX14Q3JU
 9RI6lovLY/Xt76NMkUvjNN1+MGyeRavU7ezoWU3R9jg+d+LRAInS6/bkaoEqwLgzp8X4mzN8TOX
 c7v7XxRXn6ULv8XmAnhIbeA8WXsn7d8qvcCWe46hHocbiSPvp7VeW07ZvZcectU7t/hGtqXhi2S
 IRJgsKWJ8JlHI2CHpMAbYT6LqGymHJsJd02wIlCdj4rT1jec3OQpAgtYKQDI5+F9jCJkF7Qbu9s
 J9yLLbxr1Dl0ZScTGuFqjUfWs9g2wGXBi0anrcti2d00BXM/LZ3yf4VbjWbP+DxC1HlbuHTpNaQ
 xhzOQU5hbM2mw3ibf+pR81jbJ46FJFUYu+EMaPwCqNuN0pnSOMvcix9KGyfkXu4ccLe71s21EF9
 KRQ9Jq8gDzR87S54YyD1UknASA7BuuXQgSOb8LKJeYUiFPFM7RUV1KfQuKT5IyzttE6tt7SoviR
 jF+4GlyVDaIa2mL1Du0RzCat/E8cWYnsg+m0znnck/CdpzgHxWeDK1jBxlxpYojDzEIn8MCxSwx
 brt+YKpdXSp6CsvVexox8LLYUgNJo7ZgEi2y2IwEBKhaclXSZqMaTVAZcUNJxDiEPvndsdPZ+ce
 O3y+hF5zbeI1H3ifBDjD5JXGqxf7eNuc=
X-Received: by 2002:a17:90b:1802:b0:3b0:9f53:e8a8 with SMTP id
 98e67ed59e1d1-3b41c959dfbmr31412660a91.52.1796010484809; 
 Sun, 29 Nov 2026 19:48:04 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:48:00 +0000
Subject: [PATCH 4/8] hw/audio/hda-codec: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-4-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
as TYPE_HDA_CODEC_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/audio/hda-codec.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/audio/hda-codec.c b/hw/audio/hda-codec.c
index ee0d18c..06ace75 100644
--- a/hw/audio/hda-codec.c
+++ b/hw/audio/hda-codec.c
@@ -20,6 +20,7 @@
 #include "qemu/osdep.h"
 #include "hw/pci/pci.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "intel-hda.h"
 #include "migration/vmstate.h"
 #include "qemu/host-utils.h"
@@ -726,9 +727,9 @@ static int hda_audio_post_load(void *opaque, int version)
     return 0;
 }
 
-static void hda_audio_reset(DeviceState *dev)
+static void hda_audio_reset_hold(Object *obj, ResetType type)
 {
-    HDAAudioState *a = HDA_AUDIO(dev);
+    HDAAudioState *a = HDA_AUDIO(obj);
     HDAAudioStream *st;
     int i;
 
@@ -842,12 +843,13 @@ static void hda_audio_base_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     HDACodecDeviceClass *k = HDA_CODEC_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->exit = hda_audio_exit;
     k->command = hda_audio_command;
     k->stream = hda_audio_stream;
     set_bit(DEVICE_CATEGORY_SOUND, dc->categories);
-    device_class_set_legacy_reset(dc, hda_audio_reset);
+    rc->phases.hold = hda_audio_reset_hold;
     dc->vmsd = &vmstate_hda_audio;
     device_class_set_props(dc, hda_audio_properties);
 }

-- 
2.53.0


