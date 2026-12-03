Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23399606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uYZx2C3a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mO-0004uN-B6; Thu, 03 Dec 2026 06:15:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jg-00049U-Ew
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jV-00012g-3V
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:22 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso10996774f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296331; x=1796901131; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M61VjPm1wSZOZW72P98ZWJq9ghSW/sEllj0oGzdkFE8=;
 b=uYZx2C3az6qe/+iyQwPOsrDtKSGA5Ds+iaTe1Q7yOntNGeGCTD6ro3zm+y1UYI2How
 FP8q+WGHkv6v9rUNubPPZ6P5w0xSt91ddHLWpSWHz+JFq0OzhhIXz+9ERG/YfRKs/nhD
 u8qzWAf9oRvYjcdCVPgJceCul3T2lBDSlz0wH8/qN3vwgercr49UsA/uKCvwN1Q8HodW
 AThoLeXGe0iF2EEpnENBN+hDp2UFr6WS2xguu01fbqVJBJSAe5CPbZ4181UlfpvXLWwH
 wjwaad9DIA7nMnp858kyXsWwAGr73v+aSXuh7WT4ZP+AT8S42J9w5p3j6Cv4RLkB/MJY
 UxYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296331; x=1796901131;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M61VjPm1wSZOZW72P98ZWJq9ghSW/sEllj0oGzdkFE8=;
 b=BUEbXEu5S8rToGmJ4w6ZhPF0kxdViifTwhOv0yzNeRXeI5wtLhl+CWWDD96ZR5a0AA
 /i6QYiKvMeULYjs4mYqPUDLvRdTfw30iiw87U9msSP0mYYbPvXBTIJVGUapj419CFoY0
 +T1jkBiYj5CIiV3+FeqrFXMR66v26EVvdw6qF9hpCrZ1ELc/fNExkVgG7zuhGNnM9r+k
 DEyw1n8gN2AJ0syLDHekOTGULgKzvWkVpc7kZ6IWEKzP0/Zs63uT1qjl7rJStIrlztRs
 JrWdEuG3T/Gin9OCEf1Is+n4YwLzbksdIbK0G1pOACrfpBBor/px+al5nJtLX7jlYnEY
 rEdg==
X-Forwarded-Encrypted: i=1;
 AL+hErE+KQmlYMX25mGZ4K0inashhtwRJwuQahxtZalKlF/xGoy348ycyrkn9h4EeK04fRX9ufbKjRQ+3JI0@nongnu.org
X-Gm-Message-State: APuU4Z+q0X1o73HqfW1dyLhVgWqpUta1BNw6NGbWnjTqetfA4Z1RC5Bw
 sBAyiyLi8zzG5rjcWndgczedPc4L16aCd/TmXJ7RVmnuwyq2UGapXK5YcVAaC8pWA/AJ5qousOJ
 boCzp
X-Gm-Gg: AZFdTZdZJmOfUceF+rXVvVBWhSDvG13/fjzkT8mE9SfhcRw7f3Jui357xEa8aVaCXMp
 Jm15rYvVg4a4WhCeFnV7VNdGbSpWrAGuPrY1TsIAPMst/fvHwrm1NlFnpX0rRDeOiz3/hc0dKI6
 l4bNlzIoPiNmEFFXTYDxk0IC28RPskWibOufjlQnc3waxNap24Litq0cRWxkKRn5lQ5QVsjhEhh
 lVs8I7U2ir9V4HQY/spSJTBki2ni0wV4VRK+VgMYtIgQajogXYzCRXg62X21nsVBUX7UN28tLRT
 6wagg6WV5vRdgaoRc6YvZIn4aDs2zdpkq1c641it68XCqrUHO/ffzKGsVgyhwx+TsHm6OHQzzNi
 JgFM0dHYY+pOlberHI4pGMfX0Z8Z8iaOXaHnfotjqqvBue53qLqxo5cIXUFj2/cirVlDZFcJJVr
 OZS4WqKFtGmPpZFmOT6h/VLAniwhg/NFapp8yT41ziC48T+EM/JUsTz/3YiUAvAjdEY1QRFXTHk
 6nh5O9iyBWq6CJc10RQQGSkC6DjCqUsPVtxUqhEUXG//RWgXugwprz8KcCFVzFdGt0SG/lWRAGP
 VjjisIBvmPR31ZsMSwX3k4hfVuKOt9Zn7b6eWLf4V8Kf8EGyd5s2q9/L3VTVkPmPckK2zHaQl8J
 yKVwO+Tlkc8N7XhQrDgQnsSc/xwaIXe459g==
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bb887c994cmr800799815e9.2.1796296331040; 
 Thu, 03 Dec 2026 03:12:11 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:10 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 49/77] hw/intc/arm_gicv5: Cache info about valid VMs in a
 hashtable
