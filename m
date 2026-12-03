Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DE0606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JfwUlFk4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4m9-0003Sh-0n; Thu, 03 Dec 2026 06:14:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jk-0004BM-K4
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:32 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jb-0001S5-Ul
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:28 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so117215015e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296337; x=1796901137; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ogOKb9MwqNmtt22zE+NicXYUQZvE1m18+tPoEbsHlWY=;
 b=JfwUlFk4nbsdQH+PUNRM4j2Rxr5l2AVqShGvuh2ArMvLBcyuHVcdcMf7+ogDbxEbU9
 2wTvpy4rqcSYZwXOye79WrLQaX/vJclUfDUbplY24XnN8bZjlB9MfZ7kIT5tvvttKrLz
 ilX/sAHqrdj2d/G8qYix4c1/BYf83hEVw6QCzcmGbndLqWM27o6MYAIarcpT70ghuBys
 RJLxfbbMfuS17D+c5GH2UQSkv3wp5WkmZVwU2MA1g33e2xBVRaU2BHKDHnCDnNFo678/
 m+0rW1kp6sPnn5sjt8u8t4OyNFvqtUtLICS1ydo2eNT1PvQYMOYU93bB8Mss0rH7Ulcx
 PAaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296337; x=1796901137;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ogOKb9MwqNmtt22zE+NicXYUQZvE1m18+tPoEbsHlWY=;
 b=CC9HXh6zZoK0dubw1nb9+u8yOeF1MpPvSYOEGDmFCMcg4o0/flcgqXquvOKYKL1UvZ
 Fc8mzv3uL0Zppc5r3l4Dcmw+o2iWEp18VbSfItWne5bjt7T+J1R0TTRXAUCuEgWMVmXu
 GIif3DJFyVInYHOfufUH/l/vilWT3DAqLhSR6vmHFBJWJ1O/yu/XASnS2+FgGVgqAJ11
 kXn2AzXQ7/HDU7LXsoFaYIZtkY0uFkVZvdGaO29Sc14+uu5/Mbb4mRQ/+yoikW7dASwv
 kC9AGxQKI1mduHDnmfEFJ0lrvRLNbtp0mCz9NsxfPZF/DKRJhlBvnDcSHpcFC2D9pFUl
 90bA==
X-Forwarded-Encrypted: i=1;
 AL+hErHa0ic6y3JB1KhLuV2ZgZVpv0JpS0NJirZJsYWhKS5qwW7XKyDWYDIdY8Cma+qnxobRZE574xXwQH7d@nongnu.org
X-Gm-Message-State: APuU4Z95rSQ1iFZMOq0HI3Krijgrhihx+HdZNbhrpSPvIN0Q7JAQ7Evi
 BaHn7lKM6bddfL2Fcvxqa0H2dciZ4LGO2/uIyx9k59SqYj7BHVjM79/y2AAD/wKZ+T8=
X-Gm-Gg: AZFdTZdXrEE/cddmyLBQsaSfFd0UD4hQ+xK3CpjhS4r70YRjQkfdVg7qNdLIIR7wXBp
 A9hELkaGIEjXIKa9RlFSD4fVH63aKhMddWV+YIBY7ZNFxBY6XXSMWC4DyFI/KwdVsiz7CoOy3nZ
 x8Pfo9JPibOGq+uZaM6rFJpMrG468ctR+gIQXuwRwzfn9HoiqhKSTI6mX7DYGevHfvLGBTPV6w8
 T6c3M8iStUO3ta2mYC6UWxasNe3B2eFFwR9/KTa1FKqqTtFgMAS4lwdO0xM7HQ3oi9SM3ksJLlB
 uM3auR+z9Jn9PqA+l8IwjFdX76fDhs2rKojhJOoqJQ0g+gL9C0jZsHKqnYpqbfjm5tGKYEUsi5P
 UUIiip86uXLLNuIBdHTjlqJVh3Lt1meyJtMLQNBae/LiIsSLnBqchPpk6o5YQ4FZl79lig9Iu55
 7Q+rVclvpV1M3Li5NlHDaCqZNjinQVNAyHBF3CaJ4R9xdCk/v3Hh5ClBFgIQBakJEgdfUWghZ4U
 e+/a4LgmA/AbGlj7mwfOzKogYClCW7pG3mRtsRbkTGbZ2fPUcHjzV3pcQbBypyE74ZAvf72KKVF
 WGc2Dxl7qnZvdqdKGXZF8DicMI70HxfapzgykyGqr0sPJpxBYNsE/2zxrcys6bJOKLQJdTZ32L8
 DrQdDJjVFFc6HnspctvHuZccLZWM2hHGHS+L6gfnYIMapd2K9f6FrLwg=
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id
 5b1f17b1804b1-4bbb7966874mr348379735e9.21.1796296336754; 
 Thu, 03 Dec 2026 03:12:16 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:16 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 55/77] hw/intc/arm_gicv5: Implement IRS_VMAP_VPER
