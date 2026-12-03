Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63695606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q7mTPPjb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mX-0005fD-Rb; Thu, 03 Dec 2026 06:15:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4js-0004K1-PW
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ji-0001hc-44
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:36 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so10038150f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296343; x=1796901143; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xe3XCmwqHBoMcWMeB/2VQ20z7K08CqKbQ0BLZeEh3Bc=;
 b=q7mTPPjb0NtVi0K1t3hwjS0ecL9nANHEoiNsezrWGJBlKkJyQC86GbTwo6a+bJn1Y5
 k96rmR0bfEfYn1WvdpwiQfWlScuW/IAItqjsqmLfeug8W26+zsxi1/o1UnTIb2wVekRx
 pAEAuv6DSWOoDLxjfmqYPc5kVNAHwc25fozrYu+sCs83Fshuq6ErROrau9B44+BOLC5d
 jpPJhqw70z3bh5nPdYVS9iLmTjTr6AtnLzRC8kDHngOpPIRlLgIa5qsw96nCQf9Rj+5l
 /smVoFONyxWU1XgTgopei2GAK6pMo7jEOoMDLvlXx0P1mx7j3xsXuPorJBXp+EItj3SW
 WRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296343; x=1796901143;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xe3XCmwqHBoMcWMeB/2VQ20z7K08CqKbQ0BLZeEh3Bc=;
 b=UYtCw4/oeIDYPO+jwSGv21sh+v2xV3rr2d0SotFqratTi/TAcE8sFhYg1CRQYKa7hQ
 u+c0wh2thzpZIxKYUCPZNjBVBFbEQTJCMoudfG7580EVFuRc3WIxYP8fsvPHxGjYAfcW
 +wZFVZAlEddYfWPnDVOSnu56Hr69ssdOIXo1uJXkqiSqmW4m7YGiLVssUnyk+fxaPyzh
 TBhc5l2CstUaOeBUlyv25it/oiV4ad42qN+nNMVFeIDUjlnupKJKPKSQtB9jgT6YRf0M
 wFHz4Rt8tIDupAtl40JYxZfaZ/pIIhviukzEv14u54m6XzVR34pLmBocR9ccBcYOAf7d
 S7aQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH4bR840lAdK/Rw8YsARl731wlkvw1WRNR0gCk14nxC4VpH0q2ZMcInZvWHX2GAivdKaZbj4PO6F5CD@nongnu.org
X-Gm-Message-State: APuU4Z/8kFuf7aCLbrb2zuaW28WlGpETv5nUoNEBFKQfiGtoH+7wJHOS
 3QNIxkWbOlzyI/C6ioiAiGMBaQ50DAC15CaHlr9Gnzd1H8gcQmMHpRZu/aCVOu7S7Os=
X-Gm-Gg: AZFdTZc4LXVaZNi8Jc7pqk/7jc8TiDfCFSr0PYqpMcVk3Fjbt3ZJO/gxJmw3pfv5xrk
 mVH7Ee5LRwzeH8Xwb+5s0E5r1OLIkKjUkSKjASgb3fkcpCxNNddZ3cd2GpDeaJmx5+efGFw78MY
 7MUhNquZ30OaKvQeidk3vllWE8wCmd4HFD5KMovmsfOGBalISmTnHWoF+3fSHLPfbeq19mEFlgI
 cp4RgKRtt+Lvp9Pw/SJaaj2YYBAGIbjtN22qChmbrD2aimlkOBaJAu4daM8AqAF3HOu/jUb34Va
 Jr4O+Ur8hQ7/NCVw0DKuNwgpSdzAU618rCohj+cuJV9oBCGqL0vRRHR768GHE+UJw/w5VfNOAll
 1/K0W4HPQcKgSVy5TbfxHIt2I88PP83EijRCmmHNbYbpYeNIZRni572EWmwz7bQzP5qCI88X+sC
 XmeyBSfFX6AEl62MnMuxIvwGKxoABY/1WAdSY2EnTlJvgwOr66VZoqKsv1Z/UjDapDf93t4Pf8i
 1fFatWhmDxt2ILCI4TdrKbUW2jw2SyTE7yXT2k1CscTrYK7eK4IsoL2+F/8Juvsnz/F2+yrlIaa
 qWEKtcbvTGlBO/CoBuY1j0PdMPV3VixusLtfY6SMfX2J+jWhNADk91TvBMcDNI+8El6KlvecFr5
 b4hNNn6MbYyp/M+A/j+70Fo+KPPMsblOyrw==
X-Received: by 2002:a05:6000:4b17:b0:48e:7508:bc20 with SMTP id
 ffacd0b85a97d-4abaa9769c4mr82215014f8f.2.1796296343441; 
 Thu, 03 Dec 2026 03:12:23 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:22 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 62/77] hw/intc/arm_gicv5: Handle virtual=true for setting
 enabled, pending, handling
Date: Thu,  3 Dec 2026 11:11:03 +0000
Message-ID: <20261203111118.1380524-63-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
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

Add virtual=true support to gicv5_set_enabled() and
gicv5_set_handling(), in the same way we already did for
gicv5_set_priority().

Note that changing the handling mode doesn't affect interrupt
prioritization, so we don't need to recalculate the vHPPI for that.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 90a925e681b..6a42246fb95 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -635,6 +635,8 @@ static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
     }
 
 DEF_SET_FIELD_FOR_IST(priority, uint8_t, PRIORITY)
+DEF_SET_FIELD_FOR_IST(enabled, bool, ENABLE)
+DEF_SET_FIELD_FOR_IST(handling, bool, HM)
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
@@ -701,8 +703,12 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id, bool enabled,
     trace_gicv5_set_enabled(domain_name[domain], inttype_name(type), virtual,
                             id, enabled);
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_enabled: tried to set "
-                      "enable state of a virtual interrupt\n");
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_enabled_for_ist(cs, cfg, id, enabled, &iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
         return;
     }
 
@@ -710,15 +716,10 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id, bool enabled,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_enabled_for_ist(cs, cfg, id, enabled, &iaffid)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, ENABLE, enabled);
-        iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
@@ -806,8 +807,11 @@ void gicv5_set_handling(GICv5Common *cs, uint32_t id,
     trace_gicv5_set_handling(domain_name[domain], inttype_name(type), virtual,
                             id, handling);
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_handling: tried to set "
-                      "handling mode of a virtual interrupt\n");
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_handling_for_ist(cs, cfg, id, handling, NULL)) {
+            return;
+        }
         return;
     }
 
@@ -815,14 +819,10 @@ void gicv5_set_handling(GICv5Common *cs, uint32_t id,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_handling_for_ist(cs, cfg, id, handling, NULL)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, HM, handling);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


