Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15D5606A332
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uU40M5nT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4lN-0000NX-02; Thu, 03 Dec 2026 06:14:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jW-0003za-B8
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:14 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jT-0000wU-2c
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:12 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso3444919f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296326; x=1796901126; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ocpYKkBBFB8W/URZvhtWfVjdDL6Kloq0JjcURGzwwy8=;
 b=uU40M5nThXfwh7g2LkmL726Ynb0Fo2OsI44FiAMTdVR0utjS4KVZolxAi0LfhVmPzS
 SE7u+Q3R2j5FX4zoZYyiYHObzzfw5qUQHs8xs3m5ZjRFNF2zPwNfYJQT9VxC0qBvAcJ/
 CualnyByLIKHEnixr0LO/v75BttZkoITSQWj2tbSWiO28uTfzUEXRp3J/hopqhAjwzHi
 WQwk8upbXprCAuln0iPTBqdSGgFAdBQUa1Lt66AG4stNA7PMrX2ri1OJeoHGG9T3aoaL
 axmjE/FeUm1sGxLkCpkmlijrzbNfoGsvRKlbWzo/+eNDWY2JEdNtyD8uEQHqUkDnjwgD
 NZIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296326; x=1796901126;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ocpYKkBBFB8W/URZvhtWfVjdDL6Kloq0JjcURGzwwy8=;
 b=yYqUor0A6UWdl5Oo34bt4EcbRlnJWQzL4ylDjolcBwWAttK5oxWmZWCXYaJ0v4T/nA
 semn51N4qcvhg+gI9Y8/5Vxqp4YRBK1eVarp5n4UGrL4Fkfx/sImK8euj8yAYTS0Y0Xt
 DNh3Tqmonqs+Luto0+9j9S94HNBSwhr5QDvvBSWKLWrPuiNdw63lQ8bn6n8JPgVUgodi
 DOVDk8+1P/WGjWASKbv+DNzrZIhCQrnbb8jvU7uyvUeAOd325RXpzKgrypIX48E6UhPO
 bsuCeiijBlpkVo/ic2Wq+yUV17aD7FjqMaWsC0QAZLqsU4EqUcJ9z1JU2AM0uoNPPP5j
 SL3w==
X-Forwarded-Encrypted: i=1;
 AL+hErGj3mq2P0ua9MOA/O9vi/A7KHkux8L2dObXTnj6eCuaaO1OT6HgP/wLnB52nSXL0fPGn4kUH8dhxZB1@nongnu.org
X-Gm-Message-State: APuU4Z9QQMVpSkuDTYHbOOTMDPtYG9QFTacSGmSwPm6QtDIOMOSdy9a/
 bUzHU/7gVgvFZRX+G159hPue27HBgjvGAdnFuT2Hio6fc0r0zfqGvCyScBrWQt3b7arXyriYEPf
 oQ8x7
X-Gm-Gg: AZFdTZeI0037qxAdRKetQd6wV9v9+mDAkm5pD2NSp/kO++WKq/socz+1eWGrWiI71Ea
 oMt1Ewq+WtIcyTlq4nRdJYZHLLrbIpXw1FvrNg2bwTC7CZVnKhzgfAYdjmCj+5tmSRLhqxJZe/u
 jYdwepJKB7G80xtFsQf131fIlT8/I5nDUYDKqfyA7y7G0tTExW6w4QiNjC4eCQOUy73VewR2KjZ
 qP0OOVNWkB0Mr9XxOSd+g3c0xy+GkS09Cm/FEDPnB5l/LfRFJ8rq9aGq7zdmfzyHywUcx/YTZ2b
 zyGJ92gTi8a001NN89uXCJfjs93k0S6oNUumoEuITgm6RrDNhnCHQ5JT6tShEhz+lQ22ccvTlOZ
 b8QSBEFfWgIwCs20iYPDp8tbHC7dtBmrqEpGoHVD3/qoeFtPqO2n+XcJunEgAFK+5jzV37EVFIB
 G+8I60jgfQ4FnxClcc0VzSf6suRsF9jZCdxcPBn6JHIwM0dhcBJSQ3sy0G0wgzs3OKtW5+3/cQd
 8N7g9uB7t2BWC/nnFf5KyfkQDjk89pqUb33kHlKbiDgkg5qQTEblRs8B+9znSBkbGl36W6JQSDQ
 GaOzuzNZ0CCkbQwPKUOg7mLubHnnM5dZUO+k7HzJCdDdHpXaa5Ui4hjXNeqwJeE3xmBhSdsxxjh
 h/K4YS8TsYx6K666yvgD8HKehbKjG8ywc0A==
X-Received: by 2002:a05:6000:2089:b0:4a8:647c:f963 with SMTP id
 ffacd0b85a97d-4abb964289amr85747205f8f.51.1796296326356; 
 Thu, 03 Dec 2026 03:12:06 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:05 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 44/77] hw/intc/arm_gicv5: Implement IRS_VMT_BASER and
 IRS_VMT_STATUSR
