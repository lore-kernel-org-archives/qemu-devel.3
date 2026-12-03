Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC9160A2621
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yauSrPSp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kh-0007Vz-5w; Thu, 03 Dec 2026 06:13:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jc-00045D-B7
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:27 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jU-00010i-61
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:19 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so13518855f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296330; x=1796901130; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7gHnBkdzPxMnhEnM3bxndDQ/nYNOZcyzeLwcBwP2Gko=;
 b=yauSrPSp6uA2a3RQb9G+yk1LQn4X+Lm1OCEQupl7YH9m+ZRigNfpQl35sSNTKajmr5
 m2Okc6nS8uyGvNl5yfCwPycVup7LZ03oVtfhz/zQLhW2PmBeOXYxlDNvMh/FX7ZClHHd
 tEzkA0CAy9kqIN5WrzisWkbuNfhRd8D6aJtil3rsaM8N1/Apht09PlwPkwx156Aj9gDD
 u6KwhnIFn0pY5VA1gQonlix3zAdDgYu/Beh1PYxZz+jXysLYDLHI+oURspVNEhpqTtrz
 kere7t1UcrzpdtjMfgU3CnDlL3O+/usiaY85xt3IUa+OtMpYTrWhBQ21S93W4ZxJ78c/
 /3zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296330; x=1796901130;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7gHnBkdzPxMnhEnM3bxndDQ/nYNOZcyzeLwcBwP2Gko=;
 b=KZc2ajIcudd5Ksgv3A2sCnH05r/7nZI8jey6W70hD+/fSlmtBWjWO+/mzMkZTqPqTX
 gYT+4E5WUBXaUhx9Li90iq/rq9WVCklaZGpNyNE3g9qxIbstBY1pwVSH8IqgwXwAmIx1
 a5NuZKvxK2mOPj6aN88NM77uujCkN26srUI1iyYN1iS5Y5RXnmlJnsoHpTDqAmcH8GL7
 mGMUl/RScS0yoV+wbxr5pn6Eme9JrFhNimtzlaZ4pWVDbsA22/FkzUpqHzyL0eo7khUG
 X7nlQ8sQVMcuYFcXu7xta3GDBbkOIeaCNg7J4k5vbb9tvusHzsR1IjwEx0bP5JwGMk5T
 OEGg==
X-Forwarded-Encrypted: i=1;
 AL+hErFpkXPJoAeN1rtKGdu5qSimUcUpRoHuviNayYaepq+e4iEoyKVMh7KqxzWTob/RomAyjblauEV+CYov@nongnu.org
X-Gm-Message-State: APuU4Z8lhDiT2tFUrqAWEdMMfQyyfdXy3A9UfzNribdb+mRKQzD07dVz
 spgOVhpI/f1tO9G+SeR7pIMc6eLp3GkRvPSP7yu6T6nkaWNv5/sZSJHCuIizc60/PBEHGMILbnT
 6Wefe
X-Gm-Gg: AZFdTZeYh6ip/aDMo2wRH53pcUgkSGc7ceqoN5OtHwdDgRDwUznoQ7d8BqbaVM75qia
 mtHOmmyjVPcK3OLOYnGgg4GVvDdlR7vBOy+b5foks5g/F7cassqH8NbYmTyFgOHP/tWj3lfWir2
 EdycwW49uSZj5ggZB+kHok4ynpbpvl1VD8BskM9Tx1gFLg4LSkrQcVxcEzFsabiBhWmzxStyv+o
 SNiCmSEzcq438kiq7inn2mvMCKbghisX1ThDfSUejGpSKuFNdsNk6NmtmJUMeteklKFYeYuK6pp
 OWDsP5unj/e29/qL1Vhj0vt0+jigEK1rdMwOCRVolfqFijUBRTBrHitHuEV97XLZfOHf8hK7VP/
 JI1b9IfV0dC/5ouSwx6xMjxZ6mgLrxAi2YXn3JRGsb7It+LkZqbdQqCpSGFAYAHsqikIPaO5m6b
 s/Bfhxj9CpPiqyUOlnAL1yU81Z0XfXsfkYFz/8yYX4F4duyftpUNXDcVwG7pFhDU/wALLEr+Jr/
 ClPO4vSgsqb+HoRs4KYADKhuHAW18woUw1RFPX5yAT+VLNpXw1dtacsP1EEjj40H1f77Z585Zvv
 NKk8xp3w+EBAuRBs8JGuS2a5aeJPntY6Q+z3VBSGQRkDT38hMLZL8kWVq+sBYFYGfxlSoT2E19H
 R/TJo7hXKqLxc/zwO6yHDK8zTZJN195KJig==
X-Received: by 2002:a05:6000:41c3:b0:4cd:2310:d329 with SMTP id
 ffacd0b85a97d-4cd2310d9camr8278228f8f.11.1796296330155; 
 Thu, 03 Dec 2026 03:12:10 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:09 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 48/77] hw/intc/arm_gicv5: Factor out code to fill in a
 GICv5ISTConfig
