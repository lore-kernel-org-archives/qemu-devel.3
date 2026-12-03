Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2603E606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BXgz6kmw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kv-0007wK-TG; Thu, 03 Dec 2026 06:13:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4js-0004JJ-GU
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ji-0001ic-1r
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:36 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so7279648f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296344; x=1796901144; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZwBrRdLPxDAFspgUzv2eZoGmnth/xc9L36H99x8+gJQ=;
 b=BXgz6kmwO8O9duA4dyNeeh+KNaRO0VavMS4SxV4fmg95UXP+yLGbZdk8e3ASaaEZrJ
 13yM3C47Y/muUe9v+lgKLn57GiJPCgfsmmDmD2RUCTG7fFSCU3Vmp+MiKTvhnI9jTDEs
 H9+CoWVy0XzPttlgnJZcCff0Y+rZ78y+UG9h1R8BBu+DjGCx0rpVqiC8vXepDB5loBrU
 7q5981AetmpSKXjd6XtT5wfLPAOxQtr6TV2R8wHxLV5lR0GmbSE1btkg2OLvjzzAQCIL
 dvPRhCIhijLGKLwR8P0u1m7nOBD3nBCEStWEC/w8XAG1l617UosI5wRRStiTkliXcM46
 016Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296344; x=1796901144;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZwBrRdLPxDAFspgUzv2eZoGmnth/xc9L36H99x8+gJQ=;
 b=yUfgPbv0PoaMQqU0jfNCG0LTT8QUzOgMGfDoGzUcraNFpu/4qzCm3j50AnJ6pR+IJU
 EGK3QWFrJAcEuGlTtst/EYToV8QPCShI9SsThuL1WdjYRxjcEdGa4IC7XyXg7JXGubV1
 tkIC4Exj9LG6+7ofUD9Ogc2wAIJTz4ck+Beo5KAYwhuay7tlzH7/8sVbS2cQe7dpRdBz
 rjQdy/mVii4d8N05KTHHVpNvTWd4/lfecGamvPmZZeXkoFrz/mGm8vmfR3vX3t4+peF9
 mfKjku8XuqFCqOodt/PgW3asxrrOMsjGkt4vn6DY2ewyNqUmfwqPYwquPIaXC7f4kXlr
 ZN8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFocyrF4bUx1J1n/QuboiEc/tmoR4UD1urAstwtB8I5v9+XuEsNnS+tRZB+vsy72loNWoHS2N//9EoR@nongnu.org
X-Gm-Message-State: APuU4Z8yormEXwtahVsMDmOAy+hC7wzdIIjICE9SWYxCGHwC8dTuuWu2
 2KOOgfUUUliTzPWQVnnuN8Qd879DpBS8WVY8tQts7pjz8m5zXGnWTd+uQHMUBKDpsLE=
X-Gm-Gg: AZFdTZfgTX5OHLbchIinjhZCMQDvewP6LzNdk/zl1uD40S3iCOLxmbTC4xZj+Pe8tph
 gWIqTIB9sag4MJEQY+b6dEyorjB3jJPqnrclEBbkq+qGh6ADpn9Eels5J+cQuB7+1nRPRwQna45
 mo666DO+lhp34kF72a4ztG8NHGDMxQWVaHFo/BGgtFJBOxYhZysl4+293FosF0abAbHp5YKPozA
 EHm26WFdTNWpj2wDtm29dw98bGjMF2zuKl8jVq8Z9a5NrYT7jFuDd0qsN44C2lNzpdcnmf3zEI7
 akq8GHdl49IVRXNP5SYxlKpip7gheQ/5g1IA19ByGoCMVLeA4IcHhpfU+ITnZzDT9SwVXxPkZ64
 nRFut4Syuf4V8gbCWasBX3UMuNqqi+wq5VDlYwa1eXsbc4qgyYn6l4vSMCcnOHZGkJWBkP1B8Zp
 ov5dzq79kfBdyLO+giilBVeg50OCprRGcJ8ufbiV3u2vhrDBYp2x9yr025rdMofmczLA1pXZGCf
 JjkY/lwhD+sS7tbKG722qGfaCTOqyvcNsug5aVZfKt+VXaWkAqVWMypPRTVmUGQOPfkhOmuyLNg
 ZGMNQek13ewqqLvg06kmQVx9rbTqQl+KGatWjJl1GCnCrQWmntJjK5engihXh0wHkX63wAVI6Ru
 0TaWXRRJNR1NnSL9mYoECtgwkHgzGYWUuBA==
X-Received: by 2002:a05:6000:4028:b0:4a6:bc53:246c with SMTP id
 ffacd0b85a97d-4abb3956374mr84695017f8f.42.1796296344289; 
 Thu, 03 Dec 2026 03:12:24 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:23 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 63/77] hw/intc/arm_gicv5: Handle virtual=true for setting
 pending
Date: Thu,  3 Dec 2026 11:11:04 +0000
Message-ID: <20261203111118.1380524-64-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add virtual=true support to gicv5_set_pending(). This is similar
to the handling for set_priority and friends, except that the
Pending state is the one change a cpuif can make to an interrupt
that doesn't require a VPE for the VM to be resident on it.
Instead gicv5_set_pending() is passed the VM ID to operate on.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 6a42246fb95..bc542ab6a88 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -637,6 +637,7 @@ static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
 DEF_SET_FIELD_FOR_IST(priority, uint8_t, PRIORITY)
 DEF_SET_FIELD_FOR_IST(enabled, bool, ENABLE)
 DEF_SET_FIELD_FOR_IST(handling, bool, HM)
+DEF_SET_FIELD_FOR_IST(pending, bool, PENDING)
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
@@ -755,8 +756,30 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
     trace_gicv5_set_pending(domain_name[domain], inttype_name(type), virtual,
                             vm, id, pending);
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_pending: tried to set "
-                      "pending state of a virtual interrupt\n");
+        /*
+         * SetPending is the one operation on an interrupt that a cpuif
+         * can do without having a VPE for the VM resident. Instead it
+         * passes us the VM ID to operate on, and we must look up the
+         * IST to use that way rather than with ist_for_vint().
+         */
+        GICv5VMTConfig *vmcfg = &s->vmt_config[domain];
+        const GICv5ISTConfig *cfg;
+        VMTE *vmte;
+
+        if (!gicv5_domain_has_virt(cs, domain) || !vmcfg->valid) {
+            return;
+        }
+
+        vmte = g_hash_table_lookup(vmcfg->vm_cache, GINT_TO_POINTER(vm));
+        if (!vmte) {
+            return;
+        }
+
+        cfg = type == GICV5_LPI ? &vmte->lpi_ist : &vmte->spi_ist;
+        if (!set_pending_for_ist(cs, cfg, id, pending, &iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, vmte, iaffid);
         return;
     }
 
@@ -764,15 +787,10 @@ void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_pending_for_ist(cs, cfg, id, pending, &iaffid)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, PENDING, pending);
-        iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


