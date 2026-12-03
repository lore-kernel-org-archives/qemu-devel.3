Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B703606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTw/Eg+H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz1y-0005Gu-II; Thu, 03 Dec 2026 00:06:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1w-0005F2-7m
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:52 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz1u-0007xO-Dq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:06:51 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b66d1a08ccso9636386b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274409; x=1796879209; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ukNaj72hwAHZJUUIHGBasp8khJGUolcFm1BCY1TY1K0=;
 b=VTw/Eg+HxY7WpO25XzzVk/bBn6/w45JZkt9RKEg5GggZOy/cbofwnR6URL752JhFn2
 C2gZ0gJQqxFRzVQjOg9hkg0iEo3OkT20lB8FIdNhx0X4mq0ew2HtJeNYPVEepznfFc+B
 h1NfCllrexV/kIOsd9okyp1vjhQyVIV51/FGXwBxag488J1k9lBPXxOgXRJQQKT/fLJZ
 A6rzMH3cTq2hQgiUiHOeq6ozGtQCJjzd05l5HyTQV9J2pgqGWK0w7CxMqinn4tgEcnDl
 B6ffkyQWgZnkxBpiHS/YDsv5kYzpPh710TglxnZIgzlWFPeNYGF1OIHLW7Us4UjnZ5pi
 jcGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274409; x=1796879209;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ukNaj72hwAHZJUUIHGBasp8khJGUolcFm1BCY1TY1K0=;
 b=xLi3JqraoC92kpg7exzP+lHjYNxoRh8P3EZtO+XxK9o5l1UhI0MjR7WPK27/4fkj0o
 YNjgXSkNge/A++jODN3GBNqHygE3QbLi8IgclttMZAf2FEt6OzB7mTvusAu6U4L7IMsx
 UyI027UXfl3AinswgaJfzhhmEjjdk7WEaLgJhYtd5mu6VIFN8hW+fQU9UEQ8OAedItM0
 9jGdvWMMoCxTf6t76kcTi5gUD78Zoj0blmCr6UWqgtgZQJhP+i8XGOogVcMjD1/GsMW0
 aRs8R/iPvqKxJsIuXPhrDoeVfaPHbmSquX4LgknjAca0U7QyPJDoX9/mRX4Y4tgdqQ1T
 /UcA==
X-Gm-Message-State: APuU4Z/Zw1qDm4lQExFb0WhWVF/aIYgBfqpTI/BBDKRCa+Q6N80KQUFB
 lXkww+hTcCdfp9mU3MOB5k+LSVWTt2aV8QtW5MTCVBAe/w6np/NN4Bwl
X-Gm-Gg: AZFdTZf8BRbUDgv60KdIAlZFtIF+T8iqrg0elRKoc4SsU9uRHqbkcTFkRhXBmsHG6O1
 B80zUCGHSOROwMK86xKq3cpu4xjBnuRRMl7HTMDEpzhRdKSHdkk4iD67wm0rOXLojTxdnYDtOjR
 QMvUufrJJCWjDrGCSp7JREkr4frtiVM96m4N91ANlx9CnMAhLgduVkEW0HDDt2WrHSoBwcCkN7D
 PMXO6QFEnTK/NroKAFPdqrbJodySwQDZxWdaOMeNO05i4y5LVxCyg938W9aFpd8UTutv3UKod7n
 ESm18qKKlO8zkSIjIUqEOcHw9xcchc0yyXihuBmOApTcM81h010da6LXQrVeWeDIpEoAxwSucYX
 +zW9q24KxD7oVcCEDufAsullBz4atbGn78cHJOvBTzLDu/sNMj6iedBChUpQZZumbKe05LOgGUl
 FLFtyZmp7Z4ZlAz2ptNouGxjeMJaqWtxYjYWyoHxt5KuFM1fracfijEx+oGSITwaYklrV7PefA7
 fTDwW58bArxcSeim2hJyG1urvKhhpTRBuOA5z55fJF7Pa5KlF0EXIZWs8e2O1iZs8WTYrN/H5B5
 ng0Lzm2jpHCpwDLRj668PBL6yyZmNkxYOL2OJ6H8qjIpRyQzDD9HYC2evh4YcTUx9l7VUqMA+MN
 0e/f1cd6kR3F5gTMrN9h4CU7LGJeMlAw=
X-Received: by 2002:a05:6a00:414e:b0:8bd:281a:5cb0 with SMTP id
 d2e1a72fcca58-8c8796a7bb0mr40524731b3a.6.1796274408978; 
 Wed, 02 Dec 2026 21:06:48 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e457d1sm22550837b3a.30.2026.12.02.21.06.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:06:48 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:06:42 +0000
Subject: [PATCH 2/4] hw/intc/openpic: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-ppc-v1-2-7d74a81b7e9c@gmail.com>
References: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
In-Reply-To: <20261203-reset-intc-ppc-v1-0-7d74a81b7e9c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

Convert openpic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase,
and replace the internal reset call with device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/openpic.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/hw/intc/openpic.c b/hw/intc/openpic.c
index 6f9a562163..74c2e6e966 100644
--- a/hw/intc/openpic.c
+++ b/hw/intc/openpic.c
@@ -174,7 +174,6 @@ static uint32_t openpic_cpu_read_internal(void *opaque, hwaddr addr,
                                           int idx);
 static void openpic_cpu_write_internal(void *opaque, hwaddr addr,
                                        uint32_t val, int idx);
-static void openpic_reset(DeviceState *d);
 
 /*
  * Convert between openpic clock ticks and nanosecs.  In the hardware the clock
@@ -544,7 +543,7 @@ static void openpic_gcr_write(OpenPICState *opp, uint64_t val)
     bool mpic_proxy = false;
 
     if (val & GCR_RESET) {
-        openpic_reset(DEVICE(opp));
+        device_cold_reset(DEVICE(opp));
         return;
     }
 
@@ -1253,9 +1252,9 @@ static const MemoryRegionOps openpic_summary_ops_be = {
     },
 };
 
-static void openpic_reset(DeviceState *d)
+static void openpic_hold_reset(Object *obj, ResetType type)
 {
-    OpenPICState *opp = OPENPIC(d);
+    OpenPICState *opp = OPENPIC(obj);
     int i;
 
     opp->gcr = GCR_RESET;
@@ -1616,10 +1615,11 @@ static const Property openpic_properties[] = {
 static void openpic_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = openpic_realize;
     device_class_set_props(dc, openpic_properties);
-    device_class_set_legacy_reset(dc, openpic_reset);
+    rc->phases.hold = openpic_hold_reset;
     dc->vmsd = &vmstate_openpic;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
 }

-- 
2.53.0


