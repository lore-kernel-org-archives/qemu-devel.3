Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A5E606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LStKhFVV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5i-00016V-Kr; Wed, 02 Dec 2026 15:38:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5A-0000or-WF
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:42 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr52-0003fv-QW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:35 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso140203b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243837; x=1796848637; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vFRGEsKaSll/PhKko0jyy97IGlFUVjVVdmqlsXUgrag=;
 b=LStKhFVVJdAZCZbfTb60cmr8wrIfaMLOC01fw1mVMce1pyBELZKlvNf6T4w/XGSNpF
 pHGwOZYbX6mvZ7O3OGErmXhWEIAhO4aMTukS9iHhcHM16/nRBocOHXFEwsQb/FHCVncL
 To8cwwrWBMD//jTfmdMg4PgJJI6mNYPNYKQSDsqqAzGmLEa8wnBisEYuNeJ14WJSCkOr
 Aht6VilFFm68DrGvpwaq7Xd9LrQarbwGrCVHu0fxgs/rOgXF5TVesnzUTMc5ylH1//7E
 E/BP6+oQfzgN1XdmVdeUfWJTcN6BQK5JMX5ng7jMT+Y00BYyPJE5EfbEyVFHZDrSaBZ9
 EpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243837; x=1796848637;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vFRGEsKaSll/PhKko0jyy97IGlFUVjVVdmqlsXUgrag=;
 b=ANrCP1GLnRgipq0YQGqscJu20Z/Ft29wSUzHV3g4xz63GhiDECv3V4+cRVqhiIMi+O
 DXnY1XZCUB0wp4U2Li9koNQxjOnn5L6GAyIY9oSq5vQVGEW//WPNabihcdhAhV8BCvj8
 kWPYqwMDacFtZ+xwLEJzszSO2s+D8DYXrZdkzhIe6S+BW5fmAhOJggxQ6brredKcwkZZ
 pHDY5pIpS5hVDr0LU4Y5W0sW6Fe9cLEL3VFMoYhk+QyTguUYJFl1blc4y7svpZ2RVYGr
 KSZbacH99hDSCSW51q7/NYcHNZdwj1x/KbNX6vrJwp5za/Dj90Zxlpjm9xUe8lLY8Qtr
 Ok6Q==
X-Gm-Message-State: APuU4Z/dswIxK6nlpHEM4OaVEPohJvlovBhRTS97nLNTDRX0VwuM7FcN
 hWfs/urg3Ifk0ejWfQCRW8HDA3CHA/Zz5jwKOCBoDRWhkVnCXKu8WlV6
X-Gm-Gg: AZFdTZckMWGj3OJNVe6kIe5MQKFjpbIdKCUFCyk3jMgNgr9PwxnaPb4II1M8Qc5B5UM
 rjBs7pGsLbcxBN1NgrsN0dcgAguNPY7nLwBajYvfa+SAcO0YdMMH6gxdrpJRzaajoz6VCrrb/gx
 73KpiNdlZoEvxHJaPPQf5Q/0X4Tm/3S9a3tKfJQrjV/tqQgZficn1YZ6ooqBGBj6KaCI0RAjnLX
 xPpOn7APttgwn34NTRwpuJsOn65+aqZI8hCk8I9x3DdTUS5KnN2LcZtRF6R+D3/EEvnOJi+tfuH
 uI5spbjOJCJtbyP4paqxnOva98KrHUwnzCrXMvOj9DrmimVxF/XbAvxMoJCJUGem4HRM60JPTpn
 n3KUVFUToEIzS/irD30OyBOS6e3S23qDIMfRgmyVE1nj8AlO2Uzs7r5eo2AaCzLCDX2jQpzqb+V
 2uilm5QatkWoQ8KROjLOJrVNdHGUxm31rrQMR64vtftPgw3i4X8pxw/g9QiNs4a/Gy1JEkB/4sD
 yixal9O0wRzuH0XKKrCo8xGABLzqo2K3UmS9ZJQeGgMCEM3cjzG3SC6z0cHIXkYa7+fcUU+8q8b
 KSHFyijtZr+ZUE3dPgBw93Hba0gn8M6N6jr1VWJ6ML3r2/ix+1enoXtMJPPqVAqGFEM43f00goQ
 TzpyIj9QtmnN1PPWHen2cfbEi+3LF0KXT6WoGfPO/YhWGDAJ0Nq60
X-Received: by 2002:a05:6300:404c:b0:3e2:26fc:2e01 with SMTP id
 adf61e73a8af0-4014ec3e2f2mr31396257637.40.1796243837019; 
 Wed, 02 Dec 2026 12:37:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:11 +0000
Subject: [PATCH 06/15] hw/display/imx6ul_lcdif: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-6-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
imx6ul_lcdif_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/imx6ul_lcdif.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/imx6ul_lcdif.c b/hw/display/imx6ul_lcdif.c
index 7b5be2b5a7..3c8ee2853d 100644
--- a/hw/display/imx6ul_lcdif.c
+++ b/hw/display/imx6ul_lcdif.c
@@ -353,9 +353,9 @@ static const MemoryRegionOps imx6ul_lcdif_ops = {
     },
 };
 
-static void imx6ul_lcdif_reset(DeviceState *dev)
+static void imx6ul_lcdif_reset_hold(Object *obj, ResetType type)
 {
-    IMX6ULLCDIFState *s = IMX6UL_LCDIF(dev);
+    IMX6ULLCDIFState *s = IMX6UL_LCDIF(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     s->regs[IMX6UL_LCDIF_REG_CTRL1] = LCDIF_RESET_CTRL1;
@@ -431,11 +431,12 @@ static void imx6ul_lcdif_unrealize(DeviceState *dev)
 static void imx6ul_lcdif_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx6ul_lcdif_realize;
     dc->unrealize = imx6ul_lcdif_unrealize;
     dc->vmsd = &vmstate_imx6ul_lcdif;
-    device_class_set_legacy_reset(dc, imx6ul_lcdif_reset);
+    rc->phases.hold = imx6ul_lcdif_reset_hold;
     dc->desc = "i.MX6UL LCDIF";
 }
 

-- 
2.53.0