Date: Thu,  3 Dec 2026 11:10:50 +0000
Message-ID: <20261203111118.1380524-50-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x431.google.com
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

The VM table in guest memory contains information about each VM the
guest has set up.  In particular, it has information about other data
structures such as the VM's LPI and SPI tables and their
configuration.  We don't want to have to read this from guest memory
and extract the fields every time we use it.

Add a hash table to GICv5VMTConfig: the keys are VM IDs, and
the values are structs with the extracted and sanitized information
from the L2 VMTE.

In this commit we populate the hash table entry when the guest makes
a VM valid via a write ta IRS_VMAP_VMR.  It is also permitted for the
guest to pass us an L1 or L2 VM table where some entries are
pre-marked as valid; we will handle creating the hash table entries
for that case in the following commit.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5.h      |   2 +
 include/hw/intc/arm_gicv5_regs.h |   3 +
 hw/intc/arm_gicv5.c              | 216 ++++++++++++++++++++++++++++++-
 hw/intc/trace-events             |   1 +
 4 files changed, 216 insertions(+), 6 deletions(-)

diff --git a/include/hw/intc/arm_gicv5.h b/include/hw/intc/arm_gicv5.h
index 785c7112fd9..28417317376 100644
--- a/include/hw/intc/arm_gicv5.h
+++ b/include/hw/intc/arm_gicv5.h
@@ -36,6 +36,8 @@ typedef struct GICv5VMTConfig {
     uint8_t vm_id_bits; /* number of VM ID bits for the domain */
     bool structure; /* true if using 2-level table */
     bool valid; /* true if this table is valid and usable */
+    /* This caches information about valid VMs */
+    GHashTable *vm_cache;
 } GICv5VMTConfig;
 
 /*
diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
index 764117d5d1b..a2bd6e4fe17 100644
--- a/include/hw/intc/arm_gicv5_regs.h
+++ b/include/hw/intc/arm_gicv5_regs.h
@@ -294,6 +294,9 @@ FIELD(L2_VMTE_3, SPI_ISTSZ, 56, 2)
 FIELD(L2_VMTE_3, SPI_IST_STRUCTURE, 58, 1)
 FIELD(L2_VMTE_3, SPI_ID_BITS, 59, 5)
 
+/* Size of L2 VMTE in 64-bit words */
+#define L2_VMTE_WORDS 4
+
 /*
  * L2 VMTEs are always 32 bytes, and the L2 table is always 4KB,
  * so the lower 7 bits in a VM ID index the L2 table.
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index db814e12cae..1120026851a 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -23,6 +23,20 @@
 
 OBJECT_DEFINE_TYPE(GICv5, gicv5, ARM_GICV5, ARM_GICV5_COMMON)
 
+/* In the GICv5VMTConfig::vm_cache this is how we store VMTE info */
+typedef struct VMTE {
+    GICv5ISTConfig lpi_ist;
+    GICv5ISTConfig spi_ist;
+    /* Address of the in-memory L2_VMTE for this VMTE */
+    hwaddr vmte_addr;
+    hwaddr vpet_addr;
+    uint32_t vmid;
+    uint8_t vpe_id_bits;
+    GICv5Domain domain;
+    /* We don't cache the VMD_ADDR as we don't use VMDs */
+    /* We don't cache VALID: the existence of this struct implies VALID=1 */
+} VMTE;
+
 static const char *domain_name[] = {
     [GICV5_ID_S] = "Secure",
     [GICV5_ID_NS] = "NonSecure",
@@ -75,6 +89,22 @@ static uint32_t gicv5_idreg(int regoffset)
     return gic_ids[regoffset];
 }
 
