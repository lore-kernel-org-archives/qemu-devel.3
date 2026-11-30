Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF90606A689
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSeVj+Eu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY53z-00014Y-91; Mon, 30 Nov 2026 12:21:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53v-00012N-Up
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:12 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53u-0003gU-Bt
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:11 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cdadf7e248aso4820909a12.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796059269; x=1796664069; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vHriUkNEm3foRrfhsXcJmlgi6UOBc0xwsdY4MJvv5NA=;
 b=nSeVj+Eu72hvUAHdt1N7f5XcyA6Pa4UQFcdIPseXywOJzNFPD5Cn32YK9JQDXVEErc
 Au3jxE95QGmHT12L2hk7Zk8yE9Srro+1wVhGOyFugakhMrPlv2Tk4YZfXo7sRmh831Fb
 BrntqsIFCysftuERefENXr/x52JPOeLh4FrHL/dpZ93tSoT/noJrg8t13kOT/wowBwOr
 en1GVfP7Yi7IqhDkSrSL4OJOUnjJnbI6xW78Qxad8q3ZbOQZpPX+EXBxR3BNzyvZLPdV
 BA/AzPd39I+ar9cw+JefsqNHIUJIzye63yvxwrlOGH1/UJd866KU+VD7tRe1vEqUQb0c
 RePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059269; x=1796664069;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vHriUkNEm3foRrfhsXcJmlgi6UOBc0xwsdY4MJvv5NA=;
 b=L/zwEYzsJoHYn9p76xJrULacPQGWnN/2mLJXGYN4vplN6UkI7VI8ALJMJH4NRphFxT
 4z22y3QnSPlWQqX5m3RuHyLNVeETFTzl5zpujkVtqna38q6kajNHI5ZQjsMCtBTEqJPA
 zF89cX0+Lh09HQv6tegnaKl7mUeNgTosBsOUAEI5Rvelk/Xh+21i2WdkpNk9mGMM48i/
 3hZSgF4atLteC0FWFIsdtfxSyrkeUazUoFRyWgtGVWOUdoqACQyfnhUOMmzhK39qG36T
 NwXB11RZ9I5wtaAC7MPm/M7sx5D4oYFtJXTa6SACEbs+WBYwOxNIMPxRBwpuisJ4gW2K
 7yqQ==
X-Gm-Message-State: APuU4Z9tD1WqJxhieGULoeIDNOtPZpmSy0qRLHrgmNl10OEyGvmVa5ub
 fRjgnRcHsRDqH7jZTWXSGYWybmlrp57vVTvj1uCX75RHY8V3rlilcpZE
X-Gm-Gg: AZFdTZeN6Yag477sjgP668cQqH/iYL22TTNoHMgeG1fxJzzeaFA8oiQNTum9ZiEg81q
 uMC/9Fb24tFqe5i9J5ORCzLSKm7qQ4JExtwLLQV1alXFLoEvnXsZslG6Tlp6gIOL0bHOflQ8jFv
 mrbgFU29XJ4xgMvOxxUr/1CEHIwQjRCEH8+Ir3oK5r1Og+pU+F4a/Yk9isvX0pL1hHbANSV3tMM
 gnhul3NWU7YV+xD2vmOdZlocDMooMjxJ41/i1bWVnzxf6UbhfU7j0o2Z7K7F9o1Sbli+xyAnupF
 fYFOWFLeSxDk2yQHjTc22grceycgw3PTF5Db0KBbcY6qWGTlKPzXBV1dqpzCjg8eSDMAT6gSXBM
 ur9UwatpQK/kPYvR49U9bHa4Q3wkygB4QffyoTch0KWlvgpbhWZxWLL3x9N5G4tQBMQeLlcSZus
 kysHo9567yxrT6sJIuSdSZVS98MU6Wq/fpDQEEXD7ThOEBpX/FzwObd2TjQqAblzhkE1X1JD8wu
 q++UulilfS4jir8/lwTmgRy4cVBROBIuHf7ca4kYufpWGPqaJCOCTU046WDA9uBdcxTy2aQQkRs
 0lPQc7g7QwquPjsNAOudGFtyTVxt5V9gWaGp2G77PCKOnVIX72kWqWnW54579NeW4zFWJU20AdD
 b+fy6uR85BqH99VWX0By0W5t/zmGHa+Q=
X-Received: by 2002:a17:90b:4ec4:b0:3ac:7116:434a with SMTP id
 98e67ed59e1d1-3b41c900858mr31237853a91.15.1796059268809; 
 Mon, 30 Nov 2026 09:21:08 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde7f91c6f5sm15559594a12.27.2026.11.30.09.21.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:21:08 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:20:57 +0000
Subject: [PATCH 3/4] hw/isa/piix: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-isa-resettable-v1-3-7ce9b1065b7d@gmail.com>
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
In-Reply-To: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x531.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/piix.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/isa/piix.c b/hw/isa/piix.c
index 31fa53e..81ce5da 100644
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
@@ -425,7 +425,7 @@ static void pci_piix_class_init(ObjectClass *klass, const void *data)
     AcpiDevAmlIfClass *adevc = ACPI_DEV_AML_IF_CLASS(klass);
 
     k->config_write = piix_write_config;
-    device_class_set_legacy_reset(dc, piix_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = piix_reset_hold;
     dc->desc        = "ISA bridge";
     dc->hotpluggable   = false;
     k->vendor_id    = PCI_VENDOR_ID_INTEL;

-- 
2.53.0


