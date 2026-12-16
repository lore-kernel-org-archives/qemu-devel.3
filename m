Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540CF606A33A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m2wvDwLb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpLv-0000Xf-Lj; Wed, 16 Dec 2026 08:47:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLd-0000S6-4Z
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:13 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLa-0000LT-6d
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:11 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so17373495e9.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797428828; x=1798033628; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ab6LdJ+h1eWhqFWd3k8j7UrtuEZBApA2RrkGOaKmkV8=;
 b=m2wvDwLbkD5TupDitAjV54I+JDCwKJkj8muCcI37Jg4vfA6vHXorxUfMMwROSEXFGv
 edpvobpJdvkgJwHp4YAkWbuDWIt4i3nrK6nm89/6v4Ts/wCGLlCQKgvYtE0n37jzpXab
 grfB+XzdZ5ccX/pvfdnAFonNNWeWyfVOZQ7ya8a7/dH6X2oWUd3YY8TAwbo6DQltHg9g
 OApK9O4lVA2Oax2vrDVNm+v4X0kqby+yOFxh9NgfC0/WjVHgJJMlETGqV90OKyaUyqIM
 Z41KDx5VN24DJiMQ0+6n9J1Sw7lUZcuc9g9z7uLGhLumb8pDdECB/unovaVapC+2zrFz
 IEYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428828; x=1798033628;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ab6LdJ+h1eWhqFWd3k8j7UrtuEZBApA2RrkGOaKmkV8=;
 b=KVP/DeVqqtgwon6GebeWKFF9e0t9HPkEZTrL10U6WOgS40Mtiq5os3UbJ1TLnTCceG
 DSW0tcSvVTwC3eh0ekEwQy8DM2CYr654BxOqFu+xd8fWRdEwgzubBUGyz4iIoqmg3+fL
 hfMX2BMSs5rn7NO2DLZob+73+zwsKSDqVO27Y00/gy3Y6NkJ4WGsOV7Apf4Brx+5pie6
 UJqOsxVwj3428hE06DCTISSb/hbxwsRf+XLocsI31yW8WY/dDIgngkUTRQtMNzsRdgTD
 /4mniIDRVk8++TRHf0sCMSoZKeywluIKwwFr4+MttfAM9goI+uoQqPqFHSYWGFRLV6up
 uCyg==
X-Gm-Message-State: AB4q+uGi7gFK3xi0QrcTLV1pEjESLobT4ns2crNtYH1UwclZiucR7bEI
 PyZATT5Um0J+MmOvZLFb8RpprJ2PSbFulg9wnAMl+IXKT7j9J7fOEYgc+GTjiDNZcXA=
X-Gm-Gg: AZFdTZfl9rT/dTUzXmMHpBfcvMUmZvl9nqU6NRW4bJ7HZUKReUjObc3+HzLhBb6ZgHS
 dNw51RJKDO5+O6SHkZGx2t7L5JZr00tz/+Zow9ErstA2egfA65zERRmYxWW6O+LMcqlCdZjqyCh
 nzTEQGKvMFwFuJSEmMrFBLfCC9GzAfwD5jvHYeMP2usNdBS7jnEq9K6HQ7t4H5BhM49uTXKR7yY
 t0Rm11sWC1LED79zGaBClk3leP0zNiY1FdJm/tz9NrjwE8GKMd9hKaJAVwxn9w4T0idyMae5xa8
 j0rnKdzw3fTh8Qx4A+S8fLS2I6wUClqObj7vUb2fJLI+knEgGL75zW0pesYWo1BGFZ2pxirN912
 H3Hs4JY3USJBhdHQ7H7zGXuVykaX6OpPSnMzk0CoComANMBBKEALBkLrIOwqBqpkVfuf1Zu3QyN
 gInAI86dTBHZVMZbsQvhL8p1mjE7SH1D8sEBVU2jCuKXvRIDGGP1kkplFFKm0j89yHTFEmauE8k
 kkCDqW0IS3+42VpS3b9guI29sfEocPF3YXZqu6BfNxV4npxmrRFU6L+MZ67cPeFxINnzOK4brtl
 b8ZbVGLgUx3cVh3YFR+qTZhLfJ6tURDfFLzLpV/QP/EywLk8Sy6Dgw==
X-Received: by 2002:a05:600c:348a:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bd936c96efmr47395385e9.31.1797428828297; 
 Wed, 16 Dec 2026 05:47:08 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:47:08 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:54 +0000
Subject: [PATCH v2 1/5] hw/pci-bridge: Add pcie_add_dvsec_capability helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-1-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32b.google.com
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

Helper for the Designated Vendor-Specific Extended Capability (DVSEC) as
defined in the PCI Express base specification 6.4, section 7.9.6. The
meaning of the capability is vendor-defined, and will be used by a later
patch to add the Arm RMEDA capability.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci/pcie.c         | 19 +++++++++++++++++++
 include/hw/pci/pcie.h |  3 +++
 2 files changed, 22 insertions(+)

diff --git a/hw/pci/pcie.c b/hw/pci/pcie.c
index bd00305ecc..68b397d4bf 100644
--- a/hw/pci/pcie.c
+++ b/hw/pci/pcie.c
@@ -1175,6 +1175,25 @@ void pcie_add_capability(PCIDevice *dev,
     memset(dev->cmask + offset, 0xFF, size);
 }
 
+/*
+ * Add a DVSEC capability. As per pcie_add_capability, the caller must
+ * ensure (dvsec_length, size) does not overlap any other capability or extend
+ * past the extended configuration space.
+ */
+void pcie_add_dvsec_capability(PCIDevice *device, uint32_t offset,
+                               uint16_t dvsec_length, uint16_t dvsec_vendor_id,
+                               uint8_t dvsec_revision, uint16_t dvsec_id)
+{
+    pcie_add_capability(device, PCI_EXT_CAP_ID_DVSEC, 1, offset, dvsec_length);
+
+    assert((dvsec_length & ~0xfff) == 0);
+    assert((dvsec_revision & ~0xf) == 0);
+
+    pci_set_long(device->config + offset + PCIE_DVSEC_HEADER1_OFFSET,
+                 dvsec_length << 20 | dvsec_revision << 16 | dvsec_vendor_id);
+    pci_set_word(device->config + offset + PCIE_DVSEC_ID_OFFSET, dvsec_id);
+}
+
 /*
  * Sync the PCIe Link Status negotiated speed and width of a bridge with the
  * downstream device.  If downstream device is not present, re-write with the
diff --git a/include/hw/pci/pcie.h b/include/hw/pci/pcie.h
index ec25e7a7de..e19aa6973d 100644
--- a/include/hw/pci/pcie.h
+++ b/include/hw/pci/pcie.h
@@ -133,6 +133,9 @@ uint16_t pcie_find_capability(PCIDevice *dev, uint16_t cap_id);
 void pcie_add_capability(PCIDevice *dev,
                          uint16_t cap_id, uint8_t cap_ver,
                          uint16_t offset, uint16_t size);
+void pcie_add_dvsec_capability(PCIDevice *device, uint32_t offset,
+                               uint16_t dvsec_length, uint16_t dvsec_vendor_id,
+                               uint8_t dvsec_version, uint16_t dvsec_id);
 bool pcie_insert_capability(PCIDevice *dev, uint16_t cap_id, uint8_t cap_ver,
                             uint16_t offset, uint16_t size);
 void pcie_sync_bridge_lnk(PCIDevice *dev);

-- 
2.43.0


