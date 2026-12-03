Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038D2606A6A5
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QI0Hm10T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4m4-0003E3-DA; Thu, 03 Dec 2026 06:14:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ji-00049w-Mh
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jZ-0001NX-GZ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:26 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so10788165f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296336; x=1796901136; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zGmFbAk4oNFHZoIp3yeKvaIaASXkaJU3Hwut5tsvVbI=;
 b=QI0Hm10T3sqdQZWnvC1tvfmibM0wH9B0mjC7kN6K/MvG4lLZZ48UeBbM3ooB3BgjYE
 GK+0bACQ9E5JWzZUSEYLnBT2LYzFUyt0gFIzhSE2sfxe/lAEf2Hqzzuqv9ibAChA3PzZ
 FCgYs9UyMt5EHVABX35N8QJG14XtiKSIEc/TOobqozMyAI7DlZRJh5MLtQEtd3BBk6E2
 mDTyjdffrqbtsoCdDGBdcN5U+JJvRZIBciCm7w7tbv1VMJk0pE9vW8xDrSFVcv0tfftk
 4lwms8AHf+ZZVy2dNv1vMJSO7A8U6+isfoa8T2yKaC240GIWQkwWV9CK3FtYtR9C1YOl
 N9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296336; x=1796901136;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zGmFbAk4oNFHZoIp3yeKvaIaASXkaJU3Hwut5tsvVbI=;
 b=uR5zLtnLbjbvBNSacJi7U66T861aAUeoeEdP72w8fu+fgzmsrv1iHPq0W1PLUkLQUT
 gJwfiIv0j8f92PwfOBwgtd9gebH59lj0IPqW4JQrRONH8FNSf9DGwzjLN/g7smybRInq
 z3MeeioH5XvlJrXaEHX3wUNituqGQrUKUafkHRd7FcX6ONAfs4KlWZa7Ev+u4blDoPhq
 R1kByCiZazDREgO9K3C5UzCximvhdyzRRHv8QJNafQxPbY8gtaOzf92TFIMb/HX6IGp5
 b7GgeZmoM9NQETOgzA9he7QYx4jrJifb0G3mBUICz8jY8zxVJfaq5ab3Xsuod52SDSgO
 djjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFnuvsndCtjioqu1HST1bdZRGSowX/K1EZBbY4GHL4ybkT7ICoagKhzED2+BGP0uJQIr0/MqkXJxOLI@nongnu.org
X-Gm-Message-State: APuU4Z9y3DbiJ3kVi+G6pc3K7XHzON9Rpr0jh934DNuqmUWixQO3oDsV
 RQB+1MGxhwAjwy9Y6aiUwPlROcBFQ22D4HwZKXuNNhNqkyOQRNLPOcDTu8DdCdp9pWQ=
X-Gm-Gg: AZFdTZcvt5AJ/WQwNJvtkXjRUYPLV7O9RFRhqhZifXA3K4LtBDOcgglB3CkQWv/aFJO
 JtHezhluQ5PoeZcHz4xRHNsIDJRjOAFp77QjPrTbs/9UroWxxLf/yJeCWgy0VbqBdOHe4/Xfqph
 FeAXGEb1OOgYJRgZMrCkcn3ZkKfOzLuzWnd4IjlffwpiEIiqyYYOPzCl7UqjKAgBkPmHugVrNwV
 tf9HJY8hgiwFnUXCaPv0tsSLer82lNffp2uBvFssOGLQ1/3ukZPqBUQ18LwyqStxQjSrEW+6Bmd
 lWEMhD//tlTnLELK9bZ2KTX6GMBbBqnbgh5iJAM9nZYU7Tj1/TsJJ92wDSQrErer2moFTTw9MBT
 GmxXA5Rq/eE+VvoYj7BDMKABnZX7sx7w9d8xd1aU4H6ipoR9yK3rTrCASIF/kUF9T4CbMFRBUBH
 ExpAdEhQku+J++fIYlA9TQGFoMOLK3JedSaXSgcLt9l2XFVicupvLHE0oTp2z6jR3bUFfJaOOtm
 LEAm37uzKyKOYxM3fAZ6ZG5++1I4ozGMurD8YRakvpSPDXh4BdfFhtYsWJTsJv+aKhUrDq8j890
 /2EtSJx8N4Fzc/QiZI/WytIGlE8pBjqXxVRgJxhjc1rM8NdflyCHInvPYr7ZD7xuq/F0pzrq7D/
 7ojD7NZ/jhYqjRRBofi39kYHB+G64D8or/w==
