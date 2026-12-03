Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38591606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6sqg/7g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzZX-0007Z0-Qu; Thu, 03 Dec 2026 00:41:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZP-0007YB-16
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:27 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZN-0002qW-7J
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:26 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso4249595ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796276484; x=1796881284; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lZJrP+wCNLHyJbZGKR0ceKF4x8HqWA9NifiFQYHz620=;
 b=F6sqg/7g1a+HlMh55euoxXRD5oms+M2B7hslxhRrN6ypGb5yqvz6CUsX7Vx0kr45ir
 kyAWltmPabLC4JsKVkMOVG20UL/DSbyC6mslOdDcWiJpo29Xhjt0NlSP0hvEddUX16bT
 dIl1mW0F6xUqpdR4nivpGdeILOiUzAwEQIsuOUqc5bL9msSoHDq3zLsawAZPprtWomna
 hkV933CmlekFx0C+Ss7h/5u7OoA+Ij7SB3rvQuHppZzl7QH5wtNeL3zp02wVk9I6dieN
 2vZZU0b+gdMjVpC3awcMY3t2FQUQLvrSHww5hcEN0a+hGsosHXHIzPA7J69ZYvpoxNfL
 O+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796276484; x=1796881284;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lZJrP+wCNLHyJbZGKR0ceKF4x8HqWA9NifiFQYHz620=;
 b=PCi7ko2KBr6Jjan2PjA1wsvMnSOnb74M3kdpbeYmF4vTeYFw5phXIUu8hsTfLRdN+Z
 /PYVAGq00A+i9W6F7zUtNRLbislzVkjCHT6n3roVbO55WOQNpr7yKEfNY8HM/JXukmH7
 rclxkHAHLwkXuCS1gM7HGocXfZZignZsyLE4S/zA6G3Wq3jENhrd3qf+xzVsrOAIRBsJ
 BwxdKcyOPstrRdOxHV+1WD5ns2fCFLaPl+QX6sXLwXfI05L1ptwXE9igKaDve8OWAF3T
 3EPPI/7VAjBof6Vs3YI8Tmu4eVHtXm+fze8uI7f/8dO1rpevX4MrXUL8aaXsiG7mjlLw
 BGnQ==
X-Gm-Message-State: APuU4Z9haH6Cl6HHvqHWX6RyO+OXj9AYOGoqAmY0cSEx1aKtdhmVrWDX
 arms5S0FS+cHkrLz1U/1YBFQIpiMNybsSp4h3oKyc8E39XSI0bEWOE+l
X-Gm-Gg: AZFdTZea22Tld/DC6UyqwYeNLOKouWaXpkiwM3oP5ZnBu9iEOCaTY47ifSMjWb0Vlqd
 dxGhf5nSaAsu0iXy+aw71PbEa3CzftNi2mc3DYM5mAjI+gyTJtNvIOOtOCaWkQ7sRCcfj8DYuG2
 P+PpKZQ9b4Gp0oQSrKi7T9ytoaJWvjwNCcyq9wXjRPFQyHKQ6PQJAcnTlenUU+c3cQSM9RpdVYs
 67UHae/vL5eXOJeJTbtsEWZfupk/jILPL6D0Fo36Bvzo5u04CQOsiT9Uu7UMsjSYOTd5hjVHNsx
 YROyLPJMKBqAeOPiP9YBR7TsbMebTHm0+0hK0QR3h5dUzXTMXTAmhm/gUzUAr+4kTCpo9ga5IR4
 joLfROAQlorDV9VTtde0djlNWdV4Uf14eTk3Po6dpTdD90LiVENdg8TZu3GlK+gJ+OtHV8kH/ds
 rBRsBXz2/+glIFkvk5Xk5fW51ijuyt+AZfu7maJH3RHS5UTEiUn8YOUKnyrr9FBnMZ/PtlBe+mf
 8IVBhpJl/oSGhECiX+r+D6A99u9fDkEnuuwWl+e6zWcPLuqiSGzqlPLobZf0nUfwkt0nuOkHpXY
 96vayx2SWlYNB0swHEXYbKrgEYZ0SVh0hhAsLavrP/6FPwt7oXU7eIm+SyATU9Vi0s4XSJtmjf+
 4jsLdXha99d7QJCZZTNrNaubQ8++GYy8=
X-Received: by 2002:a17:903:2acc:b0:2ed:fb0:bfd6 with SMTP id
 d9443c01a7336-2f19713288fmr7859145ad.11.1796276483774; 
 Wed, 02 Dec 2026 21:41:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84294sm210659785ad.9.2026.12.02.21.41.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:41:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:41:19 +0000
Subject: [PATCH 1/3] hw/intc/apic_common: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-x86-v1-1-96c6f6b3e4a3@gmail.com>
References: <20261203-reset-intc-x86-v1-0-96c6f6b3e4a3@gmail.com>
In-Reply-To: <20261203-reset-intc-x86-v1-0-96c6f6b3e4a3@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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

Convert apic_common from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/apic_common.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/apic_common.c b/hw/intc/apic_common.c
index eab75dd169..1c27b514dd 100644
--- a/hw/intc/apic_common.c
+++ b/hw/intc/apic_common.c
@@ -230,9 +230,9 @@ void apic_designate_bsp(APICCommonState *s, bool bsp)
     }
 }
 
-static void apic_reset_common(DeviceState *dev)
+static void apic_hold_reset(Object *obj, ResetType type)
 {
-    APICCommonState *s = APIC_COMMON(dev);
+    APICCommonState *s = APIC_COMMON(obj);
     APICCommonClass *info = APIC_COMMON_GET_CLASS(s);
     uint32_t bsp;
 
@@ -451,8 +451,9 @@ static void apic_common_initfn(Object *obj)
 static void apic_common_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, apic_reset_common);
+    rc->phases.hold = apic_hold_reset;
     device_class_set_props(dc, apic_properties_common);
     dc->realize = apic_common_realize;
     dc->unrealize = apic_common_unrealize;

-- 
2.53.0


