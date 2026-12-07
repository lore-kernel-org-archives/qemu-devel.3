Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F080C606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lja1mJIH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaN3S-000600-2T; Sun, 06 Dec 2026 19:58:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN32-0005oO-QU
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:48 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN2y-0004m6-E4
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:57:41 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38747f42472so4536365eec.0
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 16:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796605057; x=1797209857; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2fath2f8eCCbUBU84EBM0Jha/k2kpxiDOjk0ZKU6IL0=;
 b=Lja1mJIHfWy8C86sNGDgl/VwVILc1IPHQQmknq3kCtLGQVZwxJdU5GvWDiwTzF8eGr
 vm3kqcOEFV8Pho3g1lmXIJ1kaVR2uhhWo5p6jORfqlKRbeWKIQ/QztX8T2tYeMsemNUX
 3PQ07nbItP9nTV7Mc4tJCzQEluGCbO2hyFxh4XjWHS2xp/52dwZOrSS8g5YRSgyryMl4
 if7yGR0lkXskNkqTyMZFBZRq5W8VOa8+z9K9/2iGw9KILudOa3jQa8HfPtyu4U1n6RHu
 hvb5tWpRr545+C4pR2jvq+SCfYKBlZEehEmaPPxIPbixEGkFs6USkTDF++ZFL4phCSHy
 jseQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796605057; x=1797209857;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2fath2f8eCCbUBU84EBM0Jha/k2kpxiDOjk0ZKU6IL0=;
 b=k4R7KouN8W47iDzwyqBHjzB9reR2DNzCoocV0a7uBhnDkbS4P0Jr7mIpNo1a88p3uW
 N4OWTMjuXOprO89PzFllo21d5wesFBGvzwO29I/SUxoPNY1Y0VMkwvNSZAoJ5QGtK1R2
 Ftkx7S+0rBLJeO4EpDKZ15euIPZbTQh6KEuwjHyyrXuW6f5yOTFWkiWhvorsqYZq6yhf
 dEs09qkSOmQlTy63Y9ehd4ojpXXPxtsteDy+YFp9mQTk6quTeH8tuqrkYVdEtMFj0VuA
 tMop70hOKSCGpLjOWxdiLBgu7WkIjpILICdTRUmLLwZtyuo6E3AMDAoPqWiHvDG5oMxH
 ltxw==
X-Gm-Message-State: AB4q+uFIkXOpCu6q/fQBgjklK5JPAXP73bMI3TuxkmBHA2mFgC1MK031
 8zC8siPlCqlZNmkjjdDb28ugcNgY9JLP/g33qpY2R8NMCi5fcmsZrLUM2eUZQA==
X-Gm-Gg: AZFdTZdGTyz+L98VaTQhR+Ik9A+rqGSg8DMerH6eTC2e8Vr2OOfUWjQJc5Z8/ozzLAt
 Yuqg6SBBmBUQUAG/pfQvpISlaG7jPNujdL/I03pOnhRGYsD3i1DGXV5WLPNQRDsbqEHFbJhjICQ
 CStWR/zSgGHCMYk8eZhVr3MfYd2GOC0PgEgQzRkLOo7Y7EW+IlFDitub5z8RdHiMq1+wn8GjLw5
 qWLPfY9tVGFk3f6br2bnMy6vkLs8yE0tg0Q/XlYDVD4cWEQJBEC0+cOVKG76Si2p79kLs+H30Q5
 zpbYrLsoAoGC+30VMcpIqRc1hSB9hXYXb0s00/VaUoruuH1o4qJvbiP5AM4RRAHvnd3Ul3XToZ2
 1/S8mRuK5K1hVfYw3mBpG9MaoQLXeu/iSdv+FsBGNk/AbmSsNiIqivMFy+ScGFGvllFGcPwmJVT
 Q8oFd6PAEUHtXGXl8Pm+b4v2wm0b8ig5E2GGyNNkmNhd1V6b6plv3XVS4fbQPU1dbQIqFd0FeM0
 3sxAKycm1Arjy0M2le/9j4oyevUK7kSVZK7U4lD4OdbIUONp3qQQe1A4D5jMj2HN975P+AsninU
 qq1p4g1RU13mAxdldfpO6OxNBgPbInd+z4M+AY7RHW6h/8T91JetiaBLMHMC
X-Received: by 2002:a05:7300:cd9a:b0:386:b526:24d1 with SMTP id
 5a478bee46e88-38752139bf8mr11438807eec.9.1796605056588; 
 Sun, 06 Dec 2026 16:57:36 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm36410634eec.26.2026.12.06.16.57.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:57:36 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [RFC PATCH v4 2/3] vfio/pci: Export raw config-space accessors
Date: Sun, 06 Dec 2026 21:57:23 -0300
Message-ID: <179660504317.2273589.14858104366397668159@gmail.com>
In-Reply-To: <179660504317.2273589.15106838060069064594@gmail.com>
References: <179660504317.2273589.15106838060069064594@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=gustavogyn@gmail.com; helo=mail-dy1-x1331.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gustavo A." <gustavogyn@gmail.com>

Export vfio_pci_config_space_read() and vfio_pci_config_space_write()
so hw/vfio/pci-quirks.c can do raw config-space accesses without
going through guest config emulation.

Signed-off-by: Gustavo A. <gustavogyn@gmail.com>
---
 hw/vfio/pci.c | 8 ++++----
 hw/vfio/pci.h | 4 ++++
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index a4c0b77..2aa6615 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -1142,8 +1142,8 @@ static bool vfio_pci_load_rom(VFIOPCIDevice *vdev, Error **errp)
 }
 
 /* "Raw" read of underlying config space. */
-static int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
-                                      uint32_t size, void *data)
+int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
+                               uint32_t size, void *data)
 {
     return vdev->vbasedev.io_ops->region_read(&vdev->vbasedev,
                                               VFIO_PCI_CONFIG_REGION_INDEX,
@@ -1151,8 +1151,8 @@ static int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
 }
 
 /* "Raw" write of underlying config space. */
-static int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
-                                       uint32_t size, void *data)
+int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
+                                uint32_t size, void *data)
 {
     return vdev->vbasedev.io_ops->region_write(&vdev->vbasedev,
                                                VFIO_PCI_CONFIG_REGION_INDEX,
diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
index 7ff52e9..a863696 100644
--- a/hw/vfio/pci.h
+++ b/hw/vfio/pci.h
@@ -230,6 +230,10 @@ uint32_t vfio_pci_read_config(PCIDevice *pdev, uint32_t addr, int len);
 void vfio_pci_write_config(PCIDevice *pdev,
                            uint32_t addr, uint32_t val, int len);
 bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp);
+int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
+                               uint32_t size, void *data);
+int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
+                                uint32_t size, void *data);
 void vfio_pci_config_register_vga(VFIOPCIDevice *vdev);
 
 /* ROM */
-- 
2.56.1


