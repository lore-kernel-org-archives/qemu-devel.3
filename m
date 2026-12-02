Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C8A606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BABZFaFf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5x-0001hr-Hc; Wed, 02 Dec 2026 15:38:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5B-0000os-1b
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:42 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr54-0003iy-MQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8a9f9473029so10076827b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243846; x=1796848646; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TKq/H27u+mX9i/FwjDmfJWsod3nYhZvkn3n6psArAf4=;
 b=BABZFaFfqNserPdrNc+CTpBdtM5eKqezQGhM9ARIWzJrefQQMHf2bmyMef1L1ykxyq
 J7ljA+7iFr2nCd6ZxIofYSowes6hlZ7H1SQAOgDdkkY0TEJE9jfGdGPEfcaBgsrUv/bi
 SdbHnvGxAi7W6M+48964C8IXaE3oh/bK6ub/d/dhOjYNuuL5v7lB4MquTAI8A7Z7yP18
 qZ2mdUL3tm3Biz+toi0n4AIDvurubEje3UJ3mhtvCJKW0/TWFI59QGiENx38Smqbf8u+
 5PaRHzH0rF1sXQonJIQMrGZpTkzvwqKCrKekCet69fojSvfAPyUepWQnFvNUKB1UqF91
 jz2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243846; x=1796848646;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TKq/H27u+mX9i/FwjDmfJWsod3nYhZvkn3n6psArAf4=;
 b=eMqxR8EiOl2ivFAs0icjPBHcIPkQoCjchxyYwARtBPPn75Vn+0x2eax6jIRdKDOS3V
 UuwfcC9L8Si04lSMB47zFj/6z5oD1rpIUwG9EjqQgGTx6V1UrlxouonYSsUo6VNvWX59
 enGOKDjHuMymDHm+U9ROdSULaB/daTt5Qtf46MQ7Zo1sjHamAfUqMzdvUTJgVrZBeh+H
 Ia8vrneIlZ56v8Ymb6tDOtYSF5dKuYLIRmwu3WeSIGiugJuR4NyNN8SQms7AzFd00+0P
 S0uTaf50EUBGFDEQrKJ+5hgYDOcg9cFxy+jzQq98o39875aYmyTYRI29ZXYJBFyhnJS+
 KjPQ==
X-Gm-Message-State: APuU4Z8nLlwvzEH9tszDCfiPltuQH6LXZM3HraLWTxcSp7cKN2fXE2SC
 PX0jNKK0+kIYbampTDM60rtUu+A36la/2aK+xVS0i09+Qx53t6hxSbuG
X-Gm-Gg: AZFdTZdq6N/ZUi1Ko0B6rU9MD+VverhbYbq0vUCcKJhCBREn+hE13NdVVgPc54zWvj6
 qeJpkLksRuIXvCrQ4Ozkc4JrIg5CRAT47rD27PfLTkpMk0ikyu6b32mWmyKeZ6ctRHKQB/jXMko
 EAOb6vVIqPXNMI1klEKyoDwnG1VKOzC7rh+1nTxTICf4TQv4/72k96+IrOLKYaSfsL4HPjD0kNs
 MKuLe2uqsdessJSgTUMReN2GFsYkx9y2a6nxten7opI1uzM1zcYN2BcQoQ1PIhqu4vVO0JfJ3n5
 nHJ+D/DhkKhFNcsA1GgpbS7bguTRiAYDG4Un0H8j2gh3J4vhEste38J17ymmB6uchnbYD9OtgK9
 OJ84COi9DjqsM6+luy5rV7P2MXDkdHKXzZ/NgpherVYD3P1rK79/vlXUXbKS+dWgYz03rn3KVHt
 blLeOO0RLV0acP9Vvg1u7s9y7lki0XVax9rPFSbi1cu6Co2SrupYRAWLv/kWndcLITU6nQVlsba
 RIo/UmSraFe24khUGDhP8BMvIHDlQcZwinebL1lH7/gxz+CnS3cudaFDiaJ8ygSveOpM2DJ8Qun
 1lzAGFQ99blqijKwr0I+Ya3l6PXje/xIW0y+/MvvYKO8npt7bI2uzV4hL9PVb56NK+TO1zB8IkW
 vP/Njay8h788Tuxp3raUwUfz3DbNZcKCj
X-Received: by 2002:a05:6a00:f06:b0:88c:e59e:e168 with SMTP id
 d2e1a72fcca58-8c87d519a88mr44618625b3a.52.1796243846404; 
 Wed, 02 Dec 2026 12:37:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:18 +0000
Subject: [PATCH 13/15] hw/display/vga-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-13-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
pci_secondary_vga_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/vga-pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/vga-pci.c b/hw/display/vga-pci.c
index 8559d7aa8f..ef86af9450 100644
--- a/hw/display/vga-pci.c
+++ b/hw/display/vga-pci.c
@@ -324,9 +324,9 @@ static void pci_secondary_vga_init(Object *obj)
                              vga_get_big_endian_fb, vga_set_big_endian_fb);
 }
 
-static void pci_secondary_vga_reset(DeviceState *dev)
+static void pci_secondary_vga_reset_hold(Object *obj, ResetType type)
 {
-    PCIVGAState *d = PCI_VGA(PCI_DEVICE(dev));
+    PCIVGAState *d = PCI_VGA(obj);
     vga_common_reset(&d->vga);
 }
 
@@ -394,13 +394,14 @@ static void vga_class_init(ObjectClass *klass, const void *data)
 static void secondary_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_secondary_vga_realize;
     k->exit = pci_secondary_vga_exit;
     k->class_id = PCI_CLASS_DISPLAY_OTHER;
     device_class_set_props(dc, secondary_pci_properties);
-    device_class_set_legacy_reset(dc, pci_secondary_vga_reset);
+    rc->phases.hold = pci_secondary_vga_reset_hold;
 }
 
 static const TypeInfo vga_info = {

-- 
2.53.0


