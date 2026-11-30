Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EC3606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2JNrdAh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2RL-0005HQ-2j; Mon, 30 Nov 2026 09:33:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2RE-0005BY-8P
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:04 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2R7-0006ht-08
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:03 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8a594d313a3so6902581b3a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049175; x=1796653975; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CJIrh8+I8sqWm6a0P2BouwUZUgIuRQu/y/0YAyq2uus=;
 b=v2JNrdAh3uyN+Y30UvM9wteydSuyAcZBfMwtqk6kl1XwxgjTlS8YY5iB4FGYCSiWV/
 1fNbl+jnJ0noPuBsyg245XcymGdjkwoJKp/DRn6NL2gJTHY2cP6+Kbwo95l0sihpHBhj
 fDUY+xfnF0IZ6u6FL4lBAwCo3yKFEdM3GQU3QCHu7WRjBVOHa7UMZjWwKqVaXp9NSxol
 JeaeoaHDrlDmsjutmqqfyNVGBaaVOJK3zpwviiLfzGJd5eac7VpPRtkae8du0ob22hGP
 EB8dPOtor3sclLRKwsDfXKeyXD82So0WqRMLeBfp0aSlVzvfdpFRhqzhLehama0aa7ZS
 X6MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049175; x=1796653975;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CJIrh8+I8sqWm6a0P2BouwUZUgIuRQu/y/0YAyq2uus=;
 b=WN1uj2nPJR3wzY4uFfvVDA7iyH4rQNyzRknSXI19I3MmyERozANTlLKZwFx9DFAoBG
 FsgO1oVQA88JTspdw7v4jQY8X/SOFmJqUfYcTh59WEIaR8UvkmjGfDb/V1TaslxzZUAz
 ubU2HDCUlNb6IToLLA8Ar0PAFrs6e6Wdwik1GO0NpSJJsotlC1g7USzRREDcGGXtgMM8
 c7kAQpDMUTqSTxLP0DtJldZ0WeqRSUJtUTLXu6O6YMY+4Z8HD5Cg/CfrfhcVjuH89ufh
 ChepfDeA411a9i62RXBkGb1cAeYcKEYLioqRcd51ISisSxUqudZPKonezEF18+/spHFy
 p2ow==
X-Gm-Message-State: APuU4Z+fxEiYWJqHDvT/hCXG8Jg2LDk4UtX1iavlqX1qxxu3qoT1jhhB
 qRG0mGQleU38yxdTCtb8pum2dIL8lRWA/LpQCE4as1jHZ1cg7RtZqa6O
X-Gm-Gg: AZFdTZf4DvBcDYWua1z3KlKNY/JRxgBkp2xKljYkxbFURIE40lw04oognN40A8GY82D
 cSTDPEls9gMVySUuLwGQXU0Z8FYvunSh7PrKfSZ25xcKuN1pdPkiTJdGqCU3JBzHkxPPoWf+i1h
 Z06Nloq7u18CorxsNSf9IuW0ALYHqrg1NzSMsJGkkxAwjlktpA+QV7042OaeL1MqZFA39Ga1wG5
 Z9lGZE7bT51+KU1CfNNZ/FvhjseLyIVQFbmTRKqmHowyV4mNX5/p6u5rlxfqCuk5knY2bW6zVzE
 /sqCcSjiM/FF7ubTBw65/tpNlZFcjhxS9xBUb/3YBhZYryL3puepROjKeKUBaQCnAuDr3ho5AGz
 wPpdTOaJ55bkeVcGKBqFfumFyqiABIFEJ49lQFtxRsiCfysiwdlcUOkDnIdlWj2oEBDZMZKv0e5
 rfUfU/q1qZTGvaPeHQYhWXjIQ3FMHaA/0kwbyFFBWDY7scghuZpijc5w5urpgD68CPRHMEGR6ee
 ++1Pz123uPI++mWoNttJHkGeL2boxpSgGsMw+urdEpiXdxsz5QNiJj83xOvVrsLXtaPwoqVexNC
 D52ksfqrX1vHQGvQBacv01QJKeKJ0uGyQqpUTvwY1CJSrgelgimXOGeh6HSgvnE6+dHG6iMklhd
 mDQ89xf9blMdYvK8/vLxbkYq70MRP4ujwe/iQq4AMK12Lhb89ZovC
X-Received: by 2002:a05:6a00:17a3:b0:8bb:1b05:dd39 with SMTP id
 d2e1a72fcca58-8c87bdb43aemr33377958b3a.11.1796049175571; 
 Mon, 30 Nov 2026 06:32:55 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cfa0sm17685591b3a.48.2026.11.30.06.32.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:32:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:32:53 +0000
Subject: [PATCH 2/3] hw/input/adb-mouse: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-input-resettable-v1-2-e5c5893abf4f@gmail.com>
References: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
In-Reply-To: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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
adb_mouse_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/input/adb-mouse.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/input/adb-mouse.c b/hw/input/adb-mouse.c
index 5dcdc85..63de27f 100644
--- a/hw/input/adb-mouse.c
+++ b/hw/input/adb-mouse.c
@@ -239,10 +239,10 @@ static bool adb_mouse_has_data(ADBDevice *d)
              s->dx == 0 && s->dy == 0);
 }
 
-static void adb_mouse_reset(DeviceState *dev)
+static void adb_mouse_reset_hold(Object *obj, ResetType type)
 {
-    ADBDevice *d = ADB_DEVICE(dev);
-    MouseState *s = ADB_MOUSE(dev);
+    ADBDevice *d = ADB_DEVICE(obj);
+    MouseState *s = ADB_MOUSE(obj);
 
     d->handler = 2;
     d->devaddr = ADB_DEVID_MOUSE;
@@ -295,7 +295,7 @@ static void adb_mouse_class_init(ObjectClass *oc, const void *data)
 
     adc->devreq = adb_mouse_request;
     adc->devhasdata = adb_mouse_has_data;
-    device_class_set_legacy_reset(dc, adb_mouse_reset);
+    RESETTABLE_CLASS(oc)->phases.hold = adb_mouse_reset_hold;
     dc->vmsd = &vmstate_adb_mouse;
 }
 

-- 
2.53.0