Date: Thu,  3 Dec 2026 11:10:45 +0000
Message-ID: <20261203111118.1380524-45-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the GICv5 IRS_VMT_BASER register, which holds the base
address of the VM table.  This is very similar to the IRS_IST_BASER
register: it is 64 bits wide but can be accessed as two 32 bit
pieces, it has a valid bit which the guest sets to make the table
valid, and there is an associated IRS_VMT_STATUSR register which has
an IDLE bit which the guest can read to find out when the write to
VALID has completed.

Implement IRS_VMT_BASER and IRS_VMT_STATUSR, using the same pattern
we have for IRS_IST_BASER and IRS_IST_STATUSR.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |  1 +
 hw/intc/arm_gicv5.c                | 73 ++++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |  4 ++
 hw/intc/trace-events               |  2 +
 4 files changed, 80 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index 7b24cad211b..f134602d66e 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -89,6 +89,7 @@ struct GICv5Common {
     uint32_t irs_cr0[NUM_GICV5_DOMAINS];
     uint32_t irs_cr1[NUM_GICV5_DOMAINS];
     uint32_t irs_pe_selr[NUM_GICV5_DOMAINS];
+    uint64_t irs_vmt_baser[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 588616bd40c..c697e6300b9 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1159,6 +1159,36 @@ static void irs_ist_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     }
 }
 
+static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+
+    if (!gicv5_domain_has_virt(cs, domain)) {
+        return;
+    }
+
+    if (FIELD_EX64(cs->irs_vmt_baser[domain], IRS_VMT_BASER, VALID)) {
+        /* If VALID is set, ADDR is RO and we can only update VALID */
+        bool valid = FIELD_EX64(value, IRS_VMT_BASER, VALID);
+
+        if (valid) {
+            /* Ignore 1->1 transition */
+            return;
+        }
+        cs->irs_vmt_baser[domain] = FIELD_DP64(cs->irs_vmt_baser[domain],
+                                               IRS_VMT_BASER, VALID, valid);
+        trace_gicv5_vmt_invalid(domain_name[domain]);
+        return;
+    }
+
+    cs->irs_vmt_baser[domain] = value;
+
+    if (FIELD_EX64(cs->irs_vmt_baser[domain], IRS_VMT_BASER, VALID)) {
+        trace_gicv5_vmt_valid(domain_name[domain],
+                              cs->irs_vmt_baser[domain] & R_IRS_VMT_BASER_ADDR_MASK);
+    }
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -1264,6 +1294,31 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_IST_CFGR:
         *data = cs->irs_ist_cfgr[domain];
         return true;
+    case A_IRS_VMT_BASER:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_vmt_baser[domain], 0, 32);
+        } else {
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VMT_BASER + 4:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(cs->irs_vmt_baser[domain], 32, 32);
+        } else {
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VMT_STATUSR:
+        /*
+         * QEMU writes to IRS_VMT_BASER and IRS_VMAP_* take effect
+         * instantaneously, so the guest can never see the IDLE bit as 0.
+         */
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = R_IRS_VMT_STATUSR_IDLE_MASK;
+        } else {
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -1366,6 +1421,14 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_MAP_L2_ISTR:
         irs_map_l2_istr_write(s, domain, data);
         return true;
+    case A_IRS_VMT_BASER:
+        irs_vmt_baser_write(s, domain,
+                            deposit64(cs->irs_vmt_baser[domain], 0, 32, data));
+        return true;
+    case A_IRS_VMT_BASER + 4:
+        irs_vmt_baser_write(s, domain,
+                            deposit64(cs->irs_vmt_baser[domain], 32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -1450,6 +1513,13 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_IST_BASER:
         *data = cs->irs_ist_baser[domain];
         return true;
+    case A_IRS_VMT_BASER:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = cs->irs_vmt_baser[domain];
+        } else {
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -1462,6 +1532,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_IST_BASER:
         irs_ist_baser_write(s, domain, data);
         return true;
+    case A_IRS_VMT_BASER:
+        irs_vmt_baser_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index 17fd67b5ccd..89669493b83 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -104,6 +104,10 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
          */
         cs->irs_spi_selr[i] = cs->spi_base + cs->spi_irs_range;
     }
+
+    if (cs->has_virt) {
+        memset(cs->irs_vmt_baser, 0, sizeof(cs->irs_vmt_baser));
+    }
 }
 
 static void gicv5_common_init(Object *obj)
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 2016842450b..fd832455a77 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -246,6 +246,8 @@ gicv5_deactivate(const char *domain, const char *type, bool virtual, uint32_t id
 gicv5_spi_state(uint32_t spi_id, bool level, bool pending, bool active) "GICv5 IRS SPI ID %u now level %d pending %d active %d"
 gicv5_irs_recalc_hppi_fail(const char *domain, uint32_t iaffid, const char *reason) "GICv5 IRS %s IAFFID %u: no HPPI: %s"
 gicv5_irs_recalc_hppi(const char *domain, uint32_t iaffid, uint32_t id, uint8_t prio) "GICv5 IRS %s IAFFID %u: new HPPI ID 0x%x prio %u"
+gicv5_vmt_valid(const char *domain, uint64_t base) "GICv5 IRS %s VM table now valid: base 0x%" PRIx64
+gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