+/* GDestroyNotify function for VMTE struct */
+static void VMTE_free(void *data)
+{
+    VMTE *vmte = data;
+
+    /* Destroy (without writing back to guest memory) the ISTConfigs */
+    if (vmte->lpi_ist.lpi_cache) {
+        g_hash_table_destroy(vmte->lpi_ist.lpi_cache);
+    }
+    if (vmte->spi_ist.lpi_cache) {
+        g_hash_table_destroy(vmte->spi_ist.lpi_cache);
+    }
+
+    g_free(vmte);
+}
+
 static bool gicv5_domain_has_virt(GICv5Common *cs, GICv5Domain domain)
 {
     /*
@@ -1110,6 +1140,117 @@ bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
     return true;
 }
 
+static bool read_first_vmte_word(GICv5Common *cs, GICv5VMTConfig *cfg,
+                                 hwaddr l2_addr,
+                                 uint64_t l2_vmte[L2_VMTE_WORDS])
+{
+    /* Read the first word of the L2 VMTE, returning false on failure */
+    MemTxResult res;
+
+    l2_vmte[0] = address_space_ldq_le(&cs->dma_as, l2_addr,
+                                      cfg->txattrs, &res);
+    return res == MEMTX_OK;
+}
+
+static bool read_other_vmte_words(GICv5Common *cs, GICv5VMTConfig *cfg,
+                                  hwaddr l2_addr,
+                                  uint64_t l2_vmte[L2_VMTE_WORDS])
+{
+    /*
+     * Read L2 VMTE words 1..3, returning false on failure.
+     * @l2_addr is the address of the start of the VMTE.
+     */
+    for (int i = 1; i < L2_VMTE_WORDS; i++) {
+        MemTxResult res;
+
+        l2_vmte[i] = address_space_ldq_le(&cs->dma_as,
+                                          l2_addr + i * sizeof(uint64_t),
+                                          cfg->txattrs, &res);
+        if (res != MEMTX_OK) {
+            return false;
+        }
+    }
+    return true;
+}
+
+static void initialize_vlpi_ist_config(GICv5Common *cs, GICv5Domain domain,
+                                       VMTE *vmte, uint64_t *l2_vmte)
+{
+    hwaddr base = l2_vmte[2] & R_L2_VMTE_2_LPI_IST_ADDR_MASK;
+    uint8_t l2sz = FIELD_EX64(l2_vmte[2], L2_VMTE_2, LPI_IST_L2SZ);
+    uint8_t istsz = FIELD_EX64(l2_vmte[2], L2_VMTE_2, LPI_ISTSZ);
+    uint8_t id_bits = FIELD_EX64(l2_vmte[2], L2_VMTE_2, LPI_ID_BITS);
+    bool structure = FIELD_EX64(l2_vmte[2], L2_VMTE_2, LPI_IST_STRUCTURE);
+
+    id_bits = MIN(MAX(id_bits, QEMU_GICV5_MIN_LPI_ID_BITS), QEMU_GICV5_ID_BITS);
+
+    initialize_ist_config(cs, domain, &vmte->lpi_ist, base,
+                          id_bits, istsz, l2sz, structure);
+}
+
+static void initialize_vspi_ist_config(GICv5Common *cs, GICv5Domain domain,
+                                       VMTE *vmte, uint64_t *l2_vmte)
+{
+    hwaddr base = l2_vmte[3] & R_L2_VMTE_3_SPI_IST_ADDR_MASK;
+    uint8_t l2sz = FIELD_EX64(l2_vmte[3], L2_VMTE_3, SPI_IST_L2SZ);
+    uint8_t istsz = FIELD_EX64(l2_vmte[3], L2_VMTE_3, SPI_ISTSZ);
+    uint8_t id_bits = FIELD_EX64(l2_vmte[3], L2_VMTE_3, SPI_ID_BITS);
+    bool structure = FIELD_EX64(l2_vmte[3], L2_VMTE_3, SPI_IST_STRUCTURE);
+
+    /*
+     * Note that QEMU_GICV5_MIN_LPI_ID_BITS applies to physical
+     * LPIs and virtual LPIs but not to vSPIs.
+     */
+    id_bits = MIN(id_bits, QEMU_GICV5_ID_BITS);
+
+    initialize_ist_config(cs, domain, &vmte->spi_ist, base,
+                          id_bits, istsz, l2sz, structure);
+}
+
+static void cache_vmte(GICv5Common *cs, GICv5Domain domain,
+                       GICv5VMTConfig *cfg,
+                       uint32_t vmid, uint64_t *l2_vmte, hwaddr l2_addr)
+{
+    /*
+     * Add a VMTE struct for an L2 VMTE to the VM cache for @cfg.
+     * @l2_addr should be the address of the L2 VMTE in guest memory.
+     * @l2_vmte is the contents of that VMTE. The caller guarantees
+     * that the VALID bit is set both in @l2_vmte and in memory.
+     */
+    VMTE *vmte = g_new0(VMTE, 1);
+
+    vmte->vmte_addr = l2_addr;
+    vmte->vmid = vmid;
+    vmte->domain = domain;
+
+    vmte->vpet_addr = l2_vmte[1] & R_L2_VMTE_1_VPET_ADDR_MASK;
+    vmte->vpe_id_bits = MIN(FIELD_EX64(l2_vmte[1], L2_VMTE_1, VPE_ID_BITS),
+                            QEMU_GICV5_VPE_ID_BITS);
+    /*
+     * Enforce alignment of the VPE table to its size:
+     * it has 2^vpe_id_bits entries of 2^3 == 8 bytes each
+     */
+    vmte->vpet_addr &= ~MAKE_64BIT_MASK(0, vmte->vpe_id_bits + 3);
+
+    /*
+     * If the VALID bits are set for the LPI and SPI ISTs, we can read
+     * the address and config fields now to set up the GICv5ISTConfig.
+     * Otherwise, the guest can make them valid later via IRS_VMAP_VISTR,
+     * and we must not read the address/config fields yet.
+     */
+    if (FIELD_EX64(l2_vmte[2], L2_VMTE_2, LPI_IST_VALID)) {
+        initialize_vlpi_ist_config(cs, domain, vmte, l2_vmte);
+    }
+
+    if (FIELD_EX64(l2_vmte[3], L2_VMTE_3, SPI_IST_VALID)) {
+        initialize_vspi_ist_config(cs, domain, vmte, l2_vmte);
+    }
+
+    g_hash_table_insert(cfg->vm_cache, GINT_TO_POINTER(vmid), vmte);
+
+    trace_gicv5_cache_vmte(domain_name[domain], vmid);
+}
+
 /* Data we need to pass through to irs_clean_lpi_cache_entry() */
 typedef struct CleanLPICacheUserData {
     GICv5Common *cs;
@@ -1191,6 +1332,40 @@ static void irs_ist_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     }
 }
 
