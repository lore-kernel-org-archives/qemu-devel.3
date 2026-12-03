Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263A5606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7kzp8FJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMc-0003ox-Gh; Wed, 02 Dec 2026 19:07:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMM-0003lx-NV
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:42 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMJ-0006RF-91
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:38 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cded3aee68bso189236a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256453; x=1796861253; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8/UQ5uFLKOKyAkgi5LPDWDq6B9OJ7VtPQoYrQnZ3HFI=;
 b=A7kzp8FJE3DV5wMt3oZAJ0cmyPWw0FGLC3HUCEzzFk/tA70Xx6cwlO7MZPrj8wpuiP
 K3Axk7BDJ9cLNPrU3b4jKv+tvAM/5drOVMiHA7bjJLEKE9kOY0c7Y+5ePb6nmhmR2AAW
 K/7ns0D8H4BoAEDnoN8s4pIZy8Lp0Xk6HA4zZ4p/6Xlbd2Uw8gr854gcSiNt5VJMYTTq
 0FyytFab39puH6K0qr0TAMecugGHhyAwWAhvmQ2PFLO9qG/0+V+3Te+3ScB1JaAysPOc
 LvspZ7u6/yoCDqAw3KGYrILd+YCy2rmTaLLlbnGIu2d53mEp8V8p60W1rCyEibZlb+Ki
 Cc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256453; x=1796861253;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8/UQ5uFLKOKyAkgi5LPDWDq6B9OJ7VtPQoYrQnZ3HFI=;
 b=UmpDs8qIEjNVTIZUvcq/MikBAZYCo7fu4JKMnnTj0CZk/Wrl8OlWdnwE8BhNw/E6C4
 Qw3eRwuwOWLPy/aJZJoPkGLMXq5U8g+OLi+hYiROYpMYLP9H8E+Gz0H0eBy5evl2Kkd4
 9yqet41oDcvUQvgZp2g2LrGdzf3ISgr2CeUgX+LPszS1oRSzsqxz6ExJ9+ZeTx37XVIz
 7gaT7AhQZMuTc7Xc0cnqYHalaQRUrj+iE2qYwm9tbxLmtdb+uusKEb/OT22GdF6XY4up
 0HDvfzZ2Q+Ch6ib+KdYgdQDlPXc3yi/Qjdj0pes+tmndc9ziCIfEc1iUYvvSydMfU1BD
 je3g==
X-Gm-Message-State: APuU4Z8KUjmDhWFlNyr3Mf0d1ZA3MhiCoXJM5hfcKdBGOuIdFxQn/iYK
 fbWhRqFZGzDUZKm3qvmSB0ldS3XTryrur5xePNklNcUte39ig6RcNhqYl0NIT17m
X-Gm-Gg: AZFdTZe5aHR4MP3i5YQJrzR1RPDVJKqxRk4owh5jVhB2cUXmxd/VDxACUHUwK//NpWW
 6TXYvPzvot+0nfrd47PF23BmkrkUiRNmDt8NaIquLGI7vYmRlvjjJq5rHOGPgyqPw2IgyWNh35r
 uvNYuOk9He1feHNM7us5n4Tz9Wd1N4pWWZagzyMkCNbepB2eZKeJvxr/dMKFtpRPEFu/W7x5gfZ
 7uXCjV9Y3hQ/N/5LU32sx2ODRJU4sjqTbI3ubSlyH43AhFAKLcF37D/WYZUlFiRYqIesIG0DzwZ
 sG4aPehjUgd85YSCIwww9oe5h1Vt/B0DmKc3dLfcpYlpGPmUNNN766IBxBgWDqDIO4726HTsj4S
 ZsfAO5x+y5lbWrBL3XV/gH6FEDVjO79yPdZxboIflWfrHTYjn8yU5KZHhaG6Uj8fsK1N3qXkX4S
 zoACJ6BemxVvTeJxJBEPe+J26sNM6Nq2/hN54RPPtGzM0RaBVSZMhn/pBnyYjUUhWHCvyXvgfpx
 yu7dg5Tbfddmz6TFHDsBkgQul9lt4G8Tg1xp+KD+c7SJBsKv7+wk94dp71ySiDX5vA0m4j6sObH
 BOHULBagKkleqVUpDhsiLPHd4NSoSMsaGpa+pAr0kdPFldzCz/jX1mO1pVO/ViLVSxvzfezJTUr
 8fUF7Gmr7xOZB3XfMN0GuKUVqASFoJSOE8etGesOI1KcPT/WNynrYJA==
X-Received: by 2002:a17:90b:1c01:b0:3ac:b764:8521 with SMTP id
 98e67ed59e1d1-3b5cbcbe47amr286719a91.38.1796256453483; 
 Wed, 02 Dec 2026 16:07:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:25 +0000
Subject: [PATCH 14/17] hw/net/tulip: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-14-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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
tulip_qdev_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/tulip.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/tulip.c b/hw/net/tulip.c
index bc7b18ed36..ac2855ea4e 100644
--- a/hw/net/tulip.c
+++ b/hw/net/tulip.c
@@ -738,9 +738,9 @@ static void tulip_reset(TULIPState *s)
     s->csr[15] = 0x8ff00000;
 }
 
-static void tulip_qdev_reset(DeviceState *dev)
+static void tulip_qdev_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(dev);
+    PCIDevice *d = PCI_DEVICE(obj);
     TULIPState *s = TULIP(d);
 
     tulip_reset(s);
@@ -1014,6 +1014,7 @@ static const Property tulip_properties[] = {
 static void tulip_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_tulip_realize;
@@ -1025,7 +1026,7 @@ static void tulip_class_init(ObjectClass *klass, const void *data)
     k->class_id = PCI_CLASS_NETWORK_ETHERNET;
     dc->vmsd = &vmstate_pci_tulip;
     device_class_set_props(dc, tulip_properties);
-    device_class_set_legacy_reset(dc, tulip_qdev_reset);
+    rc->phases.hold = tulip_qdev_reset_hold;
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
 }
 

-- 
2.53.0


