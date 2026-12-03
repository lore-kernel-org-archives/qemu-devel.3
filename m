Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F286606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8y/UJvU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz5F-0007Ju-Bj; Thu, 03 Dec 2026 00:10:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4p-00076x-Bh
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4m-0006B9-JR
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:50 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso7137535a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274587; x=1796879387; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J/YoE6DoHUWrZK7WLxlwkd6sG2m06uhvxcZ5csLm8TE=;
 b=V8y/UJvUNf/9qF8xr91bhzDWFWrPGUC36z8hevPhxzRZfa44X7F3U84obZxxnWHsaH
 QkEzZEPdPcXDIMG+XSIpJP3rAx/4zJizoq8YGhMBc/O28OX3/z7q8gyOueRTmz/V7a+g
 +FIG8eOOFivEcvs3XU8KPppC7Sl00E2puekFl3FzvkIBxCR8hKZ3f1L5yc63TpM/SPd8
 v064GAsEgz66q42hKRViZsTuB+MRqa7Vy6ZwdFfiTcKE5M1lhlzOgkux2SUQggTEYZxp
 FgHGoQjWdPOwrz+dcHoMw+lP7wgJWwrnUKyAR9p7gOzcpApRLzTP8Lm28IOIjbHikb0N
 Wecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274587; x=1796879387;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J/YoE6DoHUWrZK7WLxlwkd6sG2m06uhvxcZ5csLm8TE=;
 b=TmSE7l/7R51E3rhwXmyqqP5FO6xwjmgwTc4LdhxgUsb1Mn3xAuocQH3CV/9e58Bqoi
 eCcxie9J2cCs4G3hOmndrk62Div88FMW44TZZw6uKdSZW60vNxAnCRTyaf2sdMpQZFl5
 CddH2jf018iXdOOUdTSfpwhoIjBh3nGtL1weTQ9QHfSQQv257gR/UtedRJ7xwRXTCE+4
 +lKLOpQJV4kefYvggP7Y+GsitUcu0qyYe++vb8hRTGKL/F1pIW0vJF1spiXAOS2x5wpa
 RVPVcRkEq4pcSNIvlvDmTqZnj0uFs0+Cv6vUDSClo8wYJxisumWCedU3kGdssGogkFxh
 Jkng==
X-Gm-Message-State: APuU4Z/66MIFRp+AI0stAWyCDvrPhpNJuxo2RuktavVYz5wbTr0n1WgQ
 h/IshS7Fdb62Vg9D7/J8SRxMnCfHhDm86ALoes7XdfOHC7G6qxOjZx/a
X-Gm-Gg: AZFdTZe85TfjRCIZcTfnW5uxZAPwslTYtVRfedccgv45cZVTGgP08lS2zzXIWXSvPg0
 HcpLK5OBMTepLDnw5kVNLll1X/z3BLuRQ4YHnCbwCJv2BzKPSD7UyNbuCAnp2S0Nhsu1akU5Dc7
 EP4ZDmh9gEaUc3KS7gdg+1fBkI2zD/hhcv5gu4IppXrtciicCTz0owUda9XO67kbwG2MvhFflnI
 100BM+fPBWrrWB/XOtsUb4KrrY/Guo6Cn2B+eMQii719bUY2q231eDAr+rYbz+2N5B1PXCZ4qss
 doHS3LrNtebxEEPodBtE3zblrkTHL/y7A4gTdWchjFii6iP+I4ldkbuu7ZquIJW9g0Y2QkxlvUE
 cgK6lG9rk81WYEgfjU9zqQdDAChT5yBHBk0Cb45tGcQF5fcQXT27slw18/qpIzIQU2NzSafvTCm
 1l4Om08+C0F8SpXpIacwEC0NWb474GPatAjv7wg6USPaSommPKf3sX4c9XIa7A/hCBqe9L53PJB
 oLCfsi7wW3SLqtkBXE+SCkJtqRM44F+AduZ6Qh2Je4cWNYuG1H7h1M+8L+ZfqEGMST14SvQ+3JV
 Tq6ceBDaE9NWTEtWL2OgFwr9Vfezvb/9RLgHOaDAL5xbYYt7E1+u/7vs1NXIF2fTKixlfO6YNdo
 +KFcmS6njNDnMZv0Y85fZfw6RRDKwUY0=
X-Received: by 2002:a17:90b:3810:b0:3b3:cb3b:1965 with SMTP id
 98e67ed59e1d1-3b41c8fe1f8mr42758479a91.16.1796274587020; 
 Wed, 02 Dec 2026 21:09:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:44 +0000
Subject: [PATCH 3/4] hw/intc/xlnx-pmu-iomod-intc: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-3-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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

Convert xlnx-pmu-iomod-intc from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/xlnx-pmu-iomod-intc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/xlnx-pmu-iomod-intc.c b/hw/intc/xlnx-pmu-iomod-intc.c
index 0d9e85473d..801dfe59ab 100644
--- a/hw/intc/xlnx-pmu-iomod-intc.c
+++ b/hw/intc/xlnx-pmu-iomod-intc.c
@@ -452,9 +452,9 @@ static void irq_handler(void *opaque, int irq, int level)
     xlnx_pmu_io_irq_update(s);
 }
 
-static void xlnx_pmu_io_intc_reset(DeviceState *dev)
+static void xlnx_pmu_io_intc_hold_reset(Object *obj, ResetType type)
 {
-    XlnxPMUIOIntc *s = XLNX_PMU_IO_INTC(dev);
+    XlnxPMUIOIntc *s = XLNX_PMU_IO_INTC(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -534,8 +534,9 @@ static const VMStateDescription vmstate_xlnx_pmu_io_intc = {
 static void xlnx_pmu_io_intc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_pmu_io_intc_reset);
+    rc->phases.hold = xlnx_pmu_io_intc_hold_reset;
     dc->realize = xlnx_pmu_io_intc_realize;
     dc->vmsd = &vmstate_xlnx_pmu_io_intc;
     device_class_set_props(dc, xlnx_pmu_io_intc_properties);

-- 
2.53.0


