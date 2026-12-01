Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B971606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agaXQriE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJe-0007Ju-Ri; Tue, 01 Dec 2026 13:10:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ3-0006kz-Il
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:25 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ0-0000Wv-86
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:21 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cddc250d815so4692964a12.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148617; x=1796753417; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=drpIuxjtGIFw1IOWMIo3VmOrcXEHj7W6Uw2r3zJq9OM=;
 b=agaXQriEvmMGGy3LJCJ0pDZCEBDBMZoyknM7wUGImnHKoM7HhwyFgfpI+5MJSIh8lj
 AbTsqzFpWvMTSLBIFXYgIbLu7COVVpE9Lfa1pmkidZRHB/4iSOG2citQnp7XKVC650Xw
 xpIqxckEpGx7KjANTC176pG056WUdrzi83hUxvAzyOXGRqg9tI6lJ6it0TwEn2qOJ6zl
 Wqw/YP4hzqF1leIII8B6nWv9vcac6GRAGcePBPmUqODXI6b0CogEtWhzqDfVu4QH8Jx8
 Lojf2YQKVxPToB+fwQtEsHbKx6UJzzOaWtTCSQ0tDoDxj6pKU5ONfvlwWpAGRL1/0rPY
 ouNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148617; x=1796753417;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=drpIuxjtGIFw1IOWMIo3VmOrcXEHj7W6Uw2r3zJq9OM=;
 b=hXZFkZDMjJ9ff0jzYv3yH4yIDs4JzpEIeiJEp6/ymKfQzCbpDJRdDjOHsnkJCYx7o/
 73T3LlP1uMRqB5X7m99+IMyxoKJSxJbDARMP8OCeNEaEWIwe2CZfFRSe5M7xaL0mvrEP
 4f9mDFl4aK3SRWEWus4zWOlk/jduOYDm27zMtP/21e9PSHKABOSlsBEOLXVknTFKlVYH
 JUswpWoxlJW/vlVS1gZY4g0SOczo/ElqOhUAJjnEeCDDegoeRC/6YM16dfoAibcrrqwg
 lJRD+HkRuoGqtSTKPlP8as+ZzNNUiKpvke4VnLpm7zwbnJ2SJvEPE9LGRXGJiAvB65fT
 4aEQ==
X-Gm-Message-State: APuU4Z+Imdfuxl8CJ0wESjAKfJJbA5oL8cm+yMCh7DVjPZYNQqQszqla
 z4IDq3NzXQHnishEABL0TQJYZtcTUHZO9j8olBTK7x+rTSf5TDQ5KeAi
X-Gm-Gg: AZFdTZdokemnRrIPSryBI17RaJGqXmrDFRx/T1uaPWQbCOdw145LFK04JDGZW1tD8uV
 JbsRycaJYcvihIeF8oqqAqfP1CJueKbB3+7PJtxWSNCVrvT0wdJ88RYusHbRr23L0GoDWerXVTV
 KJgC7CXRYkPLd4Xv0ANigi2FAaKDFUPHSAcskzo00tSSS7C7IkhD8WEH5akqQC+m/ZJbws++1/2
 Bs8U5mVA/1DuXZadBcfWOuavBSxULgwY0U/c7D01wJ0E01Zamag+UWEYUUzI3k9uh4+v3Sobb+d
 tv8bdGzJHwvY6SiOzMDRy19Tn2YvaQ5a56LlbgsFUs4YHHFF9HbsZrGznXH30hAqn3wa61oMzTk
 vC0twcSuBHmTwdSwksOrWcQcQn8QqxwDKluGuPjgsR66nDO24r7L7TSYdMjgefDUzZZYhjYafkf
 GB4iXfC48lU0ddZtbofrkaSNANTsW1LgvEvPFwGBru1nT/PCaoTGnUwNHAdUYRtM94z/aAiQqS7
 vpvsk+Oj9q8/uHK67CoJD8al02fLyqgKZby1RZ/kgmTG7RIT5hHGwBZZHh9xzpfZvIeGKhu2M9Y
 SLeDXxDa17gbqBCieVq2UCeE/NPSKPEpJFtyhNoaePL4CFFj6Fo2yI3a3rCbJo8J6i6GmETO0z0
 7JQQb4WD9dxJwG2ESsV1SU7whvVYFsEiW0mb2XQBEdOKfXMS6m0Rh
X-Received: by 2002:a17:90b:5543:b0:3ae:8106:6074 with SMTP id
 98e67ed59e1d1-3b41c8dc6ccmr37579918a91.16.1796148616440; 
 Tue, 01 Dec 2026 10:10:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:12 +0000
Subject: [PATCH 10/10] hw/dma/rc4030: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-10-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x531.google.com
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
rc4030_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/rc4030.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index 546ff67..9676b6f 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -526,9 +526,9 @@ static IOMMUTLBEntry rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
     return ret;
 }
 
-static void rc4030_reset(DeviceState *dev)
+static void rc4030_reset_hold(Object *obj, ResetType type)
 {
-    rc4030State *s = RC4030(dev);
+    rc4030State *s = RC4030(obj);
     int i;
 
     s->config = 0x410; /* some boards seem to accept 0x104 too */
@@ -706,10 +706,11 @@ static void rc4030_unrealize(DeviceState *dev)
 static void rc4030_class_init(ObjectClass *klass, const void *class_data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = rc4030_realize;
     dc->unrealize = rc4030_unrealize;
-    device_class_set_legacy_reset(dc, rc4030_reset);
+    rc->phases.hold = rc4030_reset_hold;
     dc->vmsd = &vmstate_rc4030;
 }
 

-- 
2.53.0


