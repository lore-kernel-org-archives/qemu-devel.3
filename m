Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CE9606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvk0LqkZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5r-0001MP-Is; Wed, 02 Dec 2026 15:38:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr55-0000mJ-5D
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4z-0003gq-1q
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:33 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so101653b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243840; x=1796848640; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tG7xST+pyAngyqn8j8o2rOzKzWCt1211InrU7mYI1sE=;
 b=Nvk0LqkZzmuSPHCLynPRrp86EmRCkc0t1ghnDk9F39t6o2TebFen0i3HtbA2uKkj/K
 JTj0I/PhjuUU6N1F3W7Bl3rgXc2byk951fS14mun1CTusIvLORaQPkqx/A95w/y2pa9p
 Nd2q7ARPgTSEeDudm1KMSYr6KBLU8e18dE11L6Pam38lvoI6SHVtfoSUnKKvdBPZulc2
 HiCfXL2edDJkeLdv1JViO5jkXl7xEEXHSTe4B1zpcvo2nnXScSC98X/riGIsCMa6tq/6
 t9dR+Vb4w7y2hnYDId/iV6nNsM+OAZN5Sc0FNZhaGXr3Uf/Gtii6y7gylrtvC2eH3Gr/
 5DYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243840; x=1796848640;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tG7xST+pyAngyqn8j8o2rOzKzWCt1211InrU7mYI1sE=;
 b=WZNpVgZS0VkGu3CDqU1mIeqTiSP5fANWwHSHyIrBueSCAor8PXz9Hsj4Zqhi5b2hPD
 xVic1zXyIwENYgyIurrEAdx4c9scW1nk8UOXisCsN40kHivv8WmE6GXNlghV1ayFTCL/
 sV3+hDpiCxqGhp6kEu3j3CtpJmMaPPQu7fe3oO71CPDUA6vJZH87wr7TYe1IqGYFNtHF
 XSTZId727wjmFXmzmjfPngH/Oz8rDq4zenCmOOrkWAsPzcAQINdrRJozEc9OcmCy2EaP
 vLeyRkdGz5R9Vcx6FHN3S2Pcn3KaFtbV6yJ+xT6gEx674LRc7AV7Y0hYGUp3rqG0snVc
 Pbew==
X-Gm-Message-State: APuU4Z/WefhsAoQ7/NlkOYt84barWj0PxyTSRVfRsBIFxv1MRS8W6B39
 uWp/E1UmAE45IPAnEISAOnMWQbUCLDAJKAx9ARi7n3/WWhTRbG9XU/L6
X-Gm-Gg: AZFdTZecb5RuOS1tU9H0Z2kjrDritR3aNRTV2uI+6BF4qdINqIB/9X4oJASvpxwgvnO
 uZewBwQuYkkhWC4PMKnSzifw8XbLzS9RpdunICC6FFCHHBKO3MoLh8q8auwyXhR8hVOc1ShUPGK
 Z7ZUOZzaKV7qL9KjpAwnainlZ96vvD8ICLQ+WkKhhnlmxf9PsjQLFwugSfbaXyuA00i//GfWl/+
 IQOHCAsasRO83t/tBMD6AvdBuyupUavq5SEepq3WDCDEL1C8iXWA5jIk2D6nRewsCfLHFONDPLp
 Im7xtjBjc0jkR5+IpHFGKZY8EOczAzz1fflb+9Ena9TtEIuS58NlJD0dlugOrGqx84WUC0VcmLu
 rfQ26cRrXdlMYZfQy3zxmuVa/A4QB3DUg7RoaDigfiYSD5dv3dT3f4q81Fk/epopWRdtbIniLPc
 LS+gt/4m+RNvl4f9pl9aA3Wufls8Si8xmra3ik3k17wgl2FPe8jlv4UYXoqzcjowVtKlaiBn2CS
 K89Z0aBCtAsEP8y+ogDg10L4+T+GtI50/DocfgYy4foKUdjhXl8YoWvftCv/CxMcC3pTAHoYEl3
 cqTNmZPUvoPZNAV+DbbRL25OFfih7DtBlozo8IinyBt8P7N7kwGGtP+3K9hjK/BGJ0VboZauQD1
 FBDrkmauZafkC5XtOUMFOw5/lUs2jmdQ=
X-Received: by 2002:a05:6a00:94fb:b0:8b6:4eec:f50d with SMTP id
 d2e1a72fcca58-8c87b8da3f2mr38842689b3a.12.1796243840163; 
 Wed, 02 Dec 2026 12:37:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:13 +0000
Subject: [PATCH 08/15] hw/display/qxl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-8-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
qxl_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/qxl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/qxl.c b/hw/display/qxl.c
index d5f9771f5a..21eecfcbe9 100644
--- a/hw/display/qxl.c
+++ b/hw/display/qxl.c
@@ -1258,9 +1258,9 @@ static void qxl_hard_reset(PCIQXLDevice *d, int loadvm)
     }
 }
 
-static void qxl_reset_handler(DeviceState *dev)
+static void qxl_reset_hold(Object *obj, ResetType type)
 {
-    PCIQXLDevice *d = PCI_QXL(PCI_DEVICE(dev));
+    PCIQXLDevice *d = PCI_QXL(obj);
 
     qxl_hard_reset(d, 0);
 }
@@ -2612,13 +2612,14 @@ static void qxl_exit(PCIDevice *dev)
 static void qxl_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->vendor_id = REDHAT_PCI_VENDOR_ID;
     k->device_id = QXL_DEVICE_ID_STABLE;
     k->exit = qxl_exit;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
-    device_class_set_legacy_reset(dc, qxl_reset_handler);
+    rc->phases.hold = qxl_reset_hold;
     dc->vmsd = &qxl_vmstate;
     device_class_set_props(dc, qxl_properties);
 }

-- 
2.53.0


