Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B09606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akwTr1fx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzJj-00063V-Gm; Thu, 03 Dec 2026 00:25:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJJ-0005ux-L8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:51 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJI-00009T-1P
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:49 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b600fae14dso5461334b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275486; x=1796880286; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8zujJt2kpSPeXpZCQoRqEqO0GDrADrDpuccZRp5Y6KU=;
 b=akwTr1fx3RhfGSypVea2NITjDGbQKioUO0p/h0CuO85qKzBXwDGH2qo0Z2i5oZLaEz
 +MmtoTcwONg4qHmzkx4V/siqpkyfkYxDkXIoA9mzikWxrBt6z0XGHAwpLO9hMMf9znUN
 /JUUsw6wn2fs08qMffJkTSnbK6zLF9wn7FmSsef1SHUQB1e0hh17ObL+63vDe+68YSSY
 D5Y65udrlf1p2862/CqMA1o06PpX/OdjjroyO/34wa9YayRYFLbdLr94u8f929oh3Rfv
 9D8sJvhwRZzLeJlyVU0N4IKbbXClMFG2U5EKYNRR9jRVaE3fngrZrtM7VRZkD1WKf+iW
 9uWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275486; x=1796880286;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8zujJt2kpSPeXpZCQoRqEqO0GDrADrDpuccZRp5Y6KU=;
 b=0O5en4ue5AsJzq2GuokPWijYBvlk7aOCPHQqNa6b4glMIFP3AsUcECSSqXIFHEif9u
 kTmfuTJPqYuPFqPIotcldDTHN8ymmo4gdOFyww7VJZ/xR9GqlNYn0XLjbQPMculoV7ya
 dKkklDbZ+E139Sf/lPsGYhHp5pcrq/ARXNyL0092ReeeOBvY6kR1np6cPWRnduG4hOcI
 tyWGjHlyhbxBNaFqw+fmoCFphj/kXces9nMoKhbgMNr1zFoSvvd9bUgPBiw9VhDqCg2O
 tfcAR7ykEC+94geoYpP0rrRd+WSb3qgb6l/AsKI3mKNiPo0r5QvTexmZCtdAaCZFieEr
 Ujgw==
X-Gm-Message-State: APuU4Z9Q3nVBT05fXhysbslPApNX+bJqaef84Z6TnSOW9vS9WhIf0BKd
 QMS3fRFNowiOGAx7ew0qHqH9bcgOPcZ84kjpXn5O+uQz9M/WuXCwiafm2i2ZezMU
X-Gm-Gg: AZFdTZeaya8RLf7WpNnPRiWahbM+n2Oex/JeSzTueN/3H1iZtZirwDhTZkAuttRmO6t
 EG0TzT3mV5dH1ZZK+HmHpsPGJn8d3Xho13H+j9Pt3CeFo8rUNV63K+eRbyYvi3rseRP7HUTD9pI
 0IWkUrDauVYfGAcpRBA+zwOz2NF17VegAR49FqSLi4G5BNDSJNwOICHy5QB4cwrfO/73O4DGQsy
 ScMu5cLQoYmGRJLVAO8dG0ICY7gx58VMg/5S78K+xb4+hJm0HrD2lYsbBgE/VJf89KYHDpV/QHN
 u01m/l9Z+TXfrhpWjV+zJkilV4gjdzNCGfYBZaiu1ju0nLLNe3q8JThyqkUec2BEadpWfzc/o7P
 i06e5TmNEOAm+PxBdFRDyhrSs5Roko7aGv7tL4C2ATTBaHlX7hpcmqiWfY6tHUOPcERtUTf4DDn
 9KPHAf/kbfN8CSssZgXdvlTdoIidGpw4U513R3FIiTMb0ciyb3XW6cWDRwCM5Bj6ES9icEz1O+9
 UpeyJMbn9kwkv7WTQiHJhwHk2dVIt/1Cb46edZjrZET4VVkFVfHhSPEEO/GKRu6e9y/eX9aKlqE
 NykUSV+zs0jfASuL2KVovK2kVuC9QB+LNXtF/SBGxu2CKmTwG+pblKCYU8Wvp4pzd21MF4iKbw/
 t/fSeJz5SvUp3SqZ7eGdPZek8ceb/ZZE=
X-Received: by 2002:a05:6a21:1f8e:b0:400:bd0d:8e21 with SMTP id
 adf61e73a8af0-4014c7554acmr41774028637.32.1796275486392; 
 Wed, 02 Dec 2026 21:24:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:41 +0000
Subject: [PATCH 2/7] hw/intc/bcm2835_ic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-2-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42f.google.com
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

Convert bcm2835_ic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/bcm2835_ic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/bcm2835_ic.c b/hw/intc/bcm2835_ic.c
index 262a620968..9926b38b0b 100644
--- a/hw/intc/bcm2835_ic.c
+++ b/hw/intc/bcm2835_ic.c
@@ -186,9 +186,9 @@ static const MemoryRegionOps bcm2835_ic_ops = {
     .valid.max_access_size = 4,
 };
 
-static void bcm2835_ic_reset(DeviceState *d)
+static void bcm2835_ic_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835ICState *s = BCM2835_IC(d);
+    BCM2835ICState *s = BCM2835_IC(obj);
 
     s->gpu_irq_enable = 0;
     s->arm_irq_enable = 0;
@@ -231,8 +231,9 @@ static const VMStateDescription vmstate_bcm2835_ic = {
 static void bcm2835_ic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_ic_reset);
+    rc->phases.hold = bcm2835_ic_hold_reset;
     dc->vmsd = &vmstate_bcm2835_ic;
 }
 

-- 
2.53.0


