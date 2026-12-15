Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8B6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=a1OU7EsT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNJ-0006Fu-Hk; Tue, 15 Dec 2026 14:39:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNH-0006E1-Ml
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:47 -0500
Received: from mail-oi1-x22b.google.com ([2607:f8b0:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNE-0007rE-SD
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:47 -0500
Received: by mail-oi1-x22b.google.com with SMTP id
 5614622812f47-51f2e9e6987so1018421b6e.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363583; x=1797968383; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hKcgl8OQYQlanc6R4W0OPfEvYOobUQZpjI9iOwjbb34=;
 b=a1OU7EsT/Dk/L99inTElE4WxrFBk93jpEy7VbPUmBl9/GOMSJAtLAu80FPofQo+got
 gQCctTMJ68jQ4t2HJNyrXQNo1bDws64gKj+WbrTl8ZYuN/3QPFB4oJd7qdK+rqWdpf5n
 iBtdUeorK/89R6xxa5rOuPrbvOpe8XyAjHnE9Xk8UzGN68Y+wMfARgaOtSMlqg1GFPxQ
 JN+EgWWWCLgfct8O4rpSpBoflsoYbtbNP9GwZz1tOO7afMlU2qRG+/MxfCIBs5PMgrSR
 cXpThjbM/GUUSt6jrq+7woT0EjDTdBZILXTf9VPD3SOsxEnDWci/ihiiubu0atf4TuZ8
 E7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363583; x=1797968383;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hKcgl8OQYQlanc6R4W0OPfEvYOobUQZpjI9iOwjbb34=;
 b=uwHOc2vFXkYinRY+OOQqcQm/ynTnR6Eed7T7vsYDGGu6gi2dxIIipkP8nfg60xcBtX
 SoxOpmek3XV8S1WSgr5xTg5vLX3H1DBVmgpodiZ8v5UebWUdXqEsw4khq5jgZIWs7Ls3
 7Ju48tNkjCtfcWK+ctMCAPbnR41V38XoETT0dAPIG3qcCYuHOeTeZTZh68Idyh67oK6F
 nKgq2v5A0a3wdpUj+qNh31CWMbT/OSd2r9bbthIl7DBg8gLlXtthXP/IhtwqwmnLoKcz
 lfaFuC4mkUXlizZndmAWjLLIjZxAt2jtB1H7VHWsEzh9y5KX1kADEPPkF9XFo2s5ZQrt
 leCg==
X-Gm-Message-State: AB4q+uFz1nUo7dNmAfbVSXnPCIOajjLFMO7nurhPRa/rjn5Cql99F7Vt
 hzJX3+Ti3eHTzRrlkuJa6eQfVTLdJsRp9Q0TwGVxFYl2JzTNYvOIv6epeqWOymop3jc=
X-Gm-Gg: AZFdTZdRwitRqjGEILa/kRC1zAWOVIpLoaUMUFDzrb1Kk+Jn9mdzFC38ajnR7q8NfWd
 ewIr6qOGn2MwtYwY98gBlfMT9aixfuD+9vOGqXhQalwWE9epWoddbOOSwf3CjmIhzVwuGW5KHmq
 8k2T0EbOPPEzlRizU/NVCHcHcdxKW+pYXEtj/EQFGyRawVGk+ULECY6RHmnhziVM/tQSAjkJdxy
 eSnMOZO/bcQnw0sbVX3LMQouW8lx5F51zYFemvuOGnQ6q5JlUb9XlYBWhUB4HIPQeXjieGzqUdB
 nOeLAOjjny8lJLtw1BDqG7hbtdiKNFM8BnQ7Q0aDmADeNQp+xgGbeXZ+O6tuCkmJpqEOf/oIE8W
 Ac1KtGQCH6LpBICy9QhTkS8ulvLOuqX6E6E2+s71oFCMjLvUTiuwNN0ALchg8PGLSyuofSwW921
 CfD8i9Tow3PG1h9hASuMEFrOm8nI2yR1p9vuXC32Qm2eg8HoWbZIcXTf+ln4nXyI5wZB/Rk74Am
 fNs1w1Mwt0/uAPygYr4X+h67Y/HV+z/DMM5eSObT9YeHSFpaDL2x4PoDjNg1zIcNm24s/UlWbaD
 GrQIJtBkbOyOWLqgw1YwcXJCdKgAcsorKxzr71IWzdYc3aE2ryomaUbcMUFuJlMSTX0bGMR2UWF
 j1Ec=
X-Received: by 2002:a05:6808:16a4:b0:4f3:68d6:f07a with SMTP id
 5614622812f47-581f1f70740mr442035b6e.30.1797363583430; 
 Tue, 15 Dec 2026 11:39:43 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:43 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:32 -0600
Subject: [PATCH 11/17] hw/pci-host/designware: Support multiple root
 complexes in a machine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-11-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22b;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22b.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Multiple copies of the designware pcie controller cannot be instantiated
within a machine currently, as they all return the same hardcoded
0000:00 bus path and this causes conflicts.

Allow setting the domain ID via qdev property while instantiating the
controller, so that a machine can have multiple root complexes.

The pcie bus naming scheme is also updated from dw-pcie to dw-pcie.$idx.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 9 +++++++--
 include/hw/pci-host/designware.h | 3 +++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 4326443716..f49994dd8b 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -456,7 +456,7 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
     const uint64_t dummy_size = 4;
     size_t i;
 
-    br->bus_name  = "dw-pcie";
+    br->bus_name = g_strdup_printf("dw-pcie.%u", host->domain);
 
     pci_set_word(dev->config + PCI_COMMAND,
                  PCI_COMMAND_MEMORY | PCI_COMMAND_MASTER);
@@ -596,7 +596,9 @@ static void designware_pcie_set_irq(void *opaque, int irq_num, int level)
 static const char *
 designware_pcie_host_root_bus_path(PCIHostState *host_bridge, PCIBus *rootbus)
 {
-    return "0000:00";
+    DesignwarePCIEHost *host = DESIGNWARE_PCIE_HOST(host_bridge);
+
+    return host->bus_path;
 }
 
 static const VMStateDescription vmstate_designware_pcie_msi_bank = {
@@ -753,6 +755,8 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
         return;
     }
 
+    snprintf(s->bus_path, sizeof(s->bus_path), "%04x:00", s->domain);
+
     for (i = 0; i < ARRAY_SIZE(s->pci.irqs); i++) {
         sysbus_init_irq(sbd, &s->pci.irqs[i]);
     }
@@ -824,6 +828,7 @@ static const VMStateDescription vmstate_designware_pcie_host = {
 static const Property designware_pcie_host_properties[] = {
     DEFINE_PROP_UINT32("version", DesignwarePCIEHost, version, 0),
     DEFINE_PROP_UINT8("atu-addr-bits", DesignwarePCIEHost, atu_addr_bits, 32),
+    DEFINE_PROP_UINT32("domain", DesignwarePCIEHost, domain, 0),
 };
 
 static void designware_pcie_host_class_init(ObjectClass *klass,
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 472a903f2b..66e22854d0 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -104,6 +104,9 @@ struct DesignwarePCIEHost {
 
     /* log2(CX_ATU_MAX_REGION_SIZE) as configured in the IP */
     uint8_t atu_addr_bits;
+
+    uint32_t domain; /* PCI domain, for unique bus paths across instances */
+    char bus_path[16]; /* root-bus path "%04x:00" derived from domain */
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


