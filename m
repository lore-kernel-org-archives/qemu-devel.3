Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D606606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AyXf9ucu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaifo-00082R-SW; Mon, 07 Dec 2026 19:03:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifn-00081c-8V
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:11 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaifl-0005pc-Kn
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 19:03:11 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so4407266c88.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 16:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796688188; x=1797292988; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=On8FCToAN611ZwsYDnsT3WtydHnkQUKjzZk8eQRQG+8=;
 b=AyXf9ucu6mke0WS+bKvCTxkizJb3jD8ckWXBJtL+4ly3xeJUkk6coSymsYWDgecjP5
 R6nzF5yGpmDcgYnki6wrQaVpKkD5olW6y1K5D+C/8rW1vwDIdWFAdhrd2EYCdwFrArvN
 rEvUkOrMA9MMdqtgEdHzYlOISqAFvMerFcbmn5A5chaK+wpPRuQiH6ivu5VFKfTXQ64C
 d7/mL2SK3DX2aHuVh/Cp87Y31XKbO6I609osgC7fYD9ThlNermHiMXB8CEKNk6ASDQ4r
 pVB8qK7/e+9Ywl+/RaGcNFa/NMZmOdY0O9WgiKEtSMtsXAq/gENfACQSewoJ+2XJMeAB
 Xu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796688188; x=1797292988;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=On8FCToAN611ZwsYDnsT3WtydHnkQUKjzZk8eQRQG+8=;
 b=SAQABGHNAJXtjifyAt8C41aehtOyRE9BdGlMWZEL9exErnvCS1vN36g3gLsuPty/QJ
 CEsfiCSV5c1djMfH9H64Ww3HZAnoriped4SQbAR0N+x8pfGYRz50/E+UVxuOyCaOadlf
 rAkFs+amrQznzgv135jft+ZdU9TcPdwBIb0D1yAg/yCT16H2p9PBGBlvEzXenmyL/5+/
 a8LZH+lAqUjf/aHos6yAtnZePFYdj+BV5XrijPUZOROL60+ImmnxmsQlKsP4SlmLyt5e
 1IZFDgRC+Hy+s1HKF2FCBDEfJo9m+uqf1cPaxfRLkAFC9J5iQ5tSIe4QF3LgYshbYVeg
 XvHg==
X-Gm-Message-State: APuU4Z8Gk/m8pEglfWa+t3MJVmOnkVdaAAjmS/tXyn1cUrQnyfGaKRrI
 HX0c9JsNtCck4Ct+MAIq9QreRho4HeUajTszgyUhPx2o1KFWaAkSOnG7
X-Gm-Gg: AZFdTZdv6pwOFNAeIav/Ak30Pqj1x2GDBMtyKa+LSBxqTW8B7GabUqIi7NHLcZAQi7J
 YCtOFGvT2P0aDNUZOhDIG48K3fpnx4bNtYsQmMWZzvlcBbd1JKEO5YoKaBowWbbN+5MR5xqkq1a
 IZz0GZRSrs5URIxbu1lZGKokv2gA1jQ8u5NRhTh2iWeeZz5O0jR/wOu8a3L2F02ZDBGAwIU6ATS
 F+uA+WSNKZJEzhk56RX+sKAh1xR9WCFaw2SadyU2Tc+USznnrHQ5ZO0NrY97rfzsCHPGRLx21z/
 H7+G+WcIvwY77aI9IQRzbl1YCj4kvSwX0Q+sVY2KU4bsIrqmNSvryG8DFUlLKQawiPKMOGn4cTi
 XV1cKsgc3oiCSHKeISEsQ3VFOcntEpW10C1tWvfDAWEi/j1lgWB6XTJyASTs0do4flr8xc5GOnP
 uCw0YFVu6asAy8cAsXzJzSDGWYAGQyCpW5jzu7jdWmOpBakSrtFv0yd/i++2iqNuWPwQvm/UFyH
 KZi3eDP7qm0YzuJTWPoY3oLR1wWbZTp7GxDpVp7SSVM1pKZZw==
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id
 a92af1059eb24-1b5d7114b45mr11392275c88.29.1796688186937; 
 Mon, 07 Dec 2026 16:03:06 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6487115sm37244485c88.15.2026.12.07.16.03.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:03:06 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: [PATCH v5 2/3] vfio/pci: Export raw config-space accessors
Date: Mon, 07 Dec 2026 21:02:32 -0300
Message-ID: <179668815252.363858.14308394144833402068@gmail.com>
In-Reply-To: <179668815252.363858.34927632608875240@gmail.com>
References: <179668815252.363858.34927632608875240@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=gustavogyn@gmail.com; helo=mail-dl1-x122a.google.com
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
Reviewed-by: Cédric Le Goater <clg@redhat.com>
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


