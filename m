Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404D4606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJEYzBSM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzRJ-0005HP-2H; Mon, 30 Nov 2026 06:20:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRC-0005GD-Fc
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:50 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzR9-0001ic-An
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:50 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so4589164a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037645; x=1796642445; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PNhgFWd0TJZAmelF9UrVJGRI4yUiTz9n02XTi29Czcg=;
 b=wJEYzBSMGOikkPAXcHm/+yXeKNpJ80hJLWldAFqkYNevpGfgMmrPQ+KGv6DP9RczWI
 GZmDjvcNZ9DWCNuSjv2dnEwio7eMSPNA9uz7MiRGWPBVy7z6tMtDhoGaw5DRh16YSOyk
 pUxdCemKnsBdeO82Sp7oBXwxkg3OquU5ivmY/V7EdWxhxb+AMwg8Pd9013DY0KpT8Ybv
 nMxL1bJz/w1dxotKrTbxUSZQMIqNh6B1WtzS7HNG3T/k0PGfSWt8wTf9QIffbExUMO87
 DzEUMxNUAnsmuhkh7wWat/MHLFz50RVGelRb3Nyh5/ifLx7Yb9oIXfBwBeNvrQJQ4nUc
 bU3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037645; x=1796642445;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PNhgFWd0TJZAmelF9UrVJGRI4yUiTz9n02XTi29Czcg=;
 b=zw6qdextDG7IIEJBkvmTD6yiAESHHR7RdFFYUSLuo4r6Fpguxpbvsl1BBD/d8DiuTV
 /AtIQBapANiqIEB51Uj4LrPNe0+V2Vx2aqCPj/+QIhYtvG8y/IXCjH0rufZPKyGhkaTD
 IV14f74buMwDH3wULX8IBFe1nGlzIXKNwHgKzb3qInI5AaTmttUAnWVMi+vQ46+sfXH7
 qL3MCSLXy/OeMa/iuEDsXzIHRfS9jbblXFD4cM2n+yV4g/Un/mpfjdU1N6X2gPs0fSf9
 m0rbIUprvghDDqsN1BX3YBPoKiTfHRE1kHzo7OIZCjh8RoTYB1Wcuxqm9CUTonDFar1i
 ctQA==
X-Gm-Message-State: APuU4Z8iukEl0x13MndV92SBjtijGsaAAY0WbIhHQkKXslr4xEdzt200
 vaXXbFaxV6kR5DQeuwmafapUIVPWq1nRnp+aRBY7bmbTrrMT6y2/YwBClEc2dqQb
X-Gm-Gg: AZFdTZcu3lK8V3oDqzv5U3t/+savb8XDTPwwZ7+rbh7FpZNm/fIKoxmK9rkCroUxwKm
 efoI6hxEfKs634FmtmGQLh8I0VHarQajXi1CjfOm3mkm36KuAVieur+4C+XlugIbqheO1MbYnDe
 kcnNKZMRi1Nl4HPODuYnU+e0bslvGMOFt9JHVfrDe/DXnfAHoSzn8JTvbCD73fpJqVjhJeCByYf
 xHOgb9OuDrrOCwkOtZ4Rk8BCbUxrHTZluujzxg4P5uhdYEcjZv8abwJ2EJp+cFaO4rNBi7Hmg74
 OnGCiLM4IgFm/CEnceYB0qWbrFRGEE1vrJNDypw2wLNxZ7pbYy/j392GZgm6eac+XV8tc/81l3d
 fy0CyUT1SKDR1d9EELbFSf3ywoHfwdvjmSNKmKBXcM/DIQyG+WK29l0JJkxHyw57VC4qS5cRo+v
 b2ytNYswl4sgl7Sdao56bef/oNLPvPTVGcvvovkrqDRBqdUqM/W/5KKwFIxI0oipTXGVePVLC+G
 qIwrxouEboHd3I+y62fS+FLHCHktLhL63ZvessVT+yRv1pTATXeTTH4tf9xfGJB/GGkHLDesyoe
 MUVWlViGax1mkoukg5dTb/nD/tEuUL+PDyCc/Aa8waY5IVcyaUivXSo52hPVbriSf7a9tUg5oTP
 SkTd30BJftUU4OuAJ24BDKb4kBDy8Nlo=
X-Received: by 2002:a17:90a:e7d0:b0:3a7:3474:b1ee with SMTP id
 98e67ed59e1d1-3b41cb3276cmr32962652a91.60.1796037644752; 
 Mon, 30 Nov 2026 03:20:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfc8829sm17847014a12.8.2026.11.30.03.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:20:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:20:39 +0000
Subject: [PATCH 1/5] hw/watchdog/cmsdk-apb-watchdog: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-watchdog-resettable-v1-1-e6616b35ad64@gmail.com>
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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
cmsdk_apb_watchdog_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/watchdog/cmsdk-apb-watchdog.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/watchdog/cmsdk-apb-watchdog.c b/hw/watchdog/cmsdk-apb-watchdog.c
index c474166..f719504 100644
--- a/hw/watchdog/cmsdk-apb-watchdog.c
+++ b/hw/watchdog/cmsdk-apb-watchdog.c
@@ -306,9 +306,9 @@ static void cmsdk_apb_watchdog_tick(void *opaque)
     cmsdk_apb_watchdog_update(s);
 }
 
-static void cmsdk_apb_watchdog_reset(DeviceState *dev)
+static void cmsdk_apb_watchdog_reset_hold(Object *obj, ResetType type)
 {
-    CMSDKAPBWatchdog *s = CMSDK_APB_WATCHDOG(dev);
+    CMSDKAPBWatchdog *s = CMSDK_APB_WATCHDOG(obj);
 
     trace_cmsdk_apb_watchdog_reset();
     s->control = 0;
@@ -397,10 +397,11 @@ static const VMStateDescription cmsdk_apb_watchdog_vmstate = {
 static void cmsdk_apb_watchdog_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cmsdk_apb_watchdog_realize;
     dc->vmsd = &cmsdk_apb_watchdog_vmstate;
-    device_class_set_legacy_reset(dc, cmsdk_apb_watchdog_reset);
+    rc->phases.hold = cmsdk_apb_watchdog_reset_hold;
 }
 
 static const TypeInfo cmsdk_apb_watchdog_info = {

-- 
2.53.0


