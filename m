Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA08606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edOpOhEG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXuZc-0006U5-UD; Mon, 30 Nov 2026 01:09:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ8-0006NE-93
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ4-0001bc-N4
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:41 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f11330e550so13895165ad.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018917; x=1796623717; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HkU1JXnxNEU0wyqZyuDCUspw8zHNWyjJfAn+ECKuuVo=;
 b=edOpOhEGPl4bdoAj669p4Sc0p2wbfNi4DVQuisiaU3wlNqp2Ra7Y8db4FbwgYrx7w1
 zs7up+7iS0ZOPgPT8qvMtzdLaMZzZjLWFJZh987Yhs8J/XGLsAC/Mk5O4CzlnQSPZqsT
 grUNogk78Em8tNrUxLcDaQjbj4jbE4nSr6RIE1Vd5FXrwx8l56xnBLvn6ZdDRlpXoVkq
 Wi6SMcUUk93i+ltKiWydek+R3vm1g6iD8UDM/WfE/wIp4BpeEEa9BV1MCAOYobWV0Oql
 L1xejPRD4rvz2BGYIjDb4X2iQ8ganA5Yq+wYwEPLouBOIOqnPbXMAsUiYVxIkoN0TNov
 hMjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018917; x=1796623717;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HkU1JXnxNEU0wyqZyuDCUspw8zHNWyjJfAn+ECKuuVo=;
 b=cjJDo6Dso66HbxX7IqOzupTHxn8mYCYuN+2LbW9zZp9klacKl8dWweDetQ7XiLxvWg
 IslY7eqPMfbiplgY4P12gP/xMei5seimRiXZ3b9U2/JmJHmkknMsU1C639r4FTMv6467
 dPjjboqAz2mlfZvc+1F/FOEWTL9oW1T9G6XBAO3Pr91i6mKjwqzQcY57KUXXGlG2Mlmf
 RoxT5B6FmJ3sX0fuTmfjvr+S2y/9IcCoevTKKXj4pybyXde4+0z/sXg6NsLY7Fbmk5kf
 y4I9gdpCVxx8q+m87v3J1rCVL71Q6zYV1q6hHNDPi4GoRIe8LFw6HWkGQL++iX55CWpO
 E1iQ==
X-Gm-Message-State: APuU4Z9uQpp3QkKCM99od8zHCfdZa3xz3ucqKMdnuFOf3xah2nKWtMIc
 J7tdWW6K9tVSOI9P1Lq8OW9aEaVjY6jT2tnp8ajMMeX4/bA6dn2TnWPT
X-Gm-Gg: AZFdTZf74kDlszrowGGFGpvv8VBvysR3bDGVWhhMvWRBvDUfETATP+EV9OfJOgL8J3K
 r3f9D0LxigEN31pv/OOsyFSRnAnrnMsu5J3ZT3HxaKbPwEC7rJll+fDdraGbpzMKCzIJBu0WueA
 PsXLnXGT6LnI8zRj4SkucTtq9zn0cHB1yiLsj36H/QFgPBZoZPmBnyQKBP5GTnT6cFBPKHu7SUo
 IxNvGS+5LV+b3O/HMWwjbta/4mygC/0womixG0+qvf0XoyybuHhe+60ceIP3sxoDuc3AsPFsOdC
 ZLom7mSHXBzL8cvRqhQcvhm3b1MjTStGIA122O0U4wcOZ6zKio0wmm8PKobGCP66tCB5q+plVUn
 isPhScMgNufYO5BghjoSAb9t6Ds3cGnKX3AIeO4nIt25o5e0yzUU5U09rW63qgtf1bsZodEjDBl
 Qtrkl02lriK3fytxiAC+3Sh6q4LQ31wgsALYPxOJ4yqXBTFApANdm5F9SUq8AcTwB6a7PkJJRad
 P6UtQ03Ts5d2ktjqO0U6IaQViOXsic+Qtk90XtEA9YxeB8kFiIK8aVPrRgdI3lW4Q1emRhMcxoc
 o2/YMpZ34KbtIRpc09tFEHpONEdtQA1cOG6WDMh+fWxAstv6nKcsKRb7ELM1OOHenAgYDHInRSt
 wotjgR1WK2Q7WCoSMfu6HpKdxx0wYbQM=
