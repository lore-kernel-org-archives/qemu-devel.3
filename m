Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C49606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=UjQolbNy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNQ-0006Mg-Sf; Tue, 15 Dec 2026 14:39:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNM-0006IG-48
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:52 -0500
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNJ-0007tY-5Z
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:51 -0500
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-4b28d9537bcso781890b6e.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363588; x=1797968388; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x5GOfjYGlyUsRMZ/1PjnRkHWWuUGoNzzbIY4NgXE9k4=;
 b=UjQolbNyOtHRT62OqmUHfveJlUwjjJWuyNPoThG6pThN4915yhDQoaQy4eQeBj88ja
 bKTqo4U12Zj8GOLPzrvFW/AA1YlQPTyIKYeM3rCgoTRCZ2CY9MQl45wNQYmgTwUDA2Pk
 lbOyabKhCp2frgPHfjPtqUbs7yX89Wv7CUiyyNaz6pv9+ZJDPT0JJikNrvRSW2cY28zQ
 /yIMQ9c5dIidP9zELXWJ6qs3EmZjtdmtEekOVd4KYmJhEYaWM+okxT7X1VT/ef8QfISy
 3LDxeGzq95+ggrTGLV8B+NuAmXMH/AZJ1GMwxtx98PfpvTQqYPyPhX4p1OeS2k2U6Bpu
 iC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363588; x=1797968388;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x5GOfjYGlyUsRMZ/1PjnRkHWWuUGoNzzbIY4NgXE9k4=;
 b=cY9kbkPp6mHPsFhhlN7+O2ynBdDyoNIKzzMPk0ED905MOBnCKhNillVWuClBB+hIlK
 Rml61FxCE0coHF2O0jqoVW0IbLLOUuB9Te8//GyII08ngJ0aN6BUW0XcX5xpi1udRVcs
 Qz6ZVpMfzci0nm1QS/vkjr9VyERLbmlfVjKq5Fl+U8b3lXLk2IVfQct31TJbit9tcgVV
 0Sv1upfDrlZAaeKTrx7c2s+3yZ9T9Ia3lp3UQtt5/MbsyW0gZ/6IlJ/dtITCwbJmu6BJ
 9kK1sWzFoD+KlFH/fPM4oZJtcDXKrOof5pnJ6CW+WuYcJ/agVmaBs59d2yrF261IfzG4
 b6xA==
X-Gm-Message-State: AB4q+uGJYD43ktPKSNF5hIHX6bqQIKkPbd2Yv6UUyN6WHVJy0BHuP42N
 7h/CGePyaSs30gtOwd1E8Qhcb3AgvSdpBVVKimuyvUHuHsIoEECL5+Wtp6TFX50VxY5b3Roz8Vw
 4XNoYRSM=
X-Gm-Gg: AZFdTZc6oFWBlvFQHgfYuHvW8sKpwTAMtLYWvuPdEzAAaOKi/iFnpC3G4B8cydRYcIi
 qpP1ixez0ROhiiqzsHiA+jsijz5LYyetwMwpzuvbSktVaI56QefREMdXaOaIeeQbx2ens9efMWC
 6UQmU6+2N0+EAf6CNDUfrfTgclKJk4BXFUPZuIWEt8DUW4kTr/0Mdj3gIwG/A/S9vnykp9wfit6
 GKILVj3t5IInIxPEa59jVTVanRK295aWV5Her/wODSv/gG7/JXBV14jixufHCRKOJa7ZJcy24JB
 tnIyPVQxqLYGUEL0YKA/pNBPi+U4WHedrU//asCTSx63NuYeHKElxBkp/ElcdMJRxEgMjMfwxFT
 0sP46xp6yQQ6+J8Mpr9PVRmWy0rQESUYvdbp/ZMfHlWrdhJSmIE1p3BRLzMwFlpEXiiHSzfO565
 9pTKCiFYfAlQSSFNJDDeGOsGsn7woXQUiNM3FoS2cHYs5wknsQKca9Ft/N1K69pCrvJP6I4cB8R
 aG7E+JauBsp+KSEDH6L/Xb6O8DqBxEHV+4qit9XFBouXqgw4gXmNeIpFj4e8eYW4PnUbMGN9DIg
 EfDTG0b6i5zhmbsQXGDZeMB+dz4ILHhN9+K2IGHQPmD5d9mcxD4g9gLhZ/sZCBIueY9ZeMO1/m3
 64ug=
X-Received: by 2002:a05:6808:5396:b0:580:3726:977d with SMTP id
 5614622812f47-581f1d7dcc4mr504327b6e.9.1797363588070; 
 Tue, 15 Dec 2026 11:39:48 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:47 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:38 -0600
Subject: [PATCH 17/17] hw/pci-host/designware: Support 32-bit I/O addresses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-17-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::235;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x235.google.com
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

Support Designware PCIe implementations that have I/O address space
beyond the 16-bit range (64K). Advertise 32-bit I/O addressing and
increase the PCI I/O space region to 4 GiB.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 66143acf43..cd7c772f64 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -534,6 +534,12 @@ static void designware_pcie_root_realize(PCIDevice *dev, Error **errp)
     pci_config_set_interrupt_pin(dev->config, 1);
     pci_bridge_initfn(dev, TYPE_PCIE_BUS);
 
+    /* Allow 32-bit IO addresses */
+    pci_set_byte(dev->config + PCI_IO_BASE, PCI_IO_RANGE_TYPE_32);
+    pci_set_byte(dev->config + PCI_IO_LIMIT, PCI_IO_RANGE_TYPE_32);
+    pci_set_word(dev->wmask + PCI_IO_BASE_UPPER16, 0xffff);
+    pci_set_word(dev->wmask + PCI_IO_LIMIT_UPPER16, 0xffff);
+
     pcie_port_init_reg(dev);
 
     pcie_cap_init(dev, 0x70, PCI_EXP_TYPE_ROOT_PORT,
@@ -903,7 +909,7 @@ static void designware_pcie_host_realize(DeviceState *dev, Error **errp)
                           "pcie.reg", 4 * 1024);
     sysbus_init_mmio(sbd, &s->mmio);
 
-    memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 64 * KiB);
+    memory_region_init(&s->pci.io, OBJECT(s), "pcie-pio", 4 * GiB);
 
     if (s->unrolled_iatu) {
         memory_region_init_io(&s->atu,

-- 
2.43.0


