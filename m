Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBD4606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9HDuTX2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXucB-0008HV-AZ; Mon, 30 Nov 2026 01:11:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ9-0006NO-JD
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ7-0001c7-Sz
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:43 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f045b921caso56756775ad.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018919; x=1796623719; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NfxgsfFL3z+BqjUmRheA551jcR6Rdy5eIG2i035fG30=;
 b=N9HDuTX2s+EGcyUVR4l0Geb/QspLo+TYHoP6Ukmzhv9NovrH2wiu+5cHnikbJSOdfz
 TOPi1m6VaLmm538U1b9fi2TqzkHw+IeuHz34ErLLScxCwUq7ihkpO4B/Qm+9n4n+/kDy
 wEux+VcoJue7HDvt3WDDuJbLSnJOBLkNdA+zP2z3l3A0z37cfeqsyKmqcPjPNgqgUAoI
 Pv7X1u42cXn4lPtNNK10+e5PDET8aRgvjG3145pdaofJx/scQbMSffwOr3z2v/SkrLXj
 qF7jWn1/C+fRKfc/eBz+thRmH1P9LOVQQkyqHh6eXImON1ef3pqbaXGJLfRFBDkz1eKY
 qzcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018919; x=1796623719;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NfxgsfFL3z+BqjUmRheA551jcR6Rdy5eIG2i035fG30=;
 b=qFZC9KVNOBNn79bEQgogFJ/HAQVjj3xbUMXSp/xLaHRGBgHVnARFcBrotxAGVAYRH9
 LVBuWVNun1/zAB6xvIw1d85xN1CgXHxzqNzOmhah6fn9iYCpjr1he3sqpU53epWeQp1o
 39xjCo1fxOMmMr0caJLC2m/PkUBwXRqVdIC1BUtNoED9D+VbDP4rJKiLJiDRhbmus2Qs
 IuC7VZ66dtpagSPi9lf9hmN0VwuwgOgBIf2+H43fHrbLQ/RR2La4gbBWQLWNnJTc2coZ
 yAaukWr05PWFk8EddJaxpc0V8lsG3frTHzcbMA94ZpMjqvWtbwN7aMWPSIlc+0g2Vblt
 8H+Q==
X-Gm-Message-State: APuU4Z8ZKmaMcVnley4x+lLd/LeMmPB7yjPOlMUdI8X5YJsC5SkdZqCg
 jcVR/2Fnsb/gUzFFEgitcWsIgvp0eDv7C/OgOPbAiXgKlRZezOwd4Vov
X-Gm-Gg: AZFdTZd11JpVxwO5iBKwO1peKuuhvUvwSyiEHL3xYrtwSrPFQ/zB3vomWYAU3Os8Juk
 nC/+9++KhLNr7QXl1wv10ljDQhjAvv4h6yNVbxoWWhvbiolK5cIqUCEyhGe3d8JEfRfO7a7PLx4
 6D6ql5wPfhCnYM5fmNzehhFCtDl9mzGZ2SHUVMfIFPX770FcwPiuAoJF7CNb5TMln5eKfi1Ot5p
 qxQk1vEhHCS6J7Xc8r7nePwvRWKf07pgJWwCkf5vlxBtnZa3AKys20YclTp2tncWAbuoG1fWJZV
 C8pZ2C3i4UiijqYW9d9hqCC2vEMtagEy7FCxmLrv7sN95H74ee3GH1FLeQGQzdeIl0aaO6DUU2m
 /ZQBPi0zRWmkxJ/ELmt47jAHpnmhQIPKWGI22Xy35XCDkVXfMYMkUpgl6cBAX+9mBTGx0L0oU/8
 V+tS4RGWLKYc25J6xu74Nb2cGzdG1LJG4gDXa4YnvWTlEJ3OFGceZfAnsXjdcnZbmZp8SDyn/Xb
 FWxRrdU/wRs7T6n+OME6xbHq8udBq68jqTO9jy+9Ot6Sp+e1sTSnfQYeLapgwQV7dWmRisepCS8
 7H09NrYO5wCrqpaJtD+2a9zLibSitX4WVHpPkBA0tKM0zGw3hm/DyiuP3dHRzHvZ84oEXSfs5ml
 NUvzOwKvv8K0Mx6tOxCGWDxRbTj9C5Zk=
X-Received: by 2002:a17:903:f83:b0:2df:8f19:5db8 with SMTP id
 d9443c01a7336-2f03f1d09e3mr330570865ad.59.1796018918926; 
 Sun, 29 Nov 2026 22:08:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:24 +0000
Subject: [PATCH 4/8] hw/ppc/ppce500_spin: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-4-dc9f7fe881e4@gmail.com>
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
To: qemu-devel@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 Amit Machhiwal <amachhiw@linux.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/ppce500_spin.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/ppc/ppce500_spin.c b/hw/ppc/ppce500_spin.c
index 85bdcac..6f25b9d 100644
--- a/hw/ppc/ppce500_spin.c
+++ b/hw/ppc/ppce500_spin.c
@@ -31,6 +31,7 @@
 #include "qemu/module.h"
 #include "qemu/units.h"
 #include "hw/core/hw-error.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "system/hw_accel.h"
 #include "hw/ppc/ppc.h"
@@ -57,9 +58,9 @@ struct SpinState {
     SpinInfo spin[MAX_CPUS];
 };
 
-static void spin_reset(DeviceState *dev)
+static void spin_reset_hold(Object *obj, ResetType type)
 {
-    SpinState *s = E500_SPIN(dev);
+    SpinState *s = E500_SPIN(obj);
     int i;
 
     for (i = 0; i < MAX_CPUS; i++) {
@@ -176,9 +177,9 @@ static void ppce500_spin_initfn(Object *obj)
 
 static void ppce500_spin_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, spin_reset);
+    rc->phases.hold = spin_reset_hold;
 }
 
 static const TypeInfo ppce500_spin_info = {

-- 
2.53.0


