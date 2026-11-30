Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F336E606A338
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbGm+ItA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1yE-0005bQ-Kl; Mon, 30 Nov 2026 09:03:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vz-0004Bj-NT
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:48 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vw-0006ZF-GF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:47 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso4455904b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047243; x=1796652043; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fkkNzrl5B0EIJartwXl+EtEusSwXnhvUct3xCcDz4qI=;
 b=BbGm+ItABdTsvC0EyV0YEOn9ZTUQYlyFe+agVGgvU+4Fk1iybO8U7Mnco5VN6AyIHh
 axaVQuoWCeb3x68UiYlh5ekmUmVHlwGr8pGMpvAIr81vUOMDV1QsyjQpfHWBBIMvpLz+
 6CBr3ZQxXwLsstlnTbz1dTw0KHXwBchDyWNz9330LTEb7smXeoXDuyUwCBvdBIw4iiNV
 BA0MoCtDGJcxthYhiorsvOT/hagPRyf8H3t0zwKiHJgSZtp1+HeKwUJ3tlG45b5kgyMh
 ZeoublC5iwfs6oVxGVf5ubdmp6w0bKOwl5TneLvVyDYTb9Xzo7ResKjlt1AlFTkQlirY
 kkWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047243; x=1796652043;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fkkNzrl5B0EIJartwXl+EtEusSwXnhvUct3xCcDz4qI=;
 b=iKoUTu7s2drzcZtXzOJzrJwWG+Ob9kyJ+zYpN4/IWDx6Z6BwCeGm6nOhzU3oiNgolj
 /AqrhNCeWu+UrkJ+yOP6Inmk7JhHVDlB9PtCHQ5qWWY6T/coiAOMeXNoSwCMnw93xydk
 PpCtjH/2E7toFg9JDyu1znnN7GlKYielaEsgM5MKRcQ4jB+SpSMLNx3Avaeg9XxpGKiq
 daGiNmLeutwFa5FS97nN2QnVl3OaIb/nS74OBvIAtqQ9IZI902nmDEmHn1iWpNf7Ecbw
 2ke6slt4rYa53wLjbPsb8LsC9JP08feq+AxjPYIcrlERxdSonEYCrpDmiga5ckguHc/7
 Z+cA==
X-Gm-Message-State: APuU4Z/jGsgNjO+wRVkn3AK1DQ/EjZYfFYNcnE8aoqr+AdFlXDKTc4ZG
 Qw2A+rISEDf9PpwKShgh+70QD/MF3e1y5vdSES8/Ly8vTy8UZm0CfFy1
X-Gm-Gg: AZFdTZe9OMhlz9GfqXoi5BCm5UD1yIGXoc53L6mfK4wfTeWHyHB0zSsZ+HO+Tz6Ahmp
 hWgnDYWy/QFjHrmbO7hNFWjX0u4VIO4071kizp3L1JPImCWkqL3KNghcrAVd56N/Neb4qWAeNoV
 lWhGSdH58zB48IGO/s1/wfNISQv+yNji/2qb3pQX7OXNF6VXCY8Z2rlxzx00jB7O0tr1ESiHFXb
 08tUli+9/H4oFE8j/h/NBiydCXhQQvAnkjbiaqP2dD7yNk5caVNy/a91g+AV+m6nSA7hbq6651x
 DfYzcl/4iYNq7wcy3eW0oJHL9If9TQVN0PBfOJUhWRNXF3q9b51XLxn9Fr7B+bygWubmgAXUlNm
 IAbzpO1EpoctZxiIUZyXBlNp5P7y8j8GbAbxdV6x0ZTpw1Ugdbb0rB4QbQ+gHl5Bd5Vh3FxRCDW
 UKFSVPAATtwlTReYuTkw26LSSxj2E8HE5jFLr8NFbWcetCEDvwl2jY4fjFrp4gkS3xqOpZTzqQY
 kvOTI4f8aark4Dh+GJ2CaXsESnmhWuOwUZHDcLbAVYHtc0SGQx6Bz5hM709NLBIHxgXtf3o2jFs
 4nNCqdTYSXjmiUQgcWVzW/3aJpXb560Gp1fXECphEqtbP5GUU9hPGSyG0S0k0MJssXoRIp84V6Q
 khN2fwQKzi6XSvmJ6QsJ+0o5GoXMgSB04C+e2DNeB3fzlI8ocjtdX
X-Received: by 2002:a05:6a00:1911:b0:881:158b:ea8c with SMTP id
 d2e1a72fcca58-8c87bfa7787mr34447045b3a.26.1796047242578; 
 Mon, 30 Nov 2026 06:00:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:39 +0000
Subject: [PATCH 5/7] hw/i2c/mpc_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-5-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
mpc_i2c_reset_hold().

Move the reset logic into mpc_i2c_do_reset() so mpc_i2c_soft_reset()
does not invoke the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/mpc_i2c.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/i2c/mpc_i2c.c b/hw/i2c/mpc_i2c.c
index abb2240..5e87312 100644
--- a/hw/i2c/mpc_i2c.c
+++ b/hw/i2c/mpc_i2c.c
@@ -110,10 +110,8 @@ static bool mpc_i2c_irq_is_enabled(MPCI2CState *s)
     return s->cr & CCR_MIEN;
 }
 
-static void mpc_i2c_reset(DeviceState *dev)
+static void mpc_i2c_do_reset(MPCI2CState *i2c)
 {
-    MPCI2CState *i2c = MPC_I2C(dev);
-
     i2c->address = 0xFF;
     i2c->adr = 0x00;
     i2c->fdr = 0x00;
@@ -122,6 +120,11 @@ static void mpc_i2c_reset(DeviceState *dev)
     i2c->dr =  0x00;
 }
 
+static void mpc_i2c_reset_hold(Object *obj, ResetType type)
+{
+    mpc_i2c_do_reset(MPC_I2C(obj));
+}
+
 static void mpc_i2c_irq(MPCI2CState *s)
 {
     bool irq_active = false;
@@ -142,7 +145,7 @@ static void mpc_i2c_soft_reset(MPCI2CState *s)
 {
     /* This is a soft reset. ADR is preserved during soft resets */
     uint8_t adr = s->adr;
-    mpc_i2c_reset(DEVICE(s));
+    mpc_i2c_do_reset(s);
     s->adr = adr;
 }
 
@@ -337,9 +340,10 @@ static void mpc_i2c_realize(DeviceState *dev, Error **errp)
 static void mpc_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd  = &mpc_i2c_vmstate ;
-    device_class_set_legacy_reset(dc, mpc_i2c_reset);
+    rc->phases.hold = mpc_i2c_reset_hold;
     dc->realize = mpc_i2c_realize;
     dc->desc = "MPC I2C Controller";
 }

-- 
2.53.0


