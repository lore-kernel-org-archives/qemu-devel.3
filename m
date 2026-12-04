Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412FB606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7QOyDDg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLmg-0002Nx-V4; Fri, 04 Dec 2026 00:24:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmZ-0002Hz-Ok
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:32 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmV-0004OZ-IS
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:29 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so4018335ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361864; x=1796966664; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LhsujeKlBVebUxqyJLScKu08JNutt2Z0O9qtL51nE/o=;
 b=B7QOyDDgo7mtvI6MslBeCF4+2f7gdibmDvyGBbpdWIAQWS1Nvvvh2VzUQXcks+wAob
 mhZx153A2Bf8D/v8HKN42kWEknndCzkPpaPkNeLex2vrzauSbOB1aMPK8hAydPvWfk8P
 G04X+5P+jjpMz3YVFo2vosWjJwAZZG1tLdistMYRKvjK8NFNuRdxhwK1B+lPxFRqqI7c
 2UwoUe6vho5fHXX/851WDzk/Jo1RlKYJS1s3jKiIAxK++rmqTS23/10WaeyDVfFkD7Fp
 46VX94Aj3WNVBCmj+zhBejihJjXSRbO45xFLwo/icmAu9OHSCe7puv2HykFLACTIcvj1
 VUbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361864; x=1796966664;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LhsujeKlBVebUxqyJLScKu08JNutt2Z0O9qtL51nE/o=;
 b=kZoDRibymg0zs8pfm+ZCxqQ0+sYJL+T3yU6oRHgHaQxDJ7c+IX5o5qlY4VIT7LMOPO
 xEEVYzmOExcjNorGqAVz0E0C/I95xEhHu28j4+H08sttom/GSXl6tc4X9t6HuEt/zbZH
 OWDFMYbTC3rLSQx3GMSgXWQpoQWoYPIfyTfyvCJlqUB60grRDx/t+p6+ZBudN0EXUzzM
 swzyIhv0gzIRFu6AhubFUf92L8bj90tvBsJd77Ns9nVu1oer7qEVxIlswcP0UZvle8lP
 Y8F0BrpAR0KpsKmE+PKCr8tsElpXPqjGBB7JpVzMy60sqO63w7tHBbs7DElJOOFNhs7c
 GMdA==
X-Gm-Message-State: APuU4Z+UYDif/q59sAQXlF41l/LHC48+ZD7YzoI1a6pOqJJnXPemTC4/
 c5DKKFfMGAH4v1OaeeusHuZTViQ4H8sI0OjT+1fsYUT5tbYzG5bJGGVl3lkGXhpJ1sc=
X-Gm-Gg: AZFdTZe+oY0Pm87h7k3O1UpZLc1+BYmGbIS80NRpD0+r1apWXEp5dk7ibhEFGuMb958
 rRvWjSsQmklQn1QtOKd2IO/08cXpfX8qQ571XzrsGUjDMsnyGjVseD9SSBWEO/glarD3rF/BSrO
 +p5okmnxrriPeqKaln+tH11AAzCFThPn/0bYBTrcCM/lYrAb7QorG6mVIJAMFvoQH0dcbB2xV9v
 SaoqaYFsuOHsPExrduPmX/2Sa/Trk8ARHJYYm7q6lzrFhKtEUvKYawi4u5168AdYZpTDp79vC70
 //s450oNUpUm1HlDmn92xn0uylnwoyXkwPRWoNNu8VwDm1/UUyj2t1sfmYeb+bXO+gNxi7cQ+JE
 CIHqulCBWBvey8rUoqxYEeiZgh+mN9I9LXk1iaDwj9j02TOnydMnVXToXEa2TcdIQRlHgB9AKFn
 G8kPj3dayO5id2n/8pt62MZuVVvgbAFtWlAu72b4xLahqzjwifh75iYW3lUX7X7JHNc0oc/jA5B
 Dh5o8VsDCTZNkYtOeL1XuTMB9p8YdJNiPh+5ZFkEtrODtnOP16gMl64vRJ3/c3pzfffYmGIW3kT
 9p523P/xuV8aljOedp+MvXSAEafvprGhwLYJ1QHbHQ2YEEuefayBC0gaaMpOFVYadBZiDXoYgkU
 KbQweNyGfDyb5ONNC3VmdJaUT/ReOjUI=
X-Received: by 2002:a17:903:2f87:b0:2ed:eb27:6c5f with SMTP id
 d9443c01a7336-2f1ba20a1c4mr8350835ad.45.1796361864340; 
 Thu, 03 Dec 2026 21:24:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:16 +0000
Subject: [PATCH 5/6] hw/misc/bcm2835_rng: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-5-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/bcm2835_rng.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_rng.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/bcm2835_rng.c b/hw/misc/bcm2835_rng.c
index 4492e325b4..387649c633 100644
--- a/hw/misc/bcm2835_rng.c
+++ b/hw/misc/bcm2835_rng.c
@@ -119,9 +119,9 @@ static void bcm2835_rng_init(Object *obj)
     sysbus_init_mmio(SYS_BUS_DEVICE(s), &s->iomem);
 }
 
-static void bcm2835_rng_reset(DeviceState *dev)
+static void bcm2835_rng_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835RngState *s = BCM2835_RNG(dev);
+    BCM2835RngState *s = BCM2835_RNG(obj);
 
     s->rng_ctrl = 0;
     s->rng_status = 0;
@@ -130,8 +130,9 @@ static void bcm2835_rng_reset(DeviceState *dev)
 static void bcm2835_rng_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_rng_reset);
+    rc->phases.hold = bcm2835_rng_hold_reset;
     dc->vmsd = &vmstate_bcm2835_rng;
 }
 

-- 
2.53.0


