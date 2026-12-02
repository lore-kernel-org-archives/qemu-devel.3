Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520AA606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=As0Q7QhQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfOk-000632-Pv; Wed, 02 Dec 2026 03:09:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOi-00061b-MM
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:04 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOh-0007xn-5z
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:04 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so5980831a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796198942; x=1796803742; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fVlgag0B5ANfT9gSXtZVaY6HEFWqKLH1t8DZd6+om7w=;
 b=As0Q7QhQjneDgBWaMlULcCcUuArz22wNQpw2r4B+e7tKYBkOB7v+eIqojhzpBzfrhK
 THkhlpFFdmejv2HTT9jP593MwZ/buvCWQjBD3K6kpfax9hoarJJJmaAIOIwH4OVEwv28
 vS4ccPN0TAMd6tx7rqF7ccnVPy4KTUKqYdZNWVWCGyPEM/cQxcPK8zDR1bDjBjqCAUIN
 Dz37Fiixe5G9eFcbw6xixZE/XeMF1T/GqxjLuVGvGBRAQlhu0rGiWCQo5N83yf+/kYHP
 FFJLGUixtINMme5fWOp9rxsIp0G+XK3NaA4W4SZ17Qq6F8PnXBmyCfpYhQJVxQ6wbNxA
 jwQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198942; x=1796803742;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fVlgag0B5ANfT9gSXtZVaY6HEFWqKLH1t8DZd6+om7w=;
 b=v8dGkGnRG6eX3LBUsCbMtbOxlQDOqm7FkCnvk/lr//Sieb9vzx3DlaAYkmrva7yUc5
 hsoVpJ6luWES9nHk9U07QLROPiszPa0DvW7xJMU7EX6wvA5x0bXfIe7MAiboK0m9Fp0p
 shSMl3jraPa93441aFXG7HpPW9Jjg33TpEadwvG/jxwStkW4wt7zBJuKkPCo0TA1dnYf
 u1wS5yi8/Zh1yzW2z3WtXMff6EZfXKcTFQHokIWE681zdxsvTqpEmcY4ztiD+c9Oi6Tm
 ElpZR2KG1HaxOhsrGx4PwGzXhO6VPnXTUCboXcoFJpfukxK+OWJrae3j3kb32QyC+q/0
 E9aA==
X-Gm-Message-State: APuU4Z8ZB/FuS37pB4tFjutYzNi1M+70f6FObNFvL4odZGuiupPKlccC
 ebbfovvCNZxD4p6X63CFp1Weu5/banXhR26bZOATr8psvneo1YCnmbh40SXdiz/b
X-Gm-Gg: AZFdTZeWnWC41QFc4BY49ClhFgD60aRmJCULyRKKm4pU2H5B5E341guq10llCil6Vrx
 eXstCzNUOirmweBzlJ9eu771nVh4XKbxyuN3sgGtp21Lt3WEE+AXoYPwIjTqsQCZ5Gu2bDKpirB
 eRKPdipVeJYw5eb368A4Y4eHBU3EfAqY3nQcabCJJfCD2GMJsUQlgDWgYb4mTnNNQAaMqIsGRGd
 MdB4TVlQZBa3msQYNgHta3M+IoDA75dRJ6wQSvTlpcAgx8sKnGUIpvsI7rbfVI8y36GhIbKOqHm
 bvPTXpM1ghHg82qZkNEXsvBIVN9droH1Lj/vQNAkQaoIL7/V6dq01oiZjNVMg8R47nwxnD0YPX0
 i+HNKxNWe31mcAZiZI9hdH//ud9Jdygoyubk1QWXKxxipVBOAQDeDPy2tb+foSr93yiWnwBhODl
 ZgExUDbC/IQ7YpJv3rBVXqjMgIUQJaT/q9Q+8H6pGFemYWw/MCaS7rjGi34JcCghOXy5OdhtFli
 7KHvb9Yhqabz97WXkSO/qcEwphJu5dYqMtTgf33SfaD4tz7PzTCB+Yy6/FaQm6yjv5v79coIebe
 tpBB/5SGZaC1/At1l1M5I4yh+qI6l+HpcxipC1sxOa8CVkRbZKxBAEGGqB4hMsnrk05FcGg4dIP
 c3ACJlE/F7LxaZCKHThVxQx3JvEUOa7Y=
X-Received: by 2002:a17:90b:35d1:b0:3b0:9317:5842 with SMTP id
 98e67ed59e1d1-3b41cb04e15mr39369567a91.48.1796198941746; 
 Wed, 02 Dec 2026 00:09:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b53479b149sm27891374a91.6.2026.12.02.00.09.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:09:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:08:59 +0000
Subject: [PATCH 4/4] hw/misc/macio/pmu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-macio-resettable-v1-4-29edd4e17400@gmail.com>
References: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
In-Reply-To: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
pmu_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/macio/pmu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/macio/pmu.c b/hw/misc/macio/pmu.c
index 04640c2..bbb0c18 100644
--- a/hw/misc/macio/pmu.c
+++ b/hw/misc/macio/pmu.c
@@ -704,9 +704,9 @@ static const VMStateDescription vmstate_pmu = {
     }
 };
 
-static void pmu_reset(DeviceState *dev)
+static void pmu_reset_hold(Object *obj, ResetType type)
 {
-    PMUState *s = VIA_PMU(dev);
+    PMUState *s = VIA_PMU(obj);
 
     /* OpenBIOS needs to do this? MacOS 9 needs it */
     s->intmask = PMU_INT_ADB | PMU_INT_TICK;
@@ -767,9 +767,10 @@ static const Property pmu_properties[] = {
 static void pmu_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = pmu_realize;
-    device_class_set_legacy_reset(dc, pmu_reset);
+    rc->phases.hold = pmu_reset_hold;
     dc->vmsd = &vmstate_pmu;
     device_class_set_props(dc, pmu_properties);
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);

-- 
2.53.0


