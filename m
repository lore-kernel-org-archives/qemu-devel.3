Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74470606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5KVn2o/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJD-0006vS-7A; Tue, 01 Dec 2026 13:10:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIv-0006cx-1W
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:14 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIq-0008I4-QV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:10 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so5874324b3a.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148607; x=1796753407; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zEjXY+d6jI4DS5Ze1oELzJK8ov1yfzteh/bwdwUGNKI=;
 b=Z5KVn2o/8K9Rvyg2dWVi06tO3Qsza66r1IfiTFE/l5DdrUj7ygYyIYsMTHAeSANz+w
 /4oZHstlL0/rLw+avNfOmUK3eiT60sDC6TfD5VlEVUKXakydfJiNWSAObbuFkoOjLEif
 bzAx2lHvmrwLeHocSAmM4w9fSAZPpUnWptX85ZbVn0RQewTkJqm7otanIM9MMsP+LK3c
 lhA4DlNCAhe4IGOx6KWnZsnG3xHC3k6XblbIRhFfIYrZTha8GRLQjMUfqHzSdZ57YqHU
 +yxrEzr0perg9Og2SF0TUUyc1xBT4KiLN11JqBs5x9eMLo4SXXszS0Iq8Vzb2xYXPOYd
 kF4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148607; x=1796753407;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zEjXY+d6jI4DS5Ze1oELzJK8ov1yfzteh/bwdwUGNKI=;
 b=zdNwWqYQuTJ9DlnYBXBfN6MRhIVLTib/l32hBY1/1SUq9/0NsVf1yHCKXcAVPud2EP
 hfRIrd98e3HMvWux0ReXcFg+55ySsuaKfKU4+JYuhlKV8sqY7y4xPzb4dIE9YtYCGoIh
 oDyPhZwPsbkSroUzuFpXv6Up6hEWwnZxnKn9OfF16Z+CvcwQ1l80MaCynBfw52OkeT/B
 vk0kH0VfPBNSXZNXRcyMew37we+eGB/BW27NnYvfzfTX9k3j2GCzDNbM1O5mmyRoMHRu
 2V+chlyO33yfr2yYLzw6ToekkBLQQSYrZe/2RdYsPasAzGiTH2q8D5fARkCf+yvYUI0t
 +Img==
X-Gm-Message-State: APuU4Z9H05baHd3onIzU7cUYXRC5glgqxJMQxshNj6civVy2SotBqiVs
 ofUKORaH9aTA786PiuFx5cCQX5VZi6dgSpw/yiw+Ze1XXJj9Yn0tXF7A
X-Gm-Gg: AZFdTZdmFW7hrtfJkSoNEjcEplm9qCEK/dGM7Y1J8Dv/z8t1RfTljkcgxIHX2SJxv1G
 0vBr8LbGTxlxLKFKN8IvU/5WlLyl/TMt76XafEkgTjR+g5iwOZAmyD+nj8qMIDvsMTZ0eMQXmlQ
 wB28kjJjBwCRXIYBMEO/u3dqiXW+T8kVUsqK8y4espnLgSIbHgT0pv+T7Gf0o1bAJxOjzWaB6Qe
 avM2uHEOWuK9wZPYiDa6ugQ2TYy4izdSydNBfpsH3YmhthLpyxkEwEjVZpwLbxRX3r6FwWz5h0k
 GK+xDjMoW8mtYIBdW/3Pggnsatwy7wqxVFgNF2zuCF0FHY3WydLIcenRJ8LBU+UZhzn3kYFvpVo
 HCL0u3tcOfggx3lAZTqQE/LFHuRO54IT8rsosiJGgv4KKiuLUBQP7s0daFDfJcFEc3vl/CvvQje
 Cv+tBN1GSzUrDBnHjB3hE8q8MVpxRCf3NctY83V88tcOTbVUje90HDzJqx8gunOjrwcGG7UOtgg
 5kgTyoQcEzpzyo85V7kOazF4YKoCx+vfZx25kAdBhKie1tTvdfzWT5ycsc02XsX3mFKD5LHJeOt
 SJPH8pFnvoGmTdOKR7JxNvmPgkwSI8qiu6wgHtjATIwOgzr7TkmFFhG4BlMuDVZhwoWeuwBEA0E
 o2kyGMGS6mSpt02mf+CDSqvBvHmjrE0I=
X-Received: by 2002:a05:6300:6bc8:10b0:402:13e6:58b with SMTP id
 adf61e73a8af0-40213e6061fmr22588471637.37.1796148607365; 
 Tue, 01 Dec 2026 10:10:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:06 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:04 +0000
Subject: [PATCH 02/10] hw/dma/xilinx_axidma: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-2-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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
xilinx_axidma_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xilinx_axidma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xilinx_axidma.c b/hw/dma/xilinx_axidma.c
index 22dec8b..40f17e0 100644
--- a/hw/dma/xilinx_axidma.c
+++ b/hw/dma/xilinx_axidma.c
@@ -403,10 +403,10 @@ static size_t stream_process_s2mem(struct Stream *s, unsigned char *buf,
     return pos;
 }
 
-static void xilinx_axidma_reset(DeviceState *dev)
+static void xilinx_axidma_reset_hold(Object *obj, ResetType type)
 {
     int i;
-    XilinxAXIDMA *s = XILINX_AXI_DMA(dev);
+    XilinxAXIDMA *s = XILINX_AXI_DMA(obj);
 
     for (i = 0; i < 2; i++) {
         stream_reset(&s->streams[i]);
@@ -624,9 +624,10 @@ static const Property axidma_properties[] = {
 static void axidma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = xilinx_axidma_realize;
-    device_class_set_legacy_reset(dc, xilinx_axidma_reset);
+    rc->phases.hold = xilinx_axidma_reset_hold;
     device_class_set_props(dc, axidma_properties);
 }
 

-- 
2.53.0


