Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF31606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x0SbSQ5O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLxJ-00018u-1M; Fri, 04 Dec 2026 00:35:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwv-0000yg-EN
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwt-00022G-3h
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8b66d1a08ccso433738b3a.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362509; x=1796967309; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MEa2djwsu1GTvxpeuNtsbfGFl2D42YuF/PbMaSIOv3A=;
 b=x0SbSQ5OM2mGcNxPmpVmKyXqlQtt6gBfovE/Y1LJYGbJtegbGBc3/0mN5i2PL29SXI
 Joqe0Fh7ZvDp1RZa2jIcPrlIEmXpTfBK1Fnt3RXrMGzy2Kb5RLoN1pHAGSW7AKKXC4bM
 KHhnQRgnuZUBLRmZ/Y7H0tt/RAMYJ7zBKsLh1+bGzrE/m64n0I0D20daqaulD0bwiiv7
 BBcNuLITvTJboTT/QD+xW+w1jXXuNhXgnKg+WxSyzkIYe/ps6k0hnAcJshq+PNsXP/nd
 dHX6dCgIBpTrvofmKmbS3UUI1ljTlZ1FgcfcN9J+ZQwIcKc7R/vMpmKlHM1J/EvAVACJ
 tBRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362509; x=1796967309;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MEa2djwsu1GTvxpeuNtsbfGFl2D42YuF/PbMaSIOv3A=;
 b=IVVPFRGFkj6TyanUP3Od5UlRxYktNRIUDDmd8LCgtp1g1DG03XgEIDIEK3D2kX7yOi
 pySsQsCXH8O57DYTZHzxL86xVPO/XQPBzIijqUIPpK9zw27D1/YxrXP7N2LY5OITEV9R
 JtR1CjV1T8Q+PQmvYxCzh78dtQC20P5mLf6/S9BFE/U9RKvzyWiD5Tv/jN0brVbUzDjV
 0m8DPQcMhBKVANTW/ub2UdrCsS3SnMIpg6JxIqTb1Dl8n4prOp5aMdAiHh+wb33zL9jl
 bf/8v/L/syO7llXBPj95MUxPF+ZyYpYhc6GnK2o6rT5AnZrf6U/TWittY2ApMdNUZ1VR
 SJ5w==
X-Gm-Message-State: APuU4Z/1zEUvNhwosjVwo1YcSnho5gu5lUDR1yEa9u6SrwmDRXwvdOjP
 z0eM84TPVVLzIUY83sKi4lHHsWgJkixBHWdoX2KnUtF6E+b9pQ1LrNf6
X-Gm-Gg: AZFdTZfG2VC3Ri/rJ9IBwASFpcwmP5/DuhgYgvR5nFc3uLzcB8tgEI5KSbXug1KurPw
 W6fmiv9V2tEkmmhN2A1LkO4wOJB8NL/wHB9cXHKVmttW32w2B+zgdXpUW4drV2Oqu0RZ020o5g/
 FkyiZNT6nPlN+1zORQdHqfa9DE4MFcOLiJ83UF29mwRydJQlEkTjKBgVCCo1wOS23iwhpOr/7rg
 qjwReUY0VMJJCPvOl9prmRmFfbsYyNulBB0vCFy9SZUHPvFRRls1QVihiVr4rt+des2bXdibmxb
 g8r8EvRbdVFBA4pqD9484Z0ju0MteWfzAZ1nGJixSwt1a1VvNC+2qTY3TrQqCxfvrCOelxL6Iim
 NQgHQ4v9u9n+7AahvZUdqMjoFMXSYqfeSsQ1cqjj9vKJuRrMYy23zweCcOANf4Qmw2h+ZBZl5nu
 06QCEK8xVMNG1F4C4yDSj0cD92Enra3wxu1koDaqrRmJMl8SMRyySGJ2y99zAzH/rlsd7qXARxH
 VhfLc97w6mqb6SIriSdCvKK/Y1KP29WtH7fvqwILJPWbXnT0vIq7bYEBJGhCkqWC3f3nRLoZUek
 xTiIl4VG9Oqha1rcen/uHSTYqq9M4EgIPnWHr3MgmVGrhjLiehM0jt0NkO2vsQ7V6MVE6oV644l
 sQBSQyhdPi9DvhfE2T6P/b+KA22x+lWE=
X-Received: by 2002:aa7:9a84:0:b0:89a:19ae:10e9 with SMTP id
 d2e1a72fcca58-8de2d816391mr1045749b3a.38.1796362509463; 
 Thu, 03 Dec 2026 21:35:09 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:08 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:35:02 +0000
Subject: [PATCH 7/7] hw/misc/msf2-sysreg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-7-76f33ab672c5@gmail.com>
References: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
In-Reply-To: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/msf2-sysreg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/msf2-sysreg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/msf2-sysreg.c b/hw/misc/msf2-sysreg.c
index 90c786e95a..393bd1f3da 100644
--- a/hw/misc/msf2-sysreg.c
+++ b/hw/misc/msf2-sysreg.c
@@ -29,9 +29,9 @@ static inline int msf2_divbits(uint32_t div)
     return (div < 8) ? r : r + 1;
 }
 
-static void msf2_sysreg_reset(DeviceState *d)
+static void msf2_sysreg_hold_reset(Object *obj, ResetType type)
 {
-    MSF2SysregState *s = MSF2_SYSREG(d);
+    MSF2SysregState *s = MSF2_SYSREG(obj);
 
     s->regs[MSSDDR_PLL_STATUS_LOW_CR] = 0x021A2358;
     s->regs[MSSDDR_PLL_STATUS] = 0x3;
@@ -139,9 +139,10 @@ static void msf2_sysreg_realize(DeviceState *dev, Error **errp)
 static void msf2_sysreg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_msf2_sysreg;
-    device_class_set_legacy_reset(dc, msf2_sysreg_reset);
+    rc->phases.hold = msf2_sysreg_hold_reset;
     device_class_set_props(dc, msf2_sysreg_properties);
     dc->realize = msf2_sysreg_realize;
 }

-- 
2.53.0


