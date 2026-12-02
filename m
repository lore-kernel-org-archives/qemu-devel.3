Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D053606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTeWpEZX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5j-000179-EO; Wed, 02 Dec 2026 15:38:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4z-0000jh-9d
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:32 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4r-0003fL-Id
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:25 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so6537363b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243835; x=1796848635; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ckfDbm3T04HlYOUSGtx5mP0wT46o06ntgmguIx18L7Y=;
 b=vTeWpEZXv2aiScLH2ZyRbNimtD04/hLHxEjAkrwgokcdiC2Sc94wdSaTbVlf4qDYTc
 cM6hPugCxywFnLZy86b9PKIe7WuiYHSI2yfMh+PrAUlN6hteCTg+dDGe55N/0sEOgVbh
 dYEOzYZJsGcH9pjv1hN9KbUzmMZc6112HdDRK7NW4krHlH7WpdzABnpMN01uIpYPf/tY
 gbzTAxBxn6uYVlwUV0AeQqYDOpiBOSBDIexb2brqCPmCYBdjeW8BkDcaSXY/iOtRjKJy
 AWX/LWk0BN87zOugFx9eDLqTMjA5LzcnLnP8CCSoO3xzDxdJtDa2vhYnWqKpdNHmkVFg
 frvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243835; x=1796848635;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ckfDbm3T04HlYOUSGtx5mP0wT46o06ntgmguIx18L7Y=;
 b=R9CWAQcZ5wT2gZ1yFj2bPJ82MhT+5kRBx/eh9R6jJjokGwqtUOX+wYNkcLjL3FCgTs
 z8yL5Zz5vZBjEOtiVPhoEMtXXEjZFBbhT8lxxomlmLwj2QqC3do0kn62Pn8CwgRbjXgI
 UDbWXHaBFjGLMovwI6SaahW1Tr70H96SDqm+o/sDwSVls3/xZF6Ho46rsEWGu8NaTOoG
 YCZkJqpzQoaA2+p845nlloQ/1h2Krp5IIqmaiRw03xSOAIce3zCHy9BMCXhWqWrKmVBY
 SBVtFznjI9Pqz9px2qi1F8keIkw4IOwblWVDr3WCdP4JJtOdGzEr6K8xlj6Lkv0eAS9N
 dlfQ==
X-Gm-Message-State: APuU4Z9Q0B/76Do7CEsPL+gKAkOhSxtRG6ia6yDF34z5RSC813GypJ/z
 VsYKnrGDEnM3YZzEMYO9M5/L9EoBmUn6t0Q7hUgck4212cCNH8G2hIL9
X-Gm-Gg: AZFdTZc2ISUNMOhpl3CPR252Lkrn2anlNfSSevsKN105E2jVnNoSNPRPkvhTKvG4QBS
 /H0xl7CebM95m56aDQXOFsDDj9OeqGzeG5lzLQLBYC5rwFXjUULon6W6Rn0tr0BSyDGCMy4UmIc
 kO33O1Fj9oZ+hKb9LsD+cY6YPTqHBm9dz1+Ekeq2T9sDnqFzO3hXZwM8ktUAtK1mIIqPPGYV5v+
 gNTr587Ua9Aorr5enOpCc7AhrfbizSrFsnew0GJKhV7sTA1MlPz/ocbee3btmktNM15xHt4N6wI
 L1CGVv4NMt6Y1n9rVsfp4sOtwiYs6sZ5/w3Vt4x5Zvlt8j464/CeqLld1RTxivXio3VbCP7ztd3
 rPUtYSymAQsyAsylsPd3I9X/97+7Qj7uauPhfkakTFf8/vfrldwk92wOccOccKHCw2MNhjIJqiE
 O+9TMc8nUHhUwzqsiL3bUQCyIApQXn5ki+EEUbFf7EQ9RxJ4ADfbTeg2VzprAr8525UIctwg1uO
 swcolBx4SSZsRoby/JtHJmw2dhzJqyFOQz0CDETj6qXpGjMK/DAcIHXgBhl05DpXG8YQ7mZslBv
 lBULHIlb6KypMTscsOTwY+5rBBrdBiiG/Gkc5tFufXOXNk4WZcpuicR8Y4U8mqcCnmk6mpGtRoG
 gqAT1XAeZpDP9XuP0JDBXzbbLgbqQ3c8=
X-Received: by 2002:a05:6a00:c311:20b0:8c8:e7ae:5ab2 with SMTP id
 d2e1a72fcca58-8c8e7ae5b89mr31927318b3a.53.1796243835225; 
 Wed, 02 Dec 2026 12:37:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:09 +0000
Subject: [PATCH 04/15] hw/display/g364fb: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-4-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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
Resettable interface by implementing the hold phase in
g364fb_sysbus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/g364fb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/g364fb.c b/hw/display/g364fb.c
index af54f1f900..eb818b791b 100644
--- a/hw/display/g364fb.c
+++ b/hw/display/g364fb.c
@@ -508,9 +508,9 @@ static void g364fb_sysbus_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(sbd, &s->mem_vram);
 }
 
-static void g364fb_sysbus_reset(DeviceState *d)
+static void g364fb_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    G364SysBusState *s = G364(d);
+    G364SysBusState *s = G364(obj);
 
     g364fb_reset(&s->g364);
 }
@@ -532,11 +532,12 @@ static const VMStateDescription vmstate_g364fb_sysbus = {
 static void g364fb_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = g364fb_sysbus_realize;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
     dc->desc = "G364 framebuffer";
-    device_class_set_legacy_reset(dc, g364fb_sysbus_reset);
+    rc->phases.hold = g364fb_sysbus_reset_hold;
     dc->vmsd = &vmstate_g364fb_sysbus;
     device_class_set_props(dc, g364fb_sysbus_properties);
 }

-- 
2.53.0


