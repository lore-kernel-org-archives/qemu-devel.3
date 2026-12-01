Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8040F606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIU0ugNn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSJR-000712-6d; Tue, 01 Dec 2026 13:10:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIy-0006jc-O1
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:23 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIu-0008Vf-N9
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:16 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f048476ab9so83740255ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148610; x=1796753410; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QnA8cgffqNzWBf++ihOrL+F6/Q3/3aZNXcFSppauL/Y=;
 b=UIU0ugNn7QPMnUIp9aKt+ca5BeDMs2xmxeJBCf6cuxoWuulY+76bfPV641tiq6JgSS
 awbcb3xB/i207U6SNsdOtmN/91vUM8QwPPD3X3LoC1XuraatpfAT2+QnLN7bBZWoNNBO
 jojHcM6AXGXdob8aa8Go6B0rhwyeL7VZg+zkaH8njc9LXgbH4RbHEW8fKmY6OElVvkSq
 Bh2uKcCIz/bll7RVGqPl0ek9UK0RjMt0JZP4XzHqtwMlu439IoLP7sNBbjAgpDq9K768
 M4CuIFUpJo0+tRYr9UXeelWv8q3b0q6sSt6AxsasgT6tswUGo1m4cQLm/pFEuNDjMu3C
 5Z3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148610; x=1796753410;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QnA8cgffqNzWBf++ihOrL+F6/Q3/3aZNXcFSppauL/Y=;
 b=JV0MF1Fmt1S2rMsGIxc7GxQ167EmcS5yRdnQNy4oL0vBa46WxvsWrInvy8lvhKdIch
 ggRxbZYk2721GbNQ7wT+p5klznrWbcka/olM71+EDWotoXuRzzd3nEmaSnGs2PCnkiMH
 UBWecbxAN4c0vYbRkawZBMOvoQmDBYW+klIUpc5SGpPuCPOjvabxVCM7QYmYJueqTn49
 IAUWncGe4TYyqpux/KQ0XmM+7zJ5E1g8S3q9a4VFpxM8+eT2vX14mBp7hpty3XrZrUce
 6tumSrVYUOh29xqNtP1AI4uTzWYnkDJeITiuUfALtmiJy0eQ/9QZ4g1Tyij3arLKy+Ve
 zDzw==
X-Gm-Message-State: APuU4Z/M7gqPyuR7X2GiZK8UQF+kTKBVorGb75dFCsSqQu76TlbthIN2
 bxUGPdW74a4s52a6EIpYtTahn3ROnKyA+BgYQiJ48WXHhh9DAYNFhylz
X-Gm-Gg: AZFdTZf52KgLA9L5tMnP7QNvmvQkg+4Ff0iXaroBMSCseFbANVRiSe1JSQTTkwmvuXq
 FRGycoa70o1USbNzDgygShGeX2QG8ok0uV5/sJYy8C+57OWG66aBF1Aip2nKKEKGE9rXYfAiVJ9
 JbZFAKgxggux2yZpR44IlAajltvCPL1d5je96HEF2/JQX164hJOMd/YPQVZBJv5FRi2JScmTgjg
 5BLXaQ4Vlq1kMRgMbkxmI5XoUWtjoZ5gg1QkGAl6WGhKfXOwomo1W1NCh/eeqqS9rnnTvCiqYi+
 4MmUMzktCPb5PGZxUM55ziYQ9bVn26DC7rfSi6sqg8e6tJ5273FfMJGz/vyW/fm2mbqsBrtW3L7
 Cdsz8anwSN1ORtnIVHBRY4+kS50YjUZKDaIVeHhZaZiXQMwNRf9StWhVbDenXuXuH2F/lmXQNZW
 piyfnxPAS7dRRD/67AGy7yofBG/GhhhLMWQIv5jn9aySJoRgHY/nd1+rCNfy2OLMq3Mx2peOVpd
 c+gdxqjPs2jbSgUBmSBHMzwUzp9AvUdnbtQjjS+Zioixi5zSq4HZlCNkpoF7QWOu6TirNSFhGjp
 iyBIwnGoyw//KmOZnyQL6vWexfeUyL0TQozDje3rHkJLmn1tDymuWNkNlcsbr/SBpaNIZ4Iz32G
 g7JYzEKB0rL6KBZGTnVH/4ajIOW8s6lE=
X-Received: by 2002:a17:90b:1649:b0:3b1:2810:dfd6 with SMTP id
 98e67ed59e1d1-3b41cb50c4fmr39128251a91.64.1796148609958; 
 Tue, 01 Dec 2026 10:10:09 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:08 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:06 +0000
Subject: [PATCH 04/10] hw/dma/xlnx-zynq-devcfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-4-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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
xlnx_zynq_devcfg_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx-zynq-devcfg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx-zynq-devcfg.c b/hw/dma/xlnx-zynq-devcfg.c
index 5608460..e344b4b 100644
--- a/hw/dma/xlnx-zynq-devcfg.c
+++ b/hw/dma/xlnx-zynq-devcfg.c
@@ -140,9 +140,9 @@ static void xlnx_zynq_devcfg_update_ixr(XlnxZynqDevcfg *s)
     qemu_set_irq(s->irq, ~s->regs[R_INT_MASK] & s->regs[R_INT_STS]);
 }
 
-static void xlnx_zynq_devcfg_reset(DeviceState *dev)
+static void xlnx_zynq_devcfg_reset_hold(Object *obj, ResetType type)
 {
-    XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(dev);
+    XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(obj);
     int i;
 
     for (i = 0; i < XLNX_ZYNQ_DEVCFG_R_MAX; ++i) {
@@ -404,8 +404,9 @@ static void xlnx_zynq_devcfg_init(Object *obj)
 static void xlnx_zynq_devcfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_zynq_devcfg_reset);
+    rc->phases.hold = xlnx_zynq_devcfg_reset_hold;
     dc->vmsd = &vmstate_xlnx_zynq_devcfg;
 }
 

-- 
2.53.0


