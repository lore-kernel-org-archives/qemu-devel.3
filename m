Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24626606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHRRwMXH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXuc4-0007VV-3N; Mon, 30 Nov 2026 01:11:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZA-0006NQ-1B
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ7-0001cP-Uq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:43 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f02f04a426so78670545ad.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018920; x=1796623720; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8WLriEMYr6XHerBnqBcmWZ42EWP8c1y87LiF7tYL4og=;
 b=oHRRwMXHTUjS1QwiiDdzTvGOD4iffxeD3d6feKdtP1xs7IMBeZTLMsb9GSGLP+abh7
 dTGrzcMBc5aYnxs4CJfqOxv9t3KZ3PVkuAzDTGZ159psLP81Yk0FhNILSyjyb5Qama4q
 UpTtbStI5uUHknnoZs5Cyy40oOfFr/Yjxghz+ZneCto2v6koLxBiU7g2DBNtwjZZIpmF
 ZCt++5ozxvUPbwKqDIsOlKKTUeA1iV1ef8uvobsMatTxFgEs+mHIWCYVfQUaML5rqY3m
 qG2Abnr9SA4m0Boflr1KHIejhnpOHJqxD2hsia6JQYxFj8V17A36KPL+PQTx8/xzUlXa
 1ZVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018920; x=1796623720;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8WLriEMYr6XHerBnqBcmWZ42EWP8c1y87LiF7tYL4og=;
 b=dXqyHc4J1CaOwkY9BwS2C+Hww/8P7rmXxBGPgXsjU6GxqF3H3OBElfV2r+Zm4JkDTr
 uB2k06uilQyE0K1+CFxcz+tOSWduOZ6PFyGkBzfbKSw7GPSp9ayOmKO47W7S1Y8pTmII
 LzQc/IUvSMaLIZIUDCbwOgjQr5weVqRmz3NnsvTLJI4/qwBLaPnCxPcnetyRT8g0r1Hb
 k0C4ow1VyRBtgA7bK46Cdot4+IiqjR6ybASbszGn09Dn245m17siBC5Xy/BvXCvGHo6K
 xov8REhF9Ej6cS6cKbOeUJV9eowbm8xfxbra2FcXxV/B9ojP48SANk4X1hp1J/CchqIF
 Jp5g==
X-Gm-Message-State: APuU4Z/H8kDW4Zf4a4LR60xrRFVzqH84TUXs4fnMjHax5oUktVAMlE/B
 Zm7g/M5D7JwES0lck4as+Z641Wlu7TWoadS/ALA25yaHcb3V0bpGpUjO
X-Gm-Gg: AZFdTZdBKV5vhwtycBn3RUEAHOVh+F7y3QzQR3Z/rAQUQNEXqAzGh0Ilvqtu0qDKPgY
 oTGBN4x/uEFVpYMcSeLdSt6SOhF/NFmFJ1+ny28m1SoInRLwqygaIPnbIyu2ulfshVESSlOKEFD
 Zesmr/qEIYNLh4mXmKPi2n3Sfi5GsMed1trPdpOOBmc0kfZx9mSw9yiiYPSDxv04f3m4fd+IVlq
 orHuUtHpBI+PesYGq0BCf8w4vrVGQLpXAVfPo0OA/NFxiyKTF9ipQ/r41Xcq9iZ8LnCoVwJSdYr
 SRPkIQoAwGxLJm6EydsC/hLYT3HAasTChTDvmCfmdBm0pfjMeLZP1AyORV0LmZkNBONXtzk0i0e
 cYa587l8y9gsBmoVj4mD5n6OYAXOLZFntmWuAtZNBPiOKIrBAm8RmGiQhBlWeOLRiPMp8n/aDL1
 aa2iHT1Xcx+oy9pDxJ42iPWzs9I00hxdPiBdHSzdNV30HezD6TSJ/NCFBKD9q0MBgiEaG/zvmgE
 txP8gxG/kTJR0rOtU1z8CRPkdnd3GD10U/MHzt/e1EzfHsTjt3HUGQHbJa4/5H7ycj9msZBmeUL
 WDW9aD1uPs0TqC6HxX3tm2+NIXIkmlgfgOkl9ae7RkP7DRMhxo5mWACi3jZAqj7w1DQPqe2bMCg
 CYH0zFPLf6BACNaTMXlDhHutySjhyXkg=
X-Received: by 2002:a17:903:4b28:b0:2f0:6b8c:deac with SMTP id
 d9443c01a7336-2f06b8ce10dmr281771145ad.4.1796018919782; 
 Sun, 29 Nov 2026 22:08:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:25 +0000
Subject: [PATCH 5/8] hw/ppc/spapr_cpu_core: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-5-dc9f7fe881e4@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_CPU_CORE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/spapr_cpu_core.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
index 9a93519..9096e8d 100644
--- a/hw/ppc/spapr_cpu_core.c
+++ b/hw/ppc/spapr_cpu_core.c
@@ -11,6 +11,7 @@
 #include "hw/cpu/core.h"
 #include "hw/ppc/spapr_cpu_core.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "migration/vmstate.h"
 #include "target/ppc/cpu.h"
 #include "hw/ppc/spapr.h"
@@ -212,10 +213,10 @@ static void spapr_unrealize_vcpu(PowerPCCPU *cpu, SpaprCpuCore *sc)
 /*
  * Called when CPUs are hot-plugged.
  */
-static void spapr_cpu_core_reset(DeviceState *dev)
+static void spapr_cpu_core_reset_hold(Object *obj, ResetType type)
 {
-    CPUCore *cc = CPU_CORE(dev);
-    SpaprCpuCore *sc = SPAPR_CPU_CORE(dev);
+    CPUCore *cc = CPU_CORE(obj);
+    SpaprCpuCore *sc = SPAPR_CPU_CORE(obj);
     int i;
 
     for (i = 0; i < cc->nr_threads; i++) {
@@ -228,7 +229,7 @@ static void spapr_cpu_core_reset(DeviceState *dev)
  */
 static void spapr_cpu_core_reset_handler(void *opaque)
 {
-    spapr_cpu_core_reset(opaque);
+    spapr_cpu_core_reset_hold(OBJECT(opaque), RESET_TYPE_COLD);
 }
 
 static void spapr_delete_vcpu(PowerPCCPU *cpu)
@@ -378,9 +379,11 @@ static void spapr_cpu_core_class_init(ObjectClass *oc, const void *data)
     DeviceClass *dc = DEVICE_CLASS(oc);
     SpaprCpuCoreClass *scc = SPAPR_CPU_CORE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = spapr_cpu_core_realize;
     dc->unrealize = spapr_cpu_core_unrealize;
-    device_class_set_legacy_reset(dc, spapr_cpu_core_reset);
+    rc->phases.hold = spapr_cpu_core_reset_hold;
     device_class_set_props(dc, spapr_cpu_core_properties);
     scc->cpu_type = data;
 }

-- 
2.53.0


