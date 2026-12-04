Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70038606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU60mJJn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLmf-0002Le-01; Fri, 04 Dec 2026 00:24:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmZ-0002I1-PP
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:32 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmU-0004OO-BN
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:28 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so3743805ad.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361863; x=1796966663; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p+60FHYfx4vc+B7DcUcisAIvFmZP9A+DAi96kKYQT90=;
 b=sU60mJJnyEClgPuKG/45lR7dZrF4lKPY5KoQUtCgdicA/U2UyJNY7aG7ucODGj4Qyb
 AVYloRgaWVdmXvDHrXNaOeEF4B419imFrpt7Oq03IgJXmz/PCJeK/HEr6k690/j2XJrF
 LTqg5FoFuEC9HWRPMRNevNoIur4/vnR2262Xahvdss1p8Sf6VIb40L/guGp2VAXnc1sW
 AMqa5L+ksB8mEECAlbJNC2xkw5Bt0egq8L6HJTQ9HLTUZThPqSaUUgqs/fTv7D8SaHay
 AgXhVXllIRl7Lv5KNLJJM82ZnuCuaVYkZVQ9rxRTGSc8LSHh+S38WZsVnznq+PCM9o4k
 D5WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361863; x=1796966663;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p+60FHYfx4vc+B7DcUcisAIvFmZP9A+DAi96kKYQT90=;
 b=NFaPjuzgbCrJAo3u3DcXqhMkeGjWggP/8/HwK28wOxtSoTHJDiuuOCkleiqTYHab9P
 aGfs4aG5XUtTiQJDnxHEZ2TRmSsi88Cmp75VSUhUS17xBHDt34Pr8cq4kb+eHaWLTcdm
 paLG56SFyEXc5tPyE7AeBdguPyYBGVJczF0KhLYZ5AGztNAUMcO5bx65qQcSjNr/DTrx
 zgl8LN4NIvaTqKmqYR/I357TLuRZlef3T6GLW9Wmdv0EXAxREqZWafzCk+TTXf/nLRlH
 iBAmOMIXa4+T/yz8lQs20/AbGlOa00b4q9bb5D8oe5rIOvqDA87h2VCDg+TBCXSkibZf
 MIcQ==
X-Gm-Message-State: APuU4Z9r4I68xhe+bv2S7FVEtnDd69+2UcvBzqIjm6efwbUuF1J6/J/q
 Fmlj8di93rudDAnsOYZMzzu7LBW21iL5qOPmHNCRLrnq90kdBhi2UKwO
X-Gm-Gg: AZFdTZe4PGA7duJRUolAFWuAjcPijR0q7r/BEYdzLj5kJ3OLB+6TuhIYJoTHXAmXccD
 brOD34xReKeP0eF570OP+pd5M55ARtoikcOQmsuu8dT26lY8KZf9d79xTyx8t16RboDoW5nxeaz
 34gcCqTtl7abHT6Svwh9DaDZqEyEmEGIbY+bBtlxC0/0PrkNx5QMZCB5IN75mxO6zmClvTou+p3
 8DBSLVZpK63z+MEfN9knnMzkr+Dmhkqf6by6x8W1OVhZKEvBTp949TzrgEHPdIbsRIqt69WS28Z
 kkiYUS5tklow3SonG6/NljbPWQynSl/FxrJAj++BYMXG9OQs0g66mfZS7HzMoz/tpuE0n1sTkb9
 VwlFWSN2nZ07blrbY6KeOzpbpxd4ngIhIXMDei0qtkjiOxRa0MofkTcT+LvFTgDhgO1cPo+ADSS
 0irTLGSd+EqRdmjVZQrpGZfSklL67cuxGihYXmpTteZGc2AcL1PlYy7r7sSiUzRkACSGJ/6Vih9
 uxwFk87E0OuqhS7H4hUkZQG6yKZS7NqvnXYHiX3/GL66GsXl9cVgs5bpdu7/BHK0xnMIwtBdjpx
 Rk4DwD2t1vpxTOtF1v+a8CBmxWtZqYOMDSyFg/VJ2yb/57qfYp9gSRowGLkB4wU3kkhB4w+JnqK
 /cMhUYBS+8cwD9Di7x8uFLzmQWMXpt7gu
X-Received: by 2002:a17:902:d2c1:b0:2f0:53cd:8789 with SMTP id
 d9443c01a7336-2f1ba0c8bd1mr7951055ad.21.1796361863587; 
 Thu, 03 Dec 2026 21:24:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:15 +0000
Subject: [PATCH 4/6] hw/misc/bcm2835_powermgt: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-4-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62e.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/bcm2835_powermgt.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_powermgt.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/bcm2835_powermgt.c b/hw/misc/bcm2835_powermgt.c
index 1de5a55a4f..154d71fc92 100644
--- a/hw/misc/bcm2835_powermgt.c
+++ b/hw/misc/bcm2835_powermgt.c
@@ -159,9 +159,9 @@ static void bcm2835_powermgt_finalize(Object *obj)
     timer_free(s->wdog_timer);
 }
 
-static void bcm2835_powermgt_reset(DeviceState *dev)
+static void bcm2835_powermgt_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835PowerMgtState *s = BCM2835_POWERMGT(dev);
+    BCM2835PowerMgtState *s = BCM2835_POWERMGT(obj);
 
     /* https://elinux.org/BCM2835_registers#PM */
     s->rstc = 0x00000102;
@@ -173,8 +173,9 @@ static void bcm2835_powermgt_reset(DeviceState *dev)
 static void bcm2835_powermgt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_powermgt_reset);
+    rc->phases.hold = bcm2835_powermgt_hold_reset;
     dc->vmsd = &vmstate_bcm2835_powermgt;
 }
 

-- 
2.53.0