X-Received: by 2002:a05:6000:2401:b0:4b4:2ce4:6dc4 with SMTP id
 ffacd0b85a97d-4b42ce46e8amr67289765f8f.48.1796296335857; 
 Thu, 03 Dec 2026 03:12:15 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:15 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 54/77] hw/intc/arm_gicv5: Cache VPE table information
Date: Thu,  3 Dec 2026 11:10:55 +0000
Message-ID: <20261203111118.1380524-55-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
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

Each VM has a VPE table which is a single linear table with an entry
for each possible vCPU in the VM.  Each VPE has a 'valid' bit and a
pointer to a VPE descriptor which has IMPDEF contents.  When the VM
is made valid, the table can contain a mix of already-valid and
not-yet-valid VPEs.

Cache this information.  Since the GICv5 architecture requires a
simple linear table here, we can assume that the guest is unlikely to
populate it sparsely, so we use a simple array rather than a
hashtable.

We will gradually expand the information we put into our VPE struct,
but for now we just have a boolean tracking whether the VPE is valid
or not, the guest address of the VPED, and a back-pointer to the
VMTE.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_regs.h |  3 ++
 hw/intc/arm_gicv5.c              | 62 ++++++++++++++++++++++++++++++--
 hw/intc/trace-events             |  1 +
 3 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
index a08aff61a20..d67aef3c118 100644
--- a/include/hw/intc/arm_gicv5_regs.h
+++ b/include/hw/intc/arm_gicv5_regs.h
@@ -306,6 +306,9 @@ FIELD(L2_VMTE_3, SPI_ID_BITS, 59, 5)
 #define VMT_L2_IDX_BITS 7
 #define VMT_L2_TABLE_SIZE 4096
 
+FIELD(VPETE, VALID, 0, 1)
+FIELD(VPETE, VPED_ADDR, 3, 53)
+
 /*
  * Format used for gicv5_request_config() return value, which matches
  * the ICC_ICSR_EL1 bit layout.
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index c25d4a8b542..b813c5cb71a 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -23,10 +23,20 @@
 
 OBJECT_DEFINE_TYPE(GICv5, gicv5, ARM_GICV5, ARM_GICV5_COMMON)
 
+typedef struct VMTE VMTE;
+
+/* Cached per-VPE information, from VPE and VPE descriptor */
+typedef struct VPE {
+    VMTE *vmte;
+    hwaddr vped_addr;
+    bool valid;
+} VPE;
+
 /* In the GICv5VMTConfig::vm_cache this is how we store VMTE info */
-typedef struct VMTE {
+struct VMTE {
     GICv5ISTConfig lpi_ist;
     GICv5ISTConfig spi_ist;
+    VPE *vpet;
     /* Address of the in-memory L2_VMTE for this VMTE */
     hwaddr vmte_addr;
     hwaddr vpet_addr;
@@ -35,7 +45,7 @@ typedef struct VMTE {
     GICv5Domain domain;
     /* We don't cache the VMD_ADDR as we don't use VMDs */
     /* We don't cache VALID: the existence of this struct implies VALID=1 */
-} VMTE;
+};
 
 static const char *domain_name[] = {
     [GICV5_ID_S] = "Secure",
@@ -102,6 +112,8 @@ static void VMTE_free(void *data)
         g_hash_table_destroy(vmte->spi_ist.lpi_cache);
     }
 
+    g_free(vmte->vpet);
+
     g_free(vmte);
 }
 
