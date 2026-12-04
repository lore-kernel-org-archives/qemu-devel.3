Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10B1606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEWbtoys
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWY-0004j4-4R; Fri, 04 Dec 2026 00:07:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWT-0004gA-8b
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:53 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWH-0002Eh-JO
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:46 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso262994a12.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360856; x=1796965656; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UDHuKlONWf9lhFxMgL7fSiSN9tdzCy7GZrnJdo7BmdA=;
 b=uEWbtoysKyOnBMtns6r8Jal7cYH07fOS4w3cWzPa+kb0w7h/ugssl5Nuu1ifKVTzPo
 k7m1PHGlBjvH4QGsi171No3KQX5bTOmvAxfDkCYBXYJU1As6Z1BBgu8Q7IrQpjTL3Bsm
 k0r6s09MXibzsht72owhGj0UwvjOivsJmmcJDKnumIqgM0oYTDZAzr3S4yeIg0+Jk4mm
 weYwsG4PV2V8Kr8fl0a0B+ZJwljuYi64cP+m5C8tMQxAhHNtCXKUC1L3WjhZE+wVgcka
 JRiJUNd3As1acEJeegQrWxPmdHpM6z51UC8GcRRfcZ4pbwaDzezuNQZ9IN4tslD/6iB8
 785A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360856; x=1796965656;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UDHuKlONWf9lhFxMgL7fSiSN9tdzCy7GZrnJdo7BmdA=;
 b=biOBd2js2U9VsGtWV86OzhkyuqhJShSOx9/MUadTuKsrlSU1R/DHEWHV09Bh6mIei3
 +yeYRgtQsRyuZ0qpAG1TpH5CCwLAOl6jMjEgEhXcMD81n8f2qHKNpq9TpPVXxvfifSVw
 L4vwM8wpPsL49Ww9GZYfhwEjnTKnIYAKAJvkqwoosNV608lfUXpimtbtT/cuBrZfwt8F
 lsLz3ifRe+EZ95bxzt4akO88v7c7zw0LYot4ZoF39gW3C8h1Erp7aMTVB2UjfX6uA2qu
 KivV+MQZXVcBU7IYDZlasQM3Mr40c1GWqra8tJDHpuPv99Ft0RnCnci6b1UDiCDjJKl6
 NS+A==
X-Gm-Message-State: APuU4Z9c0Po4aisyszW48scrae+ZCnoElC7z6tURA8Zk67VaEwUucKBD
 6FVXQ9yIhRkT2CjRRDysZA+27kBMLUBDWt0QABasL0z8cnSC2+u53wcTOQ3phBH6GiY=
X-Gm-Gg: AZFdTZcfnepysm+iEXNSB/KcklMe5extfCFxC+XvM8ALBSp4ut91ZWs+1sn+8nTXTAF
 7xBuELn2EgzQ6kSpMBg5T0wQggxG00PtmvWDDtZahV4v0kVe/RWRu9E3Kleh3JtiSGd7rNUfKoY
 I/A/jX1Fh9zBHtpx3BlVerI6dp2ndDx/iBwsvyMLzFc9IDOWYT2R8l6AGqwm92z6HcrJpOMlltZ
 RzBWgNWjAATDpUgrJmSCgJMiIzEMgnzl7kViikEhLHmKnpAKPiLdWbwqTwgwamgseBlp0tTD83O
 c90Vv8o0vDpnOC6wo3eP30hsQ0XIRcnRYu+A3SbaMt1ubhGArnmqCmkcb1QPbFpkxA262xwAgOS
 A800h+nIYipcfD6KLNo+t/+nrsm/sXzd8bgaoOeUd50g5bqWBJoPVX0PVD/KB7Fr4O5rM3Lbc76
 wGijfvezaZ0LVCgZN84dh2ZbYlsiMP8uT9BEDpaS05C9agzMpNWlbvwmTCqbLQnP/0ZBQRKk6Mf
 KCJf3Mz0TT3EEgyNrBIp4jLtAKa5fOt+/010zm6c8xboyTuoD1D0OgU/dR8fRqwvzgJAWpStikr
 fr4Vgd/0E4BrlwezMCVwFrQgipE5Kqjf1xNaUenLqXZaUXgdyzwmkAn9PXzHxBBgi8HH8Surd7r
 c7P74oUJeEzbPHEiF/5tt+wHnemd4DeE=
X-Received: by 2002:a17:90b:2790:b0:3b0:a7b5:c046 with SMTP id
 98e67ed59e1d1-3b5e063eb42mr773368a91.54.1796360855972; 
 Thu, 03 Dec 2026 21:07:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:31 +0000
Subject: [PATCH 06/13] hw/misc/iotkit-secctl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-6-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/iotkit-secctl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/iotkit-secctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/iotkit-secctl.c b/hw/misc/iotkit-secctl.c
index 2d06d6f80f..d9d87f8b09 100644
--- a/hw/misc/iotkit-secctl.c
+++ b/hw/misc/iotkit-secctl.c
@@ -553,9 +553,9 @@ static void iotkit_secctl_reset_ppc(IoTKitSecCtlPPC *ppc)
     ppc->nsp = 0;
 }
 
-static void iotkit_secctl_reset(DeviceState *dev)
+static void iotkit_secctl_hold_reset(Object *obj, ResetType type)
 {
-    IoTKitSecCtl *s = IOTKIT_SECCTL(dev);
+    IoTKitSecCtl *s = IOTKIT_SECCTL(obj);
 
     s->secppcintstat = 0;
     s->secppcinten = 0;
@@ -759,9 +759,10 @@ static const Property iotkit_secctl_props[] = {
 static void iotkit_secctl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &iotkit_secctl_vmstate;
-    device_class_set_legacy_reset(dc, iotkit_secctl_reset);
+    rc->phases.hold = iotkit_secctl_hold_reset;
     dc->realize = iotkit_secctl_realize;
     device_class_set_props(dc, iotkit_secctl_props);
 }

-- 
2.53.0


