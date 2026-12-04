Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBDC606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAbtmVfL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM57-0007jm-Dg; Fri, 04 Dec 2026 00:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM52-0007fl-DG
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:36 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM50-0001w0-Im
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:35 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cdb1199bfd8so328148a12.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363013; x=1796967813; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G0xAvsKmoD2et5yl7s4etLBI6SLPpFCfXUUbi2+Gp5I=;
 b=kAbtmVfLhpKt8JIOUZWvBVd3pLb8emVFiQ64JO9h0ynxFnSrAyBK1GPedvpNNSa3k8
 2sLdw44WnGIqKuX/WC/I29a8q+um7f/sknfV29ZS9EZsPz0VQeJS6ug4Q7p/7X8wSfzl
 M1du8w9Qm1Hlz/VzuhxHMDc3R2kIXXqAnyOj2ealji+Ozzzq4zySUVghwHdqfOHiZUU0
 Mfi752cieQSCSQJE/csqc49ElCkyzMI4UBpgr69SqSYi4T9IumVzQ9BgaL5tT2ZTHP/F
 7QoBxWOlsqjv/SE24P4aCNiN8yuw6mbFIuL+yIuLPSgLU3AmnLNuDojWlw95f8mE3iya
 l10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363013; x=1796967813;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G0xAvsKmoD2et5yl7s4etLBI6SLPpFCfXUUbi2+Gp5I=;
 b=P4lWuYpr5U4fMXj+2emPbtYAmmrzQiG5u+Sxaexp+0HM3f8EJVdIhFdt8+Z+dZvO3n
 hn66eKtI46qQm0/5ko0xZU0PdFwIalZJl7PPuv/fQbB4U4XydiyrfC56dLVbXxjRcinK
 rMvBHMjaZUK8KJAX9zosVKzR2/W8SOFAtjT8xZroihzlS0Xx/y7nucPsYtRB/RDNMM2Z
 vKLf+6Flai2Fla4G7NdpDRIiHHM4DTAZdaTrNd9Swvfa87h8IcIVDKWjg6VkVzyHdYM2
 We20ne8mhGCr2IR/5Mij96XOUeUPrqtMds1KqH6ngJplP/EnoQpbuw90bb8n2vvM5HWx
 BRHw==
X-Gm-Message-State: APuU4Z8U0PMvBzlkhBxHQKQ+76nCRa670LG65jR8w7nCRBa/MhaoWneK
 kh0mzDcoZQqgtUbFDge1Sw+aO+6FAgjtxuYwTh4u57w5SF7M3m+zHKTK
X-Gm-Gg: AZFdTZditOAi6VUDlgWkU1wUyTAc4rp1APCjiTyOsUE7VkjLlSdfaqds1GddSKhH/LL
 n0EAn0pTM1tgNIRuvd1QaRcNsgPNFrI5qLOF+m1wUSItaQIIeQLkh0w1uHGVzHixCgTTzPPxNe7
 43+n2AjBzpwXER6R7c8PfUWgdhs8au3HFLxrrtIsLqC3iSisx13YGgqN9eHYyq7oQiHDEiv/gZd
 BXPnp6D5mCDhehr2aYkfkKrcLDlIJcnnPTLpilbYI1k1qS3kn1mGDgtJRj24QmT4Pffkecb7F5y
 Yv++heDhJ/ktnaZ+L4icXmXg6sfZbl8DiiL9QOAqI7+lDy7ynwabYiOEXmjDCsBFd8NgJYZiY94
 9/7biwTOtktyXUzCXqLbgsyaLKqQazm8EnmHeKMeQBDgWV3EmWl1j84VbqlWdNqQ/pELaRpSBCr
 gWmqKP9jZJiZCTK9GGlF+e/Ory/bUERfwK0Mbso70By5EjTl4wo31c+B9uB9fS95s//jPPWgQJT
 YvgwXg0nmP568WfOB5suixLd1fbeYltprpQ2QgXBN7eXqRo+sz/OuohL/07kmOBnBqbLY0Rn4Im
 YEDX4162Yvr/0qWW3ydwPjBVG7ZRmU82x2k4n1NWpPpOnaHhLgR2aCMC0Uh7cGzgDUhbjW8GAyS
 5OfkPzZ6GwmmnuYeSaQRsQX7kjNgMIpw=
X-Received: by 2002:a05:6a21:7e07:b0:3e2:701d:7e8a with SMTP id
 adf61e73a8af0-41561235d98mr956801637.29.1796363013208; 
 Thu, 03 Dec 2026 21:43:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:43:28 +0000
Subject: [PATCH 5/6] hw/misc/led: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-5-570848db8663@gmail.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
In-Reply-To: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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

Convert hw/misc/led.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/led.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/led.c b/hw/misc/led.c
index 8b758c1b76..b94d4ac89b 100644
--- a/hw/misc/led.c
+++ b/hw/misc/led.c
@@ -66,9 +66,9 @@ static void led_set_state_gpio_handler(void *opaque, int line, int new_state)
     led_set_state(s, !!new_state == s->gpio_active_high);
 }
 
-static void led_reset(DeviceState *dev)
+static void led_hold_reset(Object *obj, ResetType type)
 {
-    LEDState *s = LED(dev);
+    LEDState *s = LED(obj);
 
     led_set_state(s, s->gpio_active_high);
 }
@@ -110,10 +110,11 @@ static const Property led_properties[] = {
 static void led_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "LED";
     dc->vmsd = &vmstate_led;
-    device_class_set_legacy_reset(dc, led_reset);
+    rc->phases.hold = led_hold_reset;
     dc->realize = led_realize;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
     device_class_set_props(dc, led_properties);

-- 
2.53.0


