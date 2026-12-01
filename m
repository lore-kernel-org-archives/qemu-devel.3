Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF680606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sc5kmKal
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJf-0007Q5-At; Tue, 01 Dec 2026 13:10:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ2-0006ko-Dh
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:25 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIz-0000UA-HE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:19 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cdab938dc83so4792894a12.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148616; x=1796753416; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A/GHd8G9Z6zIM+qaSUSVpRj3TrLEq46LikHaz+7znPY=;
 b=Sc5kmKalXLlqU/yR7NJ1j0Li5ta8GpyUGB7kYQzI30DorPJ/n9Ep3MOtOVe8s9DTtW
 Z5YOimmIuXCeisjcQb4HLYZDjW4f+wQK+K4UB6qyu8274E6nqa9HIXGd66qCik3ai2B8
 +yMNOvabxFdlgFDE2l1uDzPt/W/P7l3g/JwuRKNoEdcZkNrDBcuAOCPVoj7+0jOm4YwV
 /4Kcsft16CiOunkXVCJcWNhaVzhJhiSgfrsOa5PV2VHhHCj2svOMOedOXR2h7U23lyoa
 6vMm/ptDutI2JQpWmcQtbMfK/Z8JYl6sXpKDaUeI74ilYcdtJaAMNpgJmlRReoclB9wy
 WcCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148616; x=1796753416;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A/GHd8G9Z6zIM+qaSUSVpRj3TrLEq46LikHaz+7znPY=;
 b=zYUc9NAvqGTlNG9u41K8VmoiwTmFdrbMdzaKqTwOq0eCmtYaLhQoUpZH3Vt4isragi
 exIlUAaEu5/7vBnJkjqtPN79CKA9kyINEGOJZMvoBM7fppSC9FzAZkFUQ4ZiT4njDvl1
 U7t0OMMertUZsPbxnYACZKQZ7ZMxCmpvEh9j5xGjibaHp+2S+ihKvIgyecTFgkFZoiwo
 lfWXk9+1AjTc4oL2UV82I7KuY+rG/DZ50HbAcGpVMCBv7cDLf3Ur7ALoOfIncQAV/4Xd
 1q1bdkMpNTwYQiyn0WrzH/i97DL6d5WU+C2Ph+2IJSjS33XFa4xYo5i/P4nRq9KVtgoN
 wDPQ==
X-Gm-Message-State: APuU4Z/qyvsbQZWBnlbygz3km8rPkrvVJ1gJphY4jwcPLJgd60hzdLZE
 LJDM2he4u99A4/jWIj/rskD5HLxB2nNtCdJuTygxLw+cqDGNr4fj4L3V
X-Gm-Gg: AZFdTZcD4OVGr9h/7Yi6NJJyoiMYI5wFuO1diHQebBxqu1+asOYR9ATqoGq3VC0q1J/
 I2CLYZTn8Vt/PyQnCA+COjpV4Eddlu06zrma2/iYXMwmY0Zpe9qNdQwRa1el6fEVY0ulpWtnk+0
 LvKsaWdfFcMJ1sVKL4jiLFQY3Kkdq2Ylc396cAeiyVZdyjb4XlHS+cGafAFXfGh9D8G8or+j0V4
 C4xVMBaD/BvJ/Op0Fdrthh1KvWJK2bkRrrZEQPUXs/ZIr1lqfsPy3hHVWJTdT4woqowh4wJ+vTP
 8xVXNEnNweZLkzdr/CFtiR9rMVjuemMlM6f8C7ubDRwSYs2LWNND4oOW/Wd/Rx0B5g61vWaj4jR
 HVgg/dS8pWViq4FxhbBZVao/qkueMw+GQcnxZg2VGY/n8cKeEXxphEKMrYFE9IF+a7J2NE8/4nw
 eokWaKMCUiY/ml21b6IYgeqTX73Q0VH9iicOL8ANwtIcKgpV2UxfvEGnEzEDhIToNjun3ehrEsR
 mWMyAhMmMQKCsam/2lPGaH3TfmYP9zKCCm14yb2GkXXwjwpXhFJTfLCA7BE31PNDC1L2WJezEYE
 zF26klEqz0r8tTXdjC5hV/jIDa4cAaEtzmfehs0xjypSC9H9BSsZFsRyobTB3w4sCk7OlaoJy+5
 CRnBxMNFsJf9mmYGKnMCvcsdi20TeEIzYc5gl7HZ6YwZyWRJL0ies
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id
 98e67ed59e1d1-3b5728d2f81mr7297536a91.40.1796148615492; 
 Tue, 01 Dec 2026 10:10:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:11 +0000
Subject: [PATCH 09/10] hw/dma/pl330: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-9-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pl330_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/pl330.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/pl330.c b/hw/dma/pl330.c
index 5a8df39..ea5ef0b 100644
--- a/hw/dma/pl330.c
+++ b/hw/dma/pl330.c
@@ -1524,10 +1524,10 @@ static void pl330_chan_reset(PL330Chan *ch)
     ch->fault_type = 0;
 }
 
-static void pl330_reset(DeviceState *d)
+static void pl330_reset_hold(Object *obj, ResetType type)
 {
     int i;
-    PL330State *s = PL330(d);
+    PL330State *s = PL330(obj);
 
     s->inten = 0;
     s->int_status = 0;
@@ -1672,9 +1672,10 @@ static const Property pl330_properties[] = {
 static void pl330_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = pl330_realize;
-    device_class_set_legacy_reset(dc, pl330_reset);
+    rc->phases.hold = pl330_reset_hold;
     device_class_set_props(dc, pl330_properties);
     dc->vmsd = &vmstate_pl330;
 }

-- 
2.53.0


