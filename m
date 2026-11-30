Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BE1606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFNGw4va
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7ah-0002hO-Vv; Mon, 30 Nov 2026 15:03:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7af-0002fU-VO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:09 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ae-0004wO-8Y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:09 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso81798595ad.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068987; x=1796673787; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Klgd/1i1cPCLQ0k6uenFG2vE9Lmmljkk5nZiQiPO9zg=;
 b=XFNGw4vaLjF3mmSDAN5dTbCEOjgGG9kBEXJ/QyG2OfQZBFiyMLmoKYlS1osx7iCY/S
 kw+4aE/Ck4oL+2V39ozdefW6GZWzHkXxyWvD3zV+85o/39pgtbTjYXy08CaDIfgZYNxY
 U5ErWmtRKp3qn7taOUoElw6UrrI2lx2CIWAtuOv1NG6cDCLmyn6lSX2EF4UDMxsfbqo4
 +g3zJdcwZdRP1LAblH/I2QFnjle6MRI7k+2qg9EVzqt8A/Bt51RNwapGh03I/T36R8Ps
 +SzG3s/m+hec5h+zBhqD5hR2FtcR9MHkRBUyOaAgNvHAFmmWnaDlinsVc6RcVEnHX1ES
 woIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068987; x=1796673787;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Klgd/1i1cPCLQ0k6uenFG2vE9Lmmljkk5nZiQiPO9zg=;
 b=FspDHDS+FNyWIrig66tyYzA1WJsr2WjFhFnGMcS+s+XsFfLggPbvS9JqI7B5hbZ+GD
 FL8nAqu/E7lYbeg105QNnKJKfkISS+eBYEHCSUBlaltMyLxUp1dT2xb+4P7DQhH3v2Hc
 RPJ0Mh6I/kF41Mkw36lrOE5voJlHk9nAG+UcjOT7dEeZvKAH9kUdk0jtTWBTH8P2W7G9
 xwb31SuXfGA8XF/Qupt8DQcmajIP0uRY9wDy5KfIL6Ms8EkiZlIoEmnHvNX1sV7gAvj+
 L8lgiZdPyxa4MHv8muQzcWNVwtRYAkSJy+MpPxbSFtnw2W+HuQ+90qNSqB1P2pU6hAFO
 9uaw==
X-Gm-Message-State: APuU4Z/HkgCtEjlAKlEWiYF4uUf5Ce+aQbIqtJGzb5NjngLuys6uTRy1
 Pfp5jYKKGINjmqkf0EuIet4OhJk/DznoNqbL9N1wOIuK0ej4MUg1CTEG
X-Gm-Gg: AZFdTZe2aa+E5JRtTjcWoRu19Yq+jSzjTUdZrXG0YKrnWQnZfYdKXKdwaRB/n59aBSe
 24we15Es3Pg43ghpeETV7WJf+zUj6Hlu8wQMAkN0D/r8Rs9ZAB9UkCJPtr3gt6u+rM3gqgVqWX+
 yD15jtcnCTpBCTYSh7X+GEFEMo0TfelGDWmjs5f0m2xwy+PtmV/VGyESrsEtmKWHmPyruvzJrgJ
 drC/0sqiy+phlPMViI9JehyEWN+MX8m0L7VI3KhDup9RdNgy9cP2TudVOwmx4cNVKqgZhpYNzfV
 0fwdQZzDXeC//vEyv2CKAEvtUOpNQ4opjOECMeiLYeRRS6Dv6D9MlbuqjJUaGzA3eb94v++l7r2
 PKt8XJ5Wy4O1wEphFkMENfvCN60LnNIgPM1Gl1gnL6kS+MWj05jbyk24pkeDSx9KzyzPEed/FDA
 yBGZIW36Fk4L5jplr5CtqLia3eU9lBcfEdOjZEECINUMpaiBWTLWktPxJ3ZC3WIH/8FoedpaY+b
 2GpCYyUg81OyXNWJKzfwYbVhCQABbjsnze//eR62hvBSCpGh+sp2hFyg9M2JNg/1x7qGwBwwOR6
 T2QD2g9hDHm02oFilfzob9l/I0YNUtbckrGiyfZLIY8QIZv+NbI6jGcL178k1fgz7jRbsifT/c8
 7csjZKpNH42wAu96L7AHcUdOxztSyj64=
X-Received: by 2002:a17:902:e788:b0:2f0:6a92:721d with SMTP id
 d9443c01a7336-2f06a9273d7mr311015365ad.36.1796068986638; 
 Mon, 30 Nov 2026 12:03:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:52 +0000
Subject: [PATCH 10/11] hw/usb/imx-usb-phy: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
imx_usbphy_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/imx-usb-phy.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/usb/imx-usb-phy.c b/hw/usb/imx-usb-phy.c
index 2b2913c..5b28f14 100644
--- a/hw/usb/imx-usb-phy.c
+++ b/hw/usb/imx-usb-phy.c
@@ -34,9 +34,9 @@ static void imx_usbphy_softreset(IMXUSBPHYState *s)
     s->usbphy[USBPHY_CTRL] = 0xc0200000;
 }
 
-static void imx_usbphy_reset(DeviceState *dev)
+static void imx_usbphy_reset_hold(Object *obj, ResetType type)
 {
-    IMXUSBPHYState *s = IMX_USBPHY(dev);
+    IMXUSBPHYState *s = IMX_USBPHY(obj);
 
     s->usbphy[USBPHY_STATUS] = 0x00000000;
     s->usbphy[USBPHY_DEBUG] = 0x7f180000;
@@ -217,8 +217,9 @@ static void imx_usbphy_realize(DeviceState *dev, Error **errp)
 static void imx_usbphy_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx_usbphy_reset);
+    rc->phases.hold = imx_usbphy_reset_hold;
     dc->vmsd = &vmstate_imx_usbphy;
     dc->desc = "i.MX USB PHY Module";
     dc->realize = imx_usbphy_realize;

-- 
2.53.0