Date: Thu,  3 Dec 2026 11:10:49 +0000
Message-ID: <20261203111118.1380524-49-peter.maydell@linaro.org>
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

irs_ist_baser_write() has code that fills in a GICv5ISTConfig based
on various register fields, including sanitizing uses of reserved
values, enforcing minimum and maximum values, and pre-calculating how
many bits index the L2 table.

We will want exactly the same logic for setting up GICv5ISTConfig
structs for a VM's LPI and SPI IST structures based on the fields in
the L2 VMTE.  Factor out the "fill in the GICv5ISTConfig" code to a
separate function that we can call.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 181 ++++++++++++++++++++++++--------------------
 1 file changed, 100 insertions(+), 81 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 410b7b45251..db814e12cae 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -970,6 +970,96 @@ void gicv5_deactivate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     irs_recalc_hppi(s, domain, iaffid);
 }
 
+static void initialize_ist_config(GICv5Common *cs, GICv5Domain domain,
+                                  GICv5ISTConfig *cfg,
+                                  hwaddr base,
+                                  uint8_t id_bits, uint8_t istsz, uint8_t l2sz,
+                                  bool structure)
+{
+    uint8_t istbits, l2bits, l2_idx_bits;
+    int tableszbits;
+
+    switch (istsz) {
+    case 0:
+    case 3: /* reserved: acts like the minimum required size */
+        istbits = 2;
+        break;
+    case 1:
+        istbits = 3;
+        break;
+    case 2:
+        istbits = 4;
+        break;
+    default:
+        g_assert_not_reached();
+    }
+    switch (l2sz) {
+    case 0:
+    case 3: /* reserved; CONSTRAINED UNPREDICTABLE */
+        l2bits = 12; /* 4K: 12 bits */
+        break;
+    case 1:
+        l2bits = 14; /* 16K: 14 bits */
+        break;
+    case 2:
+        l2bits = 16; /* 64K: 16 bits */
+        break;
+    default:
+        g_assert_not_reached();
+    }
+    /*
+     * Calculate how many bits of an ID index the L2 table
+     * (e.g. if we need 14 bits to index each byte in a 16K L2 table,
+     * but each entry is 4 bytes wide then we need 14 - 2 = 12 bits
+     * to index an entry in the table).
+     */
+    l2_idx_bits = l2bits - istbits;
+    cfg->base = base;
+    cfg->txattrs = irs_txattrs(cs, domain);
+    cfg->id_bits = id_bits;
+    cfg->istsz = 1 << istbits;
+    cfg->l2_idx_bits = l2_idx_bits;
+    cfg->l2bits = l2bits;
+    cfg->structure = structure;
+
+    /*
+     * Bits [N:0] of the base addr are ignored, to enforce that in a
+     * 1-level IST it is aligned to the size of the ISTE array,
+     * and in a 2-level IST it is aligned to the size of the L1 table.
+     * The spec defines N in terms of the raw L2SZ, ISTSZ and LPI_ID_BITS
+     * fields, but we have already sanitized these to
+     *  istbits = ISTSZ + 2
+     *  l2bits = (L2SZ * 2) + 12
+     *  id_bits = LPI_ID_BITS
+     * We have also already enforced the "bottom 6 bits are 0" via
+     * the fixed field mask, so can skip the Max() operation.
+     * We want tableszbits == the number of bits to zero, which is N + 1.
+     */
+    if (cfg->structure) {
+        /*
+         * L1 table is indexed by the (id_bits - l2_idx_bits) bits in
+         * the ID, so has 2^(id_bits - l2_idx_bits) entries, and each
+         * entry is 8 bytes == 2^3.
+         */
+        tableszbits = id_bits - l2_idx_bits + 3;
+    } else {
+        /* table has 2^id_bits entries of 2^istbits size each */
+        tableszbits = id_bits + istbits;
+    }
+    cfg->base &= ~MAKE_64BIT_MASK(0, tableszbits);
+
+    if (!cfg->lpi_cache) {
+        /*
+         * Keys are GINT_TO_POINTER(intid), so we want the g_direct_hash
+         * and g_direct_equal hash and equality functions. Keys are
+         * GINT_TO_POINTER(L2_ISTE). We don't want the hash table to try
+         * to free either keys or values.
+         */
+        cfg->lpi_cache = g_hash_table_new(NULL, NULL);
+    }
+    cfg->valid = true;
+}
+
 static void irs_map_l2_istr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 {
     GICv5Common *cs = ARM_GICV5_COMMON(s);
@@ -1080,92 +1170,21 @@ static void irs_ist_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
          * sanitize the reserved values, and expand fields out into byte counts.
          */
         GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        uint8_t istbits, l2bits, l2_idx_bits;
-        int tableszbits;
+        hwaddr base = cs->irs_ist_baser[domain] & R_IRS_IST_BASER_ADDR_MASK;
         uint8_t id_bits = FIELD_EX64(cs->irs_ist_cfgr[domain],
                                      IRS_IST_CFGR, LPI_ID_BITS);
-        id_bits = MIN(MAX(id_bits, QEMU_GICV5_MIN_LPI_ID_BITS), QEMU_GICV5_ID_BITS);
-
-        switch (FIELD_EX64(cs->irs_ist_cfgr[domain], IRS_IST_CFGR, ISTSZ)) {
-        case 0:
-        case 3: /* reserved: acts like the minimum required size */
-            istbits = 2;
-            break;
-        case 1:
-            istbits = 3;
-            break;
-        case 2:
-            istbits = 4;
-            break;
-        default:
-            g_assert_not_reached();
-        }
-        switch (FIELD_EX64(cs->irs_ist_cfgr[domain], IRS_IST_CFGR, L2SZ)) {
-        case 0:
-        case 3: /* reserved; CONSTRAINED UNPREDICTABLE */
-            l2bits = 12; /* 4K: 12 bits */
-            break;
-        case 1:
-            l2bits = 14; /* 16K: 14 bits */
-            break;
-        case 2:
-            l2bits = 16; /* 64K: 16 bits */
-            break;
-        default:
-            g_assert_not_reached();
-        }
-        /*
-         * Calculate how many bits of an ID index the L2 table
-         * (e.g. if we need 14 bits to index each byte in a 16K L2 table,
-         * but each entry is 4 bytes wide then we need 14 - 2 = 12 bits
-         * to index an entry in the table).
-         */
-        l2_idx_bits = l2bits - istbits;
-        cfg->base = cs->irs_ist_baser[domain] & R_IRS_IST_BASER_ADDR_MASK;
-        cfg->txattrs = irs_txattrs(cs, domain),
-        cfg->id_bits = id_bits;
-        cfg->istsz = 1 << istbits;
-        cfg->l2_idx_bits = l2_idx_bits;
-        cfg->l2bits = l2bits;
-        cfg->structure = FIELD_EX64(cs->irs_ist_cfgr[domain],
+        uint8_t istsz = FIELD_EX64(cs->irs_ist_cfgr[domain],
+                                   IRS_IST_CFGR, ISTSZ);
+        uint8_t l2sz = FIELD_EX64(cs->irs_ist_cfgr[domain],
+                                  IRS_IST_CFGR, L2SZ);
+        bool structure = FIELD_EX64(cs->irs_ist_cfgr[domain],
                                     IRS_IST_CFGR, STRUCTURE);
 
-        /*
-         * Bits [N:0] of the base addr are ignored, to enforce that in a
-         * 1-level IST it is aligned to the size of the ISTE array,
-         * and in a 2-level IST it is aligned to the size of the L1 table.
-         * The spec defines N in terms of the raw L2SZ, ISTSZ and LPI_ID_BITS
-         * fields, but we have already sanitized these to
-         *  istbits = ISTSZ + 2
-         *  l2bits = (L2SZ * 2) + 12
-         *  id_bits = LPI_ID_BITS
-         * We have also already enforced the "bottom 6 bits are 0" via
-         * R_IRS_IST_BASER_ADDR_MASK, so can skip the Max() operation.
-         * We want tableszbits == the number of bits to zero, which is N + 1.
-         */
-        if (cfg->structure) {
-            /*
-             * L1 table is indexed by the (id_bits - l2_idx_bits) bits in
-             * the ID, so has 2^(id_bits - l2_idx_bits) entries, and each
-             * entry is 8 bytes == 2^3.
-             */
-            tableszbits = id_bits - l2_idx_bits + 3;
-        } else {
-            /* table has 2^id_bits entries of 2^istbits size each */
-            tableszbits = id_bits + istbits;
-        }
-        cfg->base &= ~MAKE_64BIT_MASK(0, tableszbits);
+        id_bits = MIN(MAX(id_bits, QEMU_GICV5_MIN_LPI_ID_BITS), QEMU_GICV5_ID_BITS);
+
+        initialize_ist_config(cs, domain, cfg, base, id_bits,
+                              istsz, l2sz, structure);
 
-        if (!cfg->lpi_cache) {
-            /*
-             * Keys are GINT_TO_POINTER(intid), so we want the g_direct_hash
-             * and g_direct_equal hash and equality functions. Keys are
-             * GINT_TO_POINTER(L2_ISTE). We don't want the hash table to try
-             * to free either keys or values.
-             */
-            cfg->lpi_cache = g_hash_table_new(NULL, NULL);
-        }
-        cfg->valid = true;
         trace_gicv5_ist_valid(domain_name[domain], cfg->base, cfg->id_bits,
                               cfg->l2_idx_bits, cfg->istsz, cfg->structure);
         irs_recalc_hppi_all_cpus(s, domain);
-- 
2.43.0


