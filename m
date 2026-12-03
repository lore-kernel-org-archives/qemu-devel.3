Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DDF606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAAS9hov
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyn6-0002gK-Cs; Wed, 02 Dec 2026 23:51:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn2-0002bL-Ay
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:28 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn0-0002Lo-KH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:28 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cc758830601so9929383a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273485; x=1796878285; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T2Vgz38koQDUK7yC+zMCJtTiJ+8t6xHWRlyE3UCfqR4=;
 b=OAAS9hovQ0zllmZAyHgYmYp5TYKgnzJiVXSUs5tJNqg5CtsXqsDpSZSXixVqu4dbFF
 kNeJ7zQQ0drTVG81x1VtZAh+/RKMOIMJuyhAQ5YqrH4d6o5vcHQJbi/3gAWekL+mwIA4
 Zj9p1fZIrmiJAcxNl7HCqv7eMEiJ7IO5tuLBkfRgSCb2TOejEFJnCM0YDdXD+pNzojyn
 XtOACw9OKFqSuXGdvHsxBUER+FESaCpE+DjaH3WiJHv4YdRPHJJi1ZxKABeV1VufFVmD
 Epfb3AhP/CXC8Ms1njcsyBW2xmujsHQaK7fbsPEgbQbm9YhbJC2uXOUMA79212KYcQo9
 gk4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273485; x=1796878285;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T2Vgz38koQDUK7yC+zMCJtTiJ+8t6xHWRlyE3UCfqR4=;
 b=J4DRweKwHJgOABQpFppGQwwUJh3i+GWu0k0lLOoxz2iRKmfogiYvWlnfVnPb2wi9VP
 +LtZKfT+gDduTJqTGCZTi/YPNemQA5CrjR53PxsYuSq8KId2ZNSTtMRixgarMMD9F+sq
 GGul3GRc8GZTdkxNxu0HjW39jRk97LIv5XhbZCwygCMiuh5gSnI4+tAbyrsohNiNAG4Y
 XIKx2pI6X4r2RTIY+WYSJTwr7i23dRIZRt/h7q6opOeesjL9C3992geMKEC6YKeDcozl
 CP58NyXitwKCHgjpS2sDz47ziIzkQRCrpfq2UOMONVTrtTmnGOr7N2aMp8MnfFmHpNeO
 qZUA==
X-Gm-Message-State: APuU4Z+RNLmcUzhOjJTJSQ55uGC3Vh8lbm2Id08mAdCyEsUH0wmSLxzr
 m9On7IgWn+tePlcWglBPSvIAppGfFMqAEF4oM6oEmk2mhi2MmM4nXEnM
X-Gm-Gg: AZFdTZeDVUp9fl4eiQP96nO7bmT04y9qWd6Tf9U/YC+nAM/L/I/hJQ1bv+LT6oBOEcR
 PYfeX+EYcbs9cWGylCk/ue7o/vP5hRQUPZPqerShjFqalHJ3f8zUlfS+XrtakBVPbeHmUm+VzYh
 NGilIiBA9/bJBXwefilHBhWcPiqgrd+fJiLKo4eSlQUZjbitwQb88ZPkGJ+ztcnCvAZxVT4kZBY
 S4SpbHnTE6kXpBb6y+vgQDJVhMHfgjg/deCwCEBes8SAhcXD0P1/U+rXqDK3wEZJgrkESby7MH+
 aLwCOPGeehfAbuitHxMIhm4QERiLvr1/eMyi74l6LH5MsCcOn3okCj8Q1XFlIe7vy6hRhbhQ9tu
 7omlpC8veCAlAnbFpsPBWnxXkFRiVWmtBvT/t+9CbYvGGf4xW5kRe6kuRvKUNugok35FXPyp2AZ
 cfTjt63nJO1qkdAbzKH56QQ0i48iKRR6tRRUIJe/2e69iqyFzwn4ukT104uegoY8ikoIVc2Y+ho
 h3e4edxgGOHIc7L+SNUSvZ8LgOtMAJA6FYWfJ4bkZcBQQjQkqGq+cCBQKGwwqrk2vlQ5bpO6+iB
 8ujuizfFVkCIVxj3elJeSVPBdeDboQN5jVu7YyaPj9DVVPuEtT/AE+pAkXZEzQjQnIhgKtLOOl4
 1WkgBxiyNc96bsxd+5ZaA69iZkwtS3Ic=
X-Received: by 2002:a17:90a:e7d0:b0:3b4:1877:8d31 with SMTP id
 98e67ed59e1d1-3b41c97b893mr46455539a91.55.1796273485284; 
 Wed, 02 Dec 2026 20:51:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:16 +0000
Subject: [PATCH 3/7] hw/timer/sifive_pwm: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-3-67415f7726c7@gmail.com>
References: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
In-Reply-To: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Yoshinori Sato <yoshinori.sato@nifty.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x530.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert sifive_pwm from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/sifive_pwm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/sifive_pwm.c b/hw/timer/sifive_pwm.c
index 4f4f566cd4..a081ab3edd 100644
--- a/hw/timer/sifive_pwm.c
+++ b/hw/timer/sifive_pwm.c
@@ -371,9 +371,9 @@ static void sifive_pwm_write(void *opaque, hwaddr addr,
     sifive_pwm_set_alarms(s);
 }
 
-static void sifive_pwm_reset(DeviceState *dev)
+static void sifive_pwm_hold_reset(Object *obj, ResetType type)
 {
-    SiFivePwmState *s = SIFIVE_PWM(dev);
+    SiFivePwmState *s = SIFIVE_PWM(obj);
     uint64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
 
     s->pwmcfg = 0x00000000;
@@ -444,8 +444,9 @@ static void sifive_pwm_realize(DeviceState *dev, Error **errp)
 static void sifive_pwm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, sifive_pwm_reset);
+    rc->phases.hold = sifive_pwm_hold_reset;
     device_class_set_props(dc, sifive_pwm_properties);
     dc->vmsd = &vmstate_sifive_pwm;
     dc->realize = sifive_pwm_realize;

-- 
2.53.0


