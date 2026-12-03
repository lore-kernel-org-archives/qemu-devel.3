Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670E3606A334
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZJGcDGT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYysF-00078V-Ji; Wed, 02 Dec 2026 23:56:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrH-0006MI-Qg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006tu-As
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso316694b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273734; x=1796878534; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IlyuWhpyzmcUhQjv8n7oR3yt83BZ8telkxbPQiQUIBo=;
 b=kZJGcDGTTPqz+q6L3HcsINYr8gMLqDrL1ceRwrxoI9NYebETEN1qCplArwT2G8JsrE
 S9pSqYdf/E+wK4Nclf6fzzIqtW0CLdmj34iysD3d/S3Nd2neXZkezQjm49ZQz/97OOSg
 GxXYBCMzmLZ8MqlBnpji1ciKaWB7HgvRbFw/IAcnl2XTsXJ/ccYfkN8oYIlgIE+JYrEM
 v7OXP0JZK9GJiDl6d028NqFJiA69EshTMtU4FOf9vl8GJbS0op2lbRp0vRb7OEQpfQkI
 FDuMhptq8psCoG4LtgSSpxPBXO8kLWLpaXJGeIIeV98UOR8759db/2tkBgGuJA7Trjr/
 ei0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273734; x=1796878534;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IlyuWhpyzmcUhQjv8n7oR3yt83BZ8telkxbPQiQUIBo=;
 b=W7kd+v+JITQJ9wGnf7u3esAm9Lr3y/pE5dHNiQdetvh22eNk5D/5T2CdTHrEC7ymnB
 HfEqE2AXg2ep33NvI1rk2hrGxP7fGUlMnSBuxp6vi4D0Bq5+UIdWgGIIHPdHRn23FVDV
 YZ283y1f3Uxw9jjia8mQ55Q4gj4AqCc13ae1NgBPKfG/sy0npBGYb+3rtrXQ7lqeorlB
 UOm7ONLAmbmjQHkpuJuav8hSNW04svshuq6aFtouJKxb5NJ+kiqNcJM4ETMw8hxkPDcH
 +k93J/fIuFao8ADWrViJG69Pl6JACD9hn26FMHsFepcY62pRqVcNDhIjAMdYcorYPlHR
 kDNg==
X-Gm-Message-State: APuU4Z99Cw/WODof9EGb0DzyLD59lnD0zYSyCWrfYL6KJSJU3CnpepxB
 zDQWxfjCpFWbDpUzKrq46G7YkqV+XkEnSfag3OjJIE6CCu1IGIgVmnJ6
X-Gm-Gg: AZFdTZcBDjwAnO0H/DzcNLeP4yIjSar1G2wYC8PL6I1BWHa3tkvlcK70WKI/zlOf0xp
 epp7olFsvXm9C1y2FGCCBeWsKUONeI0AXDlO51GRc8yK/wbz2JlK6moPPS1hfx5wCsHAxi+52JD
 arZE9YhE0khDweEt+jNqqTMdVREWKNmN9oy4H7DBfRZMwNtF/rp56txJwcJfIDpniPyWmfIs09A
 mEZEt4bpWjw11yryagkyx8TVbmyLBkqr/Ap/aO3rxk/CJ13JR5A95H38WhevHfxOhBkKFxOvcBs
 +x9leg6gC6TEKWHpnKfJ6mbSrQQaICwdqAYBfJOq3xUC3BlRF/3N3HN0Sr+cK7OMARdhliTPWzQ
 yZ4VoskQcBkTHNmUIja7JrIBGOcaJsI7NKWDU9Z+e1+NzfvrTvVyci2DwuavP8yXSzMHF9evdh2
 ECFedmDeBwFFdAYjqo/d//QnKCPWwr1beW4rHLUMTZ/LA4zvxNUQwS1LndIhn+694bpliOM+ON9
 nEnnfkuiX4COK5gdHAPFZk0tF0jdFs60OFjKgGOcun7DS5cB91Xr/alfeyvmcaifE9LJAKMzOAZ
 fkowKrSguN6pR/IjxjfgkbFX/XRHGogqJeRHaAM90adsvRnK6scKRy601mIQfo8ZDF/m5tIHp5R
 R0hrPcP74EVhDka7MZBhn/Ezuxi7EXiGnoY2MXpL+7dU6CL/W2MXR
X-Received: by 2002:a05:6a21:3315:b0:3e2:3392:53f4 with SMTP id
 adf61e73a8af0-413f71758e0mr695036637.18.1796273733928; 
 Wed, 02 Dec 2026 20:55:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:30 +0000
Subject: [PATCH 09/13] hw/timer/bcm2835_systmr: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-9-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert bcm2835_systmr from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/bcm2835_systmr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/bcm2835_systmr.c b/hw/timer/bcm2835_systmr.c
index 06a919b1f8..e3217367bf 100644
--- a/hw/timer/bcm2835_systmr.c
+++ b/hw/timer/bcm2835_systmr.c
@@ -118,9 +118,9 @@ static const MemoryRegionOps bcm2835_systmr_ops = {
     },
 };
 
-static void bcm2835_systmr_reset(DeviceState *dev)
+static void bcm2835_systmr_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835SystemTimerState *s = BCM2835_SYSTIMER(dev);
+    BCM2835SystemTimerState *s = BCM2835_SYSTIMER(obj);
 
     memset(&s->reg, 0, sizeof(s->reg));
 }
@@ -157,9 +157,10 @@ static const VMStateDescription bcm2835_systmr_vmstate = {
 static void bcm2835_systmr_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = bcm2835_systmr_realize;
-    device_class_set_legacy_reset(dc, bcm2835_systmr_reset);
+    rc->phases.hold = bcm2835_systmr_hold_reset;
     dc->vmsd = &bcm2835_systmr_vmstate;
 }
 

-- 
2.53.0


