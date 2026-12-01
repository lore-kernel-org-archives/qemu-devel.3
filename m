Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D148B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUIAXIhH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUNr-00079z-PA; Tue, 01 Dec 2026 15:23:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMy-0006us-5Y
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:37 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMk-00087b-Kq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:20 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso6510634a91.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156537; x=1796761337; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6UkU1jI+ZKOtSet4h9865zmy6paseCOm6KWaup0vm7M=;
 b=gUIAXIhHAbiA050Xm3u5rSi2FQli6wnqR3PZ+T6cWWBT3/jucpSBgYKUmi+q2QZfEJ
 0ckguYzwTydssJ8Syqfv4KrdiPBTgqEXkWjik3aEZKuccW5BCjMiOor6ELxUTla8Io65
 eZmf6XWNq3Bl1YkO3I4JE2iYCrJnGcn5Vju+LJdFT8FMzYhyM/RcF7W5+QWgSIiRUEIv
 1rAnLKeDboofEjNbdmdSzWbgA1QSVxtcqMCxtoHsFRFhK9H1Q7vHvmJbEreXVttWKVba
 JM1wvVnR5kmXUhzqVBmNfKT62pb11oYtctqhk0r1FLPSSAaoX8Sr/oCZyRX16rBNWZ/4
 LLcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156537; x=1796761337;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6UkU1jI+ZKOtSet4h9865zmy6paseCOm6KWaup0vm7M=;
 b=VzRA120gX7WUmJTOcMgwWNScxIWrC7y2QL1wULx7O2hG/HGSPmasmmetz+3/caMUci
 CSndKDLMs00fP9BN+1d9OCk+wFBJ2W9y0PmaE8Ivfk/lDRNzRTcXclfrr49munctmZaK
 kM1ZUty9pw+YrflFTTf6gECnoc6tzUUcejoCDr4S6YvMuaE3940lrw2ix1BwR96w1jN0
 Qfdq1ogVQamK3/6fK0DGiDr7zWYROZa0dgLE/USY4jReA7sOREBa1E9Lwgv4JchnGGOh
 lxMc3hYn/1yd/L3PJsSsRzVkH05uPkBimaG2/POb5wsEj2gDt1IOi+HlIq4ko4YKqe9L
 dI4w==
X-Gm-Message-State: APuU4Z+s6++apJLV5zPFrz2xEk1SYsQjEwWi84ut6NCTKPs7ODmWqX2s
 t99/vAttzFkJjO5gGaXFBby6DIYh/Sf8kb5r3ojcNNUAWhiwOq+rXtr2FqYLH3CG
X-Gm-Gg: AZFdTZelkkZgE+qNSSzsqwEeoeTRN4vve626UhgykJ6f5V0YN8Z1o5ptOiAZEvEcI3l
 GnQ+dfEj8G1O/UXIj+pYrR0AIr4s/jSrInuYGW1KzOThhcy4I7P7uAdvZdOU66RU/zq5j5h976W
 PArhJ9Oswvgd0n9jCOc1pi5Q1zJsDdguD7MkEbXVVQR4dKVsBfdThgjmWH0rnouzRgAQf0C+bte
 FgB7k798R4EbTsp7FyJr32vn1flS9a9cp2XXo1NdmrZy3lJZbO7ZD0tbVnUeuPUlFK+VUYYJIs4
 bVvlidaLZUWgD6SaPJoRBFi/EhC0di8394T70q0jx9xuC8PwjZ++w6f1UFMuWuRxP1/hp2QYixY
 n9CIWljLwfetzZNNYU3ZpEDMBoOoAYvbc8VrvgYOXEbs4j9EGU4F3B5ql+EkAmONR31Ox3wRag5
 5R0inPaqCUfR3wfGmMmvQkwxFTjQpATTazTOdiItNqVE5NnWBWqPAcKkbiMCD0iRaw+vFeyreQC
 57UnZc5BAcM1Q1WxW2fmUIouNlRMlDNiki0uZQNemPl8gNKKdb/hEpcOJIZOaMkIvdb7hjO+D7K
 65VXHi/a0kGSPpvkW6TOYjHtk98v+imXEQFYmAZz8rNc64QSYvCo6PTZKnk2OZXFLRmbaJK2ca8
 ipHxxlEGJvI1P8nLyQ+aM6rPFeRHMr6E=
X-Received: by 2002:a17:90a:ec88:b0:3a4:6e84:e7f6 with SMTP id
 98e67ed59e1d1-3b41c7b572bmr36984434a91.5.1796156536766; 
 Tue, 01 Dec 2026 12:22:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:12 +0000
Subject: [PATCH 3/8] hw/pci-host/mv64361: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-3-df08972f92c3@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
mv64361_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/mv64361.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/mv64361.c b/hw/pci-host/mv64361.c
index 495a82b..884d57a 100644
--- a/hw/pci-host/mv64361.c
+++ b/hw/pci-host/mv64361.c
@@ -880,9 +880,9 @@ static void mv64361_realize(DeviceState *dev, Error **errp)
     qdev_init_gpio_in_named(dev, mv64361_gpp_irq, "gpp", 32);
 }
 
-static void mv64361_reset(DeviceState *dev)
+static void mv64361_reset_hold(Object *obj, ResetType type)
 {
-    MV64361State *s = MV64361(dev);
+    MV64361State *s = MV64361(obj);
     int i, j;
 
     /*
@@ -925,9 +925,10 @@ static void mv64361_reset(DeviceState *dev)
 static void mv64361_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mv64361_realize;
-    device_class_set_legacy_reset(dc, mv64361_reset);
+    rc->phases.hold = mv64361_reset_hold;
 }
 
 static const TypeInfo mv64361_type_info = {

-- 
2.53.0


