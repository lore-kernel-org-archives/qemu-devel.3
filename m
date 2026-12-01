Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B47606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzHqU/eB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJi-0007dO-1U; Tue, 01 Dec 2026 13:11:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ2-0006kr-Ey
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:25 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIx-0000HA-0P
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:18 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cded3aee68bso2343625a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148612; x=1796753412; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m3BlNTezpV+j+YykeWhfKtKv2GwOjT/eXp5Vy1qkexg=;
 b=lzHqU/eB9N0mdVNcyk0cWHvITK/VaQFPUIBxAhGWu9aKRpqqFIieKGdWLEhFMqdNHd
 BD3X1EBmTjtD32Gk1iFhg5yJFHglEXE507h/+g2gEC79JTzTZa3JAIOR1ufJAjfQNlaK
 oVuRnlAf8U/VBRYuC9vo14xz75VluoU7XDORjpiExTAu+5wo+4XDclQD+pLtyKoqAaSq
 pYaoBdyDc+y34RqJLRXZIIRzOLhQhTFuoVl43Z7Vqu0NHQbhw+DWfePmOP/qorSzhNjc
 yc6zNyZMwW0I0RoW4oJVJ7wUKoNc+PqJLbG1mNaJhrQ1R7E4HmrfXWra2vTe9y+o61jp
 q76w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148612; x=1796753412;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=m3BlNTezpV+j+YykeWhfKtKv2GwOjT/eXp5Vy1qkexg=;
 b=v/MBpayZBuaSzZy95sTPXRmc3/ca8DFNdh7ffMCibh68M8paWes1EnfToG3SiXSOLL
 Ib8C4jcpux7M98xm244xHnex+ZFPdM9LehL9GKtLKWxeia9znIkbuWl4+jNXKZdpGWyQ
 qHGYic/LWzSYYVK4cH4cxAYP620/Y3wCNXufdoXi+PJX/q7Q+hQOjqwtxPtdC3mUVUum
 slDTp2jjh9OIjKvFMYhDMzmoLJBQUuQo7qW+ktVccv1xx7TVLNZGhG3j+G96AWJB4Ayh
 15E/SIBObDlFEuq4Ey2rgSpIxNdeZJnpmCShJCsABrpqOvTfngtt5FkUECrMMOk8ia0L
 5DIQ==
X-Gm-Message-State: APuU4Z/KW/eLUc32ZXae8Bl7671Vraj9SK+r2CjSFq6Y7ySBl/UlDF2l
 0+4MNDdRQyMJ+HB2B0zbHNJaijX0XBq/RCMvJn++Jbna7fcUrpktHi9p
X-Gm-Gg: AZFdTZfUjCK5Kp6yuc8F64fcluq3aYHbyGjDMudGZzWiJyPQQ92GAtmipESOg6uiN71
 XVbS/CAhRMugwoptIRg3sVt/+evYt4r+vC920KY6TDdKKWCx65rp3uuJmIOk1dL96IG2gEwOKcz
 KYTRejqqrMpF3BRk93UH97Y90alG9BstkJ1toWOAFOYRp8xKdBeU+k5QGh+FOh0diguY4NusFQA
 wimLksSEHK0KAI06wN7wkLxav3vHXiWR+xuGmB2mtk6JjVIyWd0FM5W0rrh+0wTbmGYLoygbN7C
 RgyTVuV7UA2mWx0xcVVLVYQZQoQa7s7SiixG26rjVM7vdSiay6QO4CTJuezdUwmFUOnzfeQ53jR
 8roJ1syAO477JYAk/nUluwfW8EgnwWvTFKoFAdswX+FCLW7IvjQeLaJ27x4oiF5yzACShRWyYku
 2QIRUNoFcXUkqO099Y0vAaL88L0NR/PhSdQdwSHq7YfYPn/hcRT3KIKYTfSiWyOgWQ+4ap/nTTM
 YVlNF0HpGznFgUQrpLOi5ZnLtInIm9d1ppQt2zhiyYI8D1uGV26RVDjEonV6msthzpjDia6AS79
 LNk4JKAGfws2+NyMNL+H7S5BnmKWsXCy7MwO/zvZJUices60qF4MJZt9DlO3GoPMZPtlCqsA8Jx
 DPAHpd1VIAjFWBbXtLVlJecf+pRsX5uA=
X-Received: by 2002:a05:6a20:7d9b:b0:3e2:b995:fcb with SMTP id
 adf61e73a8af0-400aae3d039mr7633645637.1.1796148612515; 
 Tue, 01 Dec 2026 10:10:12 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:11 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:08 +0000
Subject: [PATCH 06/10] hw/dma/bcm2835_dma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-6-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
bcm2835_dma_reset_hold(), and call device_cold_reset() in realize.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/bcm2835_dma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/dma/bcm2835_dma.c b/hw/dma/bcm2835_dma.c
index b842aef..8a80f32 100644
--- a/hw/dma/bcm2835_dma.c
+++ b/hw/dma/bcm2835_dma.c
@@ -378,9 +378,9 @@ static void bcm2835_dma_init(Object *obj)
     }
 }
 
-static void bcm2835_dma_reset(DeviceState *dev)
+static void bcm2835_dma_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835DMAState *s = BCM2835_DMA(dev);
+    BCM2835DMAState *s = BCM2835_DMA(obj);
     int n;
 
     s->enable = 0xffff;
@@ -399,15 +399,16 @@ static void bcm2835_dma_realize(DeviceState *dev, Error **errp)
     s->dma_mr = MEMORY_REGION(obj);
     address_space_init(&s->dma_as, s->dma_mr, TYPE_BCM2835_DMA "-memory");
 
-    bcm2835_dma_reset(dev);
+    device_cold_reset(dev);
 }
 
 static void bcm2835_dma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = bcm2835_dma_realize;
-    device_class_set_legacy_reset(dc, bcm2835_dma_reset);
+    rc->phases.hold = bcm2835_dma_reset_hold;
     dc->vmsd = &vmstate_bcm2835_dma;
 }
 

-- 
2.53.0


