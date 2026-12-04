Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6754B606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzUXg632
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM0i-0004rq-9A; Fri, 04 Dec 2026 00:39:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0f-0004qc-Ap
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:05 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0d-0001Xy-13
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:04 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f03920c477so5682195ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362741; x=1796967541; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qqlxQaBYbUf4MCjhFzll90t02/lGAD3YNHeoQH5EiM0=;
 b=JzUXg632KLQEF+KVuZrbzhQXvFlXALELWpU92M44Rh1Djw5O0NSgVwYcoRMWX9AQnC
 nfQDv71SsBUIGvQefdp2v3AqJg++CngBDohBiRcEnhNpTewLCiGoljeKsOvVE0BoGgF0
 WtfESkK/ryZPrmUJfpqPig7Jv/n5gAymB0zAtGqbEO+9DZm6JZnAFiCuBoVyA3MVQ4br
 +B8EvYwWloyhzfKfC9gF6Phtmaidg1RyZsbdEdu0wKbf3kD32FUbblBRvJJIcAf01l88
 tTxO+gwjfb43iovbHR5NRZEYxPGaKqm3ogIPDe31CXKftPEeCPqdYB4W50ivW/G0eEHk
 29Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362741; x=1796967541;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qqlxQaBYbUf4MCjhFzll90t02/lGAD3YNHeoQH5EiM0=;
 b=TVXPOHZex15AzEVvUfaFqJnQGiGqEOvNZ6sIYFxOm71CV41F4do5vc+Nh79o8VyYZ6
 CdIwfpiD7SvEx2PvGpjtogNEmVXO3KuoaozzbwciRIm422+LQTLMb0gryhaJvKSiJ9mZ
 v7QRmFkZTG7Pbm8u7b3Cg7Qxao6A9iww18QD70xf7YBk46lVZz8niT6qJjomk5eNc8Pf
 RlbmxwvInm7hqGS8PkGG2J81LRHO40FAh9LAGeID6kh/Ciq8+/5v3OpmyT6WyjAKYbyG
 /CrIkSnESEfnYAFMruMko4/V/a1+8hL4uijZ6nbn68DBr9A57GvrLjRTOenfavOXYd9A
 DAEQ==
X-Gm-Message-State: APuU4Z+hFRGAl8fa5Rko5VSX4fHapNbnnzJfq7g0aPt6JtHcZmr4DAYZ
 NSq1UDA+Ygj92ZbTNUtckD+rsTwWCQ2vPz6vadaoX4fMpMELm0qyjIT90BwZH5BMi6M=
X-Gm-Gg: AZFdTZfckZmWea/TG8q8Z9+olAENSW2Ct9zao/q3sd7bY/wokILPvTE9LxBc/ctSAha
 qARTD3Vg4FEh/oF3z6o8DZY5+a66RN4ryYa7yemyPlhuY39nN/lqoyHgn2GW0KvwG4Czbp7MPaW
 WawVkdrwgyOByakBtjbC6BNDGwygJPLK/ccLY37iX5HbnshTZrfUquorUki3DAV1lbPiY8Z7VG9
 Rdo7k0yglRxwAHCfA0wl4184oJpQ14o/zjjAVf4vk9rKNNnfT+Eeo6YT8UC4EHW2SninOVIsSms
 dom8VN59ehmjsddkZKH1ZuNNdgi5ezJMkUgJi5FkanO0/OZvIil3pg88lOrxrH5DsxpEqCbtiNh
 sHwFTPxtNAJ/+dR4ULOE+k4eTIb+yGzUBAXq6OthYz8izod1aK/dwm716SeZkx//9EUuxeNVjuf
 K86MV+NIbTwzHk1cIDXwPgHhg9wIZfpm63NYIoIhq81PQHxfHwTzTzJhVTb7r41K69gFkJuhl0b
 O08aHCbr8Iup8i4nSo2EuXP2R5h/k//f8uXCs8saKIeRGg+CNUbOn6oDWUMpg64dTAfUosBu5S2
 lVCLGcdpdghs0RBEFCCujuAlarkpEBXNaO6lrM7cd8q+rpLcN41gyuHzYOIUL5bt6ozdzravcIP
 W8jlvDPe1osDiAw0Q4sUM+QK0sqIfdEY=
X-Received: by 2002:a17:903:1111:b0:2ef:d54b:fb64 with SMTP id
 d9443c01a7336-2f1ba1fa85dmr8576305ad.47.1796362741435; 
 Thu, 03 Dec 2026 21:39:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791d29dsm4914605ad.37.2026.12.03.21.39.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:39:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:38:58 +0000
Subject: [PATCH 1/6] hw/misc/eccmemctl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-sparc-legacy-v1-1-3a86120ae537@gmail.com>
References: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
In-Reply-To: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Michael Rolnik <mrolnik@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/eccmemctl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/eccmemctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/eccmemctl.c b/hw/misc/eccmemctl.c
index 0243ea52df..b60e2ccef7 100644
--- a/hw/misc/eccmemctl.c
+++ b/hw/misc/eccmemctl.c
@@ -280,9 +280,9 @@ static const VMStateDescription vmstate_ecc = {
     }
 };
 
-static void ecc_reset(DeviceState *d)
+static void ecc_hold_reset(Object *obj, ResetType type)
 {
-    ECCState *s = ECC_MEMCTL(d);
+    ECCState *s = ECC_MEMCTL(obj);
 
     if (s->version == ECC_MCC) {
         s->regs[ECC_MER] &= ECC_MER_REU;
@@ -332,9 +332,10 @@ static const Property ecc_properties[] = {
 static void ecc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = ecc_realize;
-    device_class_set_legacy_reset(dc, ecc_reset);
+    rc->phases.hold = ecc_hold_reset;
     dc->vmsd = &vmstate_ecc;
     device_class_set_props(dc, ecc_properties);
 }

-- 
2.53.0