+typedef struct CleanVMCacheUserData {
+    GICv5Common *cs;
+    GICv5VMTConfig *cfg;
+} CleanVMCacheUserData;
+
+static gboolean irs_clean_vm_cache_entry(gpointer key, gpointer value,
+                                         gpointer user_data)
+{
+    /*
+     * Drop this entry from the VM cache, including cleaning up its
+     * LPI and SPI caches.
+     */
+    CleanVMCacheUserData *ud = user_data;
+    VMTE *vmte = (VMTE *)value;
+
+    irs_clean_lpi_cache(ud->cs, &vmte->lpi_ist);
+    irs_clean_lpi_cache(ud->cs, &vmte->spi_ist);
+    return true;
+}
+
+static void irs_clean_vm_cache(GICv5Common *cs, GICv5VMTConfig *cfg)
+{
+    /*
+     * Drop the VM table cache. We don't need to write anything back
+     * to guest memory for the VM table entries themselves, but we
+     * need to clean the LPI/SPI cache, which might do writeback.
+     */
+    CleanVMCacheUserData ud;
+
+    ud.cs = cs;
+    ud.cfg = cfg;
+    g_hash_table_foreach_remove(cfg->vm_cache, irs_clean_vm_cache_entry, &ud);
+}
+
 static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 {
     GICv5Common *cs = ARM_GICV5_COMMON(s);
@@ -1207,6 +1382,7 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
             /* Ignore 1->1 transition */
             return;
         }
+        irs_clean_vm_cache(cs, &s->vmt_config[domain]);
         cs->irs_vmt_baser[domain] = FIELD_DP64(cs->irs_vmt_baser[domain],
                                                IRS_VMT_BASER, VALID, valid);
         s->vmt_config[domain].valid = false;
