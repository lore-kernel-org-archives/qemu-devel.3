Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824CF606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hbm5JtO9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLmX-0002HN-RN; Fri, 04 Dec 2026 00:24:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmV-0002FF-Ae
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:27 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmQ-0004Nn-HZ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:24 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f02ee04378so6168265ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361861; x=1796966661; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xDuuLgbOFiarv+ISZzDo7pO+dAUeUcXu6V5YFkRw9jI=;
 b=Hbm5JtO9aXAc2YKnmFUfm8l5gjATzuzJU5UAnt+pkVCnTVuoq8NHEdlSl+Oom0Y9sg
 6QoBVH3cq9mBO1RupWvHT484/NQN4c8sx6o5gZRHCsU0tlRoIdrqBJnWpp0cOs4Drq0f
 vZGBY0OQDqyiOFrCS2HgKuDq8kW80idOh0x6oVGd6CrJ9MmgDJHcHboE0gEr0rNl7czC
 tf9gOxErhoJVoBSV8HNZbYZ7Q2H2CiDgOAuRTDwN2Z+ST2PDBaewlWVs/TkNRa6deulF
 wp87sRKt9NsOuizoXylozC5lMpIaMoRTxfrQ1IcJYycH8uVIKr6mm1ItxScO6bd7QZes
 ybDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361861; x=1796966661;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xDuuLgbOFiarv+ISZzDo7pO+dAUeUcXu6V5YFkRw9jI=;
 b=d0jKlUeykocMpkwFRe7+3a8+qF+7nHb+ifTdug6Vfqk/Hby2baZzIBjfqxs5FxF6Al
 gEZvlmlSNAfZ0KbEUStAtbQ6weXumCZ86aHEHvAuEGNxBbi7ajJftgCVFWHRQvoEd2lV
 /cdERjhKQlRko/mowz+ld3815EMjePb432GLM8BZ3Lt6gdlZe0/KEDfKpxADJ05JoNbF
 ScHZ13c6l13CMzp7bq8ZM3mTZnoiU20CGsh1jQJ9iRAy2nAFaHgPGeXi6w3CnL1TzRan
 vOAypyPxPaXz2w9brQ8U5KzGJLgWQXHUM/hUoQ8ZhYN8IaIiJTEHnDQNDvvQVz9HRIbm
 eVaA==
X-Gm-Message-State: APuU4Z9U6c6x1Dgw0FI2SAOJxy1gZRruFFlixjgMBJDGZ0mZss01IL4K
 5su5SeiLB9PtT1ygQpizjc6YdmUQmAkK6VZLD7qL/5PE3c1A0mQLfw4Z
X-Gm-Gg: AZFdTZdG4yAzxaI4XwclKrEnIGQtv/5hoI+ok6twScZsgR3So7YXSsLQeBHb5gavgwi
 M2y9cA9xw+6S5BGEFdI83Nvv5Kzqy6YXTf0/EXg6+LJEseWhlgM2WD5JFuqwxA3w8S6ydmHLQi7
 102atV+MDJ2w26uDYGmyc1r+q2V9KkVRaJJXpDwuDOXJwG8CD7sSb5IdFOenuWXyVkHP5Tt55kS
 kr3tmFshNofmMH3jHgthVdMc/rGeiVf+RrW42UP22EYdkZeBk6JcnkPKxM2/whXg1aYjnbJumxe
 Yvh5wQvVj5z7vjvorb6WVIYmoCDc2P+SFfHurnhhHtjgLVf/tJ4PaIKzEsxG2RdGNNaPiDgP4qH
 X+yuDZjtHsZE1zgqtz1j5qDItisifN6gI97w6wsj9tD/sIRoQ+1rxZd4GyACfIt7F9pmB2JaPMM
 Tc2MhheKe72S/kGw3bi45DkdvZad+Y0r6ODOkKX2lnsBUdJs72HbLc6hv+STloJV5fPk1teCSDI
 CW1O4QjmpHN9dlgbEDRu+gR7MKlNOyUsOn5T7O3u6ReyJIQRsK2URVtNtkX7JMK559nUNlV6ReS
 tJjIEwQ53UluiYtnzckfhJeR1N8udHg6i4orOoSgB0K8vLxrpToo8HS6nkwAWJwD2O6fIdr5WYe
 cDc6mjZgdCxyasqpPnTVKMeDv4pYuHbEON2EFDURkyeACxXj2YtpT
