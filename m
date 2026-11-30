Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D38606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryIZyRs3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7aV-0002XJ-GU; Mon, 30 Nov 2026 15:02:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aT-0002U3-4I
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:57 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aR-0004sa-KQ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:56 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo85044705ad.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068974; x=1796673774; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CRx+Da1iwnDgvZiMQW2YUakph6khq54sCRJyAri/pgI=;
 b=ryIZyRs3voIBQgCDudlzIcVasy9S3dgRGqWjSJbulG4mpWlV4gd1t0ILs34fK32S6U
 bnTRdYv5d5wrPKKLsIQkkpouOrQA+C0UjyZNPM/5Kz/v7g+avJxcl6ulEV6XgVhM5BMY
 B5PIZlGCjrSULfWmQOsExzLDdM1Ko2AbQxf8KzFpYSeU2FgyuP7MyC3RYIOvHxtWxu5E
 2Ea5pUaxXjJVCd70jTlicCOfh25UNHGsq9mO1O7wUnmCHcXrrVGlnpFU2DEggQ7Fsx1T
 L8i3+NHvVfVeZG2W1Ng6+TFqCovF3x/tkuwgsVfLby26H11b7DZjadMWlMOjCPakKQax
 0laA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068974; x=1796673774;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CRx+Da1iwnDgvZiMQW2YUakph6khq54sCRJyAri/pgI=;
 b=EHIp9ReNQjkrQ06m0ZbKZOgOgbtRr2t1x5sOVgb3EfRfGZT5wtsObNUc4n90YwacYX
 /CzSu58tfjsWWctIhRHYC63lvymM0ffGXOo6HcsB71bO1pXfQ5tyiPqFUabS0KTYJT9Z
 6rLMCtlZTqgNXxZfFP5zCwOu4DnxjJqKtxo/XrqzZmp8cM2l9RYaCilTE2X04T3gpynP
 eaIAofkqIleebwQrq9rcivhP+LQp/8UL/JrneZF5X4xulIGGeTVTsiXu2eauQRBSAdIH
 lEPNAF49cF4+IMcVhrFt5qysj8E+tlGxX+tLKZIVxCeuvm7bJQlUcHwF1V3fLD3cJmRc
 8njQ==
X-Gm-Message-State: APuU4Z96+p4AacW7WZLEkC8FlZGsauZ9NJ6FOOwJAqO3Q3LBX3dVjmA/
 w8mag1Ftt1yh/KsZmdbOVDhdnAt6b59TigleKPJFZ1W3WyCja6XOSXAU
X-Gm-Gg: AZFdTZehGcE+r7Yc7saMRX7K3Aqw4QtWMVZrg0TUiLhjXd8kOs1XlwUfE58dW0qUmJ8
 tFRCDIzwoOfhndd+zOJzURAbABL5vasNeBfFvJPeuocchmZmzl2Gf0ssLNFLhjD5ipeAjgWCGxH
 yelZRmiVNHy08GU4cpunnBwfrkX+b5OZ7UBzpndC1pDwfnAsekGulI7IXGgivaZRN/FAm8zTvko
 ClK5CVtLxTXUrB8BmOuV7X397YG84EgkgsgtFqJOfNj8CnFkb3lczujEiQVI71FPlI8COecU+xf
 pSecFtnKyKFDRWrpJpkV2+iokXldjCYcIu3X0soCq/gUFfzAyR4RZhmXZ8E9VP8arIv9XdK/5Xf
 /7G5YA5PVdzIquWU/+Kdra/f2LpCXvoSpwv+cKow0stiBbIjCKfAbhxIx1KxRgAxpjoGiYE6iwY
 q8IMQIFsnn+PBSh6nBPYBC9peAwUGc9KydV0pXrhoW5xgW1NmzfPPRi7YVa36EduLhdUTIwfBaf
 Hbr1DEyS8VGanFWUMafRaDJ/Z4gCNsyr8CCap9wRlrHpcXq1DzOiCc47/BepRo7eNeE17c6wCAW
 y6mJPpeg6s2eTbgOOaZZMsLzgYXQV+XEDMf/hP/mJcS0qrRs6fDRDpz3398kOUzC73/rU3S0acF
 VByZKgkYQIuBd1rBbbXoGWY178HqPTd4=
X-Received: by 2002:a17:902:d48e:b0:2f0:8965:58e0 with SMTP id
 d9443c01a7336-2f089655a40mr306224875ad.4.1796068974039; 
 Mon, 30 Nov 2026 12:02:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:52 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:44 +0000
Subject: [PATCH 02/11] hw/usb/hcd-ehci-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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
usb_ehci_pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ehci-pci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-ehci-pci.c b/hw/usb/hcd-ehci-pci.c
index fd35d25..31bee22 100644
--- a/hw/usb/hcd-ehci-pci.c
+++ b/hw/usb/hcd-ehci-pci.c
@@ -111,10 +111,9 @@ static void usb_ehci_pci_exit(PCIDevice *dev)
     s->irq = NULL;
 }
 
-static void usb_ehci_pci_reset(DeviceState *dev)
+static void usb_ehci_pci_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *pci_dev = PCI_DEVICE(dev);
-    EHCIPCIState *i = PCI_EHCI(pci_dev);
+    EHCIPCIState *i = PCI_EHCI(obj);
     EHCIState *s = &i->ehci;
 
     ehci_reset(s);
@@ -154,6 +153,7 @@ static void ehci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = usb_ehci_pci_realize;
     k->exit = usb_ehci_pci_exit;
@@ -161,7 +161,7 @@ static void ehci_class_init(ObjectClass *klass, const void *data)
     k->config_write = usb_ehci_pci_write_config;
     dc->vmsd = &vmstate_ehci_pci;
     device_class_set_props(dc, ehci_pci_properties);
-    device_class_set_legacy_reset(dc, usb_ehci_pci_reset);
+    rc->phases.hold = usb_ehci_pci_reset_hold;
 }
 
 static const TypeInfo ehci_pci_type_info = {

-- 
2.53.0


