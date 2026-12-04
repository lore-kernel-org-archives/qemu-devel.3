Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB5B606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuyDXSge
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM0i-0004rZ-4x; Fri, 04 Dec 2026 00:39:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0g-0004qq-6T
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:06 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0d-0001cB-Pm
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:05 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so4395925ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362742; x=1796967542; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IENHgPxAa3AMe5D7ifoPMRc0BUeffWUl7bDexLhP7wQ=;
 b=zuyDXSgezBmeVM/BSKDvadvRBf2GB4oTvrd/TgIzLxfjZjlyyw36y9oexrcNKSZSmx
 hnNTMjqG+eiqSNct8OfAWzmTtuAd+XeUEFqdz6pd1UZdhsP/WzCRB5MnQjqb3pRYV2Aj
 DdqLiq2xBh3FMcaB7YH35dRuEIwsIWZxXnyTIMV9UnURIKUCdyHqtFgdr4hwm6hB34zf
 c21x1FarSOsv4idqArYaK0yJF8knh+tKJ0ty5iaiLKUsCB2W8HPKXCkT9J69qIC3bIGj
 tTrDSyJoquv/qEYoUWE2EGOOD4Il3SW9E2nTxoinfxRud6p1IZU06g4QoGpuc5AdZkSJ
 Bfxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362742; x=1796967542;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IENHgPxAa3AMe5D7ifoPMRc0BUeffWUl7bDexLhP7wQ=;
 b=fJbUrxdfNvyXlIIARP1NlkiuC3CH7BfiHpEfx1YhcREedx911EfdtAfC2gnpID8kyp
 INrfemB6s5Zlz4RFT1Ox6Y6+QogQn/dSNn8LVP++xZ8WyqdNSn9xjYhNamc36+ZPrT4m
 upjDZQvdbr0fGKMJQFenbzl7fu6KTa0IgrARiM2uOotQQd0/ub6QjPYF6ILyOfjF792E
 mtAlNSuT4K/l8mhCUCEVHHS/R/Frh2nh5cUn0Kwgqy96egJaGBxGiJrKgOAcjmg7gJzH
 fvZD+L1/39Z+jlTnliR6x2N7BJeq/s7qMLOWSJ/SMrpwvFfRNpb8iv8O+51ckDyVz5zu
 Qpdw==
X-Gm-Message-State: APuU4Z9CwMWCiGNnSO0NB4Ev4fmiA/xVNQu9qxb4cTe4vhqilL83qTa4
 +R6LBjHBfIC0N1kRM8kp7QPvyPjnf9TZGgcQjO/wFeeF5suKjUuj9bJQwnfspfUYjuc=
X-Gm-Gg: AZFdTZfaVBJYzmSbXKnrt4Xq59m+IMN0kEFYn5B3+7rT68XrWQuorkqbctUz2RlUsO4
 N/k7b3XJOEB0HRZ/AakZqSpYYVSNWZbGbFqjPLS6eUzLTIGAAvf92zPlZIGd0a/TEdULfEQCtNX
 QIBUkS0s+G38PPuq4N3C3/u2yj2zIB0jHDn4r2Bg/Vp4T6c8klnt5MTbzAmOgZ2C2M0YsJZ7KD4
 +9sL0MJ7MXFsxAoNJiff6EhUG6wwuHA3CQlmzFBdanCJQu1WI348wdbvr+nT1tc2LacIlWeDaYk
 Xc0QHewEG04ZymnbdtL0ISsuBk7v4ovQ53NJb71EoMT9HujRNap2IaNGwioSbMGcfT2eiLW5Fn4
 rB3lYpgsM4GSBpc40fZapOgDzB2nGmnmIhpeBR4W/htbWxrimWAVn1qGxUStl6wilHVp5tq4iLm
 1BfYs+h6Eug8OjIn6wrn3GxC4P5U7Mhp8XW2NQhwOcPDR68zVmNSGr/ij9Elh9olUW51HgdkWBq
 nv0sBF8adWkyBTLIncSnH0CxbodhgYcxT4Doz8lQ/cTo+tdjV2qVjSFvgNiJeGP3u7hvfCyZCt+
 AlOJYMC9DwJObW1GQ8FiIygRtnBTvJyWrtTJ8Ec2JzbTg6hpgxN4N4MsQMToJ2rY3yAesIO/js/
 xsEDXMWMTVyRd/3/tpnNcKJx6/xLdCf4=
X-Received: by 2002:a17:903:9cf:b0:2f0:a814:80a2 with SMTP id
 d9443c01a7336-2f1ba158493mr8229985ad.47.1796362742284; 
 Thu, 03 Dec 2026 21:39:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791d29dsm4914605ad.37.2026.12.03.21.39.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:39:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:38:59 +0000
Subject: [PATCH 2/6] hw/misc/slavio_misc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-sparc-legacy-v1-2-3a86120ae537@gmail.com>
References: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
In-Reply-To: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Michael Rolnik <mrolnik@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/slavio_misc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/slavio_misc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/slavio_misc.c b/hw/misc/slavio_misc.c
index 3df7d82b8c..01e4284e4b 100644
--- a/hw/misc/slavio_misc.c
+++ b/hw/misc/slavio_misc.c
@@ -102,9 +102,9 @@ static void slavio_misc_update_irq(void *opaque)
     }
 }
 
-static void slavio_misc_reset(DeviceState *d)
+static void slavio_misc_hold_reset(Object *obj, ResetType type)
 {
-    MiscState *s = SLAVIO_MISC(d);
+    MiscState *s = SLAVIO_MISC(obj);
 
     // Diagnostic and system control registers not cleared in reset
     s->config = s->aux1 = s->aux2 = s->mctrl = 0;
@@ -486,8 +486,9 @@ static void slavio_misc_init(Object *obj)
 static void slavio_misc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, slavio_misc_reset);
+    rc->phases.hold = slavio_misc_hold_reset;
     dc->vmsd = &vmstate_misc;
 }
 

-- 
2.53.0


