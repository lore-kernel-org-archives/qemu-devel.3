Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA958606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 08:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7qE74fT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXaRS-00014e-SR; Sun, 29 Nov 2026 03:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXaRO-00014A-Ea
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 03:39:23 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXaRM-00060q-V8
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 03:39:22 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so51000785ad.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 00:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795941559; x=1796546359; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6s8vkzlAT94NWW+dQrHqgv3b83RJMAy/cebOlzzpkSE=;
 b=K7qE74fTUH5NrrTH0Yl3QK4K5AYxIy+aq/CiyHPG6PB/8ufneL3d7jj8vVWkEZ06ZT
 +UlJykNawcthQldiNQWDlsCXaGj5nQzuC2MK8dW7hI1YJgYFRMeFuxLcTNvBPu0FS7du
 Na56hWqCfuRCE1llZeXgTrfdpWUp4AkTo9JhPjhxbV949IoL21AYwLN5Z4frJOa7ketk
 GMHEnUw8rDbQpeKEpUydyxxIRE0eFHJm70fdHMTtR+JfkBfd448XgbRYP4sKKC/F62z7
 anAT6BomALlAi+cLKC1a+u1WNXfjNLjjiDg/bPhkU/k/qLvGgx+OQj85yv3md1rQjYmt
 teXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795941559; x=1796546359;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6s8vkzlAT94NWW+dQrHqgv3b83RJMAy/cebOlzzpkSE=;
 b=lDVYedPGOGB5LHjbTP7/+6Bu3KnjtNfHbDajovUJKmZ91F3tncW+mQzVmd6psCgV4k
 djjV816yy0NQLCcG6NNW2wZ3XUyJVZWTUkpomzixd4tLgo744kpFr94bD2NLjguCY4vp
 8yw1OqRIVKGZPrBqZJujluTPOB4qo/RUfloKIJkYqRK8u7GBXPu6c7NR6IefHY8qNb2/
 5mA1q031+6L4RWavtbbeNBKpkP/J7meFOe7p8QYJ2AZqt+qaoInn944eWlp16jhQs0yh
 meJOxpL/dm6+UHQPnAbVMANpXYWn8BSqCzcn5ZhkqTOSZbddbSCAtS57pPKl/hwVOZew
 E5HQ==
X-Gm-Message-State: APuU4Z/ZcP+dNi70L8MWVuUoJzePifZcDXo3nfTsEK+ioDRmDm/n4HKK
 YGEe0KPeUaj85UgsXaU29IOZmDsmjY76OOJoAJLBDqH+sCjySnU7XWZb
X-Gm-Gg: AZFdTZcNXdJ239ElGgIJazFE9bRZBTO1IHykEwhc8JmT6tZG3+UURk3U+QIxn+TInMV
 hNacp9CrDpAgSiqQydAcD6PSuPRh+zG+w1xUGaHMgEZpA/Up36ZX0xu3fdiRaotXZMK9xsISXGw
 tfk8ZD2G4Os71XugCECgGfcTUt4tNK7aO50nZ4USpkJ9UAnT+wgZocagoyCivJ2sB72x5YztF8c
 BIvvbLwXTiTK+vyh9sTYzpS7iAx4vG3112VvsDftZbHxHK+PTNMk3IL1CEXdI7u/NRMXgZnmCYZ
 x1mfd35EnZhsyZ7HPaxi8m2tltPpzbkV2o2QMbrJ9EgrJYWjas5umt7gNToFdRwZiHG590W3WrW
 RXJ8oJ4zDXJCsMHTnGwMSy5meunoZZsIt4bhrVrlXGVr+L0Be92wOf0bMzlExLB/V4I5JyI82O+
 HPP6hL+9vRwZEn0tCzf7DTZF9hDt/Mce7xX1j5OIDhIwxRv9I0VwK/LoPvCOHmLU3neu9GtWAUQ
 Xir+2CZ4YKwsJPIPJQVvH5M7nnT+t0x8GAmd6lnY+3PFclUVRTaEwhCyd8ghfeoJCCKUv7mM1xL
 7SNBTqLRJQE0b+iR+CXnCMKbVFlwEpoJMWMPHoy24VAqb7GkTXe5TZY3o6mi6MyGbySmiFYxcfF
 T03BSdhI+sJyJWqrJW5V9BVYo36O+Pw0=
X-Received: by 2002:a17:903:2283:b0:2e2:f2f9:b1ef with SMTP id
 d9443c01a7336-2f03f1b9a56mr328339705ad.39.1795941559207; 
 Sun, 29 Nov 2026 00:39:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f04913a77csm139361625ad.34.2026.11.29.00.39.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 00:39:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Sun, 29 Nov 2026 08:39:16 +0000
Subject: [PATCH] hw/i386/xen/xen_platform: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMBCE4Vcpe3bBRBTqq4iHNJ3oSk3LbiqF0
 ndvVJjLd5h/JYMKjK7NSoqPmIy5wh0ais+QH2Dpq8kf/cU53/KCzNMQShr1zQpDKaEbwC1cqjt
 Ff05U35MiyfIr3+5/29y9EMs3R9u2A6qcSQR7AAAA
X-Change-ID: 20261129-xen-platform-resettable-9e1fe1f3c25f
To: qemu-devel@nongnu.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, 
 Anthony PERARD <anthony@xenproject.org>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 xen-devel@lists.xenproject.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x636.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/xen/xen_platform.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/xen/xen_platform.c b/hw/i386/xen/xen_platform.c
index ec0084d..dd0ddc9 100644
--- a/hw/i386/xen/xen_platform.c
+++ b/hw/i386/xen/xen_platform.c
@@ -574,9 +574,9 @@ static void xen_platform_realize(PCIDevice *dev, Error **errp)
     platform_fixed_ioport_init(d);
 }
 
-static void platform_reset(DeviceState *dev)
+static void platform_reset_hold(Object *obj, ResetType type)
 {
-    PCIXenPlatformState *s = XEN_PLATFORM(dev);
+    PCIXenPlatformState *s = XEN_PLATFORM(obj);
 
     platform_fixed_ioport_reset(s);
 }
@@ -585,6 +585,7 @@ static void xen_platform_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = xen_platform_realize;
     k->vendor_id = PCI_VENDOR_ID_XEN;
@@ -595,7 +596,7 @@ static void xen_platform_class_init(ObjectClass *klass, const void *data)
     k->revision = 1;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     dc->desc = "XEN platform pci device";
-    device_class_set_legacy_reset(dc, platform_reset);
+    rc->phases.hold = platform_reset_hold;
     dc->vmsd = &vmstate_xen_platform;
 }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-xen-platform-resettable-9e1fe1f3c25f

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


