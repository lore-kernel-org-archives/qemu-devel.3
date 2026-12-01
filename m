Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E408606A687
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKrZvYhO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQhd-0004AA-59; Tue, 01 Dec 2026 11:27:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQhb-00048u-IT
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:27:35 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQhZ-0001mx-NR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:27:35 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so2318388b3a.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796142442; x=1796747242; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Sfvdj51Q3kii6qTmG1fmbDfYGaUz0sGAxSxnhTht9Mg=;
 b=UKrZvYhO6AvHfpasisUtTddf87+OXckkxOKBwp3JtMZkt2bS3QRCRMgOXc+Vn7c6SI
 IRXxykbwMZ4t1ooQ6Et6drdTi/n7camk3WX6W8gvf4iG+NTmclutIocEZ2nmtmdidwAl
 ZEXXBOxJfAwA0hnU7qzAK2u0bRFambA8tnGFVsu9t/Zh5IJzWF+T/zTJExZNDNXU5kWN
 E6eM8uyU2VFyYM30X3Vci8xC9xa0mrxpCwYylzjUowGKdgEtDvFCD8H9+Vq2X//zrus6
 PwaYKnn0Ppcn2oRA4XFDAekEIdBENzDNEgJcnTbSUvwciQKDD+2B0nlHubUhieFiO+TV
 NIpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796142442; x=1796747242;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Sfvdj51Q3kii6qTmG1fmbDfYGaUz0sGAxSxnhTht9Mg=;
 b=Hq1RpfSvLZ8VCpDVaaC1BRSxqLxyvUMFvrOFUcv91g2yOrVq/wEzk25Rze8T6rhFq7
 u9xiV6/LtQz/zVor42lMobXyE90IFY4+bDDTPaeot6zagt3VOsq0Y05QaObopsJyNL4j
 y0jGA68Z0tQ3m4mzoSu1TkPZ4dEZuLgxQIqJ6goqOsBPTcZy1dxGYoudb7aq5BUhdyps
 +G3SGEo3GNiSJN0Y6o9rJ7ZDZUeXH4npFJLsV+BzBV7uzR5GJUHo/3vG/B1DSh18N3KN
 g4s5YH2XlvnkgbYZaCl5rpm22uzkjwh7Y3F2R5jPxwbn2G34G/qyurFE00Hy3lTRK23T
 J5OQ==
X-Gm-Message-State: APuU4Z9ng6K263UmkH16ShD33QJd1hP2P5i8yy1n4AxcCizGy3n6V3z2
 WhX7RL4TXTBIOl01hwJjXofBDBnobquRF8OYiv+fIAYAUAWBA+EH1Zr5
X-Gm-Gg: AZFdTZctEXOCBe3btPTL6RX5T9qFb+hSTeo+by9cF1PN8odM6wdgv/XJzsF9cj0VnYP
 VaYVGgBgnIFkhW7ISKLBOkcJivZ5e9XG6PA3d+1VzCtzVaZUN6XLqpKgmPJGQQfRN5+LKyqudUx
 U56JGwgQ0/KgNtYi+xrAnPbK7X9gej47PsbNUW6ifyl0bceNfco0EcXoxoAyac8X5A4YzN3YXY4
 x+RZk1IQBx7MORwjOjcBomKyfRrAZUe4bsqtIk+kcIjk08n2zfQwehqXro6/xfG9i+Ks5IRfwUM
 AoD22Mw3s/x7+RSGDALBTaX1YC/wEF/WQwwvDCnjUJ0lk5WLv7j3SVPvWvQ4XvB2yLXURxpkW+a
 EMoeGGZbi7NQWoVJusCIZwZhmTQuqu50kReCDck93LiiyVVRCBzyCtvAhLDpjjHRJL4GMvisEaF
 dBUv1rlDFSwz4Q33uiDUaXv0krZ9F91LVMfZxFR3E5uJjMYVH75gqbfriTnpOCKAghlHJ5EUz7F
 Vwf0njzEcH/YNDtv+O44nQEmAKOweA+G7QJ5VQpMv/yzMN46DttPJLI9U2SWIRXq8UdpgQjSo+c
 msDDuXo0FPpe/0DQ0Kzs2zfxZCXszzBIiDW+soh42IqWZbuM7wJaVQ19WqAv7/H3OlrpC76ABSM
 j4vzt0GxeYxv0lsUpWdNFbQ61/gNf32s=
X-Received: by 2002:a05:6a00:4505:b0:89f:28c3:aab0 with SMTP id
 d2e1a72fcca58-8c87ce346d1mr36682376b3a.40.1796142441777; 
 Tue, 01 Dec 2026 08:27:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87077944bsm20480104b3a.2.2026.12.01.08.27.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:27:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 16:27:20 +0000
Subject: [PATCH] hw/remote/proxy: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-remote-proxy-resettable-v1-1-168352bb73af@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw7CMAxF0a1UHhOpDojfVlAHSfoAI2gqO6Ciq
 nsnwPAM7p3JoAKjYzOT4iUmeajgVUPpGoYLnPTV5Fu/Zd+yUzxygRs1T+8KQykh3uFiOvCu369
 D4A3VelScZfqdT93f9ow3pPLd0bJ8ACxRhLd7AAAA
X-Change-ID: 20261201-remote-proxy-resettable-bc917d83aa14
To: qemu-devel@nongnu.org
Cc: Elena Ufimtseva <elena.ufimtseva@oracle.com>, 
 Jagannathan Raman <jag.raman@oracle.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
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
proxy_device_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/remote/proxy.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/remote/proxy.c b/hw/remote/proxy.c
index e915665..fee2ebe 100644
--- a/hw/remote/proxy.c
+++ b/hw/remote/proxy.c
@@ -24,7 +24,7 @@
 #include "system/kvm.h"
 
 static void probe_pci_info(PCIDevice *dev, Error **errp);
-static void proxy_device_reset(DeviceState *dev);
+static void proxy_device_reset_hold(Object *obj, ResetType type);
 
 static void proxy_intx_update(PCIDevice *pci_dev)
 {
@@ -214,13 +214,14 @@ static void pci_proxy_dev_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = pci_proxy_dev_realize;
     k->exit = pci_proxy_dev_exit;
     k->config_read = pci_proxy_read_config;
     k->config_write = pci_proxy_write_config;
 
-    device_class_set_legacy_reset(dc, proxy_device_reset);
+    rc->phases.hold = proxy_device_reset_hold;
 
     device_class_set_props(dc, proxy_properties);
 }
@@ -379,9 +380,9 @@ static void probe_pci_info(PCIDevice *dev, Error **errp)
     }
 }
 
-static void proxy_device_reset(DeviceState *dev)
+static void proxy_device_reset_hold(Object *obj, ResetType type)
 {
-    PCIProxyDev *pdev = PCI_PROXY_DEV(dev);
+    PCIProxyDev *pdev = PCI_PROXY_DEV(obj);
     MPQemuMsg msg = { 0 };
     Error *local_err = NULL;
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-remote-proxy-resettable-bc917d83aa14

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


