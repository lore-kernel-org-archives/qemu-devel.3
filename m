Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79215606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/1evibF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM57-0007ja-AT; Fri, 04 Dec 2026 00:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM53-0007gS-CX
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:37 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM51-00020u-K8
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:37 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cde4b4e936fso909200a12.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363014; x=1796967814; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xGc8SSgcUvekAuHHbaWyc5Cf/jQXwbym65TbEmNUTts=;
 b=p/1evibFhBVOX5TDaJfM+64q+XUAen/0U1GYY0fyziK8Jk4HmFzXdW3vE8dE1kdWSP
 DtMV5Bl2KwEOAkuu0ralHeCHe43/Rjq2ilb20YBpUXI0g9YBiyBVDNqXlxJiyBIeOWOn
 bvOsVYtUtohqQb7ZvTsiLnXumq4CRw+6e7N/tZhSQ81LJyzth7KDLhw8zYbInjcjv5Le
 Z++TM8tU2ae/CckuPUXeIoEiBxLQf7MFlEFlmUvddiahxLwFgxuAVIM4KAQ7uyH9YKzo
 KFBNmTRU9lbaYfgH0baz31Zb+dPDSghoT7U4CycI0Tw66+GtrnEEeQXi7Qq053Ha3L9b
 4Nvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363014; x=1796967814;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xGc8SSgcUvekAuHHbaWyc5Cf/jQXwbym65TbEmNUTts=;
 b=C/4T4RwlNMQDo7ZFDlBL/ViL55Bc1lsY+nBTiStGP5q4sy+Hq3r5sRNG1Z4w+W6LfG
 yjOMYVT8MblB+4bPhSST58n22zBBoohGciXBK36W2UUPgqqC/p4aPSANn7nHlGYovGUM
 mhPpqfXvlBTrTmuBPFUSHD3jPlN6dMnEE5zmcn/Ij1epUH7ZXbNKzWblOQCUTeTVO+XF
 dHNaEKGH0L1CRD9TOmVm921rUdSmjMe6NFyEVQL3RVweVu7WE9YeFCJA2VAuEH7f0Sx3
 2jCIrA/UJXXV9d+TNRjCRq50nONJnRgNYcqpIEXtB6GDnejxd6wOM4rKzWiXGzqXMd+C
 /eAw==
X-Gm-Message-State: APuU4Z+ozRWnSXzoVzWC5UAKs0YgHxuDG9DZtzc50WzeoEsOS8Qs9gF0
 cg/kdM/nt0eCw11cdUw+jT+KP131Emm4JrFr4deuaVhp1YGi3EgPg/Te
X-Gm-Gg: AZFdTZej1zPYZpyIRqRbp/K/DZjhWEwuJBnqxCQY9jVwVkFH3RnUlsybIT/zGYM04o8
 sAZ31JgQwnWGjejmGRo6wCnDKbjhxhHFAW+ny2w6lJH6EjMo+R66YB2wi019tk/9dUYzk3g6doo
 ilI04PPRDk54znVtisyHp4iDQxVUMT8os2lHRFVHC0oXQ4SP/40RAwSYeohW6PNTLitRe2nlyxf
 ncMrbEu0jFXi/7Dnm4s+66y4Kakc1BJ46M3yZODdzJ1U6QXEbDDcFeIco+1nYy+c04vPh+zN+7Z
 sxCz9XYYxD3rVISxxixjc0YzZ+9ccisOHpGSfJ/1gqr/cr3CdOka1ux/xHKA7su71hPXHrCQwQG
 n7l7XmAxxL6YQtCSYMdMxaQZOqte3o+BN6zUKnPXGrqDmdez/AhqQJEbKWlwHWQtu3WGasCtFzi
 8+wYDhjctReuOAARn/gD/JS6uVHn1UwVDtoOB9SuDhOAgUUqDX2F23lf3oU9r3Wc9ngY37mK2KA
 4jNcKi9zD3vzRpuBzBvMER5XqkW3SVpaIKgedMEILqWk7IJx4lZLA5g4cq/ooR5bJx8aMi1YwMS
 /jRmboM/QlPr+WK1oX4DXe6J5u3Ja+2XdnqMyeToaWAhb3DODDylICJ7xw1m1a3qrldLO1G24t1
 hBI0VAJNQXc9OVDwtG/Kqoos5hd3PTHY=
X-Received: by 2002:a05:6300:218b:b0:3f8:beca:1034 with SMTP id
 adf61e73a8af0-413fb3cfd8dmr3398553637.46.1796363014222; 
 Thu, 03 Dec 2026 21:43:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:43:29 +0000
Subject: [PATCH 6/6] hw/misc/pci-testdev: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-6-570848db8663@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/pci-testdev.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/pci-testdev.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/pci-testdev.c b/hw/misc/pci-testdev.c
index 3c3887afe0..5e28cf595f 100644
--- a/hw/misc/pci-testdev.c
+++ b/hw/misc/pci-testdev.c
@@ -320,9 +320,9 @@ pci_testdev_uninit(PCIDevice *dev)
     g_free(d->tests);
 }
 
-static void qdev_pci_testdev_reset(DeviceState *dev)
+static void pci_testdev_hold_reset(Object *obj, ResetType type)
 {
-    PCITestDevState *d = PCI_TEST_DEV(dev);
+    PCITestDevState *d = PCI_TEST_DEV(obj);
     pci_testdev_reset(d);
 }
 
@@ -334,6 +334,7 @@ static const Property pci_testdev_properties[] = {
 static void pci_testdev_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_testdev_realize;
@@ -344,7 +345,7 @@ static void pci_testdev_class_init(ObjectClass *klass, const void *data)
     k->class_id = PCI_CLASS_OTHERS;
     dc->desc = "PCI Test Device";
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
-    device_class_set_legacy_reset(dc, qdev_pci_testdev_reset);
+    rc->phases.hold = pci_testdev_hold_reset;
     device_class_set_props(dc, pci_testdev_properties);
 }
 

-- 
2.53.0


