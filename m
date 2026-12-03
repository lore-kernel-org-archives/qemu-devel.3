Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80241606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZJcUri9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMc-0003oz-Lt; Wed, 02 Dec 2026 19:07:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMJ-0003lV-Gn
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:37 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMF-000680-Mc
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:32 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so5605959b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256450; x=1796861250; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g0uac9BeNjmUx6YrMxIsAtdl+OCB+3wQzBlxvf34gAM=;
 b=0ZJcUri9hNoDrK7lJKVJ2Dwm00ZFk+F5IbXXAN4CTk1iauuI5RayH+4IimAYQ+DYoj
 W5PTaDJHH1kyjXZj43B+kzx+PSzhXGqoISuGEkwMaEYcKe2EJ6eEz0imd/yTEgr4zZ7v
 B5cesp8d0ud1YxDAOoFOU5SQIJvJJHT/Da/9IpUkKyI4rWAz2uf5B9ROBSUPYiQoEUxe
 aZB9Fz+Qfq9wS045jMN5pSpc5BVnS6fKvr7RyhxxqcYDqgiiaR/eg92cEJMYjTBwTSVY
 s+YUD8xOhJk7ti/buV3UTGhbiAWIKFgJjrYktPqCtqJtE3vTmn1w3bHlH0nhyueuYQ1O
 WAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256450; x=1796861250;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g0uac9BeNjmUx6YrMxIsAtdl+OCB+3wQzBlxvf34gAM=;
 b=z9FYD4g1IsIt1cf1b4rLmIWlNnWuTtisVp5Y4vFodw/POKUau7gSfW0CGBfc53hCPE
 +QKZk4vK6rzNyZfKCrxbCZQV5vSIjEDBzUyxZBAbJw18nR2XP8k52iSxnmwyB2BalpyG
 VMAM9g7c5J5BFqzK+SxA/VVzbfAOpipuF3/qOsJb69tN8xe+YUx2iq+/GSqeYcTlcbl6
 wCc2m94z0CjbOHXrRjCG6qZBc35FErkjJ/VwTzPeiOEPcuYSPi+qwY9uPPBLvkRBWgJZ
 fqGmRBjFOCQMce/WcUID/TnkaaInCHAvFFPLDdPjU93rObtH4LvZbk1x5V9qN544L5Lp
 WsVw==
X-Gm-Message-State: APuU4Z+bH4zx7ZOKlHbEtbyTVlJ5/ejMPXqU1U1jnUXlpUqp74KdusS2
 ro4l607EEqQodZYJ6X2PCNx36YsCw3TmT8lSzQomw4oChIsJl8MOKJgpBqboEgLp
X-Gm-Gg: AZFdTZc7tcS7TbbvHINaSGN+MxX4IrxIyU/NgIGwU652mmkERz7lRu/RoiDI3yrnD2f
 hpgImclsvEwrrSG/20xVb8Qxhu1OpUQk2mCnHEguPJ6BDaHwR8cMYDVAvI+AD6hRGDprwawjJPh
 QdZC7ObgoaoaqV3nO/sUHdPAooh+9EkvmoDMLI+eocZrP6fW5lo2utNTB4usEyhAnqf9XoHKhUl
 UlnBVxWxLUwIfC8HjAhfLnPd4uNSNoZSASaa+b6ZJbXcxLXdA6oWRizKpYCPz00nYT3EUrpzZce
 erMyaAHaacuAung0qqLJCpxkISpZ2gryLn9rlpPnHO6+zRsonJL/+B2RLKyOWkFQyNuMqlHOCEj
 5Wdc4oYynGrHrqEQ5oo/+Yd3YHr6KCBuYZvjub16uWXFdRC7e8xEuQ7R0s1HF7ZmOWIh5x4Fg9F
 hDFUraw/K5DfkEVrfVphu64wqSzlDK03BUAr6LcwgHfI4o4Uk1gKxY9U9XT/4CGBG6c1YU+loXj
 LcOWIyX5ouy99tT7GrLPRw4NxyCN/g8a9aSzKZZqkIq1r2BRFiIiTz+G2vtM5x106q3o3bK08/T
 4mIBsoNhO4BAUPSEpFyYWFfCsL0S5FpqLKSTSbxBCsbm/5j/+0UYJfUafQWcxb8XXHnzs1H1QS+
 66w2T3Hn3NTYhDJ7zadga9gxlN6MbD3U=
X-Received: by 2002:a05:6a21:7a8e:b0:3e1:c805:45c7 with SMTP id
 adf61e73a8af0-4014c7587e4mr44086637637.29.1796256450319; 
 Wed, 02 Dec 2026 16:07:30 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:21 +0000
Subject: [PATCH 10/17] hw/net/pcnet-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-10-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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
pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/pcnet-pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/pcnet-pci.c b/hw/net/pcnet-pci.c
index bef608959a..084afa915e 100644
--- a/hw/net/pcnet-pci.c
+++ b/hw/net/pcnet-pci.c
@@ -235,9 +235,9 @@ static void pci_pcnet_realize(PCIDevice *pci_dev, Error **errp)
     pcnet_common_init(DEVICE(pci_dev), s, &net_pci_pcnet_info);
 }
 
-static void pci_reset(DeviceState *dev)
+static void pci_reset_hold(Object *obj, ResetType type)
 {
-    PCIPCNetState *d = PCI_PCNET(dev);
+    PCIPCNetState *d = PCI_PCNET(obj);
 
     pcnet_h_reset(&d->state);
 }
@@ -259,6 +259,7 @@ static const Property pcnet_properties[] = {
 static void pcnet_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_pcnet_realize;
@@ -268,7 +269,7 @@ static void pcnet_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_AMD_LANCE;
     k->revision = 0x10;
     k->class_id = PCI_CLASS_NETWORK_ETHERNET;
-    device_class_set_legacy_reset(dc, pci_reset);
+    rc->phases.hold = pci_reset_hold;
     dc->vmsd = &vmstate_pci_pcnet;
     device_class_set_props(dc, pcnet_properties);
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);

-- 
2.53.0


