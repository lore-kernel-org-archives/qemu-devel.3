Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62B3606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvZvThD5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM0i-0004sC-QU; Fri, 04 Dec 2026 00:39:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0h-0004rN-Fu
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:07 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0f-0001jx-CF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:07 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f07a960666so5983855ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362744; x=1796967544; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YKfIcHSc2mmtN9WFv1rQrTXGSxUQs2z59kNFWzgaW8o=;
 b=OvZvThD5fnmfVfsWjYmcwel70xPP5dtKuSIyfE7CA4UWIg37h1dPQ9U8Wwg2lnsR7W
 HJcGc3tZ/5wt2HJPmWelvJzy5W22jZwoJ4ESNcFKHrKeuwfrcFKL6Y9AiB/EUs62jM4y
 XPa+TKclorIcRnCsZt06B+s76IrzUA2lsUK60iM/IU59by91++ohkqOREVUUYKH7XBGK
 Qq3+31IcN3mzE2jpzIDlgbDtsyzd4DWUWrwGBhNYPfHPQLlAhmHuYLcS3vGged7bkQ1p
 4CBvhujuhPgZWQGdKuHYyGN9VdQ0AX/Tc1ONpKQ11cdx1ZAcH3C7MfaflJVShSRXf1xk
 gHeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362744; x=1796967544;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YKfIcHSc2mmtN9WFv1rQrTXGSxUQs2z59kNFWzgaW8o=;
 b=vuMX6vgEbvGLi1thg7ouhodbe2R9G7MVaM1L81qF35T4dojYXuklUsK7sdEPij5IB/
 hqkOTmDrAFabmtnPiWV8OamcM4/OepUk15KsdBFbRrIn1zRbJEDnn+bGYgIQHhwX1zcO
 bPpFjgDGutU5Es+SDh8ius+aW6T0v37OzcDJUYSIGWHzNDZbWAoO0/xSqmPuaPfJfX9W
 lAAGdX65cA7xgzPvaDEtPpo/LPCf53xQIgaEFqWj5OA3MuFcjHBezKAysThv/V3PSgXf
 yt8HkypSHXltbjgcwrjlSa/t+LhQizUHHcnLgYD+R3Wpm2cwf0Q+vxuwByftlOnzhAvo
 oETw==
X-Gm-Message-State: APuU4Z9dq3M6df3WCQ1LfGGUVg4kd9/5KcTUohjmzuj/tatgwWy1MgT+
 PHw+jR+wC99+Ty25pjcCaH8XBsNbQu7a0XmbQZcsPHS/ErBYCIOwF6P476wmb/GOLsc=
X-Gm-Gg: AZFdTZfwaYxwb8cpv/W95QuXqASxKTB3c7KAhWzd+E1nb3504bhdMuvGiHiwqhK3g3g
 ALM+jCzpdXw1GGWgf0ETlOOFClyYKi8I/GT3rvGx38UkbOnMpzDMCSTIMfKIvDvGQeN5nc+qFLJ
 7jWM5Peic/C2pnaoy8GEgC/3NGUxKXzYV+UKchJW1jk+0XiyFv/r8M/eseBPyQgPV2zPoLI62Wc
 0hR7pjoJWio/96S+2ByS8mPPlLuc+/oyiWa5S3KSCBfzswAIH+mx3MUrLXQHvGngqfjCCb51iTh
 bmgrGkEW6oxVX8uWWb0pM1v3fnEYbAq6fMmfUwnrWv1jQvj/tSgzs5k20wauOc24HxPVuWPTPxG
 pg/FejYRi4DlLj4Q2K0MYh8eXeLNz16kTw58s4Xz2baxzST83a0bdUpMZsAFU8KqQeaXW7kyoys
 cCSgFfpE3Rnqh7WCt5v/1tsz9fyyRD88agrsmdy+gWM2O4piTfFcWQB0JTolP+WOYOJT/zwJS3b
 H6nQe8VNz0GX7Cu9qleVI8cCHG5/zn6HU+4LhYmpef96cVXEbOEZ8Uwo5Yp2sUyhlTE0NGLlMMj
 kr1jCfxVwyofwK7K8sxT6NzAtmnn4JpBXbDQvWJ3AUBeV12jnpk4VbfyiGd1TS1OdQVU2OsuvvG
 UfTzxx0b5ckVQekMJOpmSWGuxAusayyM=
X-Received: by 2002:a17:902:e946:b0:2ed:146c:cbb2 with SMTP id
 d9443c01a7336-2f1ba13a1ecmr8883785ad.21.1796362743804; 
 Thu, 03 Dec 2026 21:39:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791d29dsm4914605ad.37.2026.12.03.21.39.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:39:03 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:39:01 +0000
Subject: [PATCH 4/6] hw/misc/avr_power: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-sparc-legacy-v1-4-3a86120ae537@gmail.com>
References: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
In-Reply-To: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Michael Rolnik <mrolnik@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/avr_power.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/avr_power.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/misc/avr_power.c b/hw/misc/avr_power.c
index 42be265691..41810fad31 100644
--- a/hw/misc/avr_power.c
+++ b/hw/misc/avr_power.c
@@ -29,9 +29,9 @@
 #include "hw/core/irq.h"
 #include "trace.h"
 
-static void avr_mask_reset(DeviceState *dev)
+static void avr_mask_hold_reset(Object *obj, ResetType type)
 {
-    AVRMaskState *s = AVR_MASK(dev);
+    AVRMaskState *s = AVR_MASK(obj);
 
     s->val = 0x00;
 
@@ -95,9 +95,9 @@ static void avr_mask_init(Object *dev)
 
 static void avr_mask_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, avr_mask_reset);
+    rc->phases.hold = avr_mask_hold_reset;
 }
 
 static const TypeInfo avr_mask_info = {

-- 
2.53.0


