Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8799A606A333
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z/ds7BBc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MzkSdkxk;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z/ds7BBc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MzkSdkxk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefIC-0003zL-HZ; Fri, 18 Dec 2026 16:15:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefIA-0003uZ-Co
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:15:06 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefI6-0005Xs-Qr
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:15:06 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 0A7E62257E;
 Fri, 18 Dec 2026 21:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628496; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rRiXXHkImE0zt2LWoW5wJWwlxxrIeyx3oqh0XVdaEs8=;
 b=z/ds7BBcwAo5XvzTUjBG6BqHqr5b3RNjMlREN6VAu7yPdD580asXLscxp+hxeu6QhWEMrV
 SDeRXqs+15KzV/xh7YrWFJ5sUyaBt3GK6X1cgt35SJdSSPEBnpsy/poijSDiV/SXTn/sPL
 RAcdJ8OpBTa+LIH8TvYzsjsojHigCU0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628496;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rRiXXHkImE0zt2LWoW5wJWwlxxrIeyx3oqh0XVdaEs8=;
 b=MzkSdkxk0jDFm71nFOPYG+TNyQ+4Iyjpql85lqFYz74ThH9v0P/8Eo2+bNCseOwgtyhPEl
 qurgN21eJdvg1uDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628496; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rRiXXHkImE0zt2LWoW5wJWwlxxrIeyx3oqh0XVdaEs8=;
 b=z/ds7BBcwAo5XvzTUjBG6BqHqr5b3RNjMlREN6VAu7yPdD580asXLscxp+hxeu6QhWEMrV
 SDeRXqs+15KzV/xh7YrWFJ5sUyaBt3GK6X1cgt35SJdSSPEBnpsy/poijSDiV/SXTn/sPL
 RAcdJ8OpBTa+LIH8TvYzsjsojHigCU0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628496;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rRiXXHkImE0zt2LWoW5wJWwlxxrIeyx3oqh0XVdaEs8=;
 b=MzkSdkxk0jDFm71nFOPYG+TNyQ+4Iyjpql85lqFYz74ThH9v0P/8Eo2+bNCseOwgtyhPEl
 qurgN21eJdvg1uDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CC3E0134F4;
 Fri, 18 Dec 2026 21:14:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id nhuGKkiiJWtuAQAAD6G6ig:T3
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 21:14:51 +0000
From: Fabiano Rosas <farosas@suse.de>
To: qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>
Subject: [PULL 2/3] migration: Ensure VMStateField compound literals are const
Date: Fri, 18 Dec 2026 18:14:41 -0300
Message-ID: <20261218211442.1328157-3-farosas@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218211442.1328157-1-farosas@suse.de>
References: <20261218211442.1328157-1-farosas@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MIME_TRACE(0.00)[0:+];
 ARC_NA(0.00)[]; TO_DN_SOME(0.00)[]; RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_HAS_DN(0.00)[];
 RCPT_COUNT_THREE(0.00)[4]; FROM_EQ_ENVFROM(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=farosas@suse.de; helo=smtp-out1.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Since commit 03fee66fde3f ("vmstate: constify VMStateField")
VMStateDescription::fields takes a const VMStateField *, and
the API has expected const-qualified compound literals ever
since. Still various files declare non-const (VMStateField[])
literals, forcing the linker to place these tables in .data
instead of .rodata.

Convert the remaining (VMStateField[]) compound literals to
(const VMStateField[]) so the arrays can live in read-only
sections.

Teach checkpatch.pl to reject new non-const VMStateField[]
compound literals, so this stays fixed.

Inspired-by: John Snow <jsnow@redhat.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Peter Xu <peterx@redhat.com>
Link: https://lore.kernel.org/qemu-devel/20261120172902.63398-1-philmd@oss.qualcomm.com
[farosas: added missing cpr.c and vmstate.c instances]
Signed-off-by: Fabiano Rosas <farosas@suse.de>
---
 hw/acpi/generic_event_device.c |  2 +-
 hw/char/max78000_uart.c        |  2 +-
 hw/char/stm32l4x5_usart.c      |  2 +-
 hw/gpio/bcm2838_gpio.c         |  2 +-
 hw/gpio/pca9554.c              |  2 +-
 hw/gpio/pcf8574.c              |  2 +-
 hw/gpio/stm32l4x5_gpio.c       |  2 +-
 hw/i386/amd_iommu.c            |  4 ++--
 hw/i3c/dw-i3c.c                |  2 +-
 hw/intc/hex-l2vic.c            |  2 +-
 hw/misc/aspeed_ltpi.c          |  2 +-
 hw/misc/aspeed_pwm.c           |  2 +-
 hw/misc/bcm2838_rng200.c       |  2 +-
 hw/misc/riscv_cmgcr.c          |  2 +-
 hw/misc/riscv_cpc.c            |  2 +-
 hw/misc/stm32l4x5_exti.c       |  2 +-
 hw/misc/stm32l4x5_rcc.c        |  6 +++---
 hw/misc/stm32l4x5_syscfg.c     |  2 +-
 hw/net/i82596.c                |  2 +-
 hw/net/npcm_gmac.c             |  2 +-
 hw/net/npcm_pcs.c              |  2 +-
 hw/sensor/adc128d818.c         |  2 +-
 hw/uefi/var-service-core.c     |  2 +-
 hw/uefi/var-service-policy.c   |  2 +-
 hw/uefi/var-service-sysbus.c   |  2 +-
 hw/uefi/var-service-vars.c     |  6 +++---
 hw/vfio/cpr-iommufd.c          |  4 ++--
 hw/vfio/cpr-legacy.c           |  2 +-
 hw/vfio/cpr.c                  |  4 ++--
 migration/cpr.c                |  4 ++--
 migration/vmstate.c            |  2 +-
 scripts/checkpatch.pl          |  6 ++++++
 target/arm/machine.c           |  2 +-
 target/i386/machine.c          | 10 +++++-----
 target/ppc/machine.c           |  2 +-
 35 files changed, 52 insertions(+), 46 deletions(-)

diff --git a/hw/acpi/generic_event_device.c b/hw/acpi/generic_event_device.c
index 65a5d1612fa..fe6cfd62f5b 100644
--- a/hw/acpi/generic_event_device.c
+++ b/hw/acpi/generic_event_device.c
@@ -391,7 +391,7 @@ static const VMStateDescription vmstate_cpuhp_state = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = cpuhp_needed,
-    .fields      = (VMStateField[]) {
+    .fields      = (const VMStateField[]) {
         VMSTATE_CPU_HOTPLUG(cpuhp_state, AcpiGedState),
         VMSTATE_END_OF_LIST()
     }
diff --git a/hw/char/max78000_uart.c b/hw/char/max78000_uart.c
index 85fc6eed3e5..9e8e110f888 100644
--- a/hw/char/max78000_uart.c
+++ b/hw/char/max78000_uart.c
@@ -217,7 +217,7 @@ static const VMStateDescription max78000_uart_vmstate = {
     .name = TYPE_MAX78000_UART,
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(ctrl, Max78000UartState),
         VMSTATE_UINT32(status, Max78000UartState),
         VMSTATE_UINT32(int_en, Max78000UartState),
diff --git a/hw/char/stm32l4x5_usart.c b/hw/char/stm32l4x5_usart.c
index c4ffc0d6ce5..00268aa3b0e 100644
--- a/hw/char/stm32l4x5_usart.c
+++ b/hw/char/stm32l4x5_usart.c
@@ -567,7 +567,7 @@ static const VMStateDescription vmstate_stm32l4x5_usart_base = {
     .version_id = 1,
     .minimum_version_id = 1,
     .post_load = stm32l4x5_usart_base_post_load,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(cr1, Stm32l4x5UsartBaseState),
         VMSTATE_UINT32(cr2, Stm32l4x5UsartBaseState),
         VMSTATE_UINT32(cr3, Stm32l4x5UsartBaseState),
diff --git a/hw/gpio/bcm2838_gpio.c b/hw/gpio/bcm2838_gpio.c
index 4ae7706b9a0..025b334c704 100644
--- a/hw/gpio/bcm2838_gpio.c
+++ b/hw/gpio/bcm2838_gpio.c
@@ -327,7 +327,7 @@ static const VMStateDescription vmstate_bcm2838_gpio = {
     .name = "bcm2838_gpio",
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT8_ARRAY(fsel, BCM2838GpioState, BCM2838_GPIO_NUM),
         VMSTATE_UINT32(lev0, BCM2838GpioState),
         VMSTATE_UINT32(lev1, BCM2838GpioState),
diff --git a/hw/gpio/pca9554.c b/hw/gpio/pca9554.c
index 07bb00babf6..eb2e28f3259 100644
--- a/hw/gpio/pca9554.c
+++ b/hw/gpio/pca9554.c
@@ -244,7 +244,7 @@ static const VMStateDescription pca9554_vmstate = {
     .name = "PCA9554",
     .version_id = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT8(len, PCA9554State),
         VMSTATE_UINT8(pointer, PCA9554State),
         VMSTATE_UINT8_ARRAY(regs, PCA9554State, PCA9554_NR_REGS),
diff --git a/hw/gpio/pcf8574.c b/hw/gpio/pcf8574.c
index f871f1e7880..64831ef5f0f 100644
--- a/hw/gpio/pcf8574.c
+++ b/hw/gpio/pcf8574.c
@@ -104,7 +104,7 @@ static const VMStateDescription vmstate_pcf8574 = {
     .name               = "pcf8574",
     .version_id         = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_I2C_SLAVE(parent_obj, PCF8574State),
         VMSTATE_UINT8(lastrq, PCF8574State),
         VMSTATE_UINT8(input,  PCF8574State),
diff --git a/hw/gpio/stm32l4x5_gpio.c b/hw/gpio/stm32l4x5_gpio.c
index e3e5bc46e77..4b0b5e9fee9 100644
--- a/hw/gpio/stm32l4x5_gpio.c
+++ b/hw/gpio/stm32l4x5_gpio.c
@@ -430,7 +430,7 @@ static const VMStateDescription vmstate_stm32l4x5_gpio = {
     .name = TYPE_STM32L4X5_GPIO,
     .version_id = 2,
     .minimum_version_id = 2,
-    .fields = (VMStateField[]){
+    .fields = (const VMStateField[]){
         VMSTATE_UINT32(moder, Stm32l4x5GpioState),
         VMSTATE_UINT32(otyper, Stm32l4x5GpioState),
         VMSTATE_UINT32(ospeedr, Stm32l4x5GpioState),
diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
index be4b9b28ef6..a127e688ce7 100644
--- a/hw/i386/amd_iommu.c
+++ b/hw/i386/amd_iommu.c
@@ -2623,7 +2623,7 @@ static const VMStateDescription vmstate_xt = {
        .name = "amd-iommu-xt",
        .version_id = 1,
        .minimum_version_id = 1,
-       .fields = (VMStateField[]) {
+       .fields = (const VMStateField[]) {
            VMSTATE_BOOL(xten, AMDVIState),
            VMSTATE_BOOL(intcapxten, AMDVIState),
            VMSTATE_END_OF_LIST()
@@ -2635,7 +2635,7 @@ static const VMStateDescription vmstate_amdvi_sysbus_migratable = {
     .version_id = 1,
     .minimum_version_id = 1,
     .priority = MIG_PRI_IOMMU,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
       /* Updated in  amdvi_handle_control_write() */
       VMSTATE_BOOL(enabled, AMDVIState),
       VMSTATE_BOOL(ga_enabled, AMDVIState),
diff --git a/hw/i3c/dw-i3c.c b/hw/i3c/dw-i3c.c
index 6386499dd9f..78b65f84d71 100644
--- a/hw/i3c/dw-i3c.c
+++ b/hw/i3c/dw-i3c.c
@@ -1767,7 +1767,7 @@ const VMStateDescription vmstate_dw_i3c = {
     .name = TYPE_DW_I3C,
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]){
+    .fields = (const VMStateField[]){
         VMSTATE_UINT32_ARRAY(regs, DWI3C, DW_I3C_NR_REGS),
         VMSTATE_END_OF_LIST(),
     }
diff --git a/hw/intc/hex-l2vic.c b/hw/intc/hex-l2vic.c
index 93fbb7449e8..81748aede1d 100644
--- a/hw/intc/hex-l2vic.c
+++ b/hw/intc/hex-l2vic.c
@@ -522,7 +522,7 @@ static const VMStateDescription vmstate_l2vic = {
     .version_id = 1,
     .minimum_version_id = 1,
     .fields =
-        (VMStateField[]){
+        (const VMStateField[]){
             VMSTATE_UINT32_ARRAY(vid_group, HexL2VICState, 4),
             VMSTATE_UINT32(vid, HexL2VICState),
             VMSTATE_UINT32_ARRAY(int_enable, HexL2VICState, SLICE_MAX),
diff --git a/hw/misc/aspeed_ltpi.c b/hw/misc/aspeed_ltpi.c
index 2e413550b9f..87e365565f6 100644
--- a/hw/misc/aspeed_ltpi.c
+++ b/hw/misc/aspeed_ltpi.c
@@ -129,7 +129,7 @@ static const VMStateDescription vmstate_aspeed_ltpi = {
     .name = TYPE_ASPEED_LTPI,
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32_ARRAY(ctrl_regs, AspeedLTPIState,
                              ASPEED_LTPI_CTRL_SIZE >> 2),
         VMSTATE_UINT32_ARRAY(phy_regs, AspeedLTPIState,
diff --git a/hw/misc/aspeed_pwm.c b/hw/misc/aspeed_pwm.c
index dfb93ae7fb8..037817eb2ea 100644
--- a/hw/misc/aspeed_pwm.c
+++ b/hw/misc/aspeed_pwm.c
@@ -89,7 +89,7 @@ static const VMStateDescription vmstate_aspeed_pwm = {
     .name = TYPE_ASPEED_PWM,
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32_ARRAY(regs, AspeedPWMState, ASPEED_PWM_NR_REGS),
         VMSTATE_END_OF_LIST(),
     }
diff --git a/hw/misc/bcm2838_rng200.c b/hw/misc/bcm2838_rng200.c
index 1b39527cc0c..b221c4ff4a6 100644
--- a/hw/misc/bcm2838_rng200.c
+++ b/hw/misc/bcm2838_rng200.c
@@ -64,7 +64,7 @@ static const VMStateDescription vmstate_bcm2838_rng200 = {
     .name = "bcm2838_rng200",
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(rng_fifo_cap, BCM2838Rng200State),
         VMSTATE_UINT32_ARRAY(regs, BCM2838Rng200State, N_BCM2838_RNG200_REGS),
 
diff --git a/hw/misc/riscv_cmgcr.c b/hw/misc/riscv_cmgcr.c
index 0390996f78b..ee6ec665368 100644
--- a/hw/misc/riscv_cmgcr.c
+++ b/hw/misc/riscv_cmgcr.c
@@ -184,7 +184,7 @@ static const VMStateDescription vmstate_riscv_gcr = {
     .name = "riscv-gcr",
     .version_id = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT64(cpc_base, RISCVGCRState),
         VMSTATE_END_OF_LIST()
     },
diff --git a/hw/misc/riscv_cpc.c b/hw/misc/riscv_cpc.c
index 37fdd0b39ba..dc413b179f6 100644
--- a/hw/misc/riscv_cpc.c
+++ b/hw/misc/riscv_cpc.c
@@ -230,7 +230,7 @@ static const VMStateDescription vmstate_riscv_cpc = {
     .name = "xmips-cpc",
     .version_id = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT64(vps_running_mask, RISCVCPCState),
         VMSTATE_END_OF_LIST()
     },
diff --git a/hw/misc/stm32l4x5_exti.c b/hw/misc/stm32l4x5_exti.c
index 8de4568de70..433f84bc02f 100644
--- a/hw/misc/stm32l4x5_exti.c
+++ b/hw/misc/stm32l4x5_exti.c
@@ -259,7 +259,7 @@ static const VMStateDescription vmstate_stm32l4x5_exti = {
     .name = TYPE_STM32L4X5_EXTI,
     .version_id = 2,
     .minimum_version_id = 2,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32_ARRAY(imr, Stm32l4x5ExtiState, EXTI_NUM_REGISTER),
         VMSTATE_UINT32_ARRAY(emr, Stm32l4x5ExtiState, EXTI_NUM_REGISTER),
         VMSTATE_UINT32_ARRAY(rtsr, Stm32l4x5ExtiState, EXTI_NUM_REGISTER),
diff --git a/hw/misc/stm32l4x5_rcc.c b/hw/misc/stm32l4x5_rcc.c
index 85095871340..3da9e7887d7 100644
--- a/hw/misc/stm32l4x5_rcc.c
+++ b/hw/misc/stm32l4x5_rcc.c
@@ -129,7 +129,7 @@ static const VMStateDescription clock_mux_vmstate = {
     .name = TYPE_RCC_CLOCK_MUX,
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(id, RccClockMuxState),
         VMSTATE_ARRAY_CLOCK(srcs, RccClockMuxState,
                             RCC_NUM_CLOCK_MUX_SRC),
@@ -281,7 +281,7 @@ static const VMStateDescription pll_vmstate = {
     .name = TYPE_RCC_PLL,
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(id, RccPllState),
         VMSTATE_CLOCK(in, RccPllState),
         VMSTATE_ARRAY_CLOCK(channels, RccPllState,
@@ -1345,7 +1345,7 @@ static const VMStateDescription vmstate_stm32l4x5_rcc = {
     .name = TYPE_STM32L4X5_RCC,
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(cr, Stm32l4x5RccState),
         VMSTATE_UINT32(icscr, Stm32l4x5RccState),
         VMSTATE_UINT32(cfgr, Stm32l4x5RccState),
diff --git a/hw/misc/stm32l4x5_syscfg.c b/hw/misc/stm32l4x5_syscfg.c
index 52495610d1b..e3d8f323d11 100644
--- a/hw/misc/stm32l4x5_syscfg.c
+++ b/hw/misc/stm32l4x5_syscfg.c
@@ -244,7 +244,7 @@ static const VMStateDescription vmstate_stm32l4x5_syscfg = {
     .name = TYPE_STM32L4X5_SYSCFG,
     .version_id = 2,
     .minimum_version_id = 2,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(memrmp, Stm32l4x5SyscfgState),
         VMSTATE_UINT32(cfgr1, Stm32l4x5SyscfgState),
         VMSTATE_UINT32_ARRAY(exticr, Stm32l4x5SyscfgState,
diff --git a/hw/net/i82596.c b/hw/net/i82596.c
index cd7bd0f7fef..fcaf1d578fc 100644
--- a/hw/net/i82596.c
+++ b/hw/net/i82596.c
@@ -2170,7 +2170,7 @@ const VMStateDescription vmstate_i82596 = {
     .name = "i82596",
     .version_id = 2,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT8(mode, I82596State),
         VMSTATE_UINT16(t_on, I82596State),
         VMSTATE_UINT16(t_off, I82596State),
diff --git a/hw/net/npcm_gmac.c b/hw/net/npcm_gmac.c
index d9902d9ab5d..a7694d75e9f 100644
--- a/hw/net/npcm_gmac.c
+++ b/hw/net/npcm_gmac.c
@@ -918,7 +918,7 @@ static const VMStateDescription vmstate_npcm_gmac = {
     .name = TYPE_NPCM_GMAC,
     .version_id = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32_ARRAY(regs, NPCMGMACState, NPCM_GMAC_NR_REGS),
         VMSTATE_END_OF_LIST(),
     },
diff --git a/hw/net/npcm_pcs.c b/hw/net/npcm_pcs.c
index ae078e14c38..8e2cfaffc1e 100644
--- a/hw/net/npcm_pcs.c
+++ b/hw/net/npcm_pcs.c
@@ -377,7 +377,7 @@ static const VMStateDescription vmstate_npcm_pcs = {
     .name = TYPE_NPCM_PCS,
     .version_id = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT16(indirect_access_base, NPCMPCSState),
         VMSTATE_UINT16_ARRAY(sr_ctl, NPCMPCSState, NPCM_PCS_NR_SR_CTLS),
         VMSTATE_UINT16_ARRAY(sr_mii, NPCMPCSState, NPCM_PCS_NR_SR_MIIS),
diff --git a/hw/sensor/adc128d818.c b/hw/sensor/adc128d818.c
index 4ac7a4393d1..27a25f5bd6b 100644
--- a/hw/sensor/adc128d818.c
+++ b/hw/sensor/adc128d818.c
@@ -579,7 +579,7 @@ static const VMStateDescription adc128d818_vmstate = {
     .name = "ADC128D818",
     .version_id = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT8(len, ADC128D818State),
         VMSTATE_UINT8(pointer, ADC128D818State),
         VMSTATE_UINT8(rx_byte, ADC128D818State),
diff --git a/hw/uefi/var-service-core.c b/hw/uefi/var-service-core.c
index 65da71029a6..4e85f51b04f 100644
--- a/hw/uefi/var-service-core.c
+++ b/hw/uefi/var-service-core.c
@@ -50,7 +50,7 @@ const VMStateDescription vmstate_uefi_vars = {
     .name = "uefi-vars",
     .pre_load = uefi_vars_pre_load,
     .post_load = uefi_vars_post_load,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT16(sts, uefi_vars_state),
         VMSTATE_UINT32(buf_size, uefi_vars_state),
         VMSTATE_UINT32(buf_addr_lo, uefi_vars_state),
diff --git a/hw/uefi/var-service-policy.c b/hw/uefi/var-service-policy.c
index d43cc9b2500..766e8f37c1a 100644
--- a/hw/uefi/var-service-policy.c
+++ b/hw/uefi/var-service-policy.c
@@ -34,7 +34,7 @@ static int uefi_var_policy_post_load(void *opaque, int version_id)
 const VMStateDescription vmstate_uefi_var_policy = {
     .name = "uefi-var-policy",
     .post_load = uefi_var_policy_post_load,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(entry_size, uefi_var_policy),
         VMSTATE_VBUFFER_ALLOC_UINT32(entry, uefi_var_policy,
                                      0, NULL, entry_size),
diff --git a/hw/uefi/var-service-sysbus.c b/hw/uefi/var-service-sysbus.c
index 656496317b5..b13799a51db 100644
--- a/hw/uefi/var-service-sysbus.c
+++ b/hw/uefi/var-service-sysbus.c
@@ -22,7 +22,7 @@ struct uefi_vars_sysbus_state {
 
 static const VMStateDescription vmstate_uefi_vars_sysbus = {
     .name = TYPE_UEFI_VARS_SYSBUS,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_STRUCT(state, uefi_vars_sysbus_state, 0,
                        vmstate_uefi_vars, uefi_vars_state),
         VMSTATE_END_OF_LIST()
diff --git a/hw/uefi/var-service-vars.c b/hw/uefi/var-service-vars.c
index ef8849f8151..123bdff9fbf 100644
--- a/hw/uefi/var-service-vars.c
+++ b/hw/uefi/var-service-vars.c
@@ -25,7 +25,7 @@
 
 const VMStateDescription vmstate_uefi_time = {
     .name = "uefi-time",
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT16(year, efi_time),
         VMSTATE_UINT8(month, efi_time),
         VMSTATE_UINT8(day, efi_time),
@@ -75,7 +75,7 @@ static bool uefi_vars_digest_is_needed(void *opaque)
 const VMStateDescription vmstate_uefi_variable_digest = {
     .name = "uefi-variable-digest",
     .needed = uefi_vars_digest_is_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(digest_size, uefi_variable),
         VMSTATE_VBUFFER_ALLOC_UINT32(digest, uefi_variable,
                                      0, NULL, digest_size),
@@ -87,7 +87,7 @@ const VMStateDescription vmstate_uefi_variable = {
     .name = "uefi-variable",
     .pre_load = uefi_vars_pre_load,
     .post_load = uefi_vars_post_load,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT8_ARRAY_V(guid.data, uefi_variable, sizeof(QemuUUID), 0),
         VMSTATE_UINT32(name_size, uefi_variable),
         VMSTATE_UINT32(data_size, uefi_variable),
diff --git a/hw/vfio/cpr-iommufd.c b/hw/vfio/cpr-iommufd.c
index 6758c73b6b9..c064d6db4c6 100644
--- a/hw/vfio/cpr-iommufd.c
+++ b/hw/vfio/cpr-iommufd.c
@@ -30,7 +30,7 @@ static const VMStateDescription vmstate_cpr_vfio_device = {
     .name = "cpr vfio device",
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(namelen, CprVFIODevice),
         VMSTATE_VBUFFER_ALLOC_UINT32(name, CprVFIODevice, 0, NULL, namelen),
         VMSTATE_INT32(devid, CprVFIODevice),
@@ -148,7 +148,7 @@ static const VMStateDescription iommufd_cpr_vmstate = {
     .pre_save = iommufd_cpr_pre_save,
     .post_load = iommufd_cpr_post_load,
     .needed = cpr_incoming_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_END_OF_LIST()
     }
 };
diff --git a/hw/vfio/cpr-legacy.c b/hw/vfio/cpr-legacy.c
index 807ffacdbc9..dfab326d9b8 100644
--- a/hw/vfio/cpr-legacy.c
+++ b/hw/vfio/cpr-legacy.c
@@ -125,7 +125,7 @@ static const VMStateDescription vfio_container_vmstate = {
     .pre_save = vfio_container_pre_save,
     .post_load = vfio_container_post_load,
     .needed = cpr_incoming_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_END_OF_LIST()
     }
 };
diff --git a/hw/vfio/cpr.c b/hw/vfio/cpr.c
index 152122c558c..f05e7e97ce1 100644
--- a/hw/vfio/cpr.c
+++ b/hw/vfio/cpr.c
@@ -149,7 +149,7 @@ static const VMStateDescription vfio_intx_vmstate = {
     .name = "vfio-cpr-intx",
     .version_id = 0,
     .minimum_version_id = 0,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_BOOL(pending, VFIOINTx),
         VMSTATE_UINT32(route.mode, VFIOINTx),
         VMSTATE_INT32(route.irq, VFIOINTx),
@@ -172,7 +172,7 @@ const VMStateDescription vfio_cpr_pci_vmstate = {
     .pre_load = vfio_cpr_pci_pre_load,
     .post_load = vfio_cpr_pci_post_load,
     .needed = cpr_incoming_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_PCI_DEVICE(parent_obj, VFIOPCIDevice),
         VMSTATE_MSIX_TEST(parent_obj, VFIOPCIDevice, pci_msix_present),
         VMSTATE_VFIO_INTX(intx, VFIOPCIDevice),
diff --git a/migration/cpr.c b/migration/cpr.c
index cb027bba504..77b181e9346 100644
--- a/migration/cpr.c
+++ b/migration/cpr.c
@@ -40,7 +40,7 @@ static const VMStateDescription vmstate_cpr_fd = {
     .name = "cpr fd",
     .version_id = 1,
     .minimum_version_id = 1,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT32(namelen, CprFd),
         VMSTATE_VBUFFER_ALLOC_UINT32(name, CprFd, 0, NULL, namelen),
         VMSTATE_INT32(id, CprFd),
@@ -238,7 +238,7 @@ static const VMStateDescription vmstate_cpr_state = {
     .minimum_version_id = 1,
     .pre_save = cpr_fd_pre_save,
     .post_load = cpr_fd_post_load,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_QLIST_V(fds, CprState, 1, vmstate_cpr_fd, CprFd, next),
         VMSTATE_END_OF_LIST()
     },
diff --git a/migration/vmstate.c b/migration/vmstate.c
index 24004565bfd..fd9553d4ed8 100644
--- a/migration/vmstate.c
+++ b/migration/vmstate.c
@@ -66,7 +66,7 @@ vmsd_init_ptr_marker_field(VMStateField *fake, const VMStateField *field)
     assert(field->flags & VMS_ARRAY_OF_POINTER);
 
     /* See vmstate_info_ptr_marker - 1 byte represents ptr status */
-    *fake = (VMStateField) {
+    *fake = (const VMStateField) {
         .name = field->name,
         .version_id = field->version_id,
         /* Marker always exists, no field_exists callback needed */
diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index cc311684d66..4267a137d3e 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -3410,6 +3410,12 @@ sub process {
 				$herecurr);
 		}
 
+# check for non-const VMStateField[] compound literals in .fields initializers
+		if ($line =~ /\bfields\s*=\s*\((?!const\b)VMStateField\[\]\)/) {
+			ERROR("VMStateField[] compound literal should be const\n" .
+				$herecurr);
+		}
+
 # format strings checks
 		my $string;
 		while ($line =~ /(?:^|")([X\t]*)(?:"|$)/g) {
diff --git a/target/arm/machine.c b/target/arm/machine.c
index 02a2b78506a..5ac5d7c9602 100644
--- a/target/arm/machine.c
+++ b/target/arm/machine.c
@@ -315,7 +315,7 @@ static const VMStateDescription vmstate_zt0 = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = zt0_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT64_ARRAY(env.za_state.zt0, ARMCPU,
                              ARRAY_SIZE(((CPUARMState *)0)->za_state.zt0)),
         VMSTATE_END_OF_LIST()
diff --git a/target/i386/machine.c b/target/i386/machine.c
index b5c6b127c9c..72eefb6087d 100644
--- a/target/i386/machine.c
+++ b/target/i386/machine.c
@@ -1614,7 +1614,7 @@ static const VMStateDescription vmstate_msr_hwcr = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = msr_hwcr_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT64(env.msr_hwcr, X86CPU),
         VMSTATE_END_OF_LIST()
     }
@@ -1634,7 +1634,7 @@ static const VMStateDescription vmstate_msr_fred = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = intel_fred_msrs_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT64(env.fred_rsp0, X86CPU),
         VMSTATE_UINT64(env.fred_rsp1, X86CPU),
         VMSTATE_UINT64(env.fred_rsp2, X86CPU),
@@ -1744,7 +1744,7 @@ static const VMStateDescription vmstate_shstk = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = shstk_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         /* pl0_ssp has been covered by vmstate_pl0_ssp. */
         VMSTATE_UINT64(env.pl1_ssp, X86CPU),
         VMSTATE_UINT64(env.pl2_ssp, X86CPU),
@@ -1771,7 +1771,7 @@ static const VMStateDescription vmstate_cet = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = cet_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT64(env.u_cet, X86CPU),
         VMSTATE_UINT64(env.s_cet, X86CPU),
         VMSTATE_END_OF_LIST()
@@ -1796,7 +1796,7 @@ static const VMStateDescription vmstate_apx = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = apx_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINT64_SUB_ARRAY(env.regs, X86CPU, CPU_NB_REGS,
                                  CPU_NB_EREGS - CPU_NB_REGS),
         VMSTATE_END_OF_LIST()
diff --git a/target/ppc/machine.c b/target/ppc/machine.c
index 569536bd02d..cdd8b02acc6 100644
--- a/target/ppc/machine.c
+++ b/target/ppc/machine.c
@@ -723,7 +723,7 @@ static const VMStateDescription vmstate_bhrb = {
     .version_id = 1,
     .minimum_version_id = 1,
     .needed = bhrb_needed,
-    .fields = (VMStateField[]) {
+    .fields = (const VMStateField[]) {
         VMSTATE_UINTTL(env.bhrb_offset, PowerPCCPU),
         VMSTATE_UINT64_ARRAY(env.bhrb, PowerPCCPU, BHRB_MAX_NUM_ENTRIES),
         VMSTATE_END_OF_LIST()
-- 
2.53.0


