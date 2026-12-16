Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73255606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YrYejg0r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpLw-0000YM-Ls; Wed, 16 Dec 2026 08:47:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLe-0000ST-RZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:15 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLc-0000ka-Ri
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:14 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so12727625e9.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797428831; x=1798033631; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5QJjxSTOB2OkV1HLNVc2NYa9iBPDP+cXUU2kAaSwQW8=;
 b=YrYejg0rS/eY458E7R9rs6BpDpCH9/guC7mSNN57pB4vWzQz2fiBXnmWTGP9Aoh9/a
 1WnxbAV8ZKul/msPOECIyK5CPCUoVqH7y+tju30xUO3/iT54FPfogHdNz2KVXJe+XISI
 7Toj2EismoRd0D9aleyhnvJOO/cIZ29YfY65ovucF1s3A4Ufrn2DV/OGz1Wy6RtXT48s
 pSbG6huC6fvJhDZqUFta44BOi2ucVaiydJH2ogdLSjktYKt8/+AOv3xCZZZ21UdD1vv0
 Nia3kXC9NhhTePrTmkwURsT53c0RwWo42VbgFwg4CO00oJfrWDxwRwujj5v2IpyuIvF9
 vcyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428831; x=1798033631;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5QJjxSTOB2OkV1HLNVc2NYa9iBPDP+cXUU2kAaSwQW8=;
 b=S5/66w74Ls27eKcqUpuhKSJHiDN2Z/cv9xoI/WY/VMGe6Q0IaI8GJob2PwCC5sLg3S
 Ihox5gxLa61dd+kS15SoWNkZHhB9mF7Em+jQiIGectSClowp62ExCwLUU7pAtXxQ+6fv
 Dl0p8kk8AEzeTM5FtFh78b1mGMPB6hQKa3HRRt2Wzg8Ykq+Vh/DmwF8IsTsOBbtO6Z1l
 59xO+Wgs5VVxYWUL59TutkeiOK7DPiKauw4momSAX9jU/Sx1/IOfshzROHFiw/VJHrlE
 8BFhvKAQh14jMMndwejU8+yIn8WytddS5K4WojtnRG2ZQn2xUCO2QnaE6EPEnswo9A/8
 NOog==
X-Gm-Message-State: AB4q+uGX5flOkew/lkrg0mymhHhKyCUSONv+c7SYUm2AxUhCdnKZ4vM/
 MV1KLa3CCQBr1H/Vy7SO+ENFMduFvlg1/PVb12Sk7LTAJVwFY43FZaFSOlTTcS09cO8=
X-Gm-Gg: AZFdTZchhocB5EWmVCqf5W1qyxiy1nP1HFsFUfaxe0i4J4puhng1bn4OZGlnZlJ0uOM
 wegaPG70m1rdxFDAXkthwjzhI4BpVV+2xF25YNas5X8g+8XgtbC154Q6AVHrVhFAJ+yzD/3HzMI
 4TPBotnYS1GOdUlr5SL94RlQzGJ7vxU7KFdXuQUS3HliITSepAprUfpUEkEWP3dNJa0WAhNtN4b
 au7NSdonHMpPPUvhTWP33eTnu2rkaDJVPzQrhRbBTBXrgdcWfi/R44McXMLdB+kN0RQTLQIb9cF
 +lnz9hB2Eypu9k8m11v5blOpSJy9sJWhkrychVPis92BpqJGPorZ1fcRdbuAD9zdqfUYBUQPC9g
 fq7S/tOpPCOrt6QyOziV50SGRYBsv9NnC3/WynDEVGvwzm6zDkSN+jSOkZtwsLeI38PECW3+8TF
 /Sn1gPNpjExmpgP9G2UQ4wzwS1Au2tcypvbqZQgkRwoeNUai3hTdDT8VVtvpridBlqmKmwzrRwt
 lRQCUQoBXi8DoTZ49cpuD81t+dCOs3HbUJQanH+7VTalD9RWN7iReTqnjdS8fzPxPaZ42zCszWZ
 GKi64FDFtusSfF3OBIixutwaols8Nabe1xBQ52p/WehvwAeSVKs0cA==
X-Received: by 2002:a05:600c:3e08:b0:4bd:8354:6dc8 with SMTP id
 5b1f17b1804b1-4bd92e5e396mr51214925e9.32.1797428830876; 
 Wed, 16 Dec 2026 05:47:10 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:47:10 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:57 +0000
Subject: [PATCH v2 4/5] hw/pci: add IDE + TEE capability to PCIe root port
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-4-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds experimental support for adding the TEE-IO and IDE (Integrity and Data
Encryption) capabilities to the root port. These are swiched on individually
using the x-tee-cap and x-ide-cap flags for the device.

These flags merely advertise the capability and do not provide any actual
functionality, hence the x prefix for the flags. They will be used by later
code to indicate the capability to provide RME Device Assignment for emulated
Arm systems.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci-bridge/gen_pcie_root_port.c | 25 +++++++++++++++++++++----
 hw/pci/pcie.c                      | 18 ++++++++++++++++++
 include/hw/pci/pcie.h              |  3 +++
 3 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/hw/pci-bridge/gen_pcie_root_port.c b/hw/pci-bridge/gen_pcie_root_port.c
