Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97163606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=US35/goX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXub6-0007BD-51; Mon, 30 Nov 2026 01:10:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZB-0006Nf-BY
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXuZ9-0001d8-JJ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 01:08:45 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso46385325ad.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 22:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796018922; x=1796623722; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s3sPpfVrhFyGk6dfZI3W5OZP4F3zN3MpmW17gkTq0eA=;
 b=US35/goXA8c0mF5M/7yRY6JzusHd6J0Qzcv/IHUFXUunjJOiw4hj+EoeE0qoZOJAFi
 taYnp5st2d/0ItehZ5tv/uB6aqirTUDAfOiD7vtYY3uysRNz4NX18EKBjyilN71B87IH
 fhkhDbjp9tVcPEj68Iuxk1dbz/ASXjDTlCWGwdBMoTPhf6+k+0fi+BZXjZQ0WjnyZSZv
 mVkslDiitxzq40WcxZVPpnW+llmmwGyyMm7xF8Fz+VuStnTRTGuUcTULNo34lREf8rUK
 DtV6pm14Tfno51hz0RWsW+reML06QPn8k4vcmBfZRcjy1X9MWhwBmb7mLVOehZ0nbBL7
 bt0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796018922; x=1796623722;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s3sPpfVrhFyGk6dfZI3W5OZP4F3zN3MpmW17gkTq0eA=;
 b=07zn8fSf3I1jpC15A5UP7UHvvZ8aPquc9aR89Wm1moYrMMPbsyxQv63+Ad7l5Uu55n
 J5gkuQVcYSFqxDVwkSBSLM7eBUO6vfHFXWfccGZvnidz5OnNvm39XojMAmj+3Gbh/RHe
 25SxK9o5aQ1u4M2kmjShDpKA39XJIRAI1evuSDa7xB4XOUzWzLDB5VL994HqDPjEq/X0
 YhIHiu33qHegc1HRNBLRP2jk9ziJHtt4Hcbrnk7rTgyvlv5ofvWdTzrcFE/vraRan8wg
 0PWoB0G6/Rdbeq989za5sOWBLTbgv4ri/qnVQqzoV4UpJjgSve9vSyOOoeGCWUQidykk
 cwTg==
X-Gm-Message-State: APuU4Z+6DOG7AiKxDteowSlzDwhGrzUgIVZxXdMOe4pDLy+pf+EhRdNh
 hf63IdOCqGZXjupx31ketVDKvOMBnbC7kIpiiHtHBfMMfUQvToboF/hR
X-Gm-Gg: AZFdTZd2QsSYjPrBK6GcqLZIXEohoWZNYqDzb7pUc2jfJzroh2PlaKEsbMYalg9VWo+
 s0vU2LGw3gNkqeIiK4xWJEMB2jaxc/kEYSMvfSaFkCAOCoZQc/cw6asVKweKO0x/f3ZQoUopufA
 Dm+nROsPTwDNG7GgmBdDmHbkROTuLpKQUVeGJWfRHc9N0+V0DbuZSMFXe3A511eYp04puz5aKJB
 wjncy1xfkfntfjgTcLLyKE1xskUAbaMVoGaCaG0HSyDA68ncf73opFZtoF4r2+CSk957i6AfNHA
 BPi/J1HGLx3OcnvWrxK8vvWE5uAruKbYrO31FU0Akb6VefX+VSZ8tbrK9ruD2IkN1aY4LwJ4CMU
 moajf7c0at7JqW6JNfHnHjyhvIaRO3jNTGINko4IgHNVOnbH8c94Hnf8NW0IikyPbmON299DFzO
 36qorKBdwB3DKhaIODe93NYZHApuDOAFmYZ0R3guJny8nDCrw/g9532cVx67OjXReoBZkNb+bq+
 I23/fSgqBLC6TXQsSgJF3FfK5YZd12Y8wRuOsYj/nt2WmQVXkp+tSGyIaovy3fS5tB8jeULExCH
 lL+u9UxZPtyBwfWjYf9EkqoDU7OGbdDzHiRbgMHNLnrAO014+jAzGLemfuWJgIgnewjQbqPZTjm
 PtqDf0EjtEIX9t+8WoUlIAST5tcDVvzc=
X-Received: by 2002:a17:902:e88b:b0:2ea:fb8b:258d with SMTP id
 d9443c01a7336-2f03ef59bccmr326478425ad.6.1796018922259; 
 Sun, 29 Nov 2026 22:08:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c42a6sm160787805ad.23.2026.11.29.22.08.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:08:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 06:08:28 +0000
Subject: [PATCH 8/8] hw/ppc/spapr_vio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ppc-resettable-v1-8-dc9f7fe881e4@gmail.com>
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ppc/spapr_vio.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/ppc/spapr_vio.c b/hw/ppc/spapr_vio.c
index 3f05081..ffcff1c 100644
--- a/hw/ppc/spapr_vio.c
+++ b/hw/ppc/spapr_vio.c
@@ -26,6 +26,7 @@
 #include "qemu/log.h"
 #include "hw/core/loader.h"
 #include "elf.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "system/kvm.h"
 #include "system/device_tree.h"
@@ -402,9 +403,9 @@ static SpaprVioDevice *reg_conflict(SpaprVioDevice *dev)
     return 0;
 }
 
-static void spapr_vio_busdev_reset(DeviceState *qdev)
+static void spapr_vio_busdev_reset_hold(Object *obj, ResetType type)
 {
-    SpaprVioDevice *dev = VIO_SPAPR_DEVICE(qdev);
+    SpaprVioDevice *dev = VIO_SPAPR_DEVICE(obj);
     SpaprVioDeviceClass *pc = VIO_SPAPR_DEVICE_GET_CLASS(dev);
 
     /* Shut down the request queue and TCEs if necessary */
@@ -625,8 +626,9 @@ const VMStateDescription vmstate_spapr_vio = {
 static void vio_spapr_device_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *k = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     k->realize = spapr_vio_busdev_realize;
-    device_class_set_legacy_reset(k, spapr_vio_busdev_reset);
+    rc->phases.hold = spapr_vio_busdev_reset_hold;
     k->bus_type = TYPE_SPAPR_VIO_BUS;
 }
 

-- 
2.53.0


