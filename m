Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCE6606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqJBwauL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr69-0002AV-JM; Wed, 02 Dec 2026 15:38:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5B-0000ou-1k
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:42 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr54-0003jJ-NE
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:39 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so8017047b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243847; x=1796848647; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L4PM5Q2K0cmevWKz/HmJjZfkCVClucW3W3WenkRwYO8=;
 b=LqJBwauLKiwL2VfjFMCCKO+TlF/dS1kmGICnoTIQ1R8K2PiWuzm38IZ7WF1ER86RtM
 425IBIKV1gp4BLKaeT280Y0oaiM/xyUW5lj7lATLfa5IgRIgJj0fZZ3SlyEGKTHuKS17
 nmOYXvcGXZijdHGr4iKt+FkKc0LoUlMpB7/4rU1SfjCu+LNZdYI4j2V8E1Q2jmlDxlvx
 2LUwZMaIQP0weuspW/Wrwps5A+8CG6uIARRLFUKD9yFgYrAPM/09LwX01WOKHmk4VVHH
 Ktgbd0Iqb5RpYSXLthL0Da0g1ih/4LSQU2Ay+AH+o80Dfeeb6CN9kC/PzJ2QqvcI2PE4
 ihDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243847; x=1796848647;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L4PM5Q2K0cmevWKz/HmJjZfkCVClucW3W3WenkRwYO8=;
 b=2JDj+sZrUsjNZhsHJ/V9+bbOfze3yc53vsKzwUo+QG7ncVh1C15xRbhBO5T+5OaXMM
 dglMPXhUEpMMEonnhGC8960hOEkjx5QYNc+y+0CTNgB8HAAefH+9QuZIf5iidasqrhZr
 tRuGKc3QU+lqmau8n2B0tdnafxoJObpBD8WJFrQpGsAee4McDAVLVjYmDk1oZE4Z5wx6
 eHTC7JQoY2SlXVnSbTTjBrffdHBxY3IZCb6iPXCijjoJ2nN8vS27o3dBvla+lroEmBdM
 6pgvlaos3qUks3YUa+oVyDILOpQoOhTEASt75cxJkQzipZU1c3k3aU1QMjsrxM3sQorV
 qORQ==
X-Gm-Message-State: APuU4Z98lgfz9LWjOF/XGQMR8paTHsC9+tRuUMAjuIHtOD/87Toav0Bj
 ohSN8C9HqtSckuP1m9Vrno1KWZoaPsC8MohvosVvINnlOS2NrPlh66z/
X-Gm-Gg: AZFdTZdHn0ZTlIe/BxlykYRG79EOjxqPkYnYUTAJLJNhzAm/wTh38+JNwGtuwIc1pq7
 nWnmpJiNn2ensRB0OW/dzN8IuWSzHMoYJMfVXByxvMCTGwCeb8TRuNH0uYaEEPmeRyoUUjU8pXy
 jQJqkyjNke8EtE0iGeQWrrzJBmDwBJg1T7l8yqxJkiINyoYo54zgp6lD51OiLMK3Sg+Neaz2e2W
 9k2e+xkT86jwAdCXJaFr96R6sxeqk4AE/j+dK3RWMy2mwiaVf4Scp/7NZ0z8cdTwnFbHDLe10kz
 4N7aR9rOa+5mTldrlZ33EmYJp5ccDNw4s4+W/av8stPEJGQ+vSsEHPjH+6oh+Hzq19WP5vUkKHU
 gnMdu1Ozj86MhXEY4fWevuTGnJsJKQtRXAYHfDFRTLkzjfayEVYSpjuS1u+kYk6rXn+9eqdEbJc
 aOpOC5yV9TO/Pen/B71ShT9FtyCfeg8SoU0yrN4mYm4jBgPxDDGtJTsGmhmto3vxTnlxnVdgLOO
 BG7Oo6xq92TqdgZ9T7aN74uPQqNlXsbsS4azwGiRD3YlEEkoGm5XjPN6hu4Qo0ocAZ9Zo/wjq1s
 Esu4jsfvsZ95RBWkczlIXIl5entME9NbmT9KGt+3II+xsWkoUTfq1UMyg00iX2zzrsYYbNi9K5T
 1ljEDjqBUfxzfftpLdiPnkryKn1HNLWk=
X-Received: by 2002:a05:6a00:f86:b0:8b5:a10a:a3d8 with SMTP id
 d2e1a72fcca58-8c87d0254d5mr42287418b3a.53.1796243847588; 
 Wed, 02 Dec 2026 12:37:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:19 +0000
Subject: [PATCH 14/15] hw/display/vmware_vga: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-14-5a38ea0f926c@gmail.com>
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
vmsvga_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/vmware_vga.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/vmware_vga.c b/hw/display/vmware_vga.c
index 8db29eb7a8..48f5a08840 100644
--- a/hw/display/vmware_vga.c
+++ b/hw/display/vmware_vga.c
@@ -1171,9 +1171,9 @@ static bool vmsvga_update_display(void *opaque)
     return true;
 }
 
-static void vmsvga_reset(DeviceState *dev)
+static void vmsvga_reset_hold(Object *obj, ResetType type)
 {
-    struct pci_vmsvga_state_s *pci = VMWARE_SVGA(dev);
+    struct pci_vmsvga_state_s *pci = VMWARE_SVGA(obj);
     struct vmsvga_state_s *s = &pci->chip;
 
     s->index = 0;
@@ -1360,6 +1360,7 @@ static const Property vga_vmware_properties[] = {
 static void vmsvga_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_vmsvga_realize;
@@ -1369,7 +1370,7 @@ static void vmsvga_class_init(ObjectClass *klass, const void *data)
     k->class_id = PCI_CLASS_DISPLAY_VGA;
     k->subsystem_vendor_id = PCI_VENDOR_ID_VMWARE;
     k->subsystem_id = SVGA_PCI_DEVICE_ID;
-    device_class_set_legacy_reset(dc, vmsvga_reset);
+    rc->phases.hold = vmsvga_reset_hold;
     dc->vmsd = &vmstate_vmware_vga;
     device_class_set_props(dc, vga_vmware_properties);
     dc->hotpluggable = false;

-- 
2.53.0


