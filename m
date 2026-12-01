Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC69606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWPAG++F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSjp-0002gY-Tm; Tue, 01 Dec 2026 13:38:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjd-0002ca-8L
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:49 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjY-0007Kx-IH
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:47 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f041f88577so65966265ad.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796150263; x=1796755063; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WcygcPYWw8sf1PGXlgKFczlbyITOWMl4cdlgdPaXmy0=;
 b=PWPAG++FtfzLaq1ktf0oBJ1lndQcEclz5sqB72I9LHtKPFtT7rEknHGH5WUhwBfMbw
 XBli9tSjqhsC6gV0Rt9Q/b1PczHdQqaElEmuvAhZjwHF2OO2rX+9C9dhd08HBN8ICJlJ
 OYjJk+ntzyDCzZa7RGmLfNA4Lvyq7SE50/VcdQwb7nC2zHSAGXqO8jc8BHkemmGaT+hq
 Zn67wPwO79vvmoRWpNUgzDTMyKIG7jrcXtIUXeyYOEr02uyEGcymYgQ1HauMeMdvgZyX
 Pn2E8yIlu8vOB3DVp0SLSUYdpHaewe7hrdoMBGGjrX0luceZD3AAcoDqAwVfFQbjUbhO
 02/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796150263; x=1796755063;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WcygcPYWw8sf1PGXlgKFczlbyITOWMl4cdlgdPaXmy0=;
 b=DWtDW2+uDL3SOFK+AqPQRrkX89rvQNIqT9vhQbW2JkV+PHxkki0+s+/YNLcR4B3/AD
 KnLXOUvO5sZFncQlQ6m5lekT8Y8iTpuEyqq4ezemahjHPn7p3vbIYfEoXQAP+yf4E1lE
 i2tOGhZmQgF9HRgvkoBrxF1ltj66Ho7Ap6uzMBb2wMVqsScNu+A7fKzquoip+qk3oZkz
 Mf1WFsMPBcncN5gFN444u4CS/8W3gAZuKGOaCO0U8FiaKssjSSW9cxrvkwh2qAnkF+vq
 3YCyEABjY8v7OW6o48WxLz7zF3j5WEC8Ugi6NooZeNFwddoXzBlwW3McNzFRvwmAs8es
 CYLw==
X-Gm-Message-State: APuU4Z+RjAkR1TlsGSOonfj4bxSF9f4M3CbOt1fOdpUSMIlmrf8D+vzv
 tnTvLZ0BRTx8NWywvTQGTQWthNUnQuAiBGoQvQvYyLETu+ZoeMQML3GD
X-Gm-Gg: AZFdTZd6tEW3+SlPfn/U7kgBB6NUleshoTZsbaQhPHjK0keIHD9JzMygrwkZFRTOUqh
 G3zQy49UTAU58hLxDj4YbkDPi+/Zcrc0/DD/cLO/Zk+7F4j/zAnAkge95jCLJYUgb5sVBqfxz1U
 f/8HNGPJ8TUg5s+gM4c/r4+dV0ZGBqhdyBoJHQJEmHd+HaoyaXfrizhC80ftGC6wv0+fsu82Eq3
 qJPt4RkQDJOmq7sclWGRBL6bttJ7PF3RfWYImbC5lf6eMuMujRlOIhp3C9D4cn4ECbURusdZAGa
 fFRG1Pk9h8C9YGF85K9c5N3xfMMxxrOGdSYhhweMYixm2YVoqy6Tol+kWfKPYhla+nR+jKnRLmu
 a3Kl34ZDLEmP0BE7WumT3/Obef6L/akmpGpeXA2Vv+aI3Ypszz5dwO8u93zPWjd0jFtOFWvorkG
 3Un/D9CODii8tfj0T3nx9YRMJFOYwHiUFAajlPO6Q2XBz1zFPy/bwmaPgFRDnKGOMP/srwePbf6
 GpLu9k1jFqRWDWgK8ycx7qjIEIMLecAkLP/HIZIzbL0RwYWeAUheaUjwHTN6xvIW/BKAAnp5lH4
 M7jQZkYwjhFqigBc7OEpGLjdVM8ZW8XKt6sSgOoTUexZRhG0AKawiUtki3Qwg1mgk+NZadT92FM
 UKeY5F4GuqmMTwOPWqHK9txzNQ8vNDGg=
X-Received: by 2002:a17:903:98b:b0:2e8:1929:c8e4 with SMTP id
 d9443c01a7336-2f03f2115dcmr422962235ad.60.1796150262932; 
 Tue, 01 Dec 2026 10:37:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm7805165ad.16.2026.12.01.10.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:37:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:37:41 +0000
Subject: [PATCH 3/4] hw/i386/kvm/ioapic: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-kvm-resettable-v1-3-533d6089e8e9@gmail.com>
References: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
In-Reply-To: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
kvm_ioapic_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/kvm/ioapic.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/i386/kvm/ioapic.c b/hw/i386/kvm/ioapic.c
index ba7888e..c9d71f1 100644
--- a/hw/i386/kvm/ioapic.c
+++ b/hw/i386/kvm/ioapic.c
@@ -100,11 +100,11 @@ static void kvm_ioapic_put(IOAPICCommonState *s)
     }
 }
 
-static void kvm_ioapic_reset(DeviceState *dev)
+static void kvm_ioapic_reset_hold(Object *obj, ResetType type)
 {
-    IOAPICCommonState *s = IOAPIC_COMMON(dev);
+    IOAPICCommonState *s = IOAPIC_COMMON(obj);
 
-    ioapic_reset_common(dev);
+    ioapic_reset_common(DEVICE(obj));
     kvm_ioapic_put(s);
 }
 
@@ -141,11 +141,12 @@ static void kvm_ioapic_class_init(ObjectClass *klass, const void *data)
 {
     IOAPICCommonClass *k = IOAPIC_COMMON_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize   = kvm_ioapic_realize;
     k->pre_save  = kvm_ioapic_get;
     k->post_load = kvm_ioapic_put;
-    device_class_set_legacy_reset(dc, kvm_ioapic_reset);
+    rc->phases.hold = kvm_ioapic_reset_hold;
     device_class_set_props(dc, kvm_ioapic_properties);
 }
 

-- 
2.53.0


