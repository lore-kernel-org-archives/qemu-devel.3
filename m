Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE58606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/iengMG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7ab-0002bk-HZ; Mon, 30 Nov 2026 15:03:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aZ-0002au-UJ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:03 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aY-0004ux-C0
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:03 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f045b921caso62340595ad.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068981; x=1796673781; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TG7MERtezoSSBWUbAdH4bt1QlkPYezKllIp7HEYSm+Q=;
 b=y/iengMGySt4N+OCAKcC5aWmiG0bNIsc1olOy4/8AOFa85pukTlcpV+icSLnNuZRHo
 AX9ejDzBZdF8fMlZgQw3hUK9JEyUkWTQC3xh5+Otygmw+5PT/dZhLu3erhxrIGKa3Rov
 AD9r8L4SWgxfry0DCBz5qaXXK2aHRDx3YJZ56cMOG6Gkm+MKFuLchcLn/Nw0RmRKU9/8
 s3lrs4Dzk6rfNAfSVTXqPY7Ty9cUONujCLXQTMsHjJfW1PHVeccFIar1Xc+Zr9AeJTmq
 +JAQgZ2YPXiDBpF1oN05sfsoVzQIH3eBiNG6osRW6+GDe47DMsT4Dpg39BwxWihYTIQn
 CiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068981; x=1796673781;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TG7MERtezoSSBWUbAdH4bt1QlkPYezKllIp7HEYSm+Q=;
 b=VxFQ9FhJThr58yVNEfnk5H+fuCcbZpxcTySncB/9jblw88hqCxtwqHTu0PkPRPzzIE
 2aobtDUDqCul99cxJO9ZP2Dk537zwB4tdZf9l4LLfdDAeDaTz+7VrlvhOuE18ZW4+W4+
 4ok5pU8z4i5P2dlhG013F2nsYVlFOuC5x1nPQ2rd6TL18zFJZAj+9DwA+CnSe2KKCMTK
 Q0galTiIyaNehyfUQtdfJNWAAGtW/bbQz+JuAd1ulLr4fjaJ9nYGejdvMNxjyvlkxMX+
 9MEwIx23joAQfXSRxuCC30nwGV7gcb3ft08O7+ZMEqQuIn8wPl1VvNa7ER/eDow1Vg+r
 jNHg==
X-Gm-Message-State: APuU4Z8FMeo7n6olULA1Ipizastg1/b7trXPYH4Jp0LZkexTl3xClN+h
 Rw6OTBFTsuSgnrkicvCy/LQzbMehg7MAWOVPcJXTzOW6XC15/lQb5kMGTk5ioxB4
X-Gm-Gg: AZFdTZdSAY5b/e0EBoSPDDYSjIATEeueqwEwDWYtu4WAM6DWZMhHDULUeCKy1HkM3rg
 9t2NoFIBfJi031JBiqtjAaMlfZmM91z7Ypv0Q8wVTZr6e8btpy3cBQgCXofaMS5icTqoK0K/KDM
 fV3H4RW/rAFloL+ppFZSktcIEJYldBIa5qth5bi5TYh/qrhCIfGOwDdC6XqPUGH82sEL468RUuj
 5lJQ1c4cIJaSnXKvo+nkML2sAZzFZd37yB2OUqAgHoaG2koE0pHaHHWOYDhDWFkhRV41NdmNPlZ
 ds94kAOU/Y172hjiiT3C1gtSzsnx6CqehGKcKT12PyQucMDZVYYr/UBf4iczam8i+GlBgsti7+U
 SGcju+ejkOitS6RmXfX+jbn/68Gf2cxnzogh8sfM/3W7tn9Cm2TP1nc7rcyys5qMkyYPr7Gyne8
 3isF6T+CrKrtR6KadsgQYPJI5g8Ij/csMN7Jr38EKjx37jxRnFjnF+HakxPGxpG3ggNd13Q2M2Y
 E3r0LB/DaKk1n9ZghfaiGpTO//jjwkCB7BeuoS5I4Zat743+unhXnkLqOtnr40EAJW2bN6lraTW
 vb5nCTfBXtgOdh4sXWolbD1ZeA4+/QvMEG87gRwoMIxLWvinAhLyH3NeBL8x99Cv0DdaEaD10Ut
 aU+5Sej8ip8wvH59+DO0oP1vDAAQVWvY=
X-Received: by 2002:a17:903:2406:b0:2f0:ea76:1a19 with SMTP id
 d9443c01a7336-2f0ea761b46mr168421165ad.54.1796068980727; 
 Mon, 30 Nov 2026 12:03:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:48 +0000
Subject: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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

Extract the core reset logic into a uhci_reset() helper for internal
register-triggered resets, and replace the transitional
device_class_set_legacy_reset() wrapper with the ResettableClass
interface by implementing the hold phase in uhci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-uhci.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/hw/usb/hcd-uhci.c b/hw/usb/hcd-uhci.c
index a7b9fe1..cfeeee8 100644
--- a/hw/usb/hcd-uhci.c
+++ b/hw/usb/hcd-uhci.c
@@ -302,10 +302,8 @@ static void uhci_update_irq(UHCIState *s)
     qemu_set_irq(s->irq, level);
 }
 
-static void uhci_reset(DeviceState *dev)
+static void uhci_reset(UHCIState *s)
 {
-    PCIDevice *d = PCI_DEVICE(dev);
-    UHCIState *s = UHCI(d);
     uint8_t *pci_conf;
     int i;
     UHCIPort *port;
@@ -409,11 +407,11 @@ static void uhci_port_write(void *opaque, hwaddr addr,
                 port = &s->ports[i];
                 usb_device_reset(port->port.dev);
             }
-            uhci_reset(DEVICE(s));
+            uhci_reset(s);
             return;
         }
         if (val & UHCI_CMD_HCRESET) {
-            uhci_reset(DEVICE(s));
+            uhci_reset(s);
             return;
         }
         s->cmd = val;
@@ -1266,14 +1264,20 @@ static const Property uhci_properties_standalone[] = {
     DEFINE_PROP_UINT32("maxframes", UHCIState, maxframes, 128),
 };
 
+static void uhci_reset_hold(Object *obj, ResetType type)
+{
+    uhci_reset(UHCI(obj));
+}
+
 static void uhci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->class_id  = PCI_CLASS_SERIAL_USB;
     dc->vmsd = &vmstate_uhci;
-    device_class_set_legacy_reset(dc, uhci_reset);
+    rc->phases.hold = uhci_reset_hold;
     set_bit(DEVICE_CATEGORY_USB, dc->categories);
 }
 

-- 
2.53.0


