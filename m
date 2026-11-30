Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B363A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWinBJuD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7aY-0002ZQ-EM; Mon, 30 Nov 2026 15:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aW-0002Y3-7U
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:00 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aU-0004tj-Mm
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:59 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cdba1bbde0bso4240629a12.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068977; x=1796673777; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VwTRLzF/O9CsH9zx24T084yCrSchTfTPsjVytmwYDoU=;
 b=tWinBJuDn/87dhqkfTq9xkNaHz75w8GvQU/0QHxf6G4JsVXB2jiXm318fRzM32VyIB
 Ghy6YOTvlMO2yesYUMi+tLpW+pIPgPskAUhkRYrEDER+3vEeAD5FswJtpzzbMBf6zZWc
 PxzKNu/alvm/g75OqgKdIFP7Q6ZAAZH2gaUpXZNHb7kyXcwv/DWYuetvc4TBJdiceVeC
 Q5ZUDyu2zcMoeEKdekI6LBPb5Q75AB8/9FAN12rYpjiTLejC6VZnP+LDzQutzPceDPOO
 HuvOw1V2nDmLpSk4oP3qL1bNYwI1NdMbWDs5Xtt13lH7sPv0sc3vVT2/GSdA+6jN+2IS
 nB1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068977; x=1796673777;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VwTRLzF/O9CsH9zx24T084yCrSchTfTPsjVytmwYDoU=;
 b=2S/lNxaT26mRmMuxpJmhSqXpYJvE9SClUDissgxOS6rg3zfNfZqjr/GuAO+KLbpxT5
 Y/D/1Fy5D6G87zdV9+EqIVSATqhkLHzL6N8iX/ZY7g1OA5pQyL6724GVfdVpz1zc8c8k
 aBqvJUlz26Ek0V6/qZ9haATtcLlSPIXeVrbQLQMKfaGBv+s0MuKCvUwx/aV9HTTVJFuJ
 89M3dDkcmm+RwJLyci+PZhFA+LkAxNQZPQgJ/7JIgeUOfarMzQ5FY7my/VlncnS8CNWg
 jwwXNXOAf3HEeZ25Eqn8hLv88LCbJDG+8hSDNMas2Fau9JbjlvBi2OzSKU8AhHTfnIJ9
 7pRA==
X-Gm-Message-State: APuU4Z+FzZ2d5OA610mEs12mPiA5iUofHAhxqQXgh2qfL7wrXh3XU7Ib
 XkjurufHwYPG6J1skr4UGlU01S3QcMwK9VOvwLK2uI3DA4bCa47Aahlf
X-Gm-Gg: AZFdTZebxDXJ5LVqEJxAnYMWaWrgWKPAn/Hw5ltO4MPqDaZi9hiYw6gdoNvrJ8CM4Sv
 a6DmSSpBupxXqJSM9V1QioSe+uMM6Aose6q4JEEsDevzVm2DEW5rjxBu0MUZtAdF4JGrbHYUZLE
 WANksaVH6mZikJSnAAuV0p3nAyr6RyzyxnBfJRPF0+FrfM9CVPZaAgN9oWnSpxnn0NHJscCi2D5
 frHpXsqmU7+VrA8VBbYX4lil0x9KTjCDon63qvbJ1CG0xUdnT1Amcw55NJh6rwaJVwhQSzHL9R7
 9mDrcWRoiTim+E+TPNtua29FhBhqjJo43cquC9+yq4jqnvUgI/c5Kza7nYkbAab9kX2K5tGm+yE
 QIrmBz/rGhkfzoGUEPLU61Es1mj1gQjA2UpeuUhRzJ9oe9lNZ+nlq5XVg6ani5TVMbvGy0E1Xq2
 5RFhCi5QKskRUbseoM6TosOMWRfAiuhkDxycICdMmY+/8HM5aMqoREd47SyfoVse2Wc0l7aPAiq
 A3/hjEF38fkX2RhvnBzBmtO7AoZfKzrzwdHOIyk0ezYhxEgKsw1ZvXJ5CDmw4HI3N0aJiuP/oW6
 Q4V4VKKger2/+b8Of5fDQO1AGzlNnjGkRBPO8jQ/yaxzeHpZ96R/QHMwaYgpdbXbSsrK2zxKxyg
 ZwUSxMB3I+BAYyVFWXvlj3h4Qh6GpS3w=
X-Received: by 2002:a17:90b:4a90:b0:3ab:e588:c295 with SMTP id
 98e67ed59e1d1-3b41c95b542mr22234046a91.42.1796068976973; 
 Mon, 30 Nov 2026 12:02:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:46 +0000
Subject: [PATCH 04/11] hw/usb/hcd-ohci-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
usb_ohci_reset_pci_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ohci-pci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-ohci-pci.c b/hw/usb/hcd-ohci-pci.c
index 70c9e9a..78135aa 100644
--- a/hw/usb/hcd-ohci-pci.c
+++ b/hw/usb/hcd-ohci-pci.c
@@ -99,10 +99,9 @@ static void usb_ohci_exit(PCIDevice *dev)
     timer_free(s->eof_timer);
 }
 
-static void usb_ohci_reset_pci(DeviceState *d)
+static void usb_ohci_reset_pci_hold(Object *obj, ResetType type)
 {
-    PCIDevice *dev = PCI_DEVICE(d);
-    OHCIPCIState *ohci = PCI_OHCI(dev);
+    OHCIPCIState *ohci = PCI_OHCI(obj);
     OHCIState *s = &ohci->state;
 
     ohci_hard_reset(s);
@@ -129,6 +128,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = usb_ohci_realize_pci;
     k->exit = usb_ohci_exit;
@@ -140,7 +140,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
     device_class_set_props(dc, ohci_pci_properties);
     dc->hotpluggable = false;
     dc->vmsd = &vmstate_ohci;
-    device_class_set_legacy_reset(dc, usb_ohci_reset_pci);
+    rc->phases.hold = usb_ohci_reset_pci_hold;
 }
 
 static const TypeInfo ohci_pci_info = {

-- 
2.53.0


