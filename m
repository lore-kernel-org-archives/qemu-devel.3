Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6E1606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIjWnaO6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWf-0004l6-3u; Fri, 04 Dec 2026 00:08:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWV-0004ho-7U
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:55 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWK-0002Fx-TU
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:49 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f041f88577so3743245ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360860; x=1796965660; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0AaRXaUikneGAOAL9SdJVp845OSLcEXh7SXz+QAtSSw=;
 b=kIjWnaO6/Juvjy1brnP8ZcevpuDFvJwF3p4KmXMSSHqSa1kj5x9aQ3xHGwxe+ml5X3
 njwUhDpzDKQCziQYbOIBepMU9G+HXwRltizNrQnPU9IPtb9acqMzN1z6jBPhaNZdtVTO
 J3HuaNmG5qydrpCKbeIFLHq/FPqWIHDuxDqFJVx1SuSSJeTYCouSCvHaqEHyki3YH0Gr
 fxPAGiirUlMwE1Uxj4ewXV7SWgVowyuSytI80L+uYNnz8JTBhZnsyiOEy3FiLs6/3Nl+
 skkuzRcVokvF10+ZRasdoVR2rr4DtKbBRcHO/xzX8RskbM8gdMo1CplufyMJWXMSKqDZ
 nyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360860; x=1796965660;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0AaRXaUikneGAOAL9SdJVp845OSLcEXh7SXz+QAtSSw=;
 b=C7BxtUFwII9XHTgC8r8DB116o/XBHJr6fcrPN7UvBmfDwvy/SFCKAG+b52RARwEv4D
 nlNtHaUOMYxUszWvmZkIak0bDQ45bTLtQbuNAkpNDWHWgZABaJm5sfiraoC45j6CbNba
 8BLNXnRocTqXdZmoYt7FMB9fa9nvD9oOBOhW/T3SnnIhmJ2ieDKvTH+P0KVjx7nWqBOv
 MGexsc6LLfWJyvqLVmEwkuy/2GoLWXb5Fk6xA/YcYt8JzxkF5nNklIRsfBLqXK359Dk4
 QlFkt0BDmhursfY1bP0KJqjPiTPuDT4Rjb/9v6xABWL/d6iAe2aPc8puf5R/+QY3CCx7
 QGpw==
X-Gm-Message-State: APuU4Z/x0fLEbkPPi0T6ttwYAX97dzLuTe2gUdLobKotmQhNHXCSv7LX
 d3SeSGUbM4QWtNb0XMg5Vl+yAMyVuJtm1lPJVtI1FMvpsyqC3FybJgQspZ4eDb+RMak=
X-Gm-Gg: AZFdTZeRf+oWvBzIYkuCKM6laVdBaAHXJcD6Of2d08Q5wnzoHcTkHRRZ/srTFTwnd3r
 9lSwMVtRXPoGnXi3hLZEpfOrryALFngC//ALCrOzVobrjhhwvuO7Hz/QUgDoF4Kd6t1CFpdadbB
 tVWf+sG8dc44rkU7GGU42sEDzsnQaJ12fbZ8n04RAPoyrUm9PO5bkCVQjCPmS7Ize308tZvALyK
 mWefQf7tlJKJyYL2y6njqbyEYMJrVCtEdSh+3Elbx/MX96/4zBEc6Wu2M4sohH0nf/a4VjcTM6x
 yth0A1KOnH6CSa7wUWsW3ndsreMMlGot6/jOnCNTwpjrRshnxL69P8iifAe09s4z1zxhXBXIGVs
 j0U2vIfnwnH1RHV7hOH9iZkvagXX1YS/oOj1PzygIm4bUoLji9jAii55VxikApdL9r113qWubwC
 V3508KiyEtonHgcYkUxreom+r9N+158Jdjx5sfzh/R3mUG0vKDEAEW4lqNMQGCjMhaE5nxy78vx
 YIqMKI4vN0hDi+q4YPUT8IWXe/dUGFtxHhCKsrJmkdivsHipet38iKr/HqUUHvunwZmzT5R7MjN
 Dv0mYTCIT7dl2uptNnZDJSFpChEYOLVW9gir4eWxTqTmmabHl+UxuIcoFdzW5NUNPRC9mfeVRT7
 bD+xNT/wAPoPlCFLVENHUN1Zln9t8acVoiyX/m5BXkLtmrb8fro9v
X-Received: by 2002:a17:90b:4fc6:b0:3a0:7261:d58e with SMTP id
 98e67ed59e1d1-3b5e0692386mr698767a91.22.1796360860382; 
 Thu, 03 Dec 2026 21:07:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:36 +0000
Subject: [PATCH 11/13] hw/misc/tz-mpc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-11-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/tz-mpc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/tz-mpc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/tz-mpc.c b/hw/misc/tz-mpc.c
index 02fe0bcb1d..a2280404e0 100644
--- a/hw/misc/tz-mpc.c
+++ b/hw/misc/tz-mpc.c
@@ -469,9 +469,9 @@ static int tz_mpc_num_indexes(IOMMUMemoryRegion *iommu)
     return IOMMU_NUM_INDEXES;
 }
 
-static void tz_mpc_reset(DeviceState *dev)
+static void tz_mpc_hold_reset(Object *obj, ResetType type)
 {
-    TZMPC *s = TZ_MPC(dev);
+    TZMPC *s = TZ_MPC(obj);
 
     s->ctrl = 0x00000100;
     s->blk_idx = 0;
@@ -595,10 +595,11 @@ static const Property tz_mpc_properties[] = {
 static void tz_mpc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tz_mpc_realize;
     dc->vmsd = &tz_mpc_vmstate;
-    device_class_set_legacy_reset(dc, tz_mpc_reset);
+    rc->phases.hold = tz_mpc_hold_reset;
     device_class_set_props(dc, tz_mpc_properties);
 }
 

-- 
2.53.0


