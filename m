Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F002606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXx16Tws
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5MN-0003x2-G6; Mon, 30 Nov 2026 12:40:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lq-0003Pr-Vm
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:43 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lm-0005mT-An
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:42 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso1832888a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060376; x=1796665176; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eu/GQ6sFvHbGUKAWYPAIFoteBk7gKooQbDgFGx2Hy+M=;
 b=BXx16TwsGD/4MNauszhCISOQuXYBsINQqXWipuWf0M7gAE4Kli9UkHQNBqeWR6M8D4
 UJJbtjr1QFm5x6gXqbChQGemhMkL1TVv5DbE/4VoYNxzEyMVPp+4xS+vf5hG2JCr1cac
 5fkt4QB+CiFTzyfvdP2mlHoTpQCYC0wOeyzdkZhLooSLb1FAMj9yXUmura/Txci9KyvM
 eePtgu7/0QyTlO7YDlS5id9SY+o0j8tgvgUGqJPybxDUet2J+e9MOe5Ax0prJ6WUj1FM
 rSlU0cClnPD89htCI2byHN4UjHnvEYLGGUd2T5NTGmLuyVXpiV3ZFX11DfUYULGIIm2J
 Uhrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060376; x=1796665176;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Eu/GQ6sFvHbGUKAWYPAIFoteBk7gKooQbDgFGx2Hy+M=;
 b=f4mGZ8dbPrUop2O07CLf7beA3snHwajKNTK8ry+9p5KkLM1MTew+Xi3RUdf5iYWqhS
 BOA+wt0Xw9Z/knOnZHBw6et3tqvi1+PeTEnRkI9inOh82+UO6zK+S/aB7Zy7qFZjwY7i
 vIQ9lXU5OQMMEsnCBBwBe4InugZV16iVl9rJc0QWwdFVPAuCWpkVq1fW6RlTRmoF84sS
 d5t+bKWZH/ut7/VrZBOZ7BM6j47sa0PXZJENR/8DlwKy7nnY8GxKYj7mpAm2d0n/sFxc
 I8NwCvzPxGwVrnnVrhjOM6lBuVgvKNYefwobqp1w2K1LEqNumFRKJP2oVw2fY1XThPAV
 hNMQ==
X-Gm-Message-State: APuU4Z8U0NQYqZDfAhKJuvXiAVX1VF8ZqR/4AS6F/lJwa+TJlN/VeXpc
 N/hWoF4O4YRX9mbzlclMMCML2arbp3SisRWCXu20C7My7vFTc9VCgzA+0L5jZARA
X-Gm-Gg: AZFdTZf4rQEIwA+SuHDamXo7LUUIuVBcvuapCEE57lT+68NyipZCEW4j6ajk/FOECP2
 562VW5+fcEEaM9nrsWV6dfngdtiOI6ak6cclgq8DjBqdz+luFgbTjK7hjRxTdMucuhQ4Qdvgz35
 cYAFxCKHotUPo7zTFa93Mk4JZrXeByRRCEiJtXMICypp7t5MITNBTAe5qmRLAnO7vXz2t09V1a8
 XFnFtbZzA99kCQSRnbj8RBKTt1OCpgVPSHJQhdH8BNbnGVr7oTusR9Axvmk80lDTzg7UWpT+LJH
 8nmkzGpHTmW1WNaAxeKiIooFOf8REn4GqbelAdsYPtR5gXDy/brr+iu1NUjW6UG9c1PQMyG8OOt
 CPAvLf3rnzLx3jt9+QDGDFoLIjEHRvkQlM98xIz6hxtonZAjEgHjH5YTtvqTpgEg/p8zHCIeC2A
 28ROjIdqHMY9ucmUMr8TTlWp95t5V6jhBGT/usDVzVVtZlLK/1TY+vG20iXkL7u6AhIpZwQpMOA
 OVQPBjCBrgrSjN++I41qt5ehtd8aK7SO+elA+KizBu9KOtlJeA/RjM4XxN9a16g9+KiJm82TrWY
 Q80l/Ji8RS8+mkg373grHPkkHjwpQazBmRSjklpJyS1qUke2Mwfqwq18GacliAgOjxZkZT1CDSm
 QWL154sJC1LfXgVe8
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id
 98e67ed59e1d1-3b55c8aa5f7mr5492551a91.63.1796060376161; 
 Mon, 30 Nov 2026 09:39:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:52 +0000
Subject: [PATCH 5/9] hw/ide/macio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-5-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
macio_ide_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/macio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/ide/macio.c b/hw/ide/macio.c
index 6f62d01..7ce36dc 100644
--- a/hw/ide/macio.c
+++ b/hw/ide/macio.c
@@ -364,9 +364,9 @@ static const VMStateDescription vmstate_pmac = {
     }
 };
 
-static void macio_ide_reset(DeviceState *dev)
+static void macio_ide_reset_hold(Object *obj, ResetType type)
 {
-    MACIOIDEState *d = MACIO_IDE(dev);
+    MACIOIDEState *d = MACIO_IDE(obj);
 
     ide_bus_reset(&d->bus, IDE_RESET_HARDWARE);
 }
@@ -468,7 +468,7 @@ static void macio_ide_class_init(ObjectClass *oc, const void *data)
     DeviceClass *dc = DEVICE_CLASS(oc);
 
     dc->realize = macio_ide_realizefn;
-    device_class_set_legacy_reset(dc, macio_ide_reset);
+    RESETTABLE_CLASS(oc)->phases.hold = macio_ide_reset_hold;
     device_class_set_props(dc, macio_ide_properties);
     dc->vmsd = &vmstate_pmac;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);

-- 
2.53.0


