Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444F0606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+CUWkQ4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWa-0004k0-Ez; Fri, 04 Dec 2026 00:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWT-0004gF-A5
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:53 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWH-0002FQ-GL
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:43 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b51a9606e8so256784a91.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360858; x=1796965658; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=35lQ2mG9iOLTypA1oFDTk5qOq8fz9BA1hz444W9NW4k=;
 b=B+CUWkQ45i9AmmjaDnQ6YC2kM/wfm2r3mb8M/nkZKJzSGvDD4G2WfNWyXKqwL0sp4I
 +o5mLWUFYG+F2gaCcK6OzOMFUgYmKFOlALzbgJ0vhNc5Iksh13vjVcoJ4053qntp+CHz
 na6080HcGIrgKIhkfUqx97+L0avwazz2+kaDGwPTFLcge4rmRp0V/EPTaFrAt9Skm/1+
 dCkrBEyBnEU6wm5aPriCaAm5OkuZb1WKyjGDDpwCKE9I5CIAuQLgRnmzRzjOfEGQEyXX
 UNBISldr5Q7u3nNvcTRBLaPgMqo1G90uIWzaq27AakHWjWy9PbfTKz74DvQUfPbz9A61
 wxaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360858; x=1796965658;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=35lQ2mG9iOLTypA1oFDTk5qOq8fz9BA1hz444W9NW4k=;
 b=qWb5veaBbr/W0m0cP/Whpxvx7dWYmT/mP8Fu9TorRjz3Cw2HxYFZcxuQ07lCcBhs+d
 D/mgzZthmuky1DZRzam3P86NZP00TbP2kK1ZcH5i4FBbuJoldJM8JPElcHjPC/nEFIAY
 NEAEI2637oH9ye7ub39FMdmnK/YHUi348R7K1uvhpuW4RGmUQv5IRw8eVC6ncdo5Oh6S
 5sLZw1D7Qu28sTLME+ORQoyl+93wCbAHWJz1Em8L6DsvsB3gKMDHxFPkrTnnXoW1o1iP
 07z5ZCXgHoSYFdoXlK4tJUUOUpq12qFVPNj9Dvxl6mxkMsWso5Iixyy3tSCbUEtv/78r
 WOOQ==
X-Gm-Message-State: APuU4Z8foj4ZDa5ay/JcsHX9OU+HZrY5g4o5sN9Az41L3PHiil+pThvF
 hh+Nf0bkt+ctj7Kd8jSSZzInkzPfaEG7m2ihY+WHb8piYmW5lZeaywkB34nxaGrFJVk=
X-Gm-Gg: AZFdTZdqMj9kPObfGyGE2LXLSbRfdZTUUhe8+VTrPy++IpxSfQCeyBqVAnz5indfg4I
 GCDwOFzU/L9LhUzj8+pV2x+t/8B9uvsY6pO9Cti4s4xSdRJ5yuXTzPw/eIUO4ywEjM5+OzVLfu3
 3XBDOrTui5trSYBcJQRcPp2l1wYDvYYdG3rrWYhPJeqRIXgjSTVD+3FhCm7lxTN/GiArtT+n2Jb
 7/0wJshS5SeLTDu3FBZuDpEywjNyyoxCZhKz80bIV9dRR17dCJRzpXJ5oFQteomuJykpvrBQLd3
 Y9NcuSwxcr1zuAQLkSS7q49w6dCmnJOgKCHa9Z6PlKse6q7CktwP8SFrv5ytXTrq79eIwG3Qp1Y
 s92WSHpWlx0sUJqiTRoxEjJp+vAuIqB5WPyE8qEB1IhOXRpRZe1Pu8L5K+Vt5TTi35F2vCSGC9G
 VWiB7Ikwuhz/VmzsBNv2uS1GVta1bT5feyLmNBRDSCjLRoRU/OPdkXArvhRDBatzG5SWZcD6U8Y
 uM/lJNwKc1USOb5aAFs58CYbb8881dVConp+PeVBB3MeGcguQ5zs0xoOvnTGdZ0bv+m624+egU6
 Um0AshW/OP4+VsSf9D1GfkqfAS4GtHoKPK3SqHrreBNdYWnO3nIVmMDiH2FDNuexS+kNkdpdt9x
 3leDowCNFo+aKsHXc7bSYXGbkC2I8uS3RVWaChSuO3DTy9nvFKyxj
X-Received: by 2002:a17:90b:2f85:b0:3b4:aed:d423 with SMTP id
 98e67ed59e1d1-3b5e069996amr714875a91.57.1796360858015; 
 Thu, 03 Dec 2026 21:07:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:33 +0000
Subject: [PATCH 08/13] hw/misc/mps2-fpgaio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-8-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/mps2-fpgaio.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/mps2-fpgaio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/mps2-fpgaio.c b/hw/misc/mps2-fpgaio.c
index 208f9fd60f..05631d9cff 100644
--- a/hw/misc/mps2-fpgaio.c
+++ b/hw/misc/mps2-fpgaio.c
@@ -265,9 +265,9 @@ static const MemoryRegionOps mps2_fpgaio_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void mps2_fpgaio_reset(DeviceState *dev)
+static void mps2_fpgaio_hold_reset(Object *obj, ResetType type)
 {
-    MPS2FPGAIO *s = MPS2_FPGAIO(dev);
+    MPS2FPGAIO *s = MPS2_FPGAIO(obj);
     int64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
 
     trace_mps2_fpgaio_reset();
@@ -366,10 +366,11 @@ static const Property mps2_fpgaio_properties[] = {
 static void mps2_fpgaio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &mps2_fpgaio_vmstate;
     dc->realize = mps2_fpgaio_realize;
-    device_class_set_legacy_reset(dc, mps2_fpgaio_reset);
+    rc->phases.hold = mps2_fpgaio_hold_reset;
     device_class_set_props(dc, mps2_fpgaio_properties);
 }
 

-- 
2.53.0


