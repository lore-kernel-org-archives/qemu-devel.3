Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D246D606A329
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v241KSHE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgVv-0002vB-E1; Wed, 02 Dec 2026 04:20:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVQ-00024b-SZ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:06 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVK-0007NS-VR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:02 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f01f296937so95954565ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203196; x=1796807996; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L7KmtKutF9jiEl1hYZmHP8MG6QRNQxtCN8KIf3a73KI=;
 b=v241KSHEJ4gwMdqwXWwXqdjIVPu8Y8cfXgEytqq9LWN8F+9wn2izWU+gxnEphF789i
 Hpnrml9FM4Q4tq9exyu6JhKLi5Y+7oMkfW3r5t6nBGmsiyRHVZhzSFqffr0tPUjqu7EW
 Dgu/hOhfoRM9uiUAx3pcc1mp8b3hdEYzknm0KXOsQIyulCnnrSJVNW493csPezriJvWO
 XLyldJItm/3NMfWRoqbPUbyH9nT+FLzrt17jQZA+F0k3tPzn6S4X+qhtd8HkZ1AUOrBV
 3WXDmh0YHOUyvo2t4KvuMpI+QheLfATi2kKzcyFSE4h80R4KFJ5qH9/Q1dOqebaklR+4
 GrtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203196; x=1796807996;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L7KmtKutF9jiEl1hYZmHP8MG6QRNQxtCN8KIf3a73KI=;
 b=tW43MjnvLPYIDT7WUMmWyl4LtL6wUmOjLYIIGJ/tQ5hX+80mfNXuyN16m7+ICrfDJ0
 BwWsLwkiX1dxlwAnNwB5zsC4iEAuEkoCC0LsmD0MoYqH+R6itFVhvAFvrxD7jdfMrYDl
 wn61lqIGSQFzI2RUJFbADbCh6v7/0Wp+eWHsu4mg5pMZYsLlpAzkUDd2PQCxOKNqft0X
 V6uI8Bj0riIkxGmUkYdnGRY5P5DfTqmO494lGTqiyo5x8nItftJXeU40DiXtWCstjDLq
 3g/GglSOEZfC6lUZP9O/9B5QGXwzSH1UvG16tmWVCI8Dw5GuN3MfMmoQpRYQqzi7x86g
 W7KA==
X-Gm-Message-State: APuU4Z9yORwK0aDwjR393+lhESNLoH9OvfSOTgxIy4PWcpIzV6EepT+g
 6j4xTtN5h2aZOHThtaNvSdroDGftju+7zAPB88DKk7FmSwyH1N8tmVhF
X-Gm-Gg: AZFdTZfeY4fSzTKlyXvd/U7e/AueL74MVdoO3mQPsr0ji8lHHKnfUfSijY6adQ8K66S
 LftvM7Qgt7Fcvpo9FwdqnOWrTnCxqpWERpJoRnvcgdzxpKWST2j6KKB5B1xvFNpKpWbkaZ70nSI
 qxzRA9wHdBKVUzqz0gjbZiQB4uTMTNF6csXtbSJjrryaOwKepTaktpjEOHfRmN3WacL8WsYT97V
 5iW+i/yM9j56mCv83xPrXWV5fe2itTmCc2n7fNNq+J8mVhH9QoimcG9imP9Mt1Hr9JExZ6kokZD
 BIBCPYWc6CB//z2gWlmFlDLauUzLHoEl1v5JatbgGBejYpVlPnm9MfLAnEHxiIQ3An89MTAZiHx
 XCJmjAahYdK0KrBFTVjxjRdGTrRl/9nivJ0njelEqSEe4i5Lmt4eqbmqas5KmKSrTrMwWz1XvBX
 UdKOj/ptVf1ZHMo3WAzDAUxYYr8QWju9BGAQIWxqQWVNnY0muMoKYxJdqhLjkcVSasZ50KTj/4L
 smIzWy+LpspsYu/w426xRHIxlOg8yFI8MZ+R1j1dg9KpDxfEGaX7rb0tFvG7Ae7UK93EzLqUXxM
 gsDgoT+eBVc60XIi+TUn5jLfNQzh1oU/gzAsScULy99Ft9s4TuHScnxS1Jv5DP5vYo7bQcY6DYe
 HPm/9psTAa/zylSxpHzyX/s4jsth2+S4=
X-Received: by 2002:a17:90b:3c06:b0:3b3:c9d1:9b65 with SMTP id
 98e67ed59e1d1-3b41c94d32emr40532604a91.51.1796203196085; 
 Wed, 02 Dec 2026 01:19:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:52 +0000
Subject: [PATCH 01/11] hw/ssi/bcm2835_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-1-87fe635d023e@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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
bcm2835_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/bcm2835_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/bcm2835_spi.c b/hw/ssi/bcm2835_spi.c
index 01763c4..f7a6ccc 100644
--- a/hw/ssi/bcm2835_spi.c
+++ b/hw/ssi/bcm2835_spi.c
@@ -233,9 +233,9 @@ static void bcm2835_spi_realize(DeviceState *dev, Error **errp)
     fifo8_create(&s->tx_fifo, FIFO_SIZE);
     fifo8_create(&s->rx_fifo, FIFO_SIZE);
 }
-static void bcm2835_spi_reset(DeviceState *dev)
+static void bcm2835_spi_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835SPIState *s = BCM2835_SPI(dev);
+    BCM2835SPIState *s = BCM2835_SPI(obj);
 
     fifo8_reset(&s->tx_fifo);
     fifo8_reset(&s->rx_fifo);
@@ -267,8 +267,9 @@ static const VMStateDescription vmstate_bcm2835_spi = {
 static void bcm2835_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_spi_reset);
+    rc->phases.hold = bcm2835_spi_reset_hold;
     dc->realize = bcm2835_spi_realize;
     dc->vmsd = &vmstate_bcm2835_spi;
 }

-- 
2.53.0


