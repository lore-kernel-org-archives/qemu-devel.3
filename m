Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9132C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYONB7gK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzZc-0007Zx-8m; Thu, 03 Dec 2026 00:41:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZR-0007YQ-L0
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:29 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZP-000339-Pq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:29 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so38622235ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796276486; x=1796881286; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2UWJHWkuMZq2zXjxMK2hDAcpnmZNqpuNr+nrCsDqRAo=;
 b=bYONB7gKoI6qTFXxN13960msC4dxWPxO2clsZLh5w6AuxAlYvmh4ethRm1wJlL/psa
 1IiyeeAMoc4USx/b4w0Pev754vYcoQWYacJJvnKytBafjYaWHpSgNrgNAgIqiMKSC6zd
 0GnQk9gGgWjXe/ROzKwLH/s1SR43qwYkd2YienKho++QEAvl4KRIne0ehzHq/MyC8l6A
 XV1R2TdSckzpa7V/O5XmDNjc8i0ZX4pKF7vI82ngFDDELOzRJhXKhqZoizddI//xWF3I
 hhYen5bL05rEaXJ1vaEdzc72U2iBUlk2rWDmKx9Zlp0QWj9SFxuQJgJyWj9b9HNBLV3l
 eMSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796276486; x=1796881286;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2UWJHWkuMZq2zXjxMK2hDAcpnmZNqpuNr+nrCsDqRAo=;
 b=xDvHBjD3CY7MwMfzEmGec17eBT32EjHWLM1BT/UIV6dGMBh8VLH+Afs+y50AO49Mrm
 sxbBk3nZ+eNU+KE8QqLXiC1obEcJ+tQBRi8/K+/yH3mqtARXEM3rdqLa6Q9nkj+ixw1G
 ibC7nYb294X8SgSjBNxi5JIHyAtDhUe/5Jds5AtHWlabyo/kiWztcIynwxOQe/nqS9dQ
 JckAldPkfp5YVid41hD8llctgGB17VenG5CzNcPkScYSqblTwvqA/wPUW0D/b6LDQnq4
 cTAPxlLcajkjZq+DlAaEevkfPJBX8Y3kvHnQ0LtztEUKTjHm3SwKYPO3YlEcG3fGa/4T
 M42A==
X-Gm-Message-State: APuU4Z/B7FxFYgWLY1NRFntC1i6oS4fUc886Hb3W4DHOCrLLuD8egMlt
 DUory1Gw4FMUs2mfmKI2BlrSREmWmVP2QNeZxRCjowXcx2Cnu936j1WM
X-Gm-Gg: AZFdTZeJcoHLEXGhDCFh9m/5kCD3JghDEivClNrB+Hbt1c2FsNevsj0tVn3ZrbZcQU+
 zJfF5rwjP71jH2GG9/wxbGYpUUls5K2XMD55lnLMYnr04DIHw7+ostAYC8+U/DdZpYkbK3R9erj
 6tVD/QNniEd7qJUKSCSE0LwRjnPhXGUEX/XKRMSLBCZa3qw2Wrzt3ExQLMUFZ9Q9lwXNBMMwhAM
 Z9dzgc7bVT4BmfkxKiuIGA+fmEDPa3tLJrqNtb5z2jhyNneGntbRRKFcZrRFI2DnldEIPcBbb6p
 sfqCJLWJrCgdojJTqjnIYB0MZLdHHjssMrmNJOzxhEaf1BnD8CGnpJX+n9WMvcAFrSMOwnBQClV
 KMjww+OlCVLf2TDeTcnD3e2pJ6g2/LbrVwp1u9kdIgDXLXc8F+ALKRgccUMxfW4NsQrVjNdqJaM
 TYXWJhRJB54hewftd4ENX7Zk+Xmu96BlkfoibDUr2HuZFdeaiR7o5HkqfrluHjQjl2tLDgSeFYz
 2wyzMerzndF7b8wC5Ezk/BkxbR6mSUIG0SLLO8nUFPtIUyRjgDxD+httQkPwZJi6s8los1Z7A32
 aG6OI5nclxJCO/bwIlGjovT7g2ENc0SYRPOKn4+Q2uTvBzuQwNWcmxfvn7C8/HC7MLrElWGZsGj
 ZUtPRMdBSLRul77Fs+O/IxOxQMuB7LoY=
X-Received: by 2002:a17:903:3803:b0:2ed:379:1592 with SMTP id
 d9443c01a7336-2f0ea5af0b7mr268222155ad.26.1796276486363; 
 Wed, 02 Dec 2026 21:41:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84294sm210659785ad.9.2026.12.02.21.41.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:41:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:41:21 +0000
Subject: [PATCH 3/3] hw/intc/ioapic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-x86-v1-3-96c6f6b3e4a3@gmail.com>
References: <20261203-reset-intc-x86-v1-0-96c6f6b3e4a3@gmail.com>
In-Reply-To: <20261203-reset-intc-x86-v1-0-96c6f6b3e4a3@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62e.google.com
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

Convert ioapic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/ioapic.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/intc/ioapic.c b/hw/intc/ioapic.c
index e171cf8432..f7cdfbb9ad 100644
--- a/hw/intc/ioapic.c
+++ b/hw/intc/ioapic.c
@@ -488,10 +488,16 @@ static const Property ioapic_properties[] = {
     DEFINE_PROP_UINT8("version", IOAPICCommonState, version, IOAPIC_VER_DEF),
 };
 
+static void ioapic_hold_reset(Object *obj, ResetType type)
+{
+    ioapic_reset_common(DEVICE(obj));
+}
+
 static void ioapic_class_init(ObjectClass *klass, const void *data)
 {
     IOAPICCommonClass *k = IOAPIC_COMMON_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = ioapic_realize;
     k->unrealize = ioapic_unrealize;
@@ -500,7 +506,7 @@ static void ioapic_class_init(ObjectClass *klass, const void *data)
      * migration, otherwise first 24 gsi routes will be invalid.
      */
     k->post_load = ioapic_update_kvm_routes;
-    device_class_set_legacy_reset(dc, ioapic_reset_common);
+    rc->phases.hold = ioapic_hold_reset;
     device_class_set_props(dc, ioapic_properties);
 }
 

-- 
2.53.0


