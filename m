Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08E9606A331
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyQv/voN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgWE-0003jq-Ck; Wed, 02 Dec 2026 04:20:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVi-0002JY-8w
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:23 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVa-0008R6-GU
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:17 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cde1479f76fso6840544a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203207; x=1796808007; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IxkZS+G9dsPAjJjRAaWRiJcCwLsA5LeAyGsq/z9KzEQ=;
 b=gyQv/voNUE2xrCBTaVryYNENtoC9yXMxEehtlwA4C/VDQkr6vqJGhnnA7ZyV7D4N2x
 5p56GbLUz7lDbt6vMTbXzujDi6dkwbzzVL4P5ZLV5/4e1VN+ZvSoH/a1lirXAkMNyHzR
 7d3r/Z05ipWUyiaETyKqwyfc3qd/s2qfL4lnxXfxbbcahCjzUIYMYKtTUavDOI4HiITz
 xeLqIHC3PV0CTJT/BgAWwN/5tD2Tj6JwCpxp+5wQZpi8MexnY73aEN71aTU4Nnj1E0Q5
 a4/NxHeSiRsFAl1lSerG5e8+/IjKCO+nP8h8IaT2WCotwrMeXTPaAatAwSah5O3uylKV
 0frA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203207; x=1796808007;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IxkZS+G9dsPAjJjRAaWRiJcCwLsA5LeAyGsq/z9KzEQ=;
 b=sXem+65MEhQ+LROG8mw+wvwT9bjkeUsi2Ic6BL/R3R/KD8yNQgApPLM4hoPogXcCvc
 wWGPj1WmZKOofEPy1KeAMtWAcUSrdOtxkSWi0Mv5HrObw+MXoFO9FazwBOxLgbFzwbUr
 bL1/qnpbwXhYGbYrhy4sOd+wEXjvL2/JKWCcxMMW1JhFRjqtkKUqi2wQitJg06B+4Qex
 JLx+yYEp/YEsvBQUn/HJ7ZOckeQF6IO6x2MWzLcONORNBQj/eJIe2W7A2jQewGDZ+q1D
 XflBfgbvX62vcqdppbJwwy3z4IiD1gCcyo/OoXdN/fR95O6pY5EvI2zEoCf34VKZ7n58
 nE5w==
X-Gm-Message-State: APuU4Z8iq6GX7Xpb8XXpn+vm/3h05PsM/xq+lSdPWmBdWplmvV+aSfYi
 Azq8LcTYrR6gJ65xSZ+VDPW/Exy767UMLYtN5vvT3YU5NwM4yvfrktIK
X-Gm-Gg: AZFdTZcFCW+iVM4ZgrQiSTW4rQmp9Ho/8OOIQbmMFKxvEvW0b2DHanB45mli0M6n+dT
 2al3ERqdpQKwlkFoYNSltlBrQpaXayO+7zq3ybjzOfaKYGjv1C3lk0/K22U1pvxLj05MGdpJrGK
 aY5G99uaonfo9+JtALQYr2Ch9TyVCauT/msdPWyosCioJF2O78hB6VzTJZpDPYuetxzAUwGK7ad
 oF/BlTk9lvIP2PQdxaRFQn3O1FX5XtwCAYMzAa5WDtrYj5TX5wXZrWfgs0CBSB/ruUced1Tv1Rv
 UKAgMeztk6uyoY1ULtuUhDXRq3zmykPpYBUQf7rKi774SuDxguDbBG/FVlZsX01V1qtc0Z/awWe
 kwNFqjraqSLk6Xod+kCabSFsRbXErgQj9VxJBWQ+tEZ6gah3yDPLDxFP9O7sD+qF4Hg8uMSLheS
 4QJkqVyHuC5Q1vvX/t3g8ywN25QgiUCaWiJf+47NcJY2zyYvK+LStAas9Ire5NwxLF3qAwvlp52
 5e1Zrh9C9/FX7LRYQV5qQqFpMhwScYXZgFBVcypnzsDl84+xGpGhMAISdvsp2wEYiykBM7HbVn0
 GJVlUddTB2AOqcxMsuA16yQytdbSs4noH28PaQyDEaWyZl5Fr5NZlR5HGCH0klslrcvoiWFhzE0
 A83JavUuaOmjiQ0fEycW7iSaCI7B3oz19JnTsUkYOK+p/pd8yF+oP
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id
 98e67ed59e1d1-3b41c95dd5emr42676204a91.59.1796203207440; 
 Wed, 02 Dec 2026 01:20:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:06 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:20:01 +0000
Subject: [PATCH 10/11] hw/ssi/xlnx-versal-ospi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-10-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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
Resettable interface by implementing the hold phase in
xlnx_versal_ospi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/xlnx-versal-ospi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/xlnx-versal-ospi.c b/hw/ssi/xlnx-versal-ospi.c
index e25e4c2..fb42105 100644
--- a/hw/ssi/xlnx-versal-ospi.c
+++ b/hw/ssi/xlnx-versal-ospi.c
@@ -1390,9 +1390,9 @@ static uint64_t dll_obs_upper_reg_post_read(RegisterInfo *reg, uint64_t val)
 }
 
 
-static void xlnx_versal_ospi_reset(DeviceState *dev)
+static void xlnx_versal_ospi_reset_hold(Object *obj, ResetType type)
 {
-    XlnxVersalOspi *s = XILINX_VERSAL_OSPI(dev);
+    XlnxVersalOspi *s = XILINX_VERSAL_OSPI(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -1830,8 +1830,9 @@ static const Property xlnx_versal_ospi_properties[] = {
 static void xlnx_versal_ospi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_versal_ospi_reset);
+    rc->phases.hold = xlnx_versal_ospi_reset_hold;
     dc->realize = xlnx_versal_ospi_realize;
     dc->vmsd = &vmstate_xlnx_versal_ospi;
     device_class_set_props(dc, xlnx_versal_ospi_properties);

-- 
2.53.0


