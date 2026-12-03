Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80431606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jra7owmo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyec-0008N4-DB; Wed, 02 Dec 2026 23:42:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyea-0008MA-PW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:44 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeX-0003dC-Ru
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:44 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo107974585ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272960; x=1796877760; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MI7Bmq+d60st2OQWVUXAzkDTD9tMAvyLLwJHy/x7I0I=;
 b=jra7owmoaLjnkhAAsKUjVjRd9ljFa7XviMRdaYyHSPNFFwH+r1NCYtE7cmjfDgAQPu
 SSUOttpz9gQ/6FEvorDN9+pwDlO98AJQn8HxYqvpWnNPdimZOzi3/kxKZOaHSSF1gLYX
 yNGEBJaC/JflHu3hpuclGD4WtbX/ll/4JS8kbrUHADi5ecn6QwjkJhmZK3zPlH1OkdKz
 kI69G5bSNwvGUxVXTrUNvpY/B6/Wi7bI4KJZmCUHx4k4DXOySOCOl8iFNMzfiWyVHaMi
 p3fatujRI9we7pa+dy0s92mn3C/ZleCTQyoNlTctM+GUEXhxz8xEBCAJXLWHkuj7/zsw
 Caaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272960; x=1796877760;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MI7Bmq+d60st2OQWVUXAzkDTD9tMAvyLLwJHy/x7I0I=;
 b=jECPjhQFUH4oDgvad5gXyklMCYI0DFcFrhuZW3aeE0oE2LULLmMYQ8+uj7BQRXwr13
 lXDDOQLanYxoz2bRt5rHEjuubmvRssrJZABCf+o5ghztMTfdQ6rlbb4OTmoiKzB9miIk
 9UptxTv80iSeuhwXq0pmFd5Ji6hDGKhmO2K35f5CXzuyMIEN252fuwS45Nrs61i9ieEX
 PibaFJDb2RK6VFNHfevMrCeUExWtHQi/fqhKea5TN2EK17aLLmlLTyU1i72Ef186CmHd
 XDI5RGQwrdZ5b2EcqfW7xUt4S5PWhEu6eb6tzhGpPjJp7Vb+6cXeVmYxaPEmCnbuDeGF
 D8Kw==
X-Gm-Message-State: APuU4Z8LGYARvlj/JthVrm219iQ7sWdzTMXgioidoADr53adzXVQvNAl
 Jdtt/Iyb2dGV3FlqBghqD2YYqViAAfL6djW20H8Ph6R0Hst5Pykot6pC
X-Gm-Gg: AZFdTZdtMDqnNaycoK5rRxGZEqrl+zNMwCbCwLDxzhfm2w4LSrwp1xddGf9PPCDSfUP
 JW7ixdK/bpcBVv5+2Nhzw4Y2ENwBZvWC0KL4rnVmUbEPGxOX4Zc56XfVc6ciC1cVg5YKz9tKMr3
 CgoFJYeyOW0qJlX7gW7xgvzASuWcq8OV9W6h7wUO6ZzBpk/ERfwaDuT0fXQiPlGPZ0sj/Ln0AB3
 +ZUTgSrXmif5g2F9oWS1keJ4z10cr6YpD/CQynIV9nBZfvuRZZn0lF+yTgzFaep7lDNXrqBU1pV
 EWlDuh/y8XTKkNGtLPT5hrfuIdFNQuHSzzw3reugatx6dxP+XsF14KHvSz41K36ZfI+s67BNV01
 UEJsxrHH9mY9CH0BJ4ZtdEdDzcX12UJzwgTMSEUTG9Zo1wg0polPmnhG9vEcMzmvE/8KX8EYbpy
 RtwKMCGHQJCHoh0prmfxlQKYfKxeDcFXMrcvsOcFG2r7p1rD7qyw2LILU2+k4Xzsmuqp/LIhtvd
 jUnbvlElnR2Wuzd9jl7VBHdkffGGJnGh3V63EiYo93UWGJe7Pu29NjSh9ORDLtkNGBakaoW0oOe
 C2GzEfJ2ugOyXhcyP+WY+m6a8hZfD+QZ9q2JXlRuVYw1Ux0hFuI0UvLVJlPSSM0Pcma+aettCkP
 eA+QCNqdavSGGZP2fhv5b+2M7Np9OL1k=
X-Received: by 2002:a17:903:2984:b0:2ef:f656:2db8 with SMTP id
 d9443c01a7336-2f03f1a49ccmr443492525ad.30.1796272960401; 
 Wed, 02 Dec 2026 20:42:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84285sm209716735ad.3.2026.12.02.20.42.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:42:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:42:37 +0000
Subject: [PATCH 2/3] hw/timer/digic-timer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-special-v1-2-61187aacc811@gmail.com>
References: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
In-Reply-To: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 Antony Pavlov <antonynpavlov@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/digic-timer.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/timer/digic-timer.c b/hw/timer/digic-timer.c
index 352132bf21..2ed351635e 100644
--- a/hw/timer/digic-timer.c
+++ b/hw/timer/digic-timer.c
@@ -47,9 +47,9 @@ static const VMStateDescription vmstate_digic_timer = {
     }
 };
 
-static void digic_timer_reset(DeviceState *dev)
+static void digic_timer_hold_reset(Object *obj, ResetType type)
 {
-    DigicTimerState *s = DIGIC_TIMER(dev);
+    DigicTimerState *s = DIGIC_TIMER(obj);
 
     ptimer_transaction_begin(s->ptimer);
     ptimer_stop(s->ptimer);
@@ -90,7 +90,7 @@ static void digic_timer_write(void *opaque, hwaddr offset,
     switch (offset) {
     case DIGIC_TIMER_CONTROL:
         if (value & DIGIC_TIMER_CONTROL_RST) {
-            digic_timer_reset((DeviceState *)s);
+            device_cold_reset(DEVICE(s));
             break;
         }
 
@@ -164,8 +164,9 @@ static void digic_timer_finalize(Object *obj)
 static void digic_timer_class_init(ObjectClass *klass, const void *class_data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, digic_timer_reset);
+    rc->phases.hold = digic_timer_hold_reset;
     dc->vmsd = &vmstate_digic_timer;
 }
 

-- 
2.53.0