@@ -1213,6 +1225,51 @@ static void initialize_vspi_ist_config(GICv5Common *cs, GICv5Domain domain,
                           id_bits, istsz, l2sz, structure);
 }
 
+static void init_vpe_from_vpete(VPE *vpe, VMTE *vmte, uint64_t vpete)
+{
+    /* Given the value of the in-memory VPETE, set up one VPE struct */
+    vpe->vmte = vmte;
+    vpe->valid = FIELD_EX64(vpete, VPETE, VALID);
+    if (vpe->valid) {
+        vpe->vped_addr = vpete & R_VPETE_VPED_ADDR_MASK;
+        vpe->vped_addr &= ~MAKE_64BIT_MASK(0, QEMU_GICV5_VPED_SZ);
+    }
+}
+
+static void initialize_vpet(GICv5Common *cs, GICv5Domain domain,
+                            GICv5VMTConfig *cfg, VMTE *vmte)
+{
+    /*
+     * Allocate our cached VPE table, and populate it from guest memory.
+     * Note that (per R_DLKTX) the VPE descriptor is supposed to be all
+     * zeroes at this point, and behaviour is UNPREDICTABLE if it is not,
+     * so we do not need to read the descriptor here. In any case QEMU
+     * doesn't use the VPE descriptors.
+     */
+    int num_vpes = 1 << vmte->vpe_id_bits;
+    hwaddr vpete_addr = vmte->vpet_addr;
+
+    vmte->vpet = g_new0(VPE, num_vpes);
+
+    for (int i = 0; i < num_vpes; i++, vpete_addr += 8) {
+        MemTxResult res;
+        uint64_t vpete;
+
+        vpete = address_space_ldq_le(&cs->dma_as, vpete_addr,
+                                     cfg->txattrs, &res);
+        if (res != MEMTX_OK) {
+            qemu_log_mask(LOG_GUEST_ERROR, "VPET lookup failed for VPE 0x%x"
+                          " at physical address 0x" HWADDR_FMT_plx "\n",
+                          i, vpete_addr);
+            return;
+        }
+
+        init_vpe_from_vpete(&vmte->vpet[i], vmte, vpete);
+        trace_gicv5_initialize_vpet(domain_name[vmte->domain], vmte->vmid,
+                                    i, vmte->vpet[i].valid);
+    }
+}
+
 static void cache_vmte(GICv5Common *cs, GICv5Domain domain,
                        GICv5VMTConfig *cfg,
                        uint32_t vmid, uint64_t *l2_vmte, hwaddr l2_addr)
@@ -1237,6 +1294,7 @@ static void cache_vmte(GICv5Common *cs, GICv5Domain domain,
      * it has 2^vpe_id_bits entries of 2^3 == 8 bytes each
      */
     vmte->vpet_addr &= ~MAKE_64BIT_MASK(0, vmte->vpe_id_bits + 3);
+    initialize_vpet(cs, domain, cfg, vmte);
 
     /*
      * If the VALID bits are set for the LPI and SPI ISTs, we can read
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index e8b4a5108e5..b08e5614370 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -251,6 +251,7 @@ gicv5_vmt_invalid(const char *domain) "GICv5 IRS %s VM table no longer valid"
 gicv5_vmap_l2_vmtr(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u now valid"
 gicv5_cache_vmte(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u valid and cached"
 gicv5_irs_vmap_vistr_write(const char *domain, uint32_t vmid, const char *type, const char *what) "GICv5 IRS %s VM ID %u %s IST now %s"
+gicv5_initialize_vpet(const char *domain, uint32_t vmid, uint32_t vpeid, bool valid) "GICv5 IRS %s VM ID %u VPE %u starts as valid %d"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