index 186a83228d..69e37f87c1 100644
--- a/hw/pci-bridge/gen_pcie_root_port.c
+++ b/hw/pci-bridge/gen_pcie_root_port.c
@@ -34,6 +34,8 @@ struct GenPCIERootPort {
     /*< private >*/
     PCIESlot parent_obj;
     bool     rme_da; /* Arm-specific RME Device Assignment support */
+    bool     ide_cap; /* Integrity & Data Encryption capability */
+    bool     tee_cap; /* Trusted Execution Environments capability */
 
     /*< public >*/
 
@@ -140,13 +142,24 @@ static void gen_rp_realize(DeviceState *dev, Error **errp)
      */
     next_cap_offset = d->exp.acs_cap + PCI_ACS_SIZEOF;
 
-    /*
-     * The final value of next_cap_offset is unused here, but will be used
-     * in a future patch for more capabilties.
-     */
     if (grp->rme_da) {
         next_cap_offset = add_rme_dvsec_capability(d, next_cap_offset);
     }
+
+    if (grp->ide_cap) {
+        pcie_ide_init(d, next_cap_offset);
+
+        /* Unused value, but may be useful for the next capability */
+        next_cap_offset += PCI_IDE_SIZEOF;
+    }
+
+    if (grp->tee_cap) {
+        /*
+         * Set up TEE (in the PCI config space, not an extended
+         * capability)
+         */
+        pcie_cap_tee_init(d);
+    }
 }
 
 static const VMStateDescription vmstate_rp_dev = {
@@ -182,6 +195,10 @@ static const Property gen_rp_props[] = {
                                 width, PCIE_LINK_WIDTH_32),
     DEFINE_PROP_BOOL("x-rme-da", GenPCIERootPort,
                      rme_da, false),
+    DEFINE_PROP_BOOL("x-ide-cap", GenPCIERootPort,
+                     ide_cap, false),
+    DEFINE_PROP_BOOL("x-tee-cap", GenPCIERootPort,
+                     tee_cap, false),
 };
 
 static void gen_rp_dev_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/pci/pcie.c b/hw/pci/pcie.c
index 68b397d4bf..e7efa15788 100644
--- a/hw/pci/pcie.c
+++ b/hw/pci/pcie.c
@@ -986,6 +986,16 @@ void pcie_cap_flr_write_config(PCIDevice *dev,
     }
 }
 
+/*
+ * Set PCI_EXP_DEVCAP_TEE flag in the PCI Express Capability Structure
+ * (in legacy config space) indicating that we support TEE-IO.
+ */
+void pcie_cap_tee_init(PCIDevice *dev)
+{
+    pci_long_test_and_set_mask(dev->config + dev->exp.exp_cap + PCI_EXP_DEVCAP,
+                               PCI_EXP_DEVCAP_TEE);
+}
+
 /* Alternative Routing-ID Interpretation (ARI)
  * forwarding support for root and downstream ports
  */
@@ -1408,6 +1418,14 @@ uint32_t pcie_pri_get_req_alloc(const PCIDevice *dev)
     return pci_get_long(dev->config + dev->exp.pri_cap + PCI_PRI_ALLOC_REQ);
 }
 
+/* IDE (Integrity & Data Encryption) */
+void pcie_ide_init(PCIDevice *dev, uint16_t offset)
+{
+    pcie_add_capability(dev, PCI_EXT_CAP_ID_IDE, PCI_IDE_VER,
+                        offset, PCI_IDE_SIZEOF);
+    pci_set_byte(dev->config + offset + PCI_IDE_CAP, PCI_IDE_CAP_SELECTIVE);
+}
+
 bool pcie_pri_enabled(const PCIDevice *dev)
 {
     if (!pci_is_express(dev) || !dev->exp.pri_cap) {
diff --git a/include/hw/pci/pcie.h b/include/hw/pci/pcie.h
index e19aa6973d..e7257a7b51 100644
--- a/include/hw/pci/pcie.h
+++ b/include/hw/pci/pcie.h
@@ -123,6 +123,8 @@ void pcie_cap_flr_init(PCIDevice *dev);
 void pcie_cap_flr_write_config(PCIDevice *dev,
                            uint32_t addr, uint32_t val, int len);
 
+void pcie_cap_tee_init(PCIDevice *dev);
+
 /* ARI forwarding capability and control */
 void pcie_cap_arifwd_init(PCIDevice *dev);
 void pcie_cap_arifwd_reset(PCIDevice *dev);
@@ -164,6 +166,7 @@ void pcie_pasid_init(PCIDevice *dev, uint16_t offset, uint8_t pasid_width,
                      bool exec_perm, bool priv_mod);
 void pcie_pri_init(PCIDevice *dev, uint16_t offset, uint32_t outstanding_pr_cap,
                    bool prg_response_pasid_req);
+void pcie_ide_init(PCIDevice *dev, uint16_t offset);
 
 uint32_t pcie_pri_get_req_alloc(const PCIDevice *dev);
 bool pcie_pri_enabled(const PCIDevice *dev);

-- 
2.43.0


