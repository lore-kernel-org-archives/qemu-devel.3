Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EE4606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5C+/HtO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyrj-0006VL-Ur; Wed, 02 Dec 2026 23:56:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrH-0006MF-Q1
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006tf-C6
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:50 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b3577deeb0so6223295b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273733; x=1796878533; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jAxnLrQioEpxpISedOU/kCEG7d4SqUWqbWj42JZzGb0=;
 b=a5C+/HtOfF3XG/NzAG7zj4OGjV2MOmc8EQgjCXhWQyOyb4+8pgdJTXBx4mkXHEt9ds
 zJ1OdVbZlcqlS8W06tY1CqM9hkHasg/Pt+84G+E34+GHfG1dyEUL3RJIchMRMGNIOKLy
 4VZaNC0Jqyyvp+EZssl3IMRTNuCvJrSGCooCjl4sBWrQkAdO17xylDu2HDDXP5xQsfGl
 TuTI5hM648xh6GQmIiIpQ/zNQFjHuhXfYreZPvS+biXABfUW/p1Mz/IQHyL3Mycnl7WS
 8OTo23cPfGLc/DFf8kANZPP7YIu4dMiplj1hvQcZpC5lbm6KtJ9lu50TO66VTmp9I71G
 ou5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273733; x=1796878533;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jAxnLrQioEpxpISedOU/kCEG7d4SqUWqbWj42JZzGb0=;
 b=0hteos5S4LF8QADpTxkfwyI76n3zRb1HvsGkqfRKT/ykxsl/ziIOErA7HO0C0EZNMB
 ad6fJ7Cd+1MR1ZIGj3VgTDeBPjOFpDySJWGpg1RbAwv9nUe/ZFX6yiyz2TbOjQLswgjl
 Fm8qOrQRKWOsv3OxU0BYrs2eNhoVuxxLu9cAkQ0r8OZfRlztuXoXokmfkPIlSfamIpu5
 /OUSHrhLwsjoCycCVkg1DG1y0fNGd3r1jmlPLfy2cd9jNS7c785t99w+PPEnqqrqTovq
 xllN6ZyQLEKzkcu5DX1e4G2FSQzssVfZy6sIT1dpC6Fc7+IAGAVUWVxSWr5LIw+onAQ6
 DfnA==
X-Gm-Message-State: APuU4Z8OBYXqea6GJxQGsQzu3q/3kULxOH0dy8k9S259Uy5Cf8bzVk+e
 oJpM4i8yaPHPF4xniVLcpPoRhXv6ONstmuDDeWg4IwagiIZ0ySjqunAi
X-Gm-Gg: AZFdTZe9T5lPbjACko83Uu14thSlnVHJ3b/W4gRPI+VU4VJ3UFMwt50zLRIewbiq4AG
 nyu26x4/6Fs6CU+Xo7FJ1vuPmldv3EKoRXgZsanIHIRfNqM18WlzRm9e2gNgjUZrs+doDfO6iDj
 rmgND2bLeljcLd1Fv7bpimtCQ4evf69TOzzv0Tr9MgBTILd0gWTO2qCSKf47A/1yayoFPnirSBe
 JPoa4uMPYUzjhs0FXH3+pisecfnKhkjZbYvRHgUhVVS1Vz+S0h+ItNmgw3+mQuvxA1MQndHOWdp
 Rnw8aRIaV247c+uB1tU9KfPX+Q+01EU71jzsZ7nZrh2IVM3wo3PR+5zLxQCqFEgftJgLlS6bNoH
 evY87KlEjQ1BHAJfkKyXkSIau9aS2k1wZnYK8LHPr14x9uqHAxryvK+o5ucKnYX+UNdcJpmOLvN
 FmWnV6HF4jMDsPnif5DboIzr/3HoCzwtF7DQPbE7Yn8DPscin9iEOrntAzrkHQqSSs3E13QBekZ
 e4dX0buGtuP5SaxoUdTSEehsj8agqNYobQFBU3DvDBby/p3lkUq0ZoE7u5ZM3ELAeMABX3pxwbo
 7zynJsTEiU4pJkyc7JzMIY9pRe9inAUPllXlJzbRhoHTFe1vokA7nI7nMkOomtnCgHXx95Yy2HQ
 bOBamPA/DZrhK2RImicakvTKyS1PY8Fc=
X-Received: by 2002:a05:6a00:2451:b0:899:27b5:214e with SMTP id
 d2e1a72fcca58-8c87c38b7c8mr40461326b3a.30.1796273733095; 
 Wed, 02 Dec 2026 20:55:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:29 +0000
Subject: [PATCH 08/13] hw/timer/allwinner-a10-pit: Migrate from
 legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-8-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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

Convert allwinner-a10-pit from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/allwinner-a10-pit.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/allwinner-a10-pit.c b/hw/timer/allwinner-a10-pit.c
index bb995313ae..5481bef71f 100644
--- a/hw/timer/allwinner-a10-pit.c
+++ b/hw/timer/allwinner-a10-pit.c
@@ -215,9 +215,9 @@ static const VMStateDescription vmstate_a10_pit = {
     }
 };
 
-static void a10_pit_reset(DeviceState *dev)
+static void a10_pit_hold_reset(Object *obj, ResetType type)
 {
-    AwA10PITState *s = AW_A10_PIT(dev);
+    AwA10PITState *s = AW_A10_PIT(obj);
     uint8_t i;
 
     s->irq_enable = 0;
@@ -291,8 +291,9 @@ static void a10_pit_finalize(Object *obj)
 static void a10_pit_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, a10_pit_reset);
+    rc->phases.hold = a10_pit_hold_reset;
     device_class_set_props(dc, a10_pit_properties);
     dc->desc = "allwinner a10 timer";
     dc->vmsd = &vmstate_a10_pit;

-- 
2.53.0


