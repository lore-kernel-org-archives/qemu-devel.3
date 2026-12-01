Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440B9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjsjGang
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUOa-0007go-Cr; Tue, 01 Dec 2026 15:24:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMy-0006ut-6x
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:37 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMj-00080r-E6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:20 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3ac78f4c10bso5348222a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156535; x=1796761335; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9BaogQjfeeRXWA8P3hI2IL7TSiCvo/GH6jRj5LGq36g=;
 b=fjsjGang1/8/JomoFyY1yyOfk0kU6BtnZAbvbLmxeyA08J1emf1RZmd/7JvUD446Pk
 7riyzugWFXTBGc3JXjM+5wygZOcw3eCfPEk8teoYH059OKER8o86s6aWptPnms03VnHM
 0idwGsB5pFt6ES/zeXud6a00jiqvB1kjui+e1OMThXPBksnM7415mmB3o+IhhhUZdXAk
 vq+4NoD9IFsmtG2QCZiPfSZKHZgOw829awBm7uHaRFPieKyw87WGLlDM65bcnuYYJ47U
 UCcm2YjIgKsL2g6cVyf1YGYD0Zht3EhN9KJr7ItQsPnQVPU2x7sJ9Thn/z+k1EMZ62AV
 szrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156535; x=1796761335;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9BaogQjfeeRXWA8P3hI2IL7TSiCvo/GH6jRj5LGq36g=;
 b=CgPLA9JJ/uHU2aBZrKTKbEKDlQYjtlUAz87gFif6ZBfrYKgW4C7ifO0nBTNkfMwuJt
 JUWZmsuvwaDW25EoZ9Zf2PRXpr1irHeue2tguA4BGK3p3jmYw+TxomEaUiNR0HW9FL3C
 rr1tn2lvLiuhQKVWG5E6qK6/JeR3roxUnf1TYSPgV9MQnFrWY2ttGuXsFavSviROEfUf
 fCtnMEpgIyzlHWKxnYsprEf9UEYloc9xFaZcrlnLEzL/konHzwWJ0XBUJ3rhVtxYs15U
 2VlF2f+Zn5JmRl2039Gbk/eSzh61HbqU3JXV0b6VQdIBtQHyGLJBbnaDVYMN0TYneWgx
 VafQ==
X-Gm-Message-State: APuU4Z/aKYDXxuUA8Y1tOaxe2RqUROU1IH9vFTE1okggFqTiR8PUJlqr
 JF98JYMAJC4D8rw84DEP920SrZVRjBgQ/gKjQZcOIievKV8ScPQ4A6cFWPBtWlkd
X-Gm-Gg: AZFdTZdi8e3aG2+NW2coYK66hmYhs7zP8p/6GxWemWmytUHG1TjXuyx8H1A0+DLNNWk
 PTMFKHWuutoWK3yloy1Z8WfhZ/15HTNyo9yGmp7WF4eID6/N6Qpm++dAQFSVydUOjZn+Q4NeKVb
 fmkOZs/kORCIe5X/rfdZKTqpTWFdfxy4nXyJ48NSJGJb4cXIg2RDxgUJp1Ziaws4M0F9TnbHB/a
 0VLXGtpbsWOp8dx6f2repIMDR/u/YnTsvlemM2SKPrNuvU7hPLWfPD4+zKADKlv2CzLU1KRIvSa
 f84g92VR24+eqLm2q//Bb03p5V+KY54LuIF1XBZMbP0dUntRKhyU9Y0X9WAqrzzLR/aiVjW0hFM
 aMUUQbQsIUbdy4ARh/bUGsXHrQpHX4ox2RC200pkXs3knuTQq2CuqZHmXCafZq1G73ChA1a+eSz
 dYos4rftwZQRYWEtv2UWHV3BIhSfthG86OTLhE1XxhPg2Sdr+9pee8xQGRvwUbuEChR2glYNZR3
 ol6bDOCUUDtFgJQaKGI2ZNl6wpxkHvF/Gld9CHZ1RKI/8bIqIKOjhf4uw2GXPPsze7qVf/RDIi9
 0ydoHb8V0XprefRM9jgMRCkNZyCZoXWmgEcWvZboXWPaDe0c0rFdTXqro+qR/Kct4e6g4XZ7sAe
 ZrrrVdqJvhoq6Rrmo5KpWx0zibuPjmTo=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id
 98e67ed59e1d1-3b41c9080fdmr37587547a91.34.1796156535476; 
 Tue, 01 Dec 2026 12:22:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:11 +0000
Subject: [PATCH 2/8] hw/pci-host/gt64120: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-2-df08972f92c3@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
gt64120_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/gt64120.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/gt64120.c b/hw/pci-host/gt64120.c
index 566f928..e00d1ec 100644
--- a/hw/pci-host/gt64120.c
+++ b/hw/pci-host/gt64120.c
@@ -1034,9 +1034,9 @@ static const MemoryRegionOps gt64120_pci_data_ops = {
     },
 };
 
-static void gt64120_reset(DeviceState *dev)
+static void gt64120_reset_hold(Object *obj, ResetType type)
 {
-    GT64120State *s = GT64120_PCI_HOST_BRIDGE(dev);
+    GT64120State *s = GT64120_PCI_HOST_BRIDGE(obj);
 
     /* FIXME: Malta specific hw assumptions ahead */
 
@@ -1297,10 +1297,11 @@ static const Property gt64120_properties[] = {
 static void gt64120_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, gt64120_properties);
     dc->realize = gt64120_realize;
-    device_class_set_legacy_reset(dc, gt64120_reset);
+    rc->phases.hold = gt64120_reset_hold;
     dc->vmsd = &vmstate_gt64120;
 }
 

-- 
2.53.0


