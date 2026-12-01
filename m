Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB2E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSnGpBOm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUOr-0008NW-Ou; Tue, 01 Dec 2026 15:24:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN7-0006wY-PL
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:43 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN1-0008GD-MI
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:40 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cddc250d815so4747021a12.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156539; x=1796761339; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CsQ2Xigsw7eRZ/rJJgvoxuDkSGW75w8Qne1Vy0nEfCk=;
 b=QSnGpBOmd9fdQhiC8nsb6j0pwkLzRitbirYomWHJSn7AKVO4D/x19nlQnDMgGWO2hQ
 TV1qzthc0V/8ikXfKke49XhCOPPSXK/Y3qw/OO7uu0y6NebGFiLKzZVJHBOh4sf33Y/h
 WU7/dUz9fSL6a9RbJasEkIX7G9HUnuWnA5z7pqqSH/yKjN4b3maJ1/79odIXKOExLixM
 MbK6Lwlt49N4EicsTvitLqmgaehEDE8iAm/OGGVbjqFrdJHxa9tZo4UHmaw802fdWId9
 567BBbf1WZ9UVB0goiyvwSl2t4tU7hvZEo0wY8mnNEINL1bmsYwYauJKL2MS0kcLR/0T
 Cd6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156539; x=1796761339;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CsQ2Xigsw7eRZ/rJJgvoxuDkSGW75w8Qne1Vy0nEfCk=;
 b=yDOlaSzMmAM3HhC3TKu1KooQYNTQBtAQVJfYlArv457NfSs4jDjcXAt4Vdls107VlW
 ZjyGVzGLzKffMhCa3chAJCFIBDzCG0vINGUcbfMpyMI7Ke9iKC75Xfh7FrgDmYPuJiG6
 RnBtbrFI0m0JnPh/dtUj/8z+eJQcHiatUoqzFTeM9fSTCNokH3VQzZ4hh1uH2YV1VZES
 hgm/205TGPrsa0ixy2qEMJTFdHkppD/kloBIndlHZLGYYWCLAppNHUcoifBuoGNZh3ju
 utizJQzhwjUFuy8Kowxf1JcCHnxlXPJ3dcYqTGjezMwN/GRbxzt7diiiccXI64UlNUed
 Y+1Q==
X-Gm-Message-State: APuU4Z+DLX47DuBL2llegv5xqSlorkw3R958ZIzXvzN6KuuJv85V7Or7
 LM4LLaPufVXZZsyPm7BsQOq+tmSRyQe55+naVebeBPIF3J4USX8SHKXS
X-Gm-Gg: AZFdTZd9qjue93UeaiIJW0tYQT4Z7yn1a6fuI7wYLKQMJGdD+VRWZE3vAVtcpqWudtq
 fSjROPqVGGmjZPh56GyJZyyT42BukAagxuY3MhZJN5o+CodH9ZyHmTvVdx7C3Zm15HtbU7jB9kz
 DjohHZK/XZhADfGrhJUWI+GQGx/pDvupbk4gWgcR9hK/JSx8uy3YzF3r4vZ09oGbtRlPs7RgS5+
 rc0ewx8SVNyTemuVC/rx0flJXloZUHfh6k7ypzHxH83iVJ1kP3/h9mrqpbjHuyQaet8iEDpkHY0
 7dWbGTakpe6zHzxtfOulZpS4mnhOOurOPnjFks8N9XDJAX+gul/IjbT80KVQccmeJrrg1IE+qEI
 UkkKFVadtLigjXfjIr8CTP9PFsiaxtteX/TX8dBuk8PBcKFXXcaCsgP+YZKdxV2Vg0JEaNSHiAN
 aXd2zAvGYmPWZP1idAaLBUhiga363whQQTmcG/29KVzFbvqHs44LK5h5FIVLSZT45sYs7JrXmdW
 GNThGB7WxEsiNGO605chYwVQUp+Hz0f8vg3dvi2s8RnRnh03uQ0ESwCu9N8BZxJZaNomJN8hq7H
 jDeGuELukaI+EjHXsngMd1HM6KRkwWuv+4BDnNrnYsVN9tRkAgZljyOfbOttCn6ZJZRV9bpZcR8
 gvinDgeJ6PkZxvvhKa+3pDg8UafsszT5uV25+mKqlu8E3ldd5gO1q
X-Received: by 2002:a17:90b:390b:b0:3ad:eb38:9778 with SMTP id
 98e67ed59e1d1-3b41c93e5dfmr35602039a91.48.1796156539558; 
 Tue, 01 Dec 2026 12:22:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:14 +0000
Subject: [PATCH 5/8] hw/pci-host/ppc440_pcix: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-5-df08972f92c3@gmail.com>
References: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
In-Reply-To: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
ppc440_pcix_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/ppc440_pcix.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/ppc440_pcix.c b/hw/pci-host/ppc440_pcix.c
index 3bd15b8..7a2dd8e 100644
--- a/hw/pci-host/ppc440_pcix.c
+++ b/hw/pci-host/ppc440_pcix.c
@@ -395,9 +395,9 @@ static const MemoryRegionOps pci_reg_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void ppc440_pcix_reset(DeviceState *dev)
+static void ppc440_pcix_reset_hold(Object *obj, ResetType type)
 {
-    struct PPC440PCIXState *s = PPC440_PCIX_HOST(dev);
+    struct PPC440PCIXState *s = PPC440_PCIX_HOST(obj);
     int i;
 
     for (i = 0; i < PPC440_PCIX_NR_POMS; i++) {
@@ -522,9 +522,10 @@ static void ppc440_pcix_realize(DeviceState *dev, Error **errp)
 static void ppc440_pcix_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = ppc440_pcix_realize;
-    device_class_set_legacy_reset(dc, ppc440_pcix_reset);
+    rc->phases.hold = ppc440_pcix_reset_hold;
 }
 
 static const TypeInfo ppc440_pcix_info = {

-- 
2.53.0


