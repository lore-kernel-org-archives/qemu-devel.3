Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F105A606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0CLvO56
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyZc-0006nX-LB; Wed, 02 Dec 2026 23:37:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZY-0006m0-0F
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:37:32 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZV-0003Yk-OH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:37:31 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so122248365ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272648; x=1796877448; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2JGSs7GGqrYQ1SSQu+t9aVkgf3ruYuJNbvhjbPxvfEY=;
 b=u0CLvO56TkekgA478T8vQ7x1EDfTubGkKBohRKYuMJIIEUm55yRpf/SiH+KFrXrehH
 PpPfbVA48ePsdBraEd9vctqZZwTNmqFb4SX9BdRD6vVe/v/PJxV57DKpniNVpbVndBHk
 J+0O4C5N3k1L/qkmGbGnZ5YT/zW32vRAzSDYW1bJZZHg5kwmnvxtWR9WwsvXUlXYcC1a
 6errqwPbaX314eIGOTDZDPAfBROpf9kh5ULJmBCdTxs2u88UF9oLKdCJNQ3ON08uinYs
 WXUEH7NljUylxo75RNRE0FyqCtt49xRCIi5Rvfcti3tE7x3Uj+3DZBTDNcHzFm2qKIaa
 Shcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272648; x=1796877448;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2JGSs7GGqrYQ1SSQu+t9aVkgf3ruYuJNbvhjbPxvfEY=;
 b=NyyMKGA+hqZO0C6/mVTxFvsWEqInOUnBt4iG2SHlBXFuaVgT0p5CopsF5IiX1498nT
 49f5fUtlO+MfzCr33hQ3OSYmoDK6m1snZwQvMHmwVph8pOsahOd9ketKq1JjNv2anB32
 75dT8ztkIVpKEwmoiD8jQmmdfvLhP5U6f/NLvb/x7Rz0A6IDbQahLB2+BbiI7hRalGN3
 5wiZ/stfgmlHDmZVCtEf2Ol4sSxxbodm84+grCrJm2QNFg+EccYIyJIzikuikT+ftxsX
 IiCL3OS2dP2Xv0zZonb/Xds0QGHHSxJW6p/6WlW43SP8Fh2x3w6PkuFrGYQMySv6BPzb
 E3Tw==
X-Gm-Message-State: APuU4Z/p6VYnPex0qsDeV8r8wWRdwfwkLJzMeug+7O1yyTUMmxAshjfr
 zunCDhx+Sgt5kwnWoPxWZiYrKa7+K8N2qXFVxmIy+ECnIptWpAKVi8Xe
X-Gm-Gg: AZFdTZeEV545uRZE69387tICrS8eUa418DZy3BeAfMgyTk3WdqnQHfH7J6OcDsmLNnV
 jLb31KXJkkg/CENZSs41qM248APVLEj814iPHDisWEJp1GQQuyUkN1dZMHXWiEh2LsVeW8QouKV
 ui214Lgj3vlFJvloxII8ixPJoGpzvrWpF9bom5xZKwngHIAykCfD77swdoV1qD4cIBtBAyXUsTG
 IJq0jgaoAzcyE5HcbIj98nPkqIGIp3JzT8ofT1MQaY2XFvh2AJMj9RTOT+Dw57yr7ofH3Adc/bd
 Z1QjkeiFDosS4pk+y7ngwdEVG39InwU2CHkdcHZ6x7nRfxuPyxB5xrcOa7Ns9ZTwOWmhQvxpfL+
 7V1hHFFgH0CdVfYh1OIuY3bpgbHxPGyidBYb/atG+OQ53OX5rwBruqf+2cqdBICsVeJTC3945V8
 ZgSrwfn3B2o9kwoEuNFan0tVrR+Lmm1FACkdjL2xEaxmBPMHNcCIM9K06XIX2iVB/WfbG45j7Rq
 uREXqCp8+O0BoioYmvRRaGvEoSyeoqB8m2yijm4Zg0Bh/F5m2kVAjoIKLo+DrsSsyFcKM/t8Czb
 f/70ZF3QSKyv1EstCG4BSOBO+QtETPky8lxeJswhLFuvke/Kv6PoUnNOBk1z/3w1RSJeK915XJF
 XgiXxIF3BGsW7Q4P0+4YQ6BhnDGrPwZE=
X-Received: by 2002:a17:903:4b03:b0:2ed:ebc:460f with SMTP id
 d9443c01a7336-2f03f2118f0mr451104395ad.33.1796272648434; 
 Wed, 02 Dec 2026 20:37:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1276c5sm221629735ad.67.2026.12.02.20.37.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:37:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:37:26 +0000
Subject: [PATCH 1/2] hw/timer/imx_epit: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-imx-v1-1-c786c111f364@gmail.com>
References: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
In-Reply-To: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x630.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/imx_epit.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/imx_epit.c b/hw/timer/imx_epit.c
index e1050b51d8..ee7a012172 100644
--- a/hw/timer/imx_epit.c
+++ b/hw/timer/imx_epit.c
@@ -414,9 +414,9 @@ static void imx_epit_realize(DeviceState *dev, Error **errp)
     s->timer_cmp = ptimer_init(imx_epit_cmp, s, PTIMER_POLICY_LEGACY);
 }
 
-static void imx_epit_dev_reset(DeviceState *dev)
+static void imx_epit_hold_reset(Object *obj, ResetType type)
 {
-    IMXEPITState *s = IMX_EPIT(dev);
+    IMXEPITState *s = IMX_EPIT(obj);
     imx_epit_reset(s, true);
 }
 
@@ -428,9 +428,10 @@ static const Property imx_timer_epit_properties[] = {
 static void imx_epit_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc  = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_epit_realize;
-    device_class_set_legacy_reset(dc, imx_epit_dev_reset);
+    rc->phases.hold = imx_epit_hold_reset;
     device_class_set_props(dc, imx_timer_epit_properties);
     dc->vmsd = &vmstate_imx_timer_epit;
     dc->desc = "i.MX periodic timer";

-- 
2.53.0


