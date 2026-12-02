Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29054606A69F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSCHzWHN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgWC-0003gz-M5; Wed, 02 Dec 2026 04:20:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVb-0002He-4u
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:18 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVW-0007iO-JH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:14 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so8132939a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203200; x=1796808000; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bWIb9XB2sEvtI94k+dteTsDcI1g93sOkYwh+W+MQvLI=;
 b=gSCHzWHNsSSNztU8XAfkrKwuvOJW5oB/f0JKbrtIOOcWZD5AWseQ5r/qA+r8p1j2FK
 GPmfEtMaN8JYJTWYmuh6P0BFKFYjr/0V42Ul1HRZ6XBn6p2E75coV5VWut+7EttK7sB5
 +NllX/wlspMd6yMHtLp2kwmW263ETQnuuIvAMdOYE3KKomY2bHdmgOVHnMNF8R7SAhU3
 E7Coruns5iWJQJ3W1SIl84h5hPU2BWqadr4Sgqab6v69WLQR9cPG5CpZTsbTefM4Jse1
 FyBxxqEAIlWKrIaUz4aq3VUmfWtDOp/0/yoB/bjwgnOdwyPVGedMB3upRpsaiWTqM5hp
 UAGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203200; x=1796808000;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bWIb9XB2sEvtI94k+dteTsDcI1g93sOkYwh+W+MQvLI=;
 b=HJWrT/goVOLAAx4Kl/gyKRwrNNqK56NylWKMLjWa2B5yieOK8BusCdXtYNOEfJJmqd
 dA0wiM9SKH4LeeG9AlDVs4VR5x1fFOsu7HnlNSV7FhSARhLVIF9aglC60bQstnwSp38x
 uccpScMBFzFxX+bWG1wUI2pkUEu2kilub3gBmqTaselrhgKJyF5WUEh3iujsbqUKPj9Z
 QTWxJvGEGtQv09cEi+bXtJ6wOwBoMbHaZuijcSHwkwntVm5m+cBPUAsT+VSMxaYCs+uZ
 tSHISfU4W/6KXBX4mwWPlsUvgL9OlxmV/u2LxE7VKXdRtEgrybP3llW+h7a+j3a+Mmvq
 dhpw==
X-Gm-Message-State: APuU4Z8/jFNVnzSCgexMim0DMCfXiq0mWIds38zHVSeKsbl305flurkJ
 qJ08epm8WBHJA5vsBrimN+svK10XskuTY7/91AedPG1VT/wcjs1nl2VU
X-Gm-Gg: AZFdTZc6ztI+CER1RobvAjZIwvmkh/nv2VHX7rmQurh9MZeZiqVhLzvBsNUqhIQX32+
 S7bzOgE+eH3YF1OVRn1jhz3LserVbp9J61llyLaM0qNUMpPzWbDt9L2CMXFMmeX2yJ5ktChB9vf
 Z3evgtNwriC82/irpdKJVDO3hP6y1TdM3iHS/wdOdjsvsyNrUSH3DBpDIlYGr2v4Ap3Q7dEgMMm
 Fs+T8/qMLj1BIWq5KEFHKIpIvTPYilg9FiHCTU2Ay+C6uRQqIZnyuwS1dCrH9tZ4PP6hZh4cnYR
 rr3/lyauEd9FifV5Qouk+WvvVPY60g4AVjiJyjjtu9nD5Y5FbsGTw2jbvg/SvA2O/dEzHRxG718
 NdQRCuQfCkrvu0NNF25/kPMudGsKTJDEv8BL4eyFWYEotqbjcuiUu5vm4m1jPzLzesT+IjCnYZX
 Dyt/tcRRH8KdBtYZ0EGshFFajRw6KC0yF/7+QrWq5TFzl7cVBwqPTTncjbGIc/fQnjUe2m+YAE8
 sY1CDndwqzPwBFlUcj7PP1ELW0WMsMo81LRmMO479uos6mTdp5Huv+Gkgqc3Db3u4n0Isv5KgDe
 5dgKIN+6tm3TNHnKla6CRsgnaVRSJNvKwvYivP3nwXBVDaNNwJdTX0uQL7ZDo2Qny+d2nmqYahY
 oMjKu9JajkwFZGKFdEpO9182Z5ZFr2os=
X-Received: by 2002:a17:90b:3d92:b0:3b3:fd13:6846 with SMTP id
 98e67ed59e1d1-3b41c8d9bc3mr41283725a91.11.1796203199958; 
 Wed, 02 Dec 2026 01:19:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:55 +0000
Subject: [PATCH 04/11] hw/ssi/mss-spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-4-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
mss_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/mss-spi.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/ssi/mss-spi.c b/hw/ssi/mss-spi.c
index 3c118fc..625d0b7 100644
--- a/hw/ssi/mss-spi.c
+++ b/hw/ssi/mss-spi.c
@@ -137,9 +137,9 @@ static void spi_update_irq(MSSSpiState *s)
     qemu_set_irq(s->irq, irq);
 }
 
-static void mss_spi_reset(DeviceState *d)
+static void mss_spi_reset_hold(Object *obj, ResetType type)
 {
-    MSSSpiState *s = MSS_SPI(d);
+    MSSSpiState *s = MSS_SPI(obj);
 
     memset(s->regs, 0, sizeof s->regs);
     s->regs[R_SPI_CONTROL] = 0x80000102;
@@ -301,7 +301,7 @@ static void spi_write(void *opaque, hwaddr addr,
         s->enabled = value & C_ENABLE;
         s->frame_count = (value & FMCOUNT_MASK) >> FMCOUNT_SHIFT;
         if (value & C_RESET) {
-            mss_spi_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
         }
         break;
 
@@ -401,9 +401,10 @@ static const VMStateDescription vmstate_mss_spi = {
 static void mss_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mss_spi_realize;
-    device_class_set_legacy_reset(dc, mss_spi_reset);
+    rc->phases.hold = mss_spi_reset_hold;
     dc->vmsd = &vmstate_mss_spi;
 }
 

-- 
2.53.0