X-Received: by 2002:a17:903:4b04:b0:2e4:adb3:c776 with SMTP id
 d9443c01a7336-2f03f1a17bamr302904495ad.24.1796018917219; 
 Sun, 29 Nov 2026 22:08:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:22 +0000
Subject: [PATCH 2/8] hw/ppc/ppc4xx_devs: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-2-dc9f7fe881e4@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
three-phase ResettableClass interface by setting phases.hold directly
on the PPC4xx MAL, PLB, and EBC DCR device models.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/ppc4xx_devs.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/hw/ppc/ppc4xx_devs.c b/hw/ppc/ppc4xx_devs.c
index ae1ac4f..4543dfd 100644
--- a/hw/ppc/ppc4xx_devs.c
+++ b/hw/ppc/ppc4xx_devs.c
@@ -26,6 +26,7 @@
 #include "target/ppc/cpu.h"
 #include "hw/ppc/ppc4xx.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "qapi/error.h"
 
 /*****************************************************************************/
@@ -49,9 +50,9 @@ enum {
     MAL0_RCBS1    = 0x1E1,
 };
 
-static void ppc4xx_mal_reset(DeviceState *dev)
+static void ppc4xx_mal_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxMalState *mal = PPC4xx_MAL(dev);
+    Ppc4xxMalState *mal = PPC4xx_MAL(obj);
 
     mal->cfg = 0x0007C000;
     mal->esr = 0x00000000;
@@ -127,7 +128,7 @@ static void dcr_write_mal(void *opaque, int dcrn, uint32_t val)
     switch (dcrn) {
     case MAL0_CFG:
         if (val & 0x80000000) {
-            ppc4xx_mal_reset(DEVICE(mal));
+            ppc4xx_mal_reset_hold(OBJECT(mal), RESET_TYPE_COLD);
         }
         mal->cfg = val & 0x00FFC087;
         break;
@@ -240,8 +241,10 @@ static void ppc4xx_mal_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc4xx_mal_realize;
-    device_class_set_legacy_reset(dc, ppc4xx_mal_reset);
+    rc->phases.hold = ppc4xx_mal_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
     device_class_set_props(dc, ppc4xx_mal_properties);
@@ -304,9 +307,9 @@ static void dcr_write_plb(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc405_plb_reset(DeviceState *dev)
+static void ppc405_plb_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxPlbState *plb = PPC4xx_PLB(dev);
+    Ppc4xxPlbState *plb = PPC4xx_PLB(obj);
 
     plb->acr = 0x00000000;
     plb->bear = 0x00000000;
@@ -330,8 +333,10 @@ static void ppc405_plb_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc405_plb_realize;
-    device_class_set_legacy_reset(dc, ppc405_plb_reset);
+    rc->phases.hold = ppc405_plb_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
 }
@@ -486,9 +491,9 @@ static void dcr_write_ebc(void *opaque, int dcrn, uint32_t val)
     }
 }
 
-static void ppc405_ebc_reset(DeviceState *dev)
+static void ppc405_ebc_reset_hold(Object *obj, ResetType type)
 {
-    Ppc4xxEbcState *ebc = PPC4xx_EBC(dev);
+    Ppc4xxEbcState *ebc = PPC4xx_EBC(obj);
     int i;
 
     ebc->addr = 0x00000000;
@@ -516,8 +521,10 @@ static void ppc405_ebc_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+
     dc->realize = ppc405_ebc_realize;
-    device_class_set_legacy_reset(dc, ppc405_ebc_reset);
+    rc->phases.hold = ppc405_ebc_reset_hold;
     /* Reason: only works as function of a ppc4xx SoC */
     dc->user_creatable = false;
 }

-- 
2.53.0


