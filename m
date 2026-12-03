Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A0C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhZ6dNCc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyec-0008N3-2B; Wed, 02 Dec 2026 23:42:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyea-0008M7-Mp
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:44 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeY-0003dS-J8
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:44 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04f61282dso67097935ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272961; x=1796877761; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jdo9ifDzdj8EH4YW1Uxz1k6efk6KfzysM5IpB32Oa6c=;
 b=FhZ6dNCcYuOsSC2j86osrdKKb16fepX8IlnjnuxxDn2hJ7MIHzbIv7evzPAmeNQ/9S
 WcakNpxiPDz4sQ4uHttxCdH51Sg/Bn92ta4YdouxsOOgMViaLMhx9uSj74POXU6WfFn3
 M3vNb0B4miX+n8YgBr7E9h2il/2AyR/vNDY7wXLy0PLEmsDj9rFZd3JutYI9GQmkP+ct
 9lyz9p03ZjNcdntAL3ax5ieqbw85owGXX52zEuZ4w0/tLE8fQEHlRXvkHueROcPOQ+iG
 9vWSD8Z3edVzRmZiIRyBxrJ+aSww5TfKk9T1gQWFDuO4XbE8o1WsodXk3Xhzh8YQJ2dw
 6yCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272961; x=1796877761;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jdo9ifDzdj8EH4YW1Uxz1k6efk6KfzysM5IpB32Oa6c=;
 b=yXXMBMU8sSEA2ViqpW61FOJ/95bOn1UCdhPKiQhMPsw1BP5JwBSc9CM6IZvB/xcNdt
 LCmT3QfV3eW/IRRx/Wk0oJyrpYG1WZGPSkjFmQulmwERo6qYiaQ4ounhBFQERiIXTthh
 Zw5I652OQhdDGpIiA3TqWUrdqLVJNQ45YEZ0o78Cq3inVL1UsNz93rAb2YYWOXvTq1Ow
 0YkHNziC+3oH/cG++Xw1v0IOufugGorbJxZtxQYHzpJwkUIfHb6aQwdHJa6rIKnMP9Ho
 G6KaqU+/u0QqF301GhjgFUmtsGZ1g9UKMsl2ZubQGgyHkvpFRRKJU2gGG7e7Cv3wzNeH
 mlIg==
X-Gm-Message-State: APuU4Z+s/XqEei2dOgwLpNxZxWlAo2mDIfYBMk40aIto31r2CrfK+pRr
 sO7y2ZRJUdjLtTIo1enVaFDSrg0CkfZnUxJUbYNGz6Puou+dR0JFir0t
X-Gm-Gg: AZFdTZdcETFsdWKOh5Qn0XUzZHYZUi8FNkrsjaiuJ/NLD2YAO7ENVW+4pPaybyzZHGl
 q9iJw+Bktb1T1Us6lzndIw4rG7OXg1LVc/27gx+bIoPanWewSQVUBjrJabK+woxfA3fy7HTnld9
 4Z3d+7+ln2Qf0buS+DxhVwz//xzvujbiw02Dj33JcFJkrUcTjj2H93kiYxlmNTC012rH2Jv5KhH
 N4RKM2Y/A0KhECqzDlI966v6/cO4YsXD1P5k3d4J6Y/Nw91zKf/9mmk6THTk3RKLe/U81YjAdDm
 jNtDHVL0UlV5C4X5Fa0wzVFhEmGFAW2GdWc8vfUAHfH4hxVV3Ql0nkH+fmBp9RGKSR5DVLcD4pE
 km6V6Moz+hPzPRJzcKuuW3dsFoN/KXmCVmap99GQGCQaMDZvw4bBkEWFlIf3jAWxeEOh1/Pzxf/
 nexRhb7i9skJYI+JjjJtsmn8vSAF1+hOQrXiANm+WA1XJF4DIL8qayQ02n8rC/LwZNLdC5i3y4H
 /2ZSkFz8AtnAPS5VPuoSYlznqVZoXwgJ3gX8nviqfXRAuYBS9R+mD0Hkbp6kK/cv1tPDhxijRiW
 tTfs6rVriZO/3R3bkBBXyFFsJiZ+yWp9eX2cR+j9z3ClmLgtPiDflZu4aCmBpoFDYpM54Yu03w7
 FkZkNaiugTHgwkzjUvmLmuqmxRwrn204=
X-Received: by 2002:a17:902:fd8c:b0:2f0:7f99:e46b with SMTP id
 d9443c01a7336-2f07f99e585mr380640475ad.47.1796272961263; 
 Wed, 02 Dec 2026 20:42:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84285sm209716735ad.3.2026.12.02.20.42.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:42:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:42:38 +0000
Subject: [PATCH 3/3] hw/timer/i8254: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-special-v1-3-61187aacc811@gmail.com>
References: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
In-Reply-To: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 Antony Pavlov <antonynpavlov@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/i8254.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/i8254.c b/hw/timer/i8254.c
index 1a8b6bf9ab..ec8ede4216 100644
--- a/hw/timer/i8254.c
+++ b/hw/timer/i8254.c
@@ -287,9 +287,9 @@ static void pit_irq_timer(void *opaque)
     pit_irq_timer_update(s, s->next_transition_time);
 }
 
-static void pit_reset(DeviceState *dev)
+static void pit_hold_reset(Object *obj, ResetType type)
 {
-    PITCommonState *pit = PIT_COMMON(dev);
+    PITCommonState *pit = PIT_COMMON(obj);
     PITChannelState *s;
 
     pit_reset_common(pit);
@@ -361,12 +361,13 @@ static void pit_class_initfn(ObjectClass *klass, const void *data)
     PITClass *pc = PIT_CLASS(klass);
     PITCommonClass *k = PIT_COMMON_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_parent_realize(dc, pit_realizefn, &pc->parent_realize);
     k->set_channel_gate = pit_set_channel_gate;
     k->get_channel_info = pit_get_channel_info_common;
     k->post_load = pit_post_load;
-    device_class_set_legacy_reset(dc, pit_reset);
+    rc->phases.hold = pit_hold_reset;
 }
 
 static const TypeInfo pit_info = {

-- 
2.53.0


