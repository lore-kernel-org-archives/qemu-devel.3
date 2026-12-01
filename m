Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D348606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoRmjY+h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPso-0001uf-Ud; Tue, 01 Dec 2026 10:35:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsk-0001Wm-90
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:35:02 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsh-0005hr-JU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:35:01 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f03920c4a0so72906315ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139298; x=1796744098; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VawyEfqcvsbTPTnBHJ4q+fblHfwc/03e6CI+ecipucw=;
 b=eoRmjY+hXF/6ZP8XJW/CVVpos2LLOwoKIGir0HZhK6W02AG6G2WNQy5ecYQAMwwVgv
 e+iX855AMXVEBCjZdpcdAaeVd1IZmHuey/B7IDXmo6N4H5ah4d33WtK4o+bakyKKVDzu
 gPMmY3US2mz0atbL7vkn5VSvyB4N3x6Jfc+dxS3w6XtaK2yVUV348rEX5/OP48SiDKXy
 nYcN4uPftvMky5SUDpIGCwQj9V0Yk6+uufNxLlv02QbjBkLUl0t4o3vIt2LZCXiZk8+c
 n/XZQUyFQNrxvGHQBJSBqu58TEMFLZdyzzGfmyFkp2F7SzKXYvQbr2bvn7Kd7TrmSnTh
 6BxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139298; x=1796744098;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VawyEfqcvsbTPTnBHJ4q+fblHfwc/03e6CI+ecipucw=;
 b=f3h6DWZNeoZeLLushYDFJ06WOC/24sEym+LxHE1kXpruKCESJ+30zLlzHkeCDZGaWA
 570XAyL8+UUf4Tq1kUI3pPsBmyPyCZsPtZjRLL8U/K2sPx9I1dosvDEO/fnFADqnALA7
 bXgF7VIdO4QhndmkXi5DeZpqbBTiDkvwV7TGErzvwvafDEcO1jzQec3gJVrPmaHq7R8p
 JxV7S68DQEWlEF08HqgKNxfj4LFHcLcxpu+CyhIrfLaw+P8nRxzbz6kzXeomnXEh2ydE
 EEsFLwWw4N9lplfeX2Q5rOgOtZwQzPiDkQ13zkI4cMBEjlCRcHQFZXFvAs84GiKXHSst
 L2FA==
X-Gm-Message-State: APuU4Z9oAqRAF/3SFgAiaUISsxjjCIhDFgahWrYYMXSJSyXiUSX/0B0U
 OLhR+cNBikgtlSrQTNsZN2nDQ4hqNjSUuSCp5+hQENTlQZ+rPjxoviO6JyaItKyI
X-Gm-Gg: AZFdTZePnzS0ILrkY0YBSM8kKYWqmfD5z99iFR4vtq+bsRorxtcfY8T/+5ZTRXherEL
 Wu2OabQFp5g3h1tU4I6a9wIxaJ3gTE52t1qpKPzlO36k8Ruroi0VfBh14WHXfyuXct5aqVkSy0I
 EpxRa9OqmOvCut4wzr9dbnqaWH+28bo7zj2OldO85m86hWC+HWhedbLTK38wfR7Hn0MT2uFs3bU
 4hJvXT127g45Ens9SXxBweaGAAprzLclAuXTvayrlNolmj7Tuv1NoInOGZRChtOtKQxg9Z+cn1l
 TIfUnyVy1yxIhWsegz96Ai7qeqQCJdMh6FBgSRRUFUKE3inWup675d3fs0G7eXOfUfnhgjT+u5m
 B9TDqxN46cpL1M4jA5YjqNUng1ph7R8lcXq6G6g3+rftJDq1pLNHpgL9vEngQvdaIAxSq6fomjG
 QpfKWnT3E+r9xm1+gsIiK5kdDovwgN4YLfg5IdUHQeusMj9OMLA3ZOQMZ5ZAiBEh2wh9Q8GWMO+
 IKeHbIbskNHPiSckmqwOA3W+n38FGpkyYH0sQSicpLVMafnylZ4nsZwry/bI65BmiD1X1+uLzYa
 h0/sMkKkDeJiieqDwcnm+Wytsq0ObvAWfcGjevkqVQgoZWOyC+d6spiog8/gCefJ7d7Yx9zxk2U
 55o7GXvs8aOkMM/5oljxj48ImoXlOVzY=
X-Received: by 2002:a17:903:298d:b0:2e9:740c:36c with SMTP id
 d9443c01a7336-2f03f1ba67amr386246955ad.41.1796139298020; 
 Tue, 01 Dec 2026 07:34:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08164dacbsm154804915ad.68.2026.12.01.07.34.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:34:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:34:52 +0000
Subject: [PATCH 1/2] hw/arm/armsse: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-arm-resettable-v1-1-9e01ca9e7a72@gmail.com>
References: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
In-Reply-To: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
armsse_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/arm/armsse.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/arm/armsse.c b/hw/arm/armsse.c
index 8ea4caa..ea5787c 100644
--- a/hw/arm/armsse.c
+++ b/hw/arm/armsse.c
@@ -1880,9 +1880,9 @@ static const VMStateDescription armsse_vmstate = {
     }
 };
 
-static void armsse_reset(DeviceState *dev)
+static void armsse_reset_hold(Object *obj, ResetType type)
 {
-    ARMSSE *s = ARM_SSE(dev);
+    ARMSSE *s = ARM_SSE(obj);
 
     s->nsccfg = 0;
 }
@@ -1892,12 +1892,13 @@ static void armsse_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     IDAUInterfaceClass *iic = IDAU_INTERFACE_CLASS(klass);
     ARMSSEClass *asc = ARM_SSE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     const ARMSSEInfo *info = data;
 
     dc->realize = armsse_realize;
     dc->vmsd = &armsse_vmstate;
     device_class_set_props_n(dc, info->props, info->props_count);
-    device_class_set_legacy_reset(dc, armsse_reset);
+    rc->phases.hold = armsse_reset_hold;
     iic->check = armsse_idau_check;
     asc->info = info;
 }

-- 
2.53.0


