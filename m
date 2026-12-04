Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D17606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxCxQUa+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM53-0007gG-63; Fri, 04 Dec 2026 00:43:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM50-0007e3-Bh
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:34 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4y-0001ln-H3
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:34 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso401739a12.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363011; x=1796967811; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5GPNaQv3g6mRntPh7AL+gURdBVW5VajFlNlsd9gwFDI=;
 b=XxCxQUa+evg6ziMRB1IJitjXv3/+o5skQ8xmKI2ntmsrCEe4qzcSWwz4lMFIYvl6Vu
 qhlX8xdblOoKCsZTdVIiykNMktKsvAGH4r9kXuDSBCFuFNcWnu3G/2gcTbahuc+l4ZFp
 R49V9/n7iSToTgcnGyYKBen567HIcJlvK1yGk5+SHlUhqVCVsdnDZbOfu5apW9JvuIF+
 1AOAjbwR6ip7JU7Thmj4ygf6WzWVYcDEffeCYSl8XqlqAVhsmtSKDPS5DGOQvVCU46kc
 2kwfxjs3Iwjv7i61TE2K2pKC++yGO+xZPdQxofYtsxX0huk18AlH+2ZxtR6jeyCSnWI9
 Alkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363011; x=1796967811;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5GPNaQv3g6mRntPh7AL+gURdBVW5VajFlNlsd9gwFDI=;
 b=oF8xh+IiscamcHGGc3LtHh05Q2It362ptTfXA+rCRfQ784woH2logKnL8qYWpumpy9
 Su0PFpekHGI23Dl/oLsLTEztcJJQnTtCwQg0OWUiX+KtQkcgi1sV2P0Q3A9HdApCM/mf
 eIAfbSpw54HGZ/tGOnu18LJ0mYwotaafts5drbFqsfgpvk0cr25uLrWiOVlLYnzE9LBD
 xFbO4hoKw1w8YJWVuGXYNrOjhVtMNoVmWjtgxxF2Em1THnxBBqFsdWsImF8ZlrpsjPVe
 RRqvZyPhOYnBFg5UGNoBNhTt0EJllxmgB0/JDhwNQU7+J2WXfrbVZPvSGvOvVYdn7RrX
 L+5A==
X-Gm-Message-State: APuU4Z9BqrDMJ17pr72ccsoms+AmGwP1b0h/3OTSy6knvNUdHfySw7UK
 WFoE/baRZpzBS63WFqushZk/V3hbj5DCbvtwdzY9pXzLzlR1zlPcnN6p
X-Gm-Gg: AZFdTZeoEUL6WwO7F4mBOxETTA8BWQwgHY1HtIRl+HW6c8Z4TAXL+ybOlxlMEtOFtWg
 cJB9+vxTdim+pG/DngZWxpotBrhy7/GMDIU2d5wu0RVHJhYCKm1ScthwpWnJnUVfqxvDvpNUACx
 Amj9yVFUair6+/x4otHuoVCSBN58IT0MCayS/3N4iHu8x0cDsFzL6kwrKtVRf4nU1y5ePSEvZk9
 FAi9BJcHQs03UV5MOaZuud1fRa68p0PJabbpot5ZzFtcZ8tSTTfCMfOlfNy88VJ/npoWtHemNG9
 vWQWrV2O+/JVh7IFF43NP16rhIcmnwTTGYbO2z9RH12oJWo8CWu0D4Jv++NKD3i/6EnYA4jetCr
 FBisQcMwWzgTE/d3UJK/StT8Jv28b7lJzhKY/aoXddrJzomGc6EohFXMoT4ntT+UPpkm1P0UaYC
 JhKG05EoNySxq/zkpODPzioSm3CJ0pkgIbD0EPG2qR8kDjH1mNQSj7NKnWFEfKndxuxU6E7FCF/
 NILsYV3ENpwMhQklTk1W4naSVZcLPE3m9VuGRweYpEw6UXMTq6osB6OZVos5sPuG6Fgso8C4u8m
 6vo6/S63L4HiqOHFtDm0oc7XqcwoNg6/JvR7TYXlBFXW79vrIvFejliauBFl6vbsSf4F7jK+vRm
 Azs55+YJo9ha2jAHEwjWWzqS6MZd9c84=
X-Received: by 2002:a05:6a21:a98:b0:3fa:5900:6e4a with SMTP id
 adf61e73a8af0-415635f549bmr1158156637.51.1796363011222; 
 Thu, 03 Dec 2026 21:43:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:43:26 +0000
Subject: [PATCH 3/6] hw/misc/iommu-testdev: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-3-570848db8663@gmail.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
In-Reply-To: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/iommu-testdev.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/iommu-testdev.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/iommu-testdev.c b/hw/misc/iommu-testdev.c
index 15eb6de78a..ecfb86916b 100644
--- a/hw/misc/iommu-testdev.c
+++ b/hw/misc/iommu-testdev.c
@@ -272,9 +272,9 @@ static void iommu_testdev_realize(PCIDevice *pdev, Error **errp)
     pci_register_bar(pdev, 0, PCI_BASE_ADDRESS_SPACE_MEMORY, &s->bar0);
 }
 
-static void iommu_testdev_reset(DeviceState *dev)
+static void iommu_testdev_hold_reset(Object *obj, ResetType type)
 {
-    IOMMUTestDevState *s = IOMMU_TESTDEV(dev);
+    IOMMUTestDevState *s = IOMMU_TESTDEV(obj);
 
     s->dma_vaddr = 0;
     s->dma_paddr = 0;
@@ -287,6 +287,7 @@ static void iommu_testdev_reset(DeviceState *dev)
 static void iommu_testdev_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(klass);
 
     pc->realize = iommu_testdev_realize;
@@ -296,7 +297,7 @@ static void iommu_testdev_class_init(ObjectClass *klass, const void *data)
     pc->class_id = PCI_CLASS_OTHERS;
     dc->desc = "A test device for IOMMU";
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
-    device_class_set_legacy_reset(dc, iommu_testdev_reset);
+    rc->phases.hold = iommu_testdev_hold_reset;
 }
 
 static const TypeInfo iommu_testdev_info = {

-- 
2.53.0


