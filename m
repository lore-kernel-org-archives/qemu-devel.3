Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22554606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOYAhQiT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYflk-0002b3-MS; Wed, 02 Dec 2026 03:32:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflF-0002YU-FX
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:22 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflA-0001Ht-S5
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:21 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso8890745a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200335; x=1796805135; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JaqN7ZIhCXdpqT723CN1hoAb6GBW1uaZhI1+E4l3QzM=;
 b=gOYAhQiT0jpyUpnsRRn+xSEVWKY15MDFRGeX8n0ZR2j7IW5GHS9QkgbpF4Yp0/qIG8
 v8jOibYB8GvEocXV+ZM5LldWStBdeGpJDmq1kKNE7OOCNVTJPZfnowO1yFqVHD2/DLZz
 2iPx+zDT/r6AyQOzCDxAPatGV8tT7X5eFfje8XJrruuAo8pgvBnmPRtkFXlxqi8qErQ+
 rd5z4tJKzaAEWG84M2F3i+ByvOF7daxa4hTwWXFiaaWsjAcjoDS9YagwBbA2qjzqXp9d
 0xyaP3SqcvmqmcK4R8axAe3rIVtYrQqljp1lNVF8IL3pcrUwlvTVHn9bIzG6EsVa3HVZ
 BPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200335; x=1796805135;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JaqN7ZIhCXdpqT723CN1hoAb6GBW1uaZhI1+E4l3QzM=;
 b=MBBzgSxoZ3IPJAjEXJXquXyTylWnBp8aXccIb+Zu6oWR8KU2vAGAb8TZ9EeTG5CtRC
 gDXItr3v7kKBbWRBpUVCAWmsZ+dzBSxuUCS2fmfHSuluH0niSji+jBoIY9HEcMhUTonF
 WNmxbGT77k1TUssQ8r9VDqtM7jFsgxWLd6vibBP+SI6MQ7/4ava2CGKfpzfU4RFUosAC
 /OI7eUVDFpoUZf11aoi++valxtqrATvZZUpFDM+MAb2pqL+4/KPkoui4CF4zSWn0XejO
 vscZZegYr6cLiKAi58EeeGPfrvhXk/vwkpX9Zf7WYhkc92oiYPIn/SlwZl1yB8hDbKGW
 pCqQ==
X-Gm-Message-State: APuU4Z/ZyjPSgYlBpMiJsOta21xnysO8pOtMJ6AgotGVg/vyRJ11GJnS
 UOgNwwSp9jOz4kyf9CPl60Gc28vlRtUYEaTDWNUpVLOylDoK3lQ18bcs
X-Gm-Gg: AZFdTZcd+uybHeyYrr7ztz0OXWWfdsnSuuWK4uB+IunoBqrjoysD+TajPrBy6DLlXJR
 S1wCpX8tot0+XNNjIob9OdCsXbqL+HGwKUe7GjBfyc4tfhmKMb7Ph7FeeLEFZNNn61N6PMJ0tAv
 sIPfReLL4X8sLu1z4w0VzfPB0bnmng2BTIqpoPT9rB8VqzqJ4S7c9sM7sx05f1gXBH61GCcT3Sp
 cX7cn5eNj2ewExPEsVxtTJ5VBbSMkxqp+MZAB1OyuCaY/L/y3CB0E18HsEEJiMe8PHEKWyhl4Kv
 MPyoP6Qx6hHB3NhyYCJ7zL9WjL4O/1aznRWOty03siLFZEDafz2kZoWwY/vxmMoJO8wef0swE/w
 wLIZJY/DDnbe2IWP1R7eU96dUpmK3LFMBSc+EoK82cxNsBw6eM5iBYOuX/UTQZKzO/Oj/GdsswV
 +j/1rVh4Ww7qSTqbsARXsCtljfrJXLH8VcNcgw1YnQHSEN/teRdcNsJo25s29a8VSWP6mHw8Wcg
 qZ48E7M/mr+zjrvsyRiYqq1iSC92ALgfN6L2k0gcwbYCHTfLwN2fk7T/G2aBiJGf7RhxDh1uufd
 yH8nn2MnyQUigobrey4facpkr0k6jt5S6mLpkeA0UMAk8S7bLPwVaGtYewuymaiy28Ag5PBWSAy
 zvnrVK3Ec6dPTF4DPJDc/341tLPFBrDc=
X-Received: by 2002:a17:90b:1d03:b0:3b1:96fe:f5d2 with SMTP id
 98e67ed59e1d1-3b41c9bacc7mr42256270a91.65.1796200335443; 
 Wed, 02 Dec 2026 00:32:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:09 +0000
Subject: [PATCH 01/12] hw/gpio/allwinner-gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-1-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
allwinner_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/allwinner-gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/allwinner-gpio.c b/hw/gpio/allwinner-gpio.c
index 19176e7..e995c35 100644
--- a/hw/gpio/allwinner-gpio.c
+++ b/hw/gpio/allwinner-gpio.c
@@ -391,9 +391,9 @@ static const VMStateDescription vmstate_allwinner_gpio = {
     }
 };
 
-static void allwinner_gpio_reset(DeviceState *dev)
+static void allwinner_gpio_reset_hold(Object *obj, ResetType type)
 {
-    AWGPIOState *s = AW_GPIO(dev);
+    AWGPIOState *s = AW_GPIO(obj);
     AWPortsOverlay *o = (AWPortsOverlay *)s->regs;
 
     memset(s->regs, 0, AW_GPIO_IOSIZE);
@@ -428,9 +428,10 @@ static void allwinner_gpio_realize(DeviceState *dev, Error **errp)
 static void allwinner_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = allwinner_gpio_realize;
-    device_class_set_legacy_reset(dc, allwinner_gpio_reset);
+    rc->phases.hold = allwinner_gpio_reset_hold;
     dc->vmsd = &vmstate_allwinner_gpio;
     dc->desc = "Allwinner GPIO controller";
 }

-- 
2.53.0


