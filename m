Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84A8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLTUJvH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUOp-0008Bs-Ju; Tue, 01 Dec 2026 15:24:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN9-0006xk-ML
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:43 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN3-0008O1-KR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:41 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so4283755a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156541; x=1796761341; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OSkObb1TL7kCrY84TL3bwYmd0ahXBRixF142bI6vLHk=;
 b=EGLTUJvH6cBTF+rB2jTDwQnYZz4v26C8TtK0un8gjvchA16+CTEO3Jtcs14FDSOyjj
 bBiYKaFUhshz+Wu68764vXXAGjfadofv0GFQATlew9Q9kABpRNhWOk/XUp77r8qgXy3o
 vQ+iL3Nw1roPo8fmaQqmhAYgFq2XRlwZBrhKEf7YO/u0TdX2Z1rwUgrhuGOP+u3JxXrs
 4a2naKWGmQYsy26u6La48YFdZTN79uhcTLhiGmjxGlfAeDvfPXbNL4Z5SytRCyX1jkoy
 UIHb3oXXuKUd4ITgbcsde5a8dQNxaoP7Bnc7RZX8BUD8Qg2lvR0estB3w4qbgZrCQAaI
 R9fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156541; x=1796761341;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OSkObb1TL7kCrY84TL3bwYmd0ahXBRixF142bI6vLHk=;
 b=BKhKsPjGS5N3BQNb8rDhGOY2u1WB3IPyfsUoCfDnyHvf6H1B0Wj6PoBnOQ3lGl2MhQ
 1+LBEVv9MJipBJuOFLLRf3De9BDnGcnGcnbIBNthOKC4w48e0Ai7RTsHXiBr3CJs7MWM
 wIsCtqYVLgKPdSFy2IoUlZx+Pn8ed6eQB8UZ+y0AcwdcohUqO6FiAmappmzofMwpYPuy
 oz+sIp4OIUhwmD1xHGdc1DcQYU/rHq3WRyZcSBOfRI+DjJcgG/28PHJwxtPSHAvlMN3h
 y4ZrhmZHf4t8SOrcZIRSuX3ORBC5ROSA5qHSctJaQXP8x/voawryUXUVWzyEFM8osAok
 LCnA==
X-Gm-Message-State: APuU4Z80L5jBsBc2dCB84iFFP08g6y6O/q2lI/fKo7ywgNUJFZ+LkM2V
 uYFjb8vV9Uvx2vrzv+ZwkTOfh7u77V6e7JNPuGpsGponmpbzmF5pLB7p
X-Gm-Gg: AZFdTZeEuO7w1yl5TXLV6TbxLmGi3BrQAuzy0NRxyfUAyRo3UgVvFF8dBJ/Z0dBUCyK
 Yu6rMG75t5Citw2IOQ/dsg9PbPgZ/k4c/o+h3v6U5ufmdavW9Zq/k3eGP3WwjscOrjP4dWWxsH1
 /CrsQdG/xm3KnTLNmyqu62KEogcR1XPbcZGOFMfCA/69+wKDlgcXwp1IAqgiDwqJh0s6HYJx8Rc
 pwvzjqR7IhaFjQsHaOFtqmvtiAH6V6xRTHDRvt3abkE8gm0NEK15O1n59/8cIMvzdNBY0fUhgwo
 +2V0NHTCzBP//dI9+NPDFXJjsqhZKUWLe7cAWacWB823GsgpQ+hK36LEuPtCgD/C6bwTaMMnME1
 0KRSqIDx0LO0ceOUyaHRSW3SGrg+eRv1uigR8OHCXYFCw84gGqaQza2UhQpjW3Sa3NQutsvvOkn
 dTutjvavrkfvCcJOCt8+6L4AUKd6xcsv9ABZRVr3M/6SGicvS7YNuuSRmDvchmZ86L4Es/zEUPI
 G/yR0T6ktIjGuV8LD5IqNhUQQkHgZXL6UZ32af1Pk2BLdmDAfNW4T9u/qjIx1hgDUHG2ImBWplH
 WxZN5OT60hAkdJw5KShmVyZCFmnlLjOfJF5KEa49O4Tx0ngqNLtN26SRHpes2fy4NSnwx0nBuKB
 maUEfSQK7J1Ew+TqL32g4ie7TiQbbRI0grb8JqU/M91xEIWCVEuDN
X-Received: by 2002:a17:90a:d2c7:b0:3b3:fe22:273d with SMTP id
 98e67ed59e1d1-3b41c95b0cdmr35818804a91.41.1796156541467; 
 Tue, 01 Dec 2026 12:22:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:15 +0000
Subject: [PATCH 6/8] hw/pci-host/q35: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-6-df08972f92c3@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
mch_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/q35.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/q35.c b/hw/pci-host/q35.c
index b50006a..bfed10d 100644
--- a/hw/pci-host/q35.c
+++ b/hw/pci-host/q35.c
@@ -550,9 +550,9 @@ static const VMStateDescription vmstate_mch = {
     }
 };
 
-static void mch_reset(DeviceState *qdev)
+static void mch_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(qdev);
+    PCIDevice *d = PCI_DEVICE(obj);
     MCHPCIState *mch = MCH_PCI_DEVICE(d);
 
     pci_set_quad(d->config + MCH_HOST_BRIDGE_PCIEXBAR,
@@ -692,10 +692,11 @@ static void mch_class_init(ObjectClass *klass, const void *data)
 {
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = mch_realize;
     k->config_write = mch_write_config;
-    device_class_set_legacy_reset(dc, mch_reset);
+    rc->phases.hold = mch_reset_hold;
     device_class_set_props(dc, mch_props);
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
     dc->desc = "Host bridge";

-- 
2.53.0


