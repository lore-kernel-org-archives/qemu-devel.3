Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2D8606A6A9
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuBjtBkC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgWB-0003gE-Ve; Wed, 02 Dec 2026 04:20:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVb-0002HZ-4r
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:18 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVS-0007oB-OV
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:11 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-cdadf7e248aso5854622a12.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203201; x=1796808001; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bb1BBSMNUd949zdo9anmBr+CE5JFjIZzxF8th/trAsk=;
 b=PuBjtBkCLnzkPM2mIsgEQYrD7rbrxHPIxEeLEO9h1O/yVABNnTfZcVYm1EfvqGCzAM
 FVgv5nJtBKakInNySdYuTmNi+W4VK30EQ78YDMZhwNo+QseTb0xEAkRFw8J1DjMfg9lP
 yydW2E2wHTgTiiSS5UlctbzCZi+wmWFBS3E041JbaIZK3OkpACrHjjoZ2mKrI2xvJGKH
 BjLPs8QghH40otw/7KzYTOP+uuxgid3JejHZxpJH8y+fqRzaRSjI19+i7scvYPoHqwKk
 2XwLyZvecanhOxCaT9jgXLLt0ngEFqTYwFqmmalr/MsILnMPfW0HDAO4ei01iluvIoGp
 FENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203201; x=1796808001;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bb1BBSMNUd949zdo9anmBr+CE5JFjIZzxF8th/trAsk=;
 b=RWMeEUTGt2qEFusPDdkQ2Pqk3/blRegGQWXYtSzpCaWEmuA7sqS8a7X5+dfKvNgPYe
 j4xp8cJ6wFzPcRseeSqy2eDWoR8NrmnUUcD5+vd9GdqhtT9mv747hnt90+yUJ1hAWAeB
 Nrsbh73MYBbugkcxGQQYBLsiCrWESogvSXcnyEI7yZcjs+NhiqFbI9g6Mefca/x7b1M+
 XYSwNZgNGkNRJVeiQajDi4JqnsoQRRT1VrVeMfonx8HflA6bfL1IiNVcGcsNZ0kMe344
 JfCNg2JFhnaW+DRN5MDXCt70augMawoBMLPY54jiQitso7DqS1GEhloxL+dnD3NHlTyt
 wf9w==
X-Gm-Message-State: APuU4Z+v3z8AAbYhCqa6Emc/wQH2/0rg6HRxHelFdA4SuZwDK1Q4Dv4o
 STkUqFrsBRBTrWm4juOo04I4lz7nrEfmAFCmKG8UT7BS9RUHv4VPiHfv
X-Gm-Gg: AZFdTZdjtwtuL3OB/HW4meALDyHzjRBcQs1dR9lxz7Sy31E/IiOOB8+O2OSFgLRIore
 tTaPQ1NgsfY8HU3V2PAuG45E6+HwYcknihOcWKbtQzHrLFSHoYJMlPUECK6VwyPTyUYilpKR7ht
 vdL5yVzRYdhUyOwWXwd4jWgimq8IHVRlEQ1uKbLIrJY/j6YbvRZY1G4znQFgmX9hMdwnzUHIQLI
 WQQM+Fl4NjgrInsnZTZefrBJraS3HQQ/enYyR8EileaL+nkBlYImwEqZLDVf+FOtHO6MRU/pa+T
 mWRANg7q5Kjv/wbpCiFUGoN3flmrWCt77CvMFHZ4mQfdcNOyFNUvL+pLaJun9vHZhip1OwS3f61
 wFj7o6DFZeKo65Hfz6TygWdoAeNTOCwwKCnUrxpJIhjZ1wDKJBKzi1IEHknbFo3jjmIydUxvfnd
 X74Bt8MAjM1Qu+P8zAf2v3WTIkBY+7VYyS+VceG6w+KhTKoxDg/TBVwe0zPjSXqzQP5a4SraydO
 wWLtHCsZk7HvQ9A+fl5WJAvmMOJlhJgZOm70iCmRyHCfXrB3StZt+fKcmYfGtGcHJLo4NKXiXeX
 oQO1t5xHv+hke5nUHrTl7l2KJgbrhuzCztmpFC05fDbQy/jiunrcki87yuFsFDK6IOWvXR67e2G
 WjQGzK6sFLm7NflHt658XlxJoZ44JIms=
X-Received: by 2002:a17:90b:4b0e:b0:3b1:8380:a9a0 with SMTP id
 98e67ed59e1d1-3b41c95c18dmr42259763a91.46.1796203201195; 
 Wed, 02 Dec 2026 01:20:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:56 +0000
Subject: [PATCH 05/11] hw/ssi/pl022: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-5-87fe635d023e@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52c.google.com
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
pl022_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/pl022.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/pl022.c b/hw/ssi/pl022.c
index 715a2d2..4ac1d34 100644
--- a/hw/ssi/pl022.c
+++ b/hw/ssi/pl022.c
@@ -214,9 +214,9 @@ static void pl022_write(void *opaque, hwaddr offset,
     }
 }
 
-static void pl022_reset(DeviceState *dev)
+static void pl022_reset_hold(Object *obj, ResetType type)
 {
-    PL022State *s = PL022(dev);
+    PL022State *s = PL022(obj);
 
     s->rx_fifo_len = 0;
     s->tx_fifo_len = 0;
@@ -295,8 +295,9 @@ static void pl022_realize(DeviceState *dev, Error **errp)
 static void pl022_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pl022_reset);
+    rc->phases.hold = pl022_reset_hold;
     dc->vmsd = &vmstate_pl022;
     dc->realize = pl022_realize;
 }

-- 
2.53.0


