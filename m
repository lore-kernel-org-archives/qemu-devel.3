Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DA7606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t3K3qwSl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4m7-0003Nz-Qo; Thu, 03 Dec 2026 06:14:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jt-0004Nf-Aw
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jk-0001ip-7c
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:36 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so8526448f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296345; x=1796901145; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rxt5v1IKW8QQcv/t4g76q4AHtCmJ4oMZdJQ/A5hjelQ=;
 b=t3K3qwSlS5FZ8hG2RgBMw5FLvjcnjeDrJhj9IEiIoc4ufq8POEoXq39tPeaaWFFCe4
 QZ1WM+bPMq3ZMH6TUUKaB41UA0mScGUNILxTtIjlJWTy+9SyRGVIyxTDc5mDOc0u19JS
 RdkTuYZFBhFaXv6DsE9XQxROTaJvQYg5Rw9eDa/GrlgSqqMDY4Ty6wIj850zgdtRTksT
 qCYoRb5MtcW5+wZg2i170qCmgomAJaFy0P7/4p9F7yHR2eZ/dfjX3kt+J8LjXUJmUXV4
 ech7OpJ8ubgdiW0rQhB/JbCVKE/58HpFA02Vvt+KmAjp4TOqGrxLaKIc7ruVqqQOons4
 90pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296345; x=1796901145;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rxt5v1IKW8QQcv/t4g76q4AHtCmJ4oMZdJQ/A5hjelQ=;
 b=c+DiK6iqni20XQIRwaZjkaDqMoV9UW273L5VsjiTjjjh3ihocgbAK9IsSYVeMG2iqt
 Nr9IaWmCKnG8M7U4I6V0iSrUfEt0gyPAWUljwqRbciBUK5esiSCshlSEdIPXyL6WLwnC
 lJTp4o0R796tUWqTORSh2Ij2iYI7wG/Wz/XMc8cJ1LqkpaE7RKdITXLSqWI59ZLeB6vS
 ee+PyR2kEisXjBEH62RVcK4bDQORDXH0S2xw4xjf44HjB2N980vTdO9t0GzQFyL7w0wF
 T2rUMij9W/bKmmEl/5RVk8oUuuIDEXyzI44oyjXu+F9nsLYjOH4JyuTfgUKBscStpDog
 k5Aw==
X-Forwarded-Encrypted: i=1;
 AL+hErFqnhKtfkjO9CbP3GbzvqYvGNXEGkK0K72hA4EfJYzpDu8CfPcQGFoy0WO/zdrtb0BBorK/zcq1pcXm@nongnu.org
X-Gm-Message-State: APuU4Z8/5B+g38NXZSFiByEbbca4rzCoYNRBYgUO+YmisHgNixt+TalC
 p2cm6qsUMRgFGjP7A+zpEOhTbvsqs7VEW11wZa4OBk4areM+44B06vJHuc8lqeEYpPk=
X-Gm-Gg: AZFdTZdVoxGifwMIO75HPQQH31V1mVG9SgHFbzEIOdBVyJnD7gDGtTCkVhtpJo7zOmg
 Kw+DHMWTnrkQR0sEmvfMX+7dehnVPDtN3GzoIw55np64B1BKNvAq4N13x80iEYXHOlTPd5LByXK
 EDH0h/7LTjac3CSJYAbQTt0STj4qK0Ntu1kPL9bAEWJXsc92qI/z/7jCrSJ1ZjDw+xJow65iyRF
 +uvdjsOAjIF1vilFzBqLt1jN+wW9ynnaOXXg3UrylISPFXm+ZoRoUwvIaENjCAg4F69YMY7yk7M
 dtmAIEGCZ1Ep0cNf3ajoGlEbIJ6ZFhVz+5L76uOy5EqpqNj/y+QNLuyWCtHwDdSx3yarQG7i1/g
 YCQKQydEozk0p2SkjeTJKtoPeParCITScamQtK+LIPiLVWV5eezSvtRgNR3GduVHpoCGYZ9VXjd
 tvGOsgIoue7eh9rQ67bl2UWLSS+GscmHq5qId5tLqxJKMWd5M9aShJokFFDRtJ0ovYBXYCWEuvW
 xi2HWM2MG2sqe9uMcqpq86w11r4yYgcdN/pxfXd3GPCGlEut4HtRiuDLh10gMWVHTvifI/3aytI
 n0n0b/16xNvPdJ+usAaQDezGQg2J1N1RgG9w8POs9/eUF4zE6DVUY2Wt5noQg6sXI7IK8g3Ao0l
 KUK7fiI/lzuExppIbx+lDcjqmkXcLIlGFVKos2spgtGmvv43mxzCkmVrf
X-Received: by 2002:a5d:64c5:0:b0:4ab:c3f8:9f65 with SMTP id
 ffacd0b85a97d-4abc3f8a051mr78478109f8f.26.1796296345329; 
 Thu, 03 Dec 2026 03:12:25 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:24 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 64/77] hw/intc/arm_gicv5: Handle virtual=true in
 gicv5_set_target()
Date: Thu,  3 Dec 2026 11:11:05 +0000
Message-ID: <20261203111118.1380524-65-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support virtual=true in gicv5_set_target().  This is basically the
same approach as for the other gicv5_set_*() functions, with the
slight wrinkle that we will need to update the vHPPI for both the old
IAFFID and the new one, and that the comments and handling for (lack
of) 1-of-N routing apply equally to virtual interrupts as to physical
ones.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index bc542ab6a88..d34a72f3c3c 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -638,6 +638,7 @@ DEF_SET_FIELD_FOR_IST(priority, uint8_t, PRIORITY)
 DEF_SET_FIELD_FOR_IST(enabled, bool, ENABLE)
 DEF_SET_FIELD_FOR_IST(handling, bool, HM)
 DEF_SET_FIELD_FOR_IST(pending, bool, PENDING)
+DEF_SET_FIELD_FOR_IST(target, uint32_t, IAFFID)
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
@@ -872,11 +873,6 @@ void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
 
     trace_gicv5_set_target(domain_name[domain], inttype_name(type), virtual,
                            id, iaffid, irm);
-    if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_target: tried to set "
-                      "target of a virtual interrupt\n");
-        return;
-    }
     if (irm != GICV5_TARGETED) {
         qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_target: tried to set "
                       "1-of-N routing\n");
@@ -887,24 +883,32 @@ void gicv5_set_target(GICv5Common *cs, uint32_t id, uint32_t iaffid,
          */
     }
 
+    /*
+     * For QEMU we do not implement 1-of-N routing, and so L2_ISTE.IRM
+     * is RES0.  We never read it, and we can skip explicitly writing
+     * it to zero: it's sufficient to update L2_ISTE.IAFFID alone via
+     * set_target_for_ist().
+     */
+
+    if (virtual) {
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_target_for_ist(cs, cfg, id, iaffid, &old_iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, old_iaffid);
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
+        return;
+    }
+
     switch (type) {
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_target_for_ist(cs, cfg, id, iaffid, &old_iaffid)) {
             return;
         }
-        /*
-         * For QEMU we do not implement 1-of-N routing, and so
-         * L2_ISTE.IRM is RES0.  We never read it, and we can skip
-         * explicitly writing it to zero here.
-         */
-        old_iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, IAFFID, iaffid);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


