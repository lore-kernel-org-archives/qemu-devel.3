Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCB9606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrsG10ed
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLme-0002LQ-UQ; Fri, 04 Dec 2026 00:24:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmV-0002Fo-RZ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:27 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmR-0004Nv-H2
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:26 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2e9ae391a05so4192145ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361862; x=1796966662; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q02DXxwCSvcRmn1bl1LJ8kjoMxHTamigLJVtAC66jBI=;
 b=YrsG10ednA/ODmZg2PqsUbmtlp7uK1akjWi0Kk7pSlTFtOZ10OTrItxb/iAidBJM0k
 XkxYKDPSG2FfcJ5PMmecjAXD0ERJpi2LCI30aV3wO1viyizPGa3EbzQRM2sOmaJhEjNN
 IR8MZVB2iCpGO/MI8JaM+/p23rmk+h9UQIjI5XiA/0aAHyx2ZrzMLA849gfm4zVCRbVv
 C7kvX2EOcaqh59HG6tSORPMmd+eDMeKVkK01cYTzb3ODqQhA+dWHMubnnzqXj/yIzOUh
 QnUmDYljDM3G48wNJXrROm2HtXrps3j34db2yXCLb2ir10KxnSlrJKu2U3kC7nT5BtxX
 +Uqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361862; x=1796966662;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q02DXxwCSvcRmn1bl1LJ8kjoMxHTamigLJVtAC66jBI=;
 b=g1yNhMGLykPECsktEGV+E8Z93fvGmEgGtLOo8XN+iKOXTuRL0uzRQp24/aX4E4FCmW
 4h1QZHMTL4jUznEJxHJDi9E+FhZuiWtM7dhJZmULeWbuQqeHBYVdWiQUFMkHQSwZe1aF
 Jc/J9DyZWwsU/Ame95JIWXf5/Y6edxl4DazXrsolS0xXULAxJrdOEZ6qQsvKRiXNxV4I
 lLUSwHzwlCFhGlGj8hPn0tHxJP1w/SzfZ+PmaXDje1Yyo22nJ3JFcoIrPvBbX1ntkf1C
 mHVPqJ7Qh7CeEhiMm90M3pwK2IjnagsV0uDw9XzLZbtpuxxrzemeS+fXy5S66gEc0G6t
 aC9Q==
X-Gm-Message-State: APuU4Z/xn8xe73XiSpCuAB17Usrlrb6i5F7q2Yl8kpP0Dmp7XC2GKl2z
 iczMZ8lClrNJ3A6CzisFjaxmrVvQeEmggxkgArKJB1l9HCAi66h3LGZj
X-Gm-Gg: AZFdTZf0WSFYWs/gUcqACZfzMq3X9A12aP1XqSd2AUv20caEUtLBmcaAQAlQG1qHLYb
 4jMLWzhjA167Tr7gyQFOWj3IP0X2QLO8dtFi+LBAroVqDpQkI4iJDRbOU4QpzgXj2pmixsgQO78
 2nrujEILQnIBOQFQ6wLO1Dt8yFhf/I8t0z4wrKf7voXYlX7cqbRd8/P/8M65kiLjdCVA+WHLPVi
 NIZl0+EbJ1vDViFvilpWtJkqyOta5+o+B4+rjS8DpQgq1xGOa5mPcAlVbS1O1sWqH+NWXSOJ5+D
 CF0duvlv1C66UKcsL2iIr2/M9dfgxu2Kvvzz9rfNGllZL/D5xo1N1TbH9YJxSHDM9uTgUQpD6ak
 vYvvA0/wtuw48OvYis1RUr/0GjiyA7piJOp2S37wNm91ISWQ8yhdWN/sWIT5VCzXRpLmbaqGHzn
 MNAIeL+MPUmQhvPQ6/Na1Ng0FOM98YDpLFs3Xn57QEJyUeLkxWi34Inb0cLCI8Nura9W1Jlp9XE
 oDOKGDoW3nHgbHGIdU9B/sb8eulzRWm9xTTsKnVqiG3lvYn4CH633YNqIPW08ztx+E7xz4d5lhY
 rTiUcc+bG6IkgGv0Gzj5Pl9Wyn+rQZPpJhm2kIwRV3Mq7ibn3jgDB4iXN74pkaSr1RUf3UJVg09
 vPJsAWSM0wm+ywX4GhBawdRwYt9RBHiw=
X-Received: by 2002:a17:903:1663:b0:2f0:5a4a:2d9d with SMTP id
 d9443c01a7336-2f19715e23cmr31438655ad.19.1796361862035; 
 Thu, 03 Dec 2026 21:24:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:13 +0000
Subject: [PATCH 2/6] hw/misc/bcm2835_mbox: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-2-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/bcm2835_mbox.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_mbox.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/misc/bcm2835_mbox.c b/hw/misc/bcm2835_mbox.c
index ac37fe9957..4f80039d7b 100644
--- a/hw/misc/bcm2835_mbox.c
+++ b/hw/misc/bcm2835_mbox.c
@@ -290,9 +290,9 @@ static void bcm2835_mbox_init(Object *obj)
     qdev_init_gpio_in(DEVICE(s), bcm2835_mbox_set_irq, MBOX_CHAN_COUNT);
 }
 
-static void bcm2835_mbox_reset(DeviceState *dev)
+static void bcm2835_mbox_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835MboxState *s = BCM2835_MBOX(dev);
+    BCM2835MboxState *s = BCM2835_MBOX(obj);
     int n;
 
     mbox_reset(&s->mbox[0]);
@@ -311,15 +311,16 @@ static void bcm2835_mbox_realize(DeviceState *dev, Error **errp)
     obj = object_property_get_link(OBJECT(dev), "mbox-mr", &error_abort);
     s->mbox_mr = MEMORY_REGION(obj);
     address_space_init(&s->mbox_as, s->mbox_mr, TYPE_BCM2835_MBOX "-memory");
-    bcm2835_mbox_reset(dev);
+    device_cold_reset(dev);
 }
 
 static void bcm2835_mbox_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = bcm2835_mbox_realize;
-    device_class_set_legacy_reset(dc, bcm2835_mbox_reset);
+    rc->phases.hold = bcm2835_mbox_hold_reset;
     dc->vmsd = &vmstate_bcm2835_mbox;
 }
 

-- 
2.53.0


