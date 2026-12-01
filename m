Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920E3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tisKNHRH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUOQ-0007Tf-5M; Tue, 01 Dec 2026 15:24:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN7-0006wV-Om
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:43 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN1-0008Rz-Jq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:40 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso7080221a12.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156542; x=1796761342; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7wxJy8ZMpyoyYV38GY6BCsnO8JMMnc3cb0IW+yJLP8U=;
 b=tisKNHRHxcQvZE+hFc3Btxj+9FxmIms8k4ZtW5/nDkwuWvm295i/r/RS/tTqW3abiN
 iN36ouh2QqaA+bdyXo/y4ze6slpJlLk5N3wv1zHoqCCQw3HNdfABGSZVxc8cVAv4iwUB
 jX7NhfLw8bxjc52NoaE4zt5GL7gmG4DPx1rMiFkTvBUzlplsmFj6XHU1Dv7aLqgGEvlM
 cPOJNdUGCdjO7G++qpc+gbEexRc28A3EBU1UzytEp8DPFAZNt20vbjWVqSFrQFdki58K
 nUI7CWghxxxdCd4lVFHgwj0TJF+I+dO+t7VoduzNdMMIM2bs1GDRE3zQpN/m4IqBziUn
 WDXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156542; x=1796761342;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7wxJy8ZMpyoyYV38GY6BCsnO8JMMnc3cb0IW+yJLP8U=;
 b=2Gj9efImGmnQzr9k1+fgAGI52W4i2SwYgez6OqC2UlAzVXZw82m6b07dg65MDGJRkT
 xzu3XwaqnA1VpcH/+Hso/6PwF8Y2ZPKsQFH0N686fzWdyHLSitGbTz+f1UEnqlsqf/S+
 PhXFhxmwaVvhHoSSbi0o+WoFFiCYpyvu+IyNXZEC8pupFHVM637sEykL3sElVxa1qTZ8
 mq2oC/vNTSEEH1+zGkG6B6vYxqkeG0G/KKJV26KDiMRkOSGC1gpvbwdp0ilaTng6N6kH
 9Sw2B7aWHZIZpyMmSN/SacLZwBYwdKPHzhzknSUqMbZBZ2lbKW80zqFMLviVbcBZIrKW
 2HgQ==
X-Gm-Message-State: APuU4Z8stDMNGsd9pdreLAXMrDT5mR4N3giKDiijitCo//+Ksf2szIYj
 7oBqDqWxK/XfvzKb3IFulJTXwulD3M8r04MCyLcdtEuiSafPBUJG+tJk
X-Gm-Gg: AZFdTZeL0ffbS/s6y7BEg7+36orujvLZsuc0gjIeqNbhjl7NqkOnvXaXdBqzr/Ufuts
 2BtE2k9eL9Be7GYqOdExaqU2dXDFv2L0ZpWpYY0vBGBMYW4xkhTFZgiRhREizm+X5Z83EUH9OH0
 o1/FltClxpUrbTGBsyWiAGtgsRCPOfAstHnqMG3/Et8epKcnB01lC41kapBZ06BE8niTQ1bCdaj
 dmejV/19d5x0pNMNPQSBgsv7+fm4J8bsF4hS1V0332brBzfxfc+E0fAbqvRQgPsqcbWomPth3Uh
 ze2O7IZ8Mg52R7pRX60ipgqGJpBDzobQaPSM5q9uto2bmLC3mUBcA7nRBvT/z1/CXYHozVJIj/E
 VJ6fQ4f7MCQHtvRai22U/xvJEWWfAjcOOkzMHh5nls7KSLvrKhQjwQoQZyY6iOD2+XTE5PxgwGa
 IjBsZ+3YbASk3lmlqBq+aksWe8qjc42UiQe8HK61meMpTUqAP65Mrk9SDfzy8tVjf0XnVw6Ss8q
 SecAJFZ9c65Klla+z5oWWuV4tXEIv36scV9A7qA/6WkdlsockiHIpvD966nutrCrBKcMHkYzTvc
 RnqK3oIyjnMessYF6r8y2QRrjGvRR1DKL2eUzA7L76TCZtVOBu8mkAJnvAhVo4aKyGpOiy6tnGG
 N8Q1vl9czwrbvz4ZmZ448AxLT5aX4CmQ=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr39491900a91.28.1796156542369; 
 Tue, 01 Dec 2026 12:22:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:16 +0000
Subject: [PATCH 7/8] hw/pci-host/sabre: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-7-df08972f92c3@gmail.com>
References: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
In-Reply-To: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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
sabre_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/sabre.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/sabre.c b/hw/pci-host/sabre.c
index cd2328a..e2af1f4 100644
--- a/hw/pci-host/sabre.c
+++ b/hw/pci-host/sabre.c
@@ -329,9 +329,9 @@ static void pci_sabre_set_irq(void *opaque, int irq_num, int level)
     }
 }
 
-static void sabre_reset(DeviceState *d)
+static void sabre_reset_hold(Object *obj, ResetType type)
 {
-    SabreState *s = SABRE(d);
+    SabreState *s = SABRE(obj);
     PCIDevice *pci_dev;
     unsigned int i;
     uint16_t cmd;
@@ -501,9 +501,10 @@ static void sabre_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SysBusDeviceClass *sbc = SYS_BUS_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sabre_realize;
-    device_class_set_legacy_reset(dc, sabre_reset);
+    rc->phases.hold = sabre_reset_hold;
     device_class_set_props(dc, sabre_properties);
     dc->fw_name = "pci";
     sbc->explicit_ofw_unit_address = sabre_ofw_unit_address;

-- 
2.53.0


