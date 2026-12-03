Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2BA606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUclzRUe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYukd-0001TM-82; Wed, 02 Dec 2026 19:32:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukM-0001Q8-68
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukJ-0004Bs-Rz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:25 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3ac78f4c10bso5989931a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257942; x=1796862742; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nEv5y28UpyHWFN3g9LEDvM0ZFkNEPB8Y+ABg8Oq/BII=;
 b=eUclzRUefCcnhp//ofjZBtfoXPZcSAUFZ9FDmK7G0PoRCAYW0Vnup6xOS8cm6Ia1oD
 bVi+DBNnc2c8Jv52BVt0Bg7RTLbadyKVyiVihLwXZec9gxfery07pj+5C36/HeqJLy7R
 YH0MWuGNe0B65hKMfHK84qy0tGlVM/K3q23s6jGKSBokSUobOhoLeWMcIf199GWkTebF
 78XGwXiDFKm0PePAB3PHT60UYo7l9s6vjh/lY70jNkPQV1GsESkAeu+cnIeEn8sG3yMU
 yUJxl7BZ0vU5oPA0BxMXOSKibgWXSqR6GVoRgC37QPolGhSfIKnuln/GMCILQIrWV2Sx
 EWZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257942; x=1796862742;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nEv5y28UpyHWFN3g9LEDvM0ZFkNEPB8Y+ABg8Oq/BII=;
 b=H5MGvE2xF7rhpmkxzBjVAharIRaLobYcII16glakPq29UacwQV/Rx/sZ7MaOensnc2
 jaxcsihHXLwjKFykw60lNtDbmfvO4DzVD6QZc38bNIznWg3090/HaFFfaPfGw+cgYDVP
 giWXVhqMxzhG69DfCoJW+qsePJ6leDwjRY8t+ihMKwR9XV1EEZD0ZuPLHC7eYSFwftKs
 kLcjHMyp3yyXqrVJNrzJJQl7JNJFry9JNezOoe41LFGnGZEUSRfuZ//7sLw8V0L+VTFM
 LmKokayrk6b5aTxKhM1GiQ7/6odMaO6/u7rEIiXSEp3+7cMX84MfsxiWpAM8NOzsN6ds
 0V8g==
X-Gm-Message-State: APuU4Z9U7YqQk8ycQMrViSTa6qzMyIkmTLqdHSSQfRvow2D6Utkdu4hU
 mjsgj90ByjnCB2+WKmgB7lFw/5qf4vj03mKHPIDfiGdl5N8k27oKqYQp
X-Gm-Gg: AZFdTZcm4HTxJnT8LD0bXbSF9Ad2/Mh7t1nLjcTTn/7ak1WRcawAzBRfVE2jbkuvkDt
 QA0mvDMC93wySqF9rh7oMixPjwyVlzi9wBgCIMk3CHCvNcWz24il9mW0sYUE5qBlWvQNIz3zSvw
 vqAu+CviQdV/T7mquFCd9ibBVkMeSYxgvdc1HZ69eR0w2XPRo5tqCteGbrWn8ChGbDhUs1XwfxB
 OlJcT0DdEaF9hQVEUc419R02KhNvcOJeAHwTKEeiuyONllb1d1rXmuL8jYB1JSmFQUOXrIMaWa5
 eBzswDZQ+AFhp8skJ/NXQRyUiszK332RQmpeXs/yVH5gCpULSlCuTsd8HLqflwTeXlqHFx6vg4Y
 +WPpgCVoAxJIi68/pLjhBPMi60nRMHuq/EzB7M1/lnmUQSKZO+YIZ0esO9+rnh4qIjsUxDmo8+r
 2yaRkK8NWpJzcpA+TVVqlKm7zt9HsuKlw8ORHmTt864mB2tt7XlnE1gyxnVZSwgSb+AGsfuUKKZ
 RqIXZqXmlhs6SIb+XIrUQtJgNaurRfd4hqYUlZIhRH+iZWEhL0pKc04IlZ3TbpMbdOJQBlThZue
 SZ9n2TaKD23FCPbrERHaY7TQn8vr3RGQwvAoIeNXIRsR8JPYUhKYIF4UpPjUzvb7OshWZ0dWmrv
 yIpJ8VP4BzINTUeMKNK81Pg6NXjc6Wew=
X-Received: by 2002:a17:90b:2807:b0:3b5:7d1d:8829 with SMTP id
 98e67ed59e1d1-3b57d1d8ebamr13696703a91.52.1796257942457; 
 Wed, 02 Dec 2026 16:32:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:06 +0000
Subject: [PATCH 2/8] hw/net/allwinner_emac: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-2-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
aw_emac_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/allwinner_emac.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/allwinner_emac.c b/hw/net/allwinner_emac.c
index 55d1b6a9a6..afa5b24daf 100644
--- a/hw/net/allwinner_emac.c
+++ b/hw/net/allwinner_emac.c
@@ -225,9 +225,9 @@ static ssize_t aw_emac_receive(NetClientState *nc, const uint8_t *buf,
     return size;
 }
 
-static void aw_emac_reset(DeviceState *dev)
+static void aw_emac_reset_hold(Object *obj, ResetType type)
 {
-    AwEmacState *s = AW_EMAC(dev);
+    AwEmacState *s = AW_EMAC(obj);
     NetClientState *nc = qemu_get_queue(s->nic);
 
     s->ctl = 0;
@@ -322,7 +322,7 @@ static void aw_emac_write(void *opaque, hwaddr offset, uint64_t value,
     switch (offset) {
     case EMAC_CTL_REG:
         if (value & EMAC_CTL_RESET) {
-            aw_emac_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
             value &= ~EMAC_CTL_RESET;
         }
         s->ctl = value;
@@ -517,10 +517,11 @@ static const VMStateDescription vmstate_aw_emac = {
 static void aw_emac_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = aw_emac_realize;
     device_class_set_props(dc, aw_emac_properties);
-    device_class_set_legacy_reset(dc, aw_emac_reset);
+    rc->phases.hold = aw_emac_reset_hold;
     dc->vmsd = &vmstate_aw_emac;
 }
 

-- 
2.53.0


