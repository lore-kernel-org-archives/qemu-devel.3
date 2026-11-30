Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED28606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL0GY50L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1xz-0004mi-KF; Mon, 30 Nov 2026 09:02:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1w5-0004Dn-F3
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:56 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1w2-0006hn-UE
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:53 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b29b83fdf1so5404975b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047249; x=1796652049; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zVc1LneN7GGpJDISUv5IpRBTNUKSzcmhH+Wkutcq8xA=;
 b=hL0GY50L5eU9cEoSgp/3DIizYyo0ZIeW+rOq4rizUKHmvgmi5mAHZXmh2LvMK9OK+2
 b2zeB/LOIyo9qwQO/y85f14VBpxbpQuqzO5x1yIVnEohx9VDBw7Q4qftwMHvIg40INlG
 4PpVPJSY5pO6mmSM+WP3nE76tA4fjKUY1WrCcgH9Xzq0E764DcVQliSv3LxVGzf7bew1
 hl/ul9pweyvSYf25EbfaxTHC0ySvrUJXfG9UIHvN+fzPvvipXpvGIFJk9ZIoabGPlrvS
 X8RkuTeAXU03unMDwUqlEAvywgNJEqApbbB6hvsICVPukpoWMv6Se8HiQnYsL7O+suTZ
 1HKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047249; x=1796652049;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zVc1LneN7GGpJDISUv5IpRBTNUKSzcmhH+Wkutcq8xA=;
 b=gkB38RTRWPvjkyNbdUjxVstDkLEYyGYRqQGAhlhbFfTfYpjtNshMqDJxBp5uctT5Ox
 654EPQQGxu1DpzINIE+KaJm+rwlLFBJajF9cIt6YvqkoBHmML5K9hNUKEvQhE9wSRO17
 Yzvx4Fi+hkXHa5FiDh2Gvwn/xsJu0tSIL3s8xk/n2H/e1FZQEhQqlcL+GxsvP+mn5Nx4
 DRuvNJN1WQX3H/oDjSMhnne8SqpPTHaEwWxpAIdFuYwLUm8AnTKKOt9wzfMQMGKGNGuR
 LLHJdx9Yy1jH/3yzYz2/I0AypWsVjlTqLXlQobyzpYUJtTVlkzfvoZ47XiuKX7HS+rmL
 CMqA==
X-Gm-Message-State: APuU4Z91QOzm84MOab0hNH9YAcr70V3Vp/MFCLh8UGu/DgGvp7DCBQ94
 XtjRa7zyjrVfyUebpKbQ1m36M2VUCsKTJoMg43lhqC9z9vXcyHt0B2Hf
X-Gm-Gg: AZFdTZehzpgUCdT50s2+xzm5hAZZVtPy3t1LT8ZDflxfDxp+4gAj9yHbay1GRaxIQ6Y
 Q+R7upEZiQCHhKbiHTqZww1YOoPTBgRYPXPrOpb5+XJ95xRLc+y5VrJ68LhK3LXOrvAo6xZIANe
 I1GNjtaKc/NdqvJW73mxJY5FpVdUDXh8E1s5Jdqh+6sEYc8Kp9LZVhbq/ULX1ZMw/3XIH3fOV3I
 27b4Nikk6pLr5NeQqoe7XKiGmFvmZZeRzRj0j/OMv0AiVQUhMnoMkxmypkUtVYcg6XjO+Tv2WBv
 eJ6QO9QOhEWTm68usJiOsXztBO+5jff13q+4ijptN4dTUhaZUxjhsgk713h72rLMrkTh8hKVvUY
 qQrvoYaQvPwI1/qSBqCpu40rKNZjBp31lM+qswFNUAgnSxCrh2iQiliu5YdOuxMnx+CTkHP2qFj
 Tw3EA8j6h44fzmdFKtqMYFdQKcmyMx2AekUBcFqObErbRw8OsUCF0/qFquLBqaZF4uCLsyf+u/d
 H3UI/35PrVcfiImhvuLa/DmB6pxhJrlaunNHOjrtMpmCerY6UDm6ba9xKbonsmXv4kVv385i9cj
 Qw+iY9GwBfXIq/ao4f/aCoy9hlSdBp9WNWWUruzBtEKKwxesvPpTMRrxOIvywwFhjcn8226uyTB
 2vi3UxSzWAyV1OHX9Hr+/MxSVNVmxP04=
X-Received: by 2002:a05:6a00:b90:b0:888:4f06:903f with SMTP id
 d2e1a72fcca58-8c87cb4bb44mr30857183b3a.38.1796047249287; 
 Mon, 30 Nov 2026 06:00:49 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:40 +0000
Subject: [PATCH 6/7] hw/i2c/omap_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-6-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42f.google.com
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
omap_i2c_reset_hold().

Move the reset logic into omap_i2c_do_reset() so MMIO soft-reset writes
do not call the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/omap_i2c.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/hw/i2c/omap_i2c.c b/hw/i2c/omap_i2c.c
index d6e28a1..2b143b4 100644
--- a/hw/i2c/omap_i2c.c
+++ b/hw/i2c/omap_i2c.c
@@ -135,10 +135,8 @@ static void omap_i2c_fifo_run(OMAPI2CState *s)
         s->control &= ~(1 << 1);                /* STP */
 }
 
-static void omap_i2c_reset(DeviceState *dev)
+static void omap_i2c_do_reset(OMAPI2CState *s)
 {
-    OMAPI2CState *s = OMAP_I2C(dev);
-
     s->mask = 0;
     s->stat = 0;
     s->dma = 0;
@@ -156,6 +154,11 @@ static void omap_i2c_reset(DeviceState *dev)
     s->test = 0;
 }
 
+static void omap_i2c_reset_hold(Object *obj, ResetType type)
+{
+    omap_i2c_do_reset(OMAP_I2C(obj));
+}
+
 static uint32_t omap_i2c_read(void *opaque, hwaddr addr)
 {
     OMAPI2CState *s = opaque;
@@ -328,7 +331,7 @@ static void omap_i2c_write(void *opaque, hwaddr addr,
         }
 
         if (value & 2) {
-            omap_i2c_reset(DEVICE(s));
+            omap_i2c_do_reset(s);
         }
         break;
 
@@ -336,7 +339,7 @@ static void omap_i2c_write(void *opaque, hwaddr addr,
         s->control = value & 0xcf87;
         if (~value & (1 << 15)) {               /* I2C_EN */
             if (s->revision < OMAP2_INTR_REV) {
-                omap_i2c_reset(DEVICE(s));
+                omap_i2c_do_reset(s);
             }
             break;
         }
@@ -521,9 +524,10 @@ static const Property omap_i2c_properties[] = {
 static void omap_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, omap_i2c_properties);
-    device_class_set_legacy_reset(dc, omap_i2c_reset);
+    rc->phases.hold = omap_i2c_reset_hold;
     /* Reason: pointer properties "iclk", "fclk" */
     dc->user_creatable = false;
     dc->realize = omap_i2c_realize;

-- 
2.53.0


