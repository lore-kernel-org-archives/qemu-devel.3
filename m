Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E95606A33A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuWeS2cS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfmj-0003a5-PZ; Wed, 02 Dec 2026 03:33:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-0002am-QP
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:32 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0001pc-Kh
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:28 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f04fab527eso95625435ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200344; x=1796805144; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vmUL049cVJvoH4mAsb6eeGRqdcEu1mW3C6n9qyKARFI=;
 b=BuWeS2cSCKTEoHp7f3RONKUydPInn+D9i+P0JKfUPTUatUTlRlpiQcShVzUgubGe0O
 cyRhLt2rt6Dhgy3Qow7vrg1nO0r8XRdbgG2PFOF9VInanmuSrLjpX+khWqaoj+/t+Izk
 As/HOHev1loDGX8pUBjhPvgm2uRRDPHFJvAUt5ZlsjndXykeve+G3AN6HZowOaDTYfPs
 mcOg9909PM3xJFBDmg3JYUFHOUCUnVnB7Rg/2x3rdC8Xbo0ezpHZFmIjdObKih+CF0/Y
 hmU/VA0iMH3Xnc0EopVFejr7EdfsM6F20CpvSS36yOHf3ENx8GjkwMnuGf22/vUwv4iK
 FoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200344; x=1796805144;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vmUL049cVJvoH4mAsb6eeGRqdcEu1mW3C6n9qyKARFI=;
 b=GsC6qnS13rP4Zp4DahtW3J0otSdypbKtp2ct/Tt5iY66GqI6AHCnOysdXC1IKfVPl8
 G8nDz5upsKrKFAOlE5qjgobNK2lujUGyxfK+hCTwGiASUd4YMmUDjhh4Oc3k/eRIeofM
 48NEP4Ng+dQnSNS9AsFdhxizgQDYDkSF4pv6gmgP2i2D+Wnl096T5zpEDHydX4Zt9CLh
 GRawM9B7r24EHeY59w14qlRNPWULzpDDh0YfdJSyxK8WM4CFG+V7fR2sRxK+owYM2kk1
 /pAjTwdID7PaRK3dcmjwNJD7BCmaaQgX8uA+H+zAmkxC7MJATFl6HuiBVQY+Dq8eUq+e
 IrYA==
X-Gm-Message-State: APuU4Z9mZO+HsPOnKPMCW4VlqZxqHMeGLgNQER/JxijuWTD5P7XKqu93
 488svZu0xIfgIm+uVCyMwZuOjIqyYn0bPbWaDlpZaVpCPuo7Fc+5pQxq
X-Gm-Gg: AZFdTZftJkKLTsTs4/47ffUtJz63I0uHNGCrpWua/l9DpQr4dDIAHGTOCpSPson94IH
 ka5mvycc+nLdmU3RdZdvWtHia/WzUM/xFUJcgpZIYACrOnmZ2qBIcrc7YYSsNAnc1He7QTrz1JR
 pQlrtIIZPE29wqPqixRGYZgVRmwTVmqJCUfifnrP5Xg344XMPmrYCJzEqdVrXPbV8FM3vTyf+9c
 dlU6QzH0hUgWvvcWX017y0hNhVCDOByGnnYa9Qm03RCtV9XAoGo9+A1mLrEuhvrBIhRVIY8YAnn
 aw1dnHNWb6Fv1wYvxrOwrjdaG69NuViAtYVv0otYNP+hwZVTr3Vmanm6AMHNK9/EDgOEYplfics
 b8Jl5LFho0bix6bWdYFciTPr8vFv4rY1JO0uDrMnEl7JQPHF+X6uH8w7VirCzzIDz2JAdmg1XLM
 v1vTukKGigZzxtxzHgjDgaLuAsDA6kBhtPkPOID0TH7txCiGWv0q62dFYorub+kvVDqPuwGbghj
 cCXIACAa+SIq9zbMHuA6AMl1tZjLuss/PdJE1tr3PFlnugfR59Av+35zxwTsqfkmd/0oHY1zP4j
 4dt0Ms984rElMcqSjN2idbXkYnZ73l5JHJ+I3Ajoy2BHkzfYKz8JFHaJeQ7qZ7Ju8SSseb5ar5P
 8MMSAfWLZu42SA3DjYHact0I0o6YtVdo=
X-Received: by 2002:a17:90b:4a92:b0:3b3:fd13:683a with SMTP id
 98e67ed59e1d1-3b41c995b82mr39460001a91.59.1796200343634; 
 Wed, 02 Dec 2026 00:32:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:16 +0000
Subject: [PATCH 08/12] hw/gpio/nrf51_gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-8-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
nrf51_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/nrf51_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/nrf51_gpio.c b/hw/gpio/nrf51_gpio.c
index 567eb1f..bb46ac1 100644
--- a/hw/gpio/nrf51_gpio.c
+++ b/hw/gpio/nrf51_gpio.c
@@ -258,9 +258,9 @@ static void nrf51_gpio_set(void *opaque, int line, int value)
     update_state(s);
 }
 
-static void nrf51_gpio_reset(DeviceState *dev)
+static void nrf51_gpio_reset_hold(Object *obj, ResetType type)
 {
-    NRF51GPIOState *s = NRF51_GPIO(dev);
+    NRF51GPIOState *s = NRF51_GPIO(obj);
     size_t i;
 
     s->out = 0;
@@ -307,9 +307,10 @@ static void nrf51_gpio_init(Object *obj)
 static void nrf51_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_nrf51_gpio;
-    device_class_set_legacy_reset(dc, nrf51_gpio_reset);
+    rc->phases.hold = nrf51_gpio_reset_hold;
     dc->desc = "nRF51 GPIO";
 }
 

-- 
2.53.0


