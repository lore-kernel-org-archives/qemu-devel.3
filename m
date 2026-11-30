Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58F9606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuDHnzDL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7aX-0002Yu-6z; Mon, 30 Nov 2026 15:03:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aU-0002WG-J1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:58 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aS-0004tF-VU
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:58 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f02ee04378so85284835ad.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068976; x=1796673776; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9dBUleMJNWDJ9mv5A7Scm8kdivepdeEm+kjbETaTIAI=;
 b=KuDHnzDLhDDTjeRvGYWjmL2He6e/jXTSCgwKPU2QK6FlvCAvytK29DXBou46bg/ZhP
 jCGfxAO13uwVR08WIZzneXF6b8v06B5zmLSZnAdB7muMf/FhFWpoZOZIUz9dgERNyVVt
 t1m1FRiLfKzJYI2YBpNRoC8CcCd/kaNvBIHC41yWI1H0mbCoWis3sM63px2rRLJKrgW6
 G/SfOlKcf29CXI1q59NP3u5zVJgPdqrTPeqx5Nxs51toFpcYIrsQ+slRIv+oJDy3BAsj
 iXM/LsxrWaXuYYEXygkhqDOQOIRys00wQp3rtwQXJDk+hrI1VF5mvIPkJuUPy+CiTbky
 mpxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068976; x=1796673776;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9dBUleMJNWDJ9mv5A7Scm8kdivepdeEm+kjbETaTIAI=;
 b=kqQ2d+aMlzDfr/Du6VhwWKJV60dGYYcsElFkTpSGzM51ELtcQu3FrZGMpnSK7sl/lc
 T/kLn+TK1y1cguDKgb7B34mhRGKDVyTkgZdkeOaBiqBEtM366Qa7kBrloouKivqOXcag
 DvgdiEWfgHl+s9yMpgPIPotT5LwIFXtqinRIod9by09gkEn74hPlP6acFXTXtFPS4uqQ
 i/PSH8ZQLD1H2khiNF0/9RX6y66c32UPJ590snsINMw9ezYQSeaP6GSbtY3MkBP071G2
 CDIiQVxPBALn+9/VN8j3FooG/ljTb1CmoEzJzuAQlv/NORoqSN1ngnpjTYc0RF321rvA
 CbjQ==
X-Gm-Message-State: APuU4Z/9PXRN6aPHDpCJFqxLVEogeqs1gf269JfX52FGSMDWMr4jKnhe
 M2/faO/zmxtO8jGfW/+ozflzAUyP8tq5OIH7aN3PmW956oQvXY0cjJdV
X-Gm-Gg: AZFdTZd42IcYQQZkuR2ikLDz9DSMaEWqg3dEs+AsRfCb1Oi1VJBmg1g8nF1L2YE9ARW
 oexL5Icl6CSGzevx5og1GlDOlxfYc0tmnW3fY8XOBk/YmtY8YvOqzCpkBVdGdhfeTxCO0W/bxSi
 4iM7j5+crDbA9TXUjJpbJr2ugdSFSCwUJqYwsnzmkPbqw9AlM8VpgutC+cJDSY8BvX6c10NBi/h
 bK4rWwejBYzx7RZ8hIveIdCWw9ZyUicBrb7cmVdIFxI11am5ZgzhzwY+CWnarhI5Stl5eiYcnQH
 FBsREmJ4vdRXDJSUT/7nEo+E+xjSJ4J/lnwuv0eCrr5WrUrxhyeDPwqNAzB2v0sWhJ38EI6pvj/
 TbQJ9tNCgu6J6IAljCewkFrcUoZI0+0w5SRbAiMv2NpqV868zOfHXkOyh5WX95nIZn2SiOcdgBl
 nIp2+Mb8Cd+8TGeEgv4xRH5PjIftDkZ/Jp+gixHTpCawNoETHdRoWeRhuWlwHEnI8zlbrUvJhdE
 74W0N44lUL/fozKSfFZLwUP7eAHUTQaREVeVUXsfURElbuzkewqPZ3iWrZQmFpg4MVR6FU15Ipb
 hkZ5n05SBVSER820uk/TsOkTQjBQ5jCCgAFTLdztS9ClbtWan3KnbVzg0ULg8a3cqswEkzKpzJ+
 zVD8UJ2xZl88MuS1gwkmjybLs5tgYwSsKIsuVAKhgK0f8GhjTSCR+
X-Received: by 2002:a17:903:32cc:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f03f1cf4b6mr393636915ad.21.1796068975575; 
 Mon, 30 Nov 2026 12:02:55 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:45 +0000
Subject: [PATCH 03/11] hw/usb/hcd-ehci-sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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
usb_ehci_sysbus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ehci-sysbus.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-ehci-sysbus.c b/hw/usb/hcd-ehci-sysbus.c
index 7f7c7f8..1288bbd 100644
--- a/hw/usb/hcd-ehci-sysbus.c
+++ b/hw/usb/hcd-ehci-sysbus.c
@@ -46,10 +46,9 @@ static void usb_ehci_sysbus_realize(DeviceState *dev, Error **errp)
     sysbus_init_irq(d, &s->irq);
 }
 
-static void usb_ehci_sysbus_reset(DeviceState *dev)
+static void usb_ehci_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    SysBusDevice *d = SYS_BUS_DEVICE(dev);
-    EHCISysBusState *i = SYS_BUS_EHCI(d);
+    EHCISysBusState *i = SYS_BUS_EHCI(obj);
     EHCIState *s = &i->ehci;
 
     ehci_reset(s);
@@ -84,6 +83,7 @@ static void ehci_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SysBusEHCIClass *sec = SYS_BUS_EHCI_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     sec->portscbase = 0x44;
     sec->portnr = EHCI_PORTS;
@@ -91,7 +91,7 @@ static void ehci_sysbus_class_init(ObjectClass *klass, const void *data)
     dc->realize = usb_ehci_sysbus_realize;
     dc->vmsd = &vmstate_ehci_sysbus;
     device_class_set_props(dc, ehci_sysbus_properties);
-    device_class_set_legacy_reset(dc, usb_ehci_sysbus_reset);
+    rc->phases.hold = usb_ehci_sysbus_reset_hold;
     set_bit(DEVICE_CATEGORY_USB, dc->categories);
 }
 

-- 
2.53.0