@@ -1267,6 +1443,16 @@ static void irs_vmt_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
             cfg->base &= ~MAKE_64BIT_MASK(0, tableszbits);
         }
 
+        if (!cfg->vm_cache) {
+            /*
+             * Keys are GINT_TO_POINTER(intid), so we want the g_direct_hash
+             * and g_direct_equal hash and equality functions. We don't
+             * want to free the keys, but we do want to free the values
+             * (which are VMTE*).
+             */
+            cfg->vm_cache = g_hash_table_new_full(NULL, NULL, NULL, VMTE_free);
+        }
+
         cfg->valid = true;
 
         trace_gicv5_vmt_valid(domain_name[domain], cfg->base,
@@ -1345,7 +1531,7 @@ static void irs_vmap_vmr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     bool m = FIELD_EX64(value,  IRS_VMAP_VMR, M);
     bool u = FIELD_EX64(value,  IRS_VMAP_VMR, U);
     hwaddr l1_addr, l2_addr;
-    uint64_t l1_vmte, l2_vmte_0;
+    uint64_t l1_vmte, l2_vmte[L2_VMTE_WORDS];
     MemTxResult res;
 
     if (!gicv5_domain_has_virt(cs, domain) || !cfg->valid) {
@@ -1374,16 +1560,25 @@ static void irs_vmap_vmr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 
     l2_addr = l1_vmte & R_L1_VMTE_L2_ADDR_MASK;
 
-    l2_vmte_0 = address_space_ldq_le(&cs->dma_as, l2_addr, cfg->txattrs, &res);
+    if (!read_first_vmte_word(cs, cfg, l2_addr, l2_vmte)) {
+        goto txfail;
+    }
+
+    l2_vmte[0] = FIELD_DP64(l2_vmte[0], L2_VMTE_0, VALID, !u);
+
+    address_space_stq_le(&cs->dma_as, l2_addr, l2_vmte[0], cfg->txattrs, &res);
     if (res != MEMTX_OK) {
         goto txfail;
     }
 
-    l2_vmte_0 = FIELD_DP64(l2_vmte_0, L2_VMTE_0, VALID, !u);
+    if (u) {
+        g_hash_table_remove(cfg->vm_cache, GINT_TO_POINTER(vmid));
+    } else {
+        if (!read_other_vmte_words(cs, cfg, l2_addr, l2_vmte)) {
+            goto txfail;
+        }
 
-    address_space_stq_le(&cs->dma_as, l2_addr, l2_vmte_0, cfg->txattrs, &res);
-    if (res != MEMTX_OK) {
-        goto txfail;
+        cache_vmte(cs, domain, cfg, vmid, l2_vmte, l2_addr);
     }
 
     return;
@@ -1998,6 +2193,10 @@ static void gicv5_reset_hold(Object *obj, ResetType type)
     /* IRS_VMT_BASER and IRS_VMT_CFGR reset to 0, clear cached info */
     for (int i = 0; i < NUM_GICV5_DOMAINS; i++) {
         s->vmt_config[i].valid = false;
+        /* Drop the VM cache entries without writeback */
+        if (s->vmt_config[i].vm_cache) {
+            g_hash_table_remove_all(s->vmt_config[i].vm_cache);
+        }
     }
 }
 
@@ -2120,6 +2319,11 @@ static void gicv5_finalize(Object *obj)
             g_hash_table_destroy(ht);
         }
 
+        ht = s->vmt_config[i].vm_cache;
+        if (ht) {
+            g_hash_table_destroy(ht);
+        }
+
         g_free(s->hppi[i]);
     }
 }
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 439739088d0..623953b8ddf 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -249,6 +249,7 @@ gicv5_irs_recalc_hppi(const char *domain, uint32_t iaffid, uint32_t id, uint8_t
 gicv5_vmt_valid(const char *domain, uint64_t base, uint8_t vm_id_bits, bool structure) "GICv5 IRS %s VM table now valid: base 0x%" PRIx64 " vm_id_bits %u 2-level %d"
 gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
 gicv5_vmap_l2_vmtr(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u now valid"
+gicv5_cache_vmte(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u valid and cached"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


