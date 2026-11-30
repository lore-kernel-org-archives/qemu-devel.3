Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C3C606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyef0/U9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5MU-000479-Nf; Mon, 30 Nov 2026 12:40:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lu-0003UI-BC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:46 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Ls-0005qb-2b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:46 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ccca948203aso7271189a12.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060382; x=1796665182; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yEA/YUO6hJmSxO1QyqJyCyjIoUAaOhYDOsSSRYh3oYU=;
 b=lyef0/U9yRSKvtteXklG01jWawJSdVUZ85JQCbF4bWpMFKnR7oBTp86KVBBuXIfJ0A
 gYry883kMTZtxhtGkbY2kY77j5F30h4mn0wMoQXXVqKJIzFuaiJ5ABVX+i7CRngebBxf
 flviZ52BQq+BmCg2kVgGpluH6Ft+hwFEpj9Iq9dPKfhyaDhDbXBKdjlaUUpRB3wNgO18
 WfccYqj+FfrgcsUTMuV/JioBH/6gq2A3pdynrzeQna5i/GXi7CVwQfFOh7x1LVae1BkY
 yG+To03tHRvuo5S+L1K9WlNu3aB3owVyTKpoHc+visyqWDFpdLXD2uThTEjdqorhxvWe
 dtuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060382; x=1796665182;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yEA/YUO6hJmSxO1QyqJyCyjIoUAaOhYDOsSSRYh3oYU=;
 b=ejEsfquVFhnGmJmTT76W/bso0s43v03TSjBKPMhmqUAE5jypvxUfIqsAwiT/kNF5eE
 6HdUhiXa4VzNcezDvberWZTtrK2Z4Wajw9UBIgjMOZ0vrxwbljxCtBbA5LvIbxGfEWVu
 1upJQbDMz00sm/2Msrb9CAf9bndBMNeVCSd9o5Gm/iFEeBO34j7qdqkPQz4V2ZOhxkS7
 BYQF+PSBmnd9+KAOBY0E3ALEu/VElPxtDGlOtSXOODuCIVhnE/6l4HunyrOwIVqu08MB
 dp0spHmN4EvaDNfj0PDrgQeDG/y8U/9TCvXKTroucDgJx63ejlupqTepwQFMSiHuD55p
 l2rw==
X-Gm-Message-State: APuU4Z/JwgYSizo0FuY+l7/OprRTbjRUPZCZXUCKLeQqelwU9OZDZ1Yn
 nTjQE9W8jzFQJ3ityTFmd2qS1TxH0MTMCqpyDlNPprBJKxtEXOO/yR3rkbQD1G0N
X-Gm-Gg: AZFdTZeSd+geHxFqaWiWLPlvRv5ct+ixM6svTJ9fTxiOp1oUyJX0alb1CTbEg2fGbYR
 gG4Cg5VhhxKO/x1v+Wm1eV25D87biudULmfaQKPTOHR+J8kCygSMeSqcksPOOb5ahuA+PCrS/hF
 mk6UhrOO1RYKE3d4MU7j45t9P5BtqPZb9k2NCrBlhdupE1CLX9gElTXYrElWueVvf+yuH0XxFCv
 pukYHrNcA2/3GZjdMH2rRdJNRV0QvjhRSwzHhPXBaQ7k0xvCWi+W+rYWgtaxlMtELD+GiTvvs60
 cozxz6T2N+AEb2DRdEI1mtT6UeeLiyoI2mFxvovENqXYkVEDt+OV8ubNZFFld8MxSLmTds5L1st
 Rz8kAN+/o424sAXUp2GG+BntSrs5bd84A2u3PEibbK3xkS3sPZ3/JK2uXHMqjxowwxZG24+8qYo
 1ga+t2Xr3vjlINEVWYfwbpIJena4NNtNse83EmjQ/Jcc9UIHuY3qA8M4Y+rOBwvTcsKNuQIpzAs
 rpm8vR4Fhdhu2ev0UiEfnNLYlcjFPTmQd6kiXIJQa5zEzcNOtYMGcU5TlwGoDYR9DS3lK17GFCK
 9QO0Ih4pQDQIIDYN9R0RXc/6V2j5ReNvislReO6uC5T/l1VpFdHUFgZuuk1UFixjH+5/E/EzwBu
 vxd8rPoX3vkKiIGcF+vTWsAdEIaH4MEo=
X-Received: by 2002:a17:90b:3d92:b0:3b3:a74d:f848 with SMTP id
 98e67ed59e1d1-3b41c8e1711mr27542921a91.15.1796060382006; 
 Mon, 30 Nov 2026 09:39:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:56 +0000
Subject: [PATCH 9/9] hw/ide/via: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-9-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
via_ide_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/via.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/ide/via.c b/hw/ide/via.c
index 6c0610f..2b2cfbd 100644
--- a/hw/ide/via.c
+++ b/hw/ide/via.c
@@ -119,10 +119,10 @@ static void via_ide_set_irq(void *opaque, int n, int level)
     qemu_set_irq(s->isa_irq[n], level);
 }
 
-static void via_ide_reset(DeviceState *dev)
+static void via_ide_reset_hold(Object *obj, ResetType type)
 {
-    PCIIDEState *d = PCI_IDE(dev);
-    PCIDevice *pd = PCI_DEVICE(dev);
+    PCIIDEState *d = PCI_IDE(obj);
+    PCIDevice *pd = PCI_DEVICE(obj);
     uint8_t *pci_conf = pd->config;
     int i;
 
@@ -250,7 +250,7 @@ static void via_ide_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, via_ide_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = via_ide_reset_hold;
     dc->vmsd = &vmstate_ide_pci;
     /* Reason: only works as function of VIA southbridge */
     dc->user_creatable = false;

-- 
2.53.0


