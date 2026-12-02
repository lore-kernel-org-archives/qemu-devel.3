Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B039606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9DXl/Lr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5T-0000so-AH; Wed, 02 Dec 2026 15:38:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4u-0000er-8k
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:25 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4l-0003eo-Ax
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:21 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so8016894b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243833; x=1796848633; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2Tq79c2EPPmu7vKwHzrw0JQyVcmlEFH32a6s4P1gkVA=;
 b=T9DXl/LrMwxbhrVDUJ8WG0mke5UNP+xsQWXxofbXEq2+aAATtUpnUWGg10hGqajfG0
 lxRh3y5XQIj9Y8Ml6eUOnD8EhqL71qcMz6D3yMeNUfQJGLdTmrow3Z/CbnUWxE4LR6YW
 tL3srvuQh6+mgW9a0TeN6R3fvbYtGPVwx0FSt96FbATwDEJNXSYGOB5GJcPvU+aQeJns
 /1ZJQps9sCVY3StDv6h3uNFqYZAkRUTUa6NRpCmgoE8CTiQFJktivZpOm3Q1Nmt0juYR
 wb1nkHZ7kV2IX491BsPskWfp5f0RpmQt7ekzUr6OuOyHsK2zn4KlgyNS1/JZHrcMhIAz
 p30w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243833; x=1796848633;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2Tq79c2EPPmu7vKwHzrw0JQyVcmlEFH32a6s4P1gkVA=;
 b=dHM7Bu77ugaARVLJRhk9b6l5E8JvqpFVt23AMoG51DN2nuHBu0/+57MDypw9jBgBY5
 O7P5s7t+XK46vu0aHm8j0dsMZTEWJNoFHmXEWdHlwkivX7TbdJ3hhlyQqHAugiUNhrOE
 7wVDLE6OFe0zKn8mQn8KxHyxp9wghw0zJRm699VEhNMKT1R839jP384NWKUjcyJq2sRs
 qPX6ZG66ChSgXo5CX3KvJh5SdzaJlFjQbCUfcv85F738rPqBArXVB72hfP65jwswTXnk
 /VIaYsXeI1JZuwxYXKQiR3OAmLEUfAgOyp5y1T23AI6Yz7UNsKVJWGSSEKsILWO5ATl2
 kkgA==
X-Gm-Message-State: APuU4Z/+2/OD6OB+cZJWXIyJL8pr384fHq21FAIrBnNHECVLsdscnr8C
 v3h0NIllogYwujuc90DeB5eOR2wKgS7DfSrV4Mn2PRpcWau12IZV+MV/
X-Gm-Gg: AZFdTZeYnmBPyutWt9ZcNwNeEs8oBq5U9ixCDLhbO0+7Iz3m8VFq3ZjQW7OiO8DT7RK
 SoegBwMnYPumj55b9rFgJyXvfQxgdIFgIBk8XEJzGB5X92ThypS+N+u6jI5CMpa/0S4XlcltkQd
 rk0RKyrRbyWktUGw/CLAMHpcYb0nuNQMGxeUqKO9OioYMhYYYfXZSBORg5PvIa54j812CrUWUZu
 miGz6VeI2RWP/Ac5NeInxsSR8xb+MWM9YhB1DP0na1fZwdR0ob6fmh52kNezo6uMrpS2U8JpPPG
 T/6JfJCm0JTt2b75FzCcD7nrU9G2iZH15zw6+Bypbvth0cM0m8NjRPFh2LeU0qlyy6O9LuWkWu/
 Q1HhnyZK6QHdbC/wgOQyv3+sf7e0qZSWlQzUsAebgg5TPJMU8K+P79gSN/kUNOLKTT0OWaz4pqI
 1O0i0xnkgmYfLxDnAXOH2pLlmurD6wFUv46pV6JQQT36WgTagorM87yyfAqMazTCmRb+jetaEc1
 igr1nvLCxvBQfnuF4cEMaA+7lHaPiKiN2erByHsLggnbI8EU4KoaUK3NI5LOFK7veWdwqILyf5n
 wbNU208ciBll1eQmMVbJpbisxHbFgK5WB/OYvfdWoPjP/LOFgjHW+KU26gyqixOLBx6PzmGgUV7
 byNU39Y2iEddfZrilPPYwmjh0REDaXaQ8
X-Received: by 2002:aa7:8e0d:0:b0:8c9:4ad:abec with SMTP id
 d2e1a72fcca58-8c904adb5e2mr31613774b3a.29.1796243833327; 
 Wed, 02 Dec 2026 12:37:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:12 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:07 +0000
Subject: [PATCH 02/15] hw/display/cg3: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-2-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
cg3_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/cg3.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/cg3.c b/hw/display/cg3.c
index f9dda1549d..cf362a92bc 100644
--- a/hw/display/cg3.c
+++ b/hw/display/cg3.c
@@ -342,9 +342,9 @@ static const VMStateDescription vmstate_cg3 = {
     }
 };
 
-static void cg3_reset(DeviceState *d)
+static void cg3_reset_hold(Object *obj, ResetType type)
 {
-    CG3State *s = CG3(d);
+    CG3State *s = CG3(obj);
 
     /* Initialize palette */
     memset(s->r, 0, 256);
@@ -366,9 +366,10 @@ static const Property cg3_properties[] = {
 static void cg3_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cg3_realizefn;
-    device_class_set_legacy_reset(dc, cg3_reset);
+    rc->phases.hold = cg3_reset_hold;
     dc->vmsd = &vmstate_cg3;
     device_class_set_props(dc, cg3_properties);
 }

-- 
2.53.0


