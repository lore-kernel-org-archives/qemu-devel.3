Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC10606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hPcU7x+j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNH-0006Dt-IT; Tue, 15 Dec 2026 14:39:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNF-0006CA-Vi
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:46 -0500
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYND-0007qP-1e
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:45 -0500
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-5722bc8ddc5so422099b6e.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363582; x=1797968382; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0dJlVHN3k00+AW+7vEfBLWM/08+iO8lb2TYQtNiZB0Y=;
 b=hPcU7x+jV8VEaa5dn9fJPristNlB8ECwOK/KaOa4YeZKCmVaUgL5RSkLdBEqjgls5+
 rnOtpYn3LuKXLYiab8Qx7eNBNTR9uG1RgJ0CvAs2MoS+msMqs7GNInCT1rfUHNAKYHzS
 s9QV7K7gkluUfPit8f1Bbf2/gJLUhzUxL1HGMb+F+Dzkh5md5zm+f7VNUorWbpcgiEWU
 XvWbTqjtwjeR92W2WYs4HmSmg6x2Mssr7bIkApwfVj/Zth+Slgl2HTXywkF4/mDve9cc
 2SNBykYVo2kuxe9rtWvzust0ZdVnBeRBJRZgDFKbRk5L/taI7/7Qg4UO6iaqwn+LxlLd
 SpOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363582; x=1797968382;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0dJlVHN3k00+AW+7vEfBLWM/08+iO8lb2TYQtNiZB0Y=;
 b=fqbSxMkbn41OP+QSgehW0INABsNXzz1nocnw7XIwaTja+e6oBJmhrq8zx4AiNA2ypA
 z6bJJPkzf1cNvlSx233ypdXA8G0gcCagYYBh3bSssjl6GG9iRWfnG4ceboVLs+8J+0cp
 zvOkNm8oo+nmmW+hMnJ/t+IqhQEUva6RZbzgLvTZ6JNXnrmxvvatwFjhQX7YwE024Y4h
 OFckVQvYl3quab3AUMfqFTJLORcv6tR3VJOcTmh7ZI+WrMGXSXzIAJxl4WtkiF0zZeBF
 2AADUhiV8kCkt63dY1cC3Yli30VF6spfXAIQ6kUljiMZ9VggIBXGo1BJT4zgqL/Ntq9n
 0SMQ==
X-Gm-Message-State: AB4q+uHjoedw47RDRRXiFex57ZocOtOq53y4J0NYUGYyKf6dRZ46+LTG
 j06T4UTRDgvoToxNjtVfuEOC/L+zeHsUdBd+wa5lRvhqKCYdtnDyCkZ79jI0upQWG6RBK3o81/b
 oYVsNjsY=
X-Gm-Gg: AZFdTZfsLElI7quAgrPw/s62rd6AzwOqJxakhJPxaE5p8w8p+LuCSwpfmi7iIQx44Md
 moHRaW49+dGGybjIuT03kCedKmVnMZ7xeg9WrEKhdHdlbyYhlMsoFvoR1a1NiiDyDW5/aP8LhHe
 xmxOQvYBPN5wHjRBWOIGvxFKomiHy94qvtki2MA6rwXpCOs7CoHxgUtpndmrjiuzd5TgVHcml6Y
 w011GTZLChZDesv6D5WSVOZa1MGpyf1IMSepKMLJHhpeRVng01pOCz3f1JePU6aEqo+aH9/bqB9
 WoXcWWqmSXRh35OAACOuG0ehaV0ofkmWS7ww1rkRX9ctdTJytO4La3IcUuFMAM4pOeHGbPl3Z+H
 ix4Ax9Vkz3DHp4mwXSnA2EiutMm/UNII1BTFB9Au7xh8uA+64S4ip1+LlmQvfcRxohBHVjEJFBs
 clzfwKDveiWLfnLgWhXf6Xr8+Ju7T+kZQCOEN//rCCM9OSCR9nNve8fPVM7t7wf/9jw9gvXQk8W
 1lL6eEInNURs/LcOHCx0U2ZLoo9dCt21iqrHsBfmxH40DF56HQnO4VnUn9jGWTbnXlhOsze+XMB
 GpkDAgLyXfnR27MTz0iacOwC7JGuNk827Ub9+ynBnVaU3mpM49GPTAc071jX2PUJ8a4lCUF8aD2
 7hlyLjr7+MDtOhNzh7nTRMdRX
X-Received: by 2002:a05:6808:4fc9:b0:57a:e9d5:f41c with SMTP id
 5614622812f47-581f1d7f8a3mr619029b6e.53.1797363581814; 
 Tue, 15 Dec 2026 11:39:41 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:41 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:30 -0600
Subject: [PATCH 09/17] hw/pci-host/designware: Allow configuring IP version
 register
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-9-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::229;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x229.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

The Designware PCIe IP version register always returns 0 currently.
Some drivers read this register value to determine the manner in which
the controller is configured. Allow configuring this register's value
via a qdev property.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 11 +++++++++++
 include/hw/pci-host/designware.h |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 06feec2e8e..18b52f1bb3 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -42,6 +42,7 @@
 #define DESIGNWARE_PCIE_MSI_INTR0_ENABLE           0x828
 #define DESIGNWARE_PCIE_MSI_INTR0_MASK             0x82C
 #define DESIGNWARE_PCIE_MSI_INTR0_STATUS           0x830
+#define DESIGNWARE_PCIE_VERSION_NUMBER             0x8F8
 #define DESIGNWARE_PCIE_ATU_VIEWPORT               0x900
 #define DESIGNWARE_PCIE_ATU_REGION_INBOUND         BIT(31)
 #define DESIGNWARE_PCIE_ATU_CR1                    0x904
@@ -145,6 +146,7 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
     DesignwarePCIERoot *root = DESIGNWARE_PCIE_ROOT(d);
     DesignwarePCIEViewport *viewport =
         designware_pcie_root_get_current_viewport(root);
+    DesignwarePCIEHost *host = designware_pcie_root_to_host(root);
 
     uint32_t val;
 
@@ -185,6 +187,10 @@ designware_pcie_root_config_read(PCIDevice *d, uint32_t address, int len)
         val = root->msi.intr[0].status;
         break;
 
+    case DESIGNWARE_PCIE_VERSION_NUMBER:
+        val = host->version;
+        break;
+
     case DESIGNWARE_PCIE_PHY_DEBUG_R1:
         val = DESIGNWARE_PCIE_PHY_DEBUG_R1_XMLH_LINK_UP;
         break;
@@ -791,6 +797,10 @@ static const VMStateDescription vmstate_designware_pcie_host = {
     }
 };
 
+static const Property designware_pcie_host_properties[] = {
+    DEFINE_PROP_UINT32("version", DesignwarePCIEHost, version, 0),
+};
+
 static void designware_pcie_host_class_init(ObjectClass *klass,
                                             const void *data)
 {
@@ -801,6 +811,7 @@ static void designware_pcie_host_class_init(ObjectClass *klass,
     dc->realize = designware_pcie_host_realize;
     dc->fw_name = "pci";
     dc->vmsd = &vmstate_designware_pcie_host;
+    device_class_set_props(dc, designware_pcie_host_properties);
 }
 
 static void designware_pcie_host_init(Object *obj)
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index 5aa17d5b12..1ebea74d67 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -99,6 +99,8 @@ struct DesignwarePCIEHost {
     } pci;
 
     MemoryRegion mmio;
+
+    uint32_t version; /* Designware PCIe IP version number */
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


