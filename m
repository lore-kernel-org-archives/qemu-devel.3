Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBEB606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ElaosVL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7aW-0002YT-HF; Mon, 30 Nov 2026 15:03:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aR-0002U0-SQ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:57 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aP-0004sF-Ew
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:55 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso65845345ad.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068972; x=1796673772; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tOShzghcqn9sTh7MTbB9fb11HngW/ZbeJDa5kpGhScc=;
 b=0ElaosVLbOCeI4eDqb6QfgEUUE5XioPDC6jrWO25NLYpWdtnrjT0/fKCWd6cCvXQeA
 C9FovVIaxBocCNpnRGOabxJVwq+qXrSokr6CSSGubimXUMCa/BBM18cqs/mTQWECAUHb
 MYn2sxLhrq3L1TuxgOxzbUn/1tukuuvDmfduXdHdntcUCx6vUyL2LW7PeKbNYeu0WQO3
 DBi9PfNwpbwKoz8TP0SKp0LY05DZZeoGe3pSNZiljkNrnbrsNiAfvmfO9+g/4dmgVZ8f
 INjTEcrUMIkdHOfdCUUmlQtwTsdESgdXYvfzNBxqPjZNZtumAFR9zyidx3cKiXLZ+XpF
 wX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068972; x=1796673772;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tOShzghcqn9sTh7MTbB9fb11HngW/ZbeJDa5kpGhScc=;
 b=2mI9gV0e0F4L3V48i8mq6rCY9mp2Xo+SGs+UYENwrKm3GPnUgIQTeKmN5ST6e53hrm
 SQI9KS8PpENDxyu1EZi61NWgtd486s7FjzWxrs5I2R3peapFmaqj3hrJ5cqtG9gEFbVt
 LknBGvTjrRLzIyB8ZPqSS161MAELrSveIGUeY0n0kv3CXGo5R+P/Q6pc5ESCuYaUtBfO
 780mn+8g4hr/RQHyPDxSd2iXWT6DuVelE5VeDgfxF7TYRbE3QzVJ+d5HEVFy4hx9LLgW
 Mh/46RWag5kDZsXnrfNYRUTgfXmroeILokmfS9YS5OO3TfOIvsxsaeZ7SPJJOyP4k1sQ
 4brA==
X-Gm-Message-State: APuU4Z8E1i2+rhwBBu3YStYRc8uF6sVrB7vqRMA85OyvEAGSgOtTGUk+
 RDUtLq4rswoOhxeoZDA0iXP3zW0+ouAowur5e5n/6pAxKnxND6HYcAAj
X-Gm-Gg: AZFdTZdMgAUpgWmx/rLqcHkWgAiU0a2cIHfhrYWRoUtYp5HVOAvPrZeBUxrZDb7H0q8
 rP8qorw1AHs7cen4nfo+r5EC1baGhCiv4n/EjhGMH7PN/jJDuNd178YHX6JQTjEDpLyhFfjFYAc
 0kvHVl537OhcV76DPJRZpLYkxt1w2+GJ3zX7N6OmLKI6Mvskju8faYMR4WlkWM2+FOxot8fYq3O
 f601whdpqReTq3Fs63cXNUm6L8eKuzfyz/N9NDLoXOAXwX8gf56Nv5Rz4x3ozuT0waZoav1ou9E
 0uNSe5X15eW2sm1FPYpS82q0DsfvkLFOKT5MUHe+ihuMh8DHRkBtyQ71yiQv/3l4dzLJKpSpVgg
 a/SCewpK7LlYb0Gt0FIJZVIp4I3FY3QjOAk9xtyy1GpTtI3k6pW3Ct8IlwMhLyTzdIqReiMKwcp
 vtHUifOBkR1PXOeKO9xfJvY1REjpgR6C948AUJgH2BTyHte08/EWQl/ubC+cNIkx9NAUrfO7zPA
 fPLLD5rE8JZnMTpehTKPvGMQ2EOyHEEv2NCpRFCpJAn5A6vXXNsXW1SZnndvaALtdKVv1hKyGfa
 Ewf1DhwEaABN9+Pbd2gy2jjFfg/R3gN7ASup6kXpfj9nzMixhPgF9is5nLLvGY983eOBu3+FMqS
 PJhpvfqiTC0ikBd9k
X-Received: by 2002:a17:902:c942:b0:2ed:4456:fb2a with SMTP id
 d9443c01a7336-2f03f1bfa64mr337525795ad.36.1796068971869; 
 Mon, 30 Nov 2026 12:02:51 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:43 +0000
Subject: [PATCH 01/11] hw/usb/hcd-dwc3: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
usb_dwc3_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-dwc3.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/usb/hcd-dwc3.c b/hw/usb/hcd-dwc3.c
index 785732f..29328be 100644
--- a/hw/usb/hcd-dwc3.c
+++ b/hw/usb/hcd-dwc3.c
@@ -568,9 +568,9 @@ static const RegisterAccessInfo usb_dwc3_regs_info[] = {
     }
 };
 
-static void usb_dwc3_reset(DeviceState *dev)
+static void usb_dwc3_reset_hold(Object *obj, ResetType type)
 {
-    USBDWC3 *s = USB_DWC3(dev);
+    USBDWC3 *s = USB_DWC3(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -669,8 +669,9 @@ static const Property usb_dwc3_properties[] = {
 static void usb_dwc3_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, usb_dwc3_reset);
+    rc->phases.hold = usb_dwc3_reset_hold;
     dc->realize = usb_dwc3_realize;
     dc->vmsd = &vmstate_usb_dwc3;
     device_class_set_props(dc, usb_dwc3_properties);

-- 
2.53.0


