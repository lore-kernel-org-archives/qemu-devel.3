Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9206A606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smea6xvq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJb-0007Dp-Fj; Tue, 01 Dec 2026 13:10:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ2-0006kp-EO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:25 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIy-0000Qs-AA
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:19 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so4251893b3a.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148614; x=1796753414; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dskwg+eKCd1CBnQSNW70GcLx+IiwR8xWRuvslEe4En8=;
 b=smea6xvqe5KUi02cF62+Cz00bCO22xAqRI0KEgc+4/qjJ/rzH8WIMOLIkhmfiVPB+s
 jJygZFbTP44krsoAhAX+E92jJr0UeD/SFrjSGsj2Jk3lxIr7HrZcWmCNPwtMJ74AXKrN
 OB3/oufoTBTdB9B/OyGolNF79Q8ePqxYVUJY0crivqzmSUGbyPDMnY2yk04LWbii8TkT
 2u+RlSSW4HNa2y9JqfnLbl4HEyIRx6sBA9IlAWQ0tNCb/q8nfiigfTHJmQBA23HXTu2X
 eYN4+tpj+7hRXJkKSJY4fNy/YecNJ2NzWTX/JwjXZKmCRPcACE+NvOlv2QYU342kIw3D
 orRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148614; x=1796753414;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dskwg+eKCd1CBnQSNW70GcLx+IiwR8xWRuvslEe4En8=;
 b=z6KRMoUtosROFiip0eQ/fh3A2XC3ftUzSrUxY0G8HwZH3pNPl39i00Bp/AOnMsFhJA
 lhM+AtgXhsqxvxnizCxZA3aVZ/gx5EZIJJP0tnOVkVZq57yUcAscWMd/weTroQecQ3Sp
 gJFXNs7O8rLdDIsic7QqjOdmnBSkz3UaZgOzgQ4MwpNXSY7Ce3bNpWpoTC9Hff5kyvui
 nm/cM3rJhVKk4tnJ+6ozcAXAHEjTsIjtkGOkpc9TB1HJw52PNq5hzg5vkv+0HlCSi6U/
 kvDDVgVnxF5zSH2Ur8h+46MUS8fkd+7oOO40zhbmkoY3+BcGpXkP4slbeZskGmk6pdSx
 m76Q==
X-Gm-Message-State: APuU4Z/pJ1/wmU/y/j1Z3F91LH5JgL6Hhhdn3BS+KcPk3E058m9iHgmC
 BEyj1KjOnkIPXKMo99V0xXN2Ih+Hlsd068B/AqQcwMywm8a/4fqSDbn3
X-Gm-Gg: AZFdTZc/tRUKFMfuLJxtQCcumFuwifHuUvdv4DTP2ZRWCvDrfEr9kW28MoJuWbZFt0u
 +BmXjC2leGkym8arAv5X1/zZFP/JqAbqbvy9HirN/E6Ci3cbHxNrPv8t8R2s/rglRqnhp3WG7JB
 qgiOu5qxzkESaP4ZnpLaDNyARfEEaYvLQ28MBBEsbMMJzPJ96Wgcvz/syaMNYcyn6zKeamBmGwK
 DuBx6JSq+4fWf6XzHeyh74woBCsSLrmaB5u0TfDKr0MGOoX7kINyrpHFoq/nwYau+arnP2HTfso
 s+g270yyvYrjXDjAXg8S3Z8+OAlkE11NZVouLOm6jyBvhjjxU/QU/dX0ZzNfU71XO8hcRUEiOEi
 yU19rdq74F9umtDUOaiAn2a5lTjrB+rdVNhCknSRChKR8VV9H9urz7R8frvB7LDGzu0zX+2gGqN
 q6r7tPoyEkvTYEBxnoTeV/ZcQm8V0jGzxu5iyKtduuS6+ArDVcAngtIh2JUvxFwwz7OUDxikDsr
 uQhn8ZeOhxKV+VGIn1N0EaklxRrxWUp830u+N6de7VXUkOYSXxKMV9JzGgY6EugEXoM1iapVrJs
 3xRJUM5DaDMaIhamdGbXv8zZimfUz+aFblSTIbA3UXhsHbbZM7q47zA3CMOWbGlshFSFtHBOQG8
 X7mxZGA2pdvwAUmLK4X0MGG46IvVAdUpmx0KZjSikY8J7nu7cFBR/
X-Received: by 2002:a05:6300:408a:b0:3f9:a6b6:e184 with SMTP id
 adf61e73a8af0-4014dd5f981mr36866468637.74.1796148614421; 
 Tue, 01 Dec 2026 10:10:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:10 +0000
Subject: [PATCH 08/10] hw/dma/pl080: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-8-947a4c5ec46b@gmail.com>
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pl080_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/pl080.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/pl080.c b/hw/dma/pl080.c
index f9f1e3e..4692e08 100644
--- a/hw/dma/pl080.c
+++ b/hw/dma/pl080.c
@@ -375,9 +375,9 @@ static const MemoryRegionOps pl080_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void pl080_reset(DeviceState *dev)
+static void pl080_reset_hold(Object *obj, ResetType type)
 {
-    PL080State *s = PL080(dev);
+    PL080State *s = PL080(obj);
     int i;
 
     s->tc_int = 0;
@@ -439,11 +439,12 @@ static const Property pl080_properties[] = {
 static void pl080_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->vmsd = &vmstate_pl080;
     dc->realize = pl080_realize;
     device_class_set_props(dc, pl080_properties);
-    device_class_set_legacy_reset(dc, pl080_reset);
+    rc->phases.hold = pl080_reset_hold;
 }
 
 static const TypeInfo pl080_info = {

-- 
2.53.0


