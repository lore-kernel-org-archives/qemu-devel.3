Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45788606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=cVjDI5zk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNM-0006IV-JE; Tue, 15 Dec 2026 14:39:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNJ-0006Fy-Fu
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:49 -0500
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNH-0007sU-56
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:49 -0500
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-4b28d7c729fso732997b6e.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363586; x=1797968386; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gj75SdF+uBT/1TPwE7mnD+iwHI+IjR8wmbptReOolYA=;
 b=cVjDI5zkTlWHaKWOzqxiPP68VUpr/rsM8sfY2wNv3itsHlbSMzNFlGqiiw0YLWCNcF
 /cKyEu3cEPMOxypKMWYCvtpeKgzIP8+yhXWMr5Fp9rioAaHBo8hRj7nuSz7ShN8az6h3
 78uBLEvvsVHPbxHWCacwBLNZF/ioHYb4lO7x6hPsGUhWLc+YaK/Gyg10sqtJEuufYPOi
 uBdFdwhbnh1Qg6dQGIFM05ylu4jlzh5xIVIcDYjeroCJE6rfd13uNyo5MxI0Ladm0a7w
 upxNHZIJ+DqC94UB904U4t4+p7+w7KxDhdIB/728vwFQqZI9etoz2L31lvvPfq0uSV9c
 ch7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363586; x=1797968386;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gj75SdF+uBT/1TPwE7mnD+iwHI+IjR8wmbptReOolYA=;
 b=dVzwsKVKHclVDc5IcN+KMw8eRwA1tawBvrDG54F3GLqQOM2CdyNAhkkeusCCQknxBH
 NFO0MscPWLvqKIwZxE5aTjOhj8NJHzBywRmzxqrCnUi9w7ENQ/aTW1lB2WrjWDAP7IXx
 oFl10e7MiVo+IYulzTf81HQRt8IUo9lQUsx247BeU7hcebbe+z9TmlFNLXNSdBJlKkEn
 AefteRWhHOuhTBbYnaZ9I+a+k87YNMYP7sHtCoVI9idBvY7Qr3YLdzhUZx68IYU0O7yf
 IzRDWok8LezGUCIaz1RZNIT3naqFaEmfdlbCUnDQ904mHWcseu8Zi5e+nUzirnIqjbDS
 MlzQ==
X-Gm-Message-State: AB4q+uEL+AQSCugjbzetKbgyxM3ponMQludulkzTvF/SoLJJ/XeCzxM/
 ibu0vIE5Q+wTgLV08sfguWKYvhxNiU5IdWQVwTddjFElNY7nIrnNSUMqrSS2kZLNxYw=
X-Gm-Gg: AZFdTZdthnWww30I69YkQvmbWm4HXT7FLJReBsDjv+KuqZj6I30U6IuMts3OWe6397R
 jSw5GINPakGgTxeSRJFckEU9GPDVX5N8gFX1RHWoulJ80TiERwzZc3Zyfs25dx2zhKWP1fmCrXX
 +frVufvObmG70S0TzOORmhdbX+R93/GnAH0sCrpjKre8W8VJ3xB+dg8j7NtvTAj28AQALE12QGx
 90BNjGgYBoYxmwYzvbOgOMrFuIPZ64zzuUG51zfQV7rq47sNIrrYt1zGgD67FHduC348SHDNqFi
 wQKm3H95IuCb0022QrODtSAvbF8xKYnBHL7bDj1seOLgi8dhYZSJIyo/kuD2WjCaToNG7hpfcB1
 JLwUAOgra2lT9QwAjnLJ8b92LArZMsCB/+GJHtgqOXqcGMIW/6tGa2bVg63ErlPoP5EUofVgWLX
 UWiwYouLpy2trRRb2F5laIh88+nqc6eDXZKxcpfwY/A/y+Gdjcqr4YJANr6ZCyFbHEOqGwxfMk5
 zKs4jFNmiho56kqFzD4F7uh/FJkwTdoS6HMhAIN6bw7M5i7AQRc0BaULLq597UWVbj5vf0o2bGz
 4vqT1/NXnQsx6dYccH6T+IFOkCUk5rtMIXjfIImLEwNdGuNsQbkfvISkLdH/PTYN1NgRCtIQGds
 zGsB3pAOoEhuGXBW4M6Z3e3AR
X-Received: by 2002:a05:6808:4f4e:b0:57e:8312:4dc1 with SMTP id
 5614622812f47-581d985566emr595992b6e.25.1797363585928; 
 Tue, 15 Dec 2026 11:39:45 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:45 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:35 -0600
Subject: [PATCH 14/17] hw/pci-host/designware: Support controllers that are
 behind an iommu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-14-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::233;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x233.google.com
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

Add an option to allow disabling the Designware controller model from
registering it's iommu_ops function for the pcie bus. This allows
another iommu on the system (e.g RISC-V IOMMU, ARM SMMU) to register
its own iommu_ops for the PCIe bus and handle address translation.

Note that this bypasses the inbound iATU rules that are setup in the
controller, and the integrated MSI receiver's registers are also
inaccessible to endpoints. This isn't an issue though as most systems
with an IOMMU don't use the inbuilt MSI receiver and rely on some other
component in the system to handle MSIs (RISC-V IMSIC, ARM GIC).

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c         | 12 ++++++++----
 include/hw/pci-host/designware.h |  2 ++
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 4f3fd688d5..2490dd9455 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -947,10 +947,12 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
                                         &s->pci.address_space_root_default,
                                         -10);
 
-    address_space_init(&s->pci.address_space,
-                       &s->pci.address_space_root,
-                       "pcie-bus-address-space");
-    pci_setup_iommu(pci->bus, &designware_iommu_ops, s);
+    if (!s->behind_iommu) {
+        address_space_init(&s->pci.address_space,
+                           &s->pci.address_space_root,
+                           "pcie-bus-address-space");
+        pci_setup_iommu(pci->bus, &designware_iommu_ops, s);
+    }
 
     qdev_realize(DEVICE(&s->root), BUS(pci->bus), &error_fatal);
 }
@@ -974,6 +976,8 @@ static const Property designware_pcie_host_properties[] = {
     DEFINE_PROP_UINT8("atu-addr-bits", DesignwarePCIEHost, atu_addr_bits, 32),
     DEFINE_PROP_UINT32("domain", DesignwarePCIEHost, domain, 0),
     DEFINE_PROP_BOOL("unrolled-iatu", DesignwarePCIEHost, unrolled_iatu, false),
+    DEFINE_PROP_BOOL("behind-iommu", DesignwarePCIEHost,
+                     behind_iommu, false),
 };
 
 static void designware_pcie_host_class_init(ObjectClass *klass,
diff --git a/include/hw/pci-host/designware.h b/include/hw/pci-host/designware.h
index b461c8fb27..0eab410122 100644
--- a/include/hw/pci-host/designware.h
+++ b/include/hw/pci-host/designware.h
@@ -110,6 +110,8 @@ struct DesignwarePCIEHost {
     char bus_path[16]; /* root-bus path "%04x:00" derived from domain */
 
     bool unrolled_iatu;
+
+    bool behind_iommu;
 };
 
 #endif /* DESIGNWARE_H */

-- 
2.43.0


