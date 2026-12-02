Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78BA606A686
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uoqzvs6W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYh3e-0005i2-Iw; Wed, 02 Dec 2026 04:55:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3b-0005f3-3z
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:23 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3X-0005Yv-HB
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:22 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so5048854b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205318; x=1796810118; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t7+xHCIwBnXA7XaJkp0KvEIF7Fl8bK1TUSB6wE6vmGg=;
 b=Uoqzvs6WfvdN7lBm+rfMwGN/wvrViAnHsqSGeaT7O5/+tb7pzKQD7AgoOCEyhrG6zz
 QsFdk6uGw5xSzFVx7GG6ZqXb+FMJXE3Ux8m8qDvZNi9IizOdqpk/iEW6XvPE0gie6WkX
 7mKczVA0sP1mjKno0Bgu+5xFiT+PLv9avo0/DcWTJmHpOxNPGjCKn8ot9SxoJP2B9m8L
 ojrrIqkjZnOLgZIXtyUOje05XN+PIyV4aspYRkycJmTo6qQj8mZAIBJPOaQzL4nBGa/M
 E3htWpE03RvxNjEXZyvP3K3xe/pu87Mw4PPXW/91H3o6AwRGCX3yqoouttK08vNgBIYA
 Oahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205318; x=1796810118;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t7+xHCIwBnXA7XaJkp0KvEIF7Fl8bK1TUSB6wE6vmGg=;
 b=BicRq8G6hNhvOZLeBjUGKsBX1aFbyzVPa5y8n8vRKPSJ5BB8tCS2RbELplNqYFoOsq
 VevBbrpLLs8F4VYygbyIRD2UXq2lAJRJRb/XBn8imIssd96LsL0bz9x/U5LYH9NTAeHg
 wXqH01sNp2OgRXaGt5Kc6T/E3TqCzoFUrInbnclCOmCaFwqntT4Ro6yzr/w/3EW/Np4I
 zt54KnZxFtuROdQqMJcf3n6Rclj07JNINRdTrP/4aHkPjS+og9jy2ofpS6soFS1KAgum
 F1qGP7cW8p/L20I5NeIW9ko0Ud7Gwb/NKUMD2DE1ukPn64wrrOcSxk1uoDu8kuV9Gnr+
 iadw==
X-Gm-Message-State: APuU4Z+Jt90y1CiaUaaCZvVje/NM+1zrfYqRBlAOkdqHeDiKo9TfbaMa
 HDakl5zUU4VJWPoOIg56KXcgW1GaaV6M2t9WEvCWLmEsHk48LTmLynuD
X-Gm-Gg: AZFdTZfdGozvEpq5eYF95hFk9y82Q2X6xr311SLhlZ9NqVbGX8Jdn3JJMC2q7qPoE49
 EiC+ILeBhz5vCFEL57uSWXXzCZJzIDyX8V8ZGH6G22c2nJXvf1Hn5x+S3sjQ696m5joXOrFflb+
 THYfT3GDNMJrbG07fknuCUD0COPQp1SSc9K3qHHzdEJgKYHogFSxUGmpNiLcJuNO+pGvRtGZSMY
 UsIkVy1N0NdKF5s3L7kNMhiJhvkt/jjWmNLxjMI746wanmXQxa0yht7yPXIqr+6Lz5285RuE4xV
 tTmUNuUnQAadPhWCmAz0QBG5pvLbbC8n+Rl13EKovz59IWC/Ek7KQesK9hkyb38RL2HMXWdlLja
 6o5QCcan8BZFQcVfm6BCWxClk0QBfOzvxYkftPw0a++cTDpYOSDMhlLHBFdR2xjCynQT67z1PHs
 Z9U6ldFBYdVJ9E+XW5h6h70KrIg04P32jROnfqKAtJHg/bs/fqZQ/+bq53RhwOp35eyaf1oikZa
 o3BxivO8XQbuY5Cve+KboUoCp8VsQJI2jprT6oPUjeZGzhnbFDcsrTZZlkHQpPaexp9WzV3k3vC
 HZmBSMELnWOCRpHT1qR/9WGtKcrnmeCFo6PRQ1PBVIo5CpYZnh35yOuoIrP3D0nY5gwzZuYAVJu
 yE1kw4wYhhf7BrJB4NbCUCxXwcry1iCK72J/AQTXy/HndRDuGaAWQ
X-Received: by 2002:a05:6a00:44c7:b0:8b5:b5cb:762b with SMTP id
 d2e1a72fcca58-8c87d5188ffmr35694746b3a.53.1796205317936; 
 Wed, 02 Dec 2026 01:55:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:14 +0000
Subject: [PATCH 02/10] hw/char/nrf51_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-2-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
nrf51_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/nrf51_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/nrf51_uart.c b/hw/char/nrf51_uart.c
index 96f0d08..289dbbd 100644
--- a/hw/char/nrf51_uart.c
+++ b/hw/char/nrf51_uart.c
@@ -193,9 +193,9 @@ static const MemoryRegionOps uart_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void nrf51_uart_reset(DeviceState *dev)
+static void nrf51_uart_reset_hold(Object *obj, ResetType type)
 {
-    NRF51UARTState *s = NRF51_UART(dev);
+    NRF51UARTState *s = NRF51_UART(obj);
 
     s->pending_tx_byte = 0;
 
@@ -308,8 +308,9 @@ static const Property nrf51_uart_properties[] = {
 static void nrf51_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, nrf51_uart_reset);
+    rc->phases.hold = nrf51_uart_reset_hold;
     dc->realize = nrf51_uart_realize;
     device_class_set_props(dc, nrf51_uart_properties);
     dc->vmsd = &nrf51_uart_vmstate;

-- 
2.53.0