Date: Thu,  3 Dec 2026 11:10:56 +0000
Message-ID: <20261203111118.1380524-56-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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

The IRS_VMAP_VPER allows software to mark a VPE as valid if
it was not originally valid when the VM was created. For us
this means updating the valid bit in our cached VPE struct
and in the VPE table in guest memory.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |  1 +
 hw/intc/arm_gicv5.c                | 94 ++++++++++++++++++++++++++++++
 hw/intc/arm_gicv5_common.c         |  1 +
 hw/intc/trace-events               |  1 +
 4 files changed, 97 insertions(+)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index 8103f14ba44..c8574f66a63 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -95,6 +95,7 @@ struct GICv5Common {
     uint64_t irs_vmap_vmr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_vistr[NUM_GICV5_DOMAINS];
     uint64_t irs_vmap_l2_vistr[NUM_GICV5_DOMAINS];
+    uint64_t irs_vmap_vper[NUM_GICV5_DOMAINS];
 
     /*
      * Pointer to an array of state information for the SPIs.  Array
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index b813c5cb71a..19d8ce815d9 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1889,6 +1889,65 @@ static void irs_vmap_l2_vistr_write(GICv5 *s, GICv5Domain domain,
     map_l2_istr(cs, vist, intid);
 }
 
+static void irs_vmap_vper_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5VMTConfig *cfg = &s->vmt_config[domain];
+    bool m = FIELD_EX64(value, IRS_VMAP_VPER, M);
+    uint32_t vmid = FIELD_EX64(value, IRS_VMAP_VPER, VM_ID);
+    uint32_t vpeid = FIELD_EX64(value, IRS_VMAP_VPER, VPE_ID);
+    VMTE *vmte;
+    hwaddr vpete_addr;
+    MemTxResult res;
+    uint64_t vpete;
+
+    if (!gicv5_domain_has_virt(cs, domain) || !cfg->valid) {
+        /* Whole register RAZ/WI if no virt or no VM table */
+        return;
+    }
+
+    /* M bit is WO/UNKNOWN; write the other fields */
+    cs->irs_vmap_vper[domain] = value & ~R_IRS_VMAP_VPER_M_MASK;
+
+    /* M = 0 and bad VMID must be ignored */
+    if (!m || vmid >= (1 << cfg->vm_id_bits)) {
+        return;
+    }
+
+    vmte = g_hash_table_lookup(cfg->vm_cache, GINT_TO_POINTER(vmid));
+    if (!vmte) {
+        /* VM is not valid */
+        return;
+    }
+
+    if (vpeid >= (1 << vmte->vpe_id_bits) || vmte->vpet[vpeid].valid) {
+        /* Invalid VPE ID, VPE already valid */
+        return;
+    }
+
+    vpete_addr = vmte->vpet_addr + vpeid * 8;
+    vpete = address_space_ldq_le(&cs->dma_as, vpete_addr, cfg->txattrs, &res);
+    if (res != MEMTX_OK) {
+        goto txfail;
+    }
+    vpete = FIELD_DP64(vpete, VPETE, VALID, 1);
+    address_space_stq_le(&cs->dma_as, vpete_addr, vpete, cfg->txattrs, &res);
+    if (res != MEMTX_OK) {
+        goto txfail;
+    }
+
+    init_vpe_from_vpete(&vmte->vpet[vpeid], vmte, vpete);
+    trace_gicv5_irs_vmap_vper_write(domain_name[domain], vmte->vmid, vpeid);
+
+    return;
+
+txfail:
+    qemu_log_mask(LOG_GUEST_ERROR,
+                  "VPETE update failed for VMID 0x%x VPEID 0x%x at "
+                  "physical address 0x" HWADDR_FMT_plx "\n",
+                  vmid, vpeid, vpete_addr);
+}
+
 static void spi_sample(GICv5SPIState *spi)
 {
     /*
@@ -2092,6 +2151,22 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_VPER:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_vper[domain], 0, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VMAP_VPER + 4:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = extract64(cs->irs_vmap_vper[domain], 32, 32);
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     case A_IRS_SPI_STATUSR:
         /*
          * QEMU writes to IRS_SPI_{CFGR,DOMAINR,SELR,VMR} take effect
@@ -2251,6 +2326,14 @@ static bool config_writel(GICv5 *s, GICv5Domain domain, hwaddr offset,
                                 deposit64(cs->irs_vmap_l2_vistr[domain],
                                           32, 32, data));
         return true;
+    case A_IRS_VMAP_VPER:
+        irs_vmap_vper_write(s, domain,
+                            deposit64(cs->irs_vmap_vper[domain], 0, 32, data));
+        return true;
+    case A_IRS_VMAP_VPER + 4:
+        irs_vmap_vper_write(s, domain,
+                            deposit64(cs->irs_vmap_vper[domain], 32, 32, data));
+        return true;
     case A_IRS_SPI_SELR:
         cs->irs_spi_selr[domain] = data;
         return true;
@@ -2375,6 +2458,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VMAP_VPER:
+        if (gicv5_domain_has_virt(cs, domain) && s->vmt_config[domain].valid) {
+            *data = cs->irs_vmap_vper[domain];
+        } else {
+            /* RAZ/WI if no virt or no VM table */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
@@ -2402,6 +2493,9 @@ static bool config_writell(GICv5 *s, GICv5Domain domain, hwaddr offset,
     case A_IRS_VMAP_L2_VISTR:
         irs_vmap_l2_vistr_write(s, domain, data);
         return true;
+    case A_IRS_VMAP_VPER:
+        irs_vmap_vper_write(s, domain, data);
+        return true;
     }
 
     return false;
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index b52dba3d3b4..6e0e2295fde 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -112,6 +112,7 @@ static void gicv5_common_reset_hold(Object *obj, ResetType type)
         memset(cs->irs_vmap_vmr, 0, sizeof(cs->irs_vmap_vmr));
         memset(cs->irs_vmap_vistr, 0, sizeof(cs->irs_vmap_vistr));
         memset(cs->irs_vmap_l2_vistr, 0, sizeof(cs->irs_vmap_l2_vistr));
+        memset(cs->irs_vmap_vper, 0, sizeof(cs->irs_vmap_vper));
     }
 }
 
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index b08e5614370..cc242125d6a 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -252,6 +252,7 @@ gicv5_vmap_l2_vmtr(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u now
 gicv5_cache_vmte(const char *domain, uint32_t vmid) "GICv5 IRS %s VM ID %u valid and cached"
 gicv5_irs_vmap_vistr_write(const char *domain, uint32_t vmid, const char *type, const char *what) "GICv5 IRS %s VM ID %u %s IST now %s"
 gicv5_initialize_vpet(const char *domain, uint32_t vmid, uint32_t vpeid, bool valid) "GICv5 IRS %s VM ID %u VPE %u starts as valid %d"
+gicv5_irs_vmap_vper_write(const char *domain, uint32_t vmid, uint32_t vpeid) "GICv5 IRS %s VM ID %u VPE %u now made valid"
 
 # arm_gicv5_common.c
 gicv5_common_realize(uint32_t irsid, uint32_t num_cpus, uint32_t spi_base, uint32_t spi_irs_range, uint32_t spi_range) "GICv5 IRS realized: IRS ID %u, %u CPUs, SPI base %u, SPI IRS range %u, SPI range %u"
-- 
2.43.0


