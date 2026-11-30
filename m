Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EFF606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWFUsaTA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5Ma-0004Jb-Et; Mon, 30 Nov 2026 12:40:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lt-0003TT-Ae
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:46 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lq-0005q7-Nm
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:44 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0213202fdso55438775ad.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060381; x=1796665181; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3F9FRoo7AFZewZyWF22wrF1tVSyi4ks01tasJ7ejrg4=;
 b=sWFUsaTA4zLBdxZbL+A9a95d3Ys1mm39zl6rJJeSoXMRq2ZV46Fq4VsJkO56KMF2ey
 UAFiI1c/RSFG51gll0arMWiak7BS+LhHt5jpiZyYe+A/44Koql5eoCA9S0oULkYdZORh
 FRk4xuNc1VG8+nyA2a3JkdE04sNdVJPp1Bvnuq8YDwJYqQY6pfTuWiL1fnN1ISuTuUj2
 byqvuee+/bbUq10049+FJ15DV2HtGkbMZQOx+kYwR0uda7ZZgqbOmz8MaJwy6LtTU+MS
 hSou4Y/52vhzJnaT0qtqGa/T88hDoryx1mUd0NulD22+PYPuvarwfyBYYirn5fDOW3ZT
 BatA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060381; x=1796665181;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3F9FRoo7AFZewZyWF22wrF1tVSyi4ks01tasJ7ejrg4=;
 b=JEUcC6P3wpZgd6VJ4PDGZe/FdnWjgwsHT/ES1+F3ZpcCAuLpvxa1h+7/DfujIYEbCG
 bZj3t7BuY6RkKnHgjGmoiyjdPccUTb4gzm9it8f6nZlqJDGF7DteqkesxJJvxAdpjZaJ
 pROK2IgoSboGuDFWWneJj6lzjA60+DPZtPaWXSOhTJOQtMj5oe8+urLowpB4qQn7UTY3
 tGHa6W+d3QC2PPivlOeC/zEoBl4tUjRqIYl/55DFvywvnReg3mLsGEnOyCZiQkWzD9tS
 UuX1+c0QLyTIOwTbeDSNyxojgfG2KUD2RQhIwryK/j8kXJ79CXdXovpuuP6RihO8HtOX
 As7Q==
X-Gm-Message-State: APuU4Z9bhPliw71LzS7Hbo8UO7VsjvAlLZEcnrROkZ3yDNXHAMHYl78d
 L7Bz8AjSbiD9rqOkFNvECAEC5x7iuX4cs9SnecmBjvYroFLuWgpXnBUmmMWX8ubo
X-Gm-Gg: AZFdTZcxllBmvYskd45tw3O+3Ydsg47VUUMWdkrWuInvAq9ydN7F+nFLoGjFdSpJhlj
 sAEJOioeHKtb8fTe7C1LW+6EmJqyh6h+loILfMjZGZN1wwaRXEb8DjWXDdWimtAW8s3FIVq3qSW
 MNbH55lwczkoIeaKYnujqortVCSbm2bfjMXeRVcjEjaw6AZHobFEhlPP3TY8D0xBzSWUCimEjk0
 QFEC7iIDNqTtLjGFS8fOUfePffipuxWU1E53kRWnbGgl5IaeKzEBizeyrXwyUcutAsnJGn/4O1K
 8CNSXpjwu9uVwyh2FvyziepepdwbYrgb45X2IAFFJSVpya7DNr2/dBMGm2eg9S2ZaL0B3XyyM0s
 Ek75jFTJlG2YcxfdQdL1TldLOTFAapttU824+SdxvOBcFoydZQjzXxixeI6ajgrpB9zjJ+7EuWR
 kpa22DbEPEznad8uMCjf5mLd9cfFoaNbqhtNvj3AQso7kVfEnx2SG+P0hZRtzTIYjQDS+kzArC+
 sghIEdUoFdQtMGJ10rTbfozfJ3rwBa4AFz6XC8zS1d0aLbL+FpLRLT7Q/DtndDx0stBbbjdcKlL
 f6o+tE2B65vgSAGRwDHSH0eAsBGPfEWEpZrjVtwGeEiTYG3YiECozCoUoTBuFbKCakaEL3KTWWl
 DoS83fvEdiFkAyi4PImsr/yXrG+6DlLU=
X-Received: by 2002:a17:90b:50:b0:3b0:b35e:b373 with SMTP id
 98e67ed59e1d1-3b41c7c2378mr34456097a91.4.1796060381089; 
 Mon, 30 Nov 2026 09:39:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:55 +0000
Subject: [PATCH 8/9] hw/ide/sii3112: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-8-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
sii3112_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/sii3112.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/ide/sii3112.c b/hw/ide/sii3112.c
index 03313eb..2e5a9d1 100644
--- a/hw/ide/sii3112.c
+++ b/hw/ide/sii3112.c
@@ -236,9 +236,9 @@ static void sii3112_set_irq(void *opaque, int channel, int level)
     sii3112_update_irq(s);
 }
 
-static void sii3112_reset(DeviceState *dev)
+static void sii3112_reset_hold(Object *obj, ResetType type)
 {
-    SiI3112PCIState *s = SII3112_PCI(dev);
+    SiI3112PCIState *s = SII3112_PCI(obj);
     int i;
 
     for (i = 0; i < 2; i++) {
@@ -300,7 +300,7 @@ static void sii3112_pci_class_init(ObjectClass *klass, const void *data)
     pd->class_id = PCI_CLASS_STORAGE_RAID;
     pd->revision = 1;
     pd->realize = sii3112_pci_realize;
-    device_class_set_legacy_reset(dc, sii3112_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = sii3112_reset_hold;
     dc->desc = "SiI3112A SATA controller";
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 }

-- 
2.53.0


