Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AB2606A33A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfYitK3l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOZj-0005v2-Ny; Tue, 01 Dec 2026 09:11:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZU-0005sv-11
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:06 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZR-0000AR-V6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:03 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so7529014a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134260; x=1796739060; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4pN3u5x5VVrJ81Ucydol4WIUpmjAckgJLjIJCQijAyA=;
 b=qfYitK3lrg60ueP3ncbT9l5QSdD44U4XnA9maEK2RY9IsLe4rJ4+JqFj0gNz3QhW8E
 qqimEQKDGVMFKPNFxmc7VS1Ry/Yl/2c66bFeUhUK0bdLCOHDVDqz+QtglTpwCpuR3UlN
 kgj5C27JV78YgOBW4pPh5HoR+E0hYZ1HotvV8S9Tzeg0moqDDXYPe6CUucIu4WKerAIn
 3bUF96strr7rxpVEwhhIRuuYgWUt6UvEbupkkR4YjDuWbBmZeUf/mL5qLpsQJSIjnT4B
 uZdZtulxp4hnhyc6oXETLVIgj8e/qMxw+B17tJHVR9oi7+1f8rzYwmVHvGiun5pYzZes
 1+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134260; x=1796739060;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4pN3u5x5VVrJ81Ucydol4WIUpmjAckgJLjIJCQijAyA=;
 b=xJWUvOlSnAEvqUDbeHS8LnFRTxq+dRJ1kSzE5evQdl+UMokeKTGUXRVJHcSotH+Aps
 8yZBG0dDTrbG3yyHgdgdJHSl4rqbRtX/x2w1qQA1HLbPolVnZT6FG+76z67R7YKrKp17
 j2HjAWaRyROAIyie1PH1hatG8+I7RLo53rVdKFGce95BomHwazEJILRos37U3INXhqwh
 wpknxkYmjesv6TZnR4QEFFoY2NyEjifbPQlh2Zzw5eWOa8AJq6oz7SPj6sflF8z8JJtQ
 xZgR+Blsg229oXTSaPNFMY2m2WA09QXAJdXKz6BttxpHlK4+Sqer73DjQy8bILr3CxvH
 ObTw==
X-Gm-Message-State: APuU4Z8G/XoKwDH3r3p8/y3MyobfvKbdTjjGQY3P09j6EnTvaYMk/fTL
 xs/sqEi+kAj/58r5cBuBk44rCFu+fZLBmktclICAhiJ+ay6xRkyBLE9j
X-Gm-Gg: AZFdTZfMxAVy2CzN7b2nGJ0dS2y/D0TFppBmMIid+RSmhhNSjPqMmGLEFrhpMRW2/Ar
 3uSsgHxN7DuB8wuz6kb6dWN/sExTloY/G2025tlKY5XYp4EBGgv5ki+8c75b0LUUCk0mG7ADpZL
 3vP7GeqEehBztVuBl0TMGv1WLtne4bnJMCJOEcZSQOmXCcolIkrRnhNE5EUVDxKbP+eEJPmaE+P
 OSDvEbLwJrFKrafPi/wYfLEcADO9RWDbAnvPhaUCj/SXOLYQTTrJRE+ciZoMOhqCMcEqtbiaQxa
 uwtjNcF7iMJQBrQ7GezWzwbMG9q2LA/Kx209pr98F4qmmioeG16RdK0+W4qM2RhcPFkSA2NBK3J
 zG8J78r14S0JPzfaStmEEjwuIajCls08kAQge8lk7dh3ct6wJxQ++rHGQtZlxi3yCb2qmDSiv0N
 4+ulmcqs6hGQd9nPRFrB8pa/dcwWrTTBRBDljuuly0OdBuSj6BP1z25hmK+pGSGig/stvOtc75B
 kzssOn7xH7TeKWwubrgpHclk/oKisTo87HB6ea7oAndF8ts+adGXWmW4PIZ8CU/yIYMDHKcwd5H
 iidxnu03imVpZs7Tx3yLOlz5QK4K8XTOFBxGwgeLaiis6uHVZ024w96Nlj3IYlz8J4xQfTVFRxI
 5fDg48EN9Z8XYYkMboESS72fpc4FnIlE=
X-Received: by 2002:a17:90b:3d4d:b0:3ab:36c4:b502 with SMTP id
 98e67ed59e1d1-3b41c90329emr37927739a91.30.1796134260436; 
 Tue, 01 Dec 2026 06:11:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0a34asm57821578a91.3.2026.12.01.06.10.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:10:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 14:10:57 +0000
Subject: [PATCH v2 3/4] hw/isa/piix: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-isa-resettable-v2-3-9e16fad75111@gmail.com>
References: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
In-Reply-To: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Bernhard Beschow <shentey@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
piix_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/piix.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/isa/piix.c b/hw/isa/piix.c
index 31fa53e..1505ac8 100644
--- a/hw/isa/piix.c
+++ b/hw/isa/piix.c
@@ -131,9 +131,9 @@ static void piix_write_config(PCIDevice *dev, uint32_t address, uint32_t val,
     }
 }
 
-static void piix_reset(DeviceState *dev)
+static void piix_reset_hold(Object *obj, ResetType type)
 {
-    PIIXState *d = PIIX_PCI_DEVICE(dev);
+    PIIXState *d = PIIX_PCI_DEVICE(obj);
     uint8_t *pci_conf = d->dev.config;
 
     pci_conf[0x04] = 0x07; /* master, memory and I/O */
@@ -422,10 +422,11 @@ static void pci_piix_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     AcpiDevAmlIfClass *adevc = ACPI_DEV_AML_IF_CLASS(klass);
 
     k->config_write = piix_write_config;
-    device_class_set_legacy_reset(dc, piix_reset);
+    rc->phases.hold = piix_reset_hold;
     dc->desc        = "ISA bridge";
     dc->hotpluggable   = false;
     k->vendor_id    = PCI_VENDOR_ID_INTEL;

-- 
2.53.0