X-Received: by 2002:a17:903:234b:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f1ba132e84mr8767135ad.21.1796361861248; 
 Thu, 03 Dec 2026 21:24:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:12 +0000
Subject: [PATCH 1/6] hw/misc/bcm2835_cprman: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-1-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/bcm2835_cprman.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_cprman.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/hw/misc/bcm2835_cprman.c b/hw/misc/bcm2835_cprman.c
index 10cad07623..85df97cfdb 100644
--- a/hw/misc/bcm2835_cprman.c
+++ b/hw/misc/bcm2835_cprman.c
@@ -53,9 +53,9 @@
 
 /* PLL */
 
-static void pll_reset(DeviceState *dev)
+static void pll_hold_reset(Object *obj, ResetType type)
 {
-    CprmanPllState *s = CPRMAN_PLL(dev);
+    CprmanPllState *s = CPRMAN_PLL(obj);
     const PLLResetInfo *info = &PLL_RESET_INFO[s->id];
 
     *s->reg_cm = info->cm;
@@ -134,8 +134,9 @@ static const VMStateDescription pll_vmstate = {
 static void pll_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pll_reset);
+    rc->phases.hold = pll_hold_reset;
     dc->vmsd = &pll_vmstate;
     /* Reason: Part of BCM2835CprmanState component */
     dc->user_creatable = false;
@@ -152,9 +153,9 @@ static const TypeInfo cprman_pll_info = {
 
 /* PLL channel */
 
-static void pll_channel_reset(DeviceState *dev)
+static void pll_channel_hold_reset(Object *obj, ResetType type)
 {
-    CprmanPllChannelState *s = CPRMAN_PLL_CHANNEL(dev);
+    CprmanPllChannelState *s = CPRMAN_PLL_CHANNEL(obj);
     const PLLChannelResetInfo *info = &PLL_CHANNEL_RESET_INFO[s->id];
 
     *s->reg_a2w_ctrl = info->a2w_ctrl;
@@ -240,8 +241,9 @@ static const VMStateDescription pll_channel_vmstate = {
 static void pll_channel_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pll_channel_reset);
+    rc->phases.hold = pll_channel_hold_reset;
     dc->vmsd = &pll_channel_vmstate;
     /* Reason: Part of BCM2835CprmanState component */
     dc->user_creatable = false;
@@ -322,9 +324,9 @@ static void clock_mux_src_update(void *opaque, ClockEvent event)
     clock_mux_update(s);
 }
 
-static void clock_mux_reset(DeviceState *dev)
+static void clock_mux_hold_reset(Object *obj, ResetType type)
 {
-    CprmanClockMuxState *clock = CPRMAN_CLOCK_MUX(dev);
+    CprmanClockMuxState *clock = CPRMAN_CLOCK_MUX(obj);
     const ClockMuxResetInfo *info = &CLOCK_MUX_RESET_INFO[clock->id];
 
     *clock->reg_ctl = info->cm_ctl;
@@ -363,8 +365,9 @@ static const VMStateDescription clock_mux_vmstate = {
 static void clock_mux_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, clock_mux_reset);
+    rc->phases.hold = clock_mux_hold_reset;
     dc->vmsd = &clock_mux_vmstate;
     /* Reason: Part of BCM2835CprmanState component */
     dc->user_creatable = false;
@@ -625,9 +628,9 @@ static const MemoryRegionOps cprman_ops = {
     },
 };
 
-static void cprman_reset(DeviceState *dev)
+static void cprman_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835CprmanState *s = CPRMAN(dev);
+    BCM2835CprmanState *s = CPRMAN(obj);
     size_t i;
 
     memset(s->regs, 0, sizeof(s->regs));
@@ -793,9 +796,10 @@ static const Property cprman_properties[] = {
 static void cprman_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cprman_realize;
-    device_class_set_legacy_reset(dc, cprman_reset);
+    rc->phases.hold = cprman_hold_reset;
     dc->vmsd = &cprman_vmstate;
     device_class_set_props(dc, cprman_properties);
 }

-- 
2.53.0


