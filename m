Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C70606A33D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFKZbxVa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyrx-0006h9-Q6; Wed, 02 Dec 2026 23:56:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrD-0006K3-F9
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyr8-0006q2-QA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:47 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so365902b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273730; x=1796878530; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Wj1Im4YDNqT38SenZhjfZSA39CoAf0gdxOE/jyA3TU=;
 b=fFKZbxVaUG0+JaV3Vg5kut/hxzFw900CvK4A76xlPVift8AuowenIMkHPS6VYzEtfa
 fCkNu3TpO0VCkBizOjC7PJVB+x68D2CNHNsRXQI7S3h9/zU2oV0+Yz69nWQfKv2EwhQc
 j+4bwUiWFQ3rCWXRgoqFQB1BE83QFeUX7KQWR3uGjX+SiApJtd7bwNzuccmZG1t04sfA
 +dSpeQPJUV7gbDSsRLI0CFkwGVkrRzRtyA58Z0rlVIEdFP1YbHzYC7nNbHaodEhHzV9c
 uQVPxt4vBkc3+Fvg5g7VuEGmpJ9Fr9Grd1eDF63xSUvm2owC4A00N3Lvf1I7w+vBSmRk
 6ejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273730; x=1796878530;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4Wj1Im4YDNqT38SenZhjfZSA39CoAf0gdxOE/jyA3TU=;
 b=k0T/e619Yjv6xzogI/K5b/6yK5pmy9uX3bCvpoNykyFO2WCtyn26lD7ZfDJ1wnLE0T
 B6rydUturdpMCTWv0xtyQgfIzpxJeDjv31+V3jXT6eOfCQy9rB/76WJTGeL1cBg3G3Kj
 mp34GIGWtBME6Sx+wiql4DSaXz0nbJy4dEhpHu+3y1boPrPAEHikFnr9Q0ax8HqTt5qW
 xTHmQYr47Xo0+UxOakO4H2CAXD/4Ng+ZGnujIk/4j+Ur8qE/wHqwn/WonDByR2SBgmvi
 wmu5MJtA0ZeZ5NKczufc+BHS/XmwXOmEqzP20NsfE9MCTlymGek5vaiuIMEB+5mmFPwS
 w9Ug==
X-Gm-Message-State: APuU4Z9gJ/1kDIJCmx7tI0aAAPvprp2CGrvjr/00CnVMoxzXn8Hh93q8
 1wlLdis2K6YhAUbfvZtF33vWykaozyxuBXWwPLqJltaiKur+4jz7xZ3r
X-Gm-Gg: AZFdTZeMwXfoUM+D2Be/OC4V3jjv3MeDLjKFI8THzBILNzPCln6pwGasPRPQBjbonXG
 5O0cGBTjCir6mBYKYn+t/cfRWRa4WqjTf1NIefx35PqX2vUlU93KCW2m+CbmN5sLlorwLnaVThI
 Eam6OyLUQh2iKYlFnCnny4NxiCYgcpURqjlQRRS9N6LeAeq3FvdT0KTnCd+np4mC7CPomsI7jcj
 wdOHUyeNZ91MMnkgBQt91F2oKfudkIpMiSFCVJAgobi5swPutQ9GXewDIzsaP06JJdrRBfGsuY5
 +B/3FxUbVBIn1KpBoBUcwhq/U3zCd1bOl2j3G/LPuPb5mFifBngBh9qfIp5TN22bpn8WE4GD4qW
 3ccB2FSSSUEu1KvXMmJ1tvoCSeidj5Rqb7y3tzyQ3LKYV/lj9X1m2p0xCPvjAjHfKqZXxbknsy6
 mc+ujeXSz1uwHVUeRoVpv/EOgSe5uZdSHaIO8VsX0TXcECYnKW86qAVeEJrEwejuOh354nPd9Uv
 mKxxxbxOVfZWR6UTKu26YR+XSNafoJGBK19iVsTIlY6oJfac5pSHiK1VqYnn5R1nhAWJ+L3xNxm
 ecw1VMQp7I/x/HRDJ9m+LLP2rlanVxC3lKVhWUfrxw2+JSaokak+5tYaVftNf73pWs2RAlKszHl
 qtImOLCV3mhsE+BF1bp40Y47jk+wN+/w=
X-Received: by 2002:a05:6a00:e0f:b0:8a0:6317:aaa4 with SMTP id
 d2e1a72fcca58-8dccc802eb4mr611083b3a.22.1796273730561; 
 Wed, 02 Dec 2026 20:55:30 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:26 +0000
Subject: [PATCH 05/13] hw/timer/cmsdk-apb-dualtimer: Migrate from
 legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-5-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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

Convert cmsdk-apb-dualtimer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/cmsdk-apb-dualtimer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/cmsdk-apb-dualtimer.c b/hw/timer/cmsdk-apb-dualtimer.c
index 0f57f01aad..9ef1362ea3 100644
--- a/hw/timer/cmsdk-apb-dualtimer.c
+++ b/hw/timer/cmsdk-apb-dualtimer.c
@@ -435,9 +435,9 @@ static void cmsdk_dualtimermod_reset(CMSDKAPBDualTimerModule *m)
     ptimer_transaction_commit(m->timer);
 }
 
-static void cmsdk_apb_dualtimer_reset(DeviceState *dev)
+static void cmsdk_apb_dualtimer_hold_reset(Object *obj, ResetType type)
 {
-    CMSDKAPBDualTimer *s = CMSDK_APB_DUALTIMER(dev);
+    CMSDKAPBDualTimer *s = CMSDK_APB_DUALTIMER(obj);
     int i;
 
     trace_cmsdk_apb_dualtimer_reset();
@@ -537,10 +537,11 @@ static const VMStateDescription cmsdk_apb_dualtimer_vmstate = {
 static void cmsdk_apb_dualtimer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cmsdk_apb_dualtimer_realize;
     dc->vmsd = &cmsdk_apb_dualtimer_vmstate;
-    device_class_set_legacy_reset(dc, cmsdk_apb_dualtimer_reset);
+    rc->phases.hold = cmsdk_apb_dualtimer_hold_reset;
 }
 
 static const TypeInfo cmsdk_apb_dualtimer_info = {

-- 
2.53.0


