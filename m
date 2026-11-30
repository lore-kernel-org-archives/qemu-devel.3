Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ED8606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbFa4mQb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7aV-0002Xj-UI; Mon, 30 Nov 2026 15:02:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aR-0002Tv-Iz
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:57 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aN-0004s3-K1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:02:54 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f0414c1062so64986715ad.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068970; x=1796673770; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=o5X23ptNATjm+BfUWrK+gDAJmjuSe2Qt+csqcUGPXq4=;
 b=nbFa4mQbxPEkMBJArnwHt91JGwI+b3TpLEixRXR/xa9cvn5Cao2C9yPyLMpc5EwMYL
 Xjx4MQdaFDPHX29UhsRLr+VLzcwTxD54TW87t3eUorYHawv1uDR8rAeqNkUr/WB7Ifs8
 rosTZGMuUgf4dZDNIxABSf/waX6V9sp7tFEOnY44uN8fBadaMMLyi8aBt4gvEaBXhu9t
 wh3A0ivkr8cH3V5zYh1ISSzwPBsmr4CKMdSsPpLbg8BAWZ4n1o5A0neLF7hF1/H199Qc
 0Em40M+2q3o8G5dY8dOVrFCRkGWp36cVGu0fXE/8tRtUnWhlN5plGQfrjQk+CzQSO1MM
 mQzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068970; x=1796673770;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=o5X23ptNATjm+BfUWrK+gDAJmjuSe2Qt+csqcUGPXq4=;
 b=0ZZFJj6fqIeXdA8qPKnmi+5jjYhRrXi9pef/z6mzOIWXDD/7cULi3O9Y0sr83RU/ny
 OMh5k88mEolVsPhj6k58hzXv226UavGa/9Wuuktl9e99BaVg5MWnV20TUGQvjELYPITY
 SOer31tgxGQga7QCiGc0nf0I5HtGESf4/qGs7gB5mQZGIt2P92+NsC4SnWVJYzfTOjn4
 tm2Vc/DciT9Y3pXePCm3qEn3Ybns6A8/WJLCxSeVQPAcwM5vu8Aex2Y+v8STr9f7XwLz
 LwtlgrE+AFXoD/3zF95uF5IeU9pOm+AlhGiekV0sBtP4RFDNowsEMSOYXvvXeJygmgG8
 eiKg==
X-Gm-Message-State: APuU4Z/KbCFfOSsaHemYeIo+r+D7eheHbu/I+jg+s+wsQIy08/N85CV0
 DwUGf4ltcpLIcRVjeSH/G96jQ+qFaRPOTb/USx+H0TswxDmRPsBszWDd
X-Gm-Gg: AZFdTZeVuEDZSiR7cGOK87LsBVWd623jAuWZeVHoiAIG0hYgAYP4eEpd+knnGGf8JbN
 7OeBTxx9ctDu9k76hGcL3/4W6sjfEms9MhxTQO9G6lNpXKSS2oPdW3Xj8mUexI6RTzsYg6x2ndy
 rs3fupQxQoS56CRafAexKTOqrFtpa+VyUj4O+NFgQF7HqYz6iz9P5wWRYh+qDPcnr0Hb9I7elWA
 sRYprWkkQMmAtAvznDJd7MrMKs6G47m7/rDi97NRnP4HpXtq811iA/g9d12iE0afiag1w9ihaWk
 l06Fp2I/qkI7ZWWoE/D9YqWLmsM+XrZJBOMCD4sYXqKOwCtY/y5tThb7LuUHwKRGuzpCM9ja2Gq
 mDGGhvkueTMKB9kWX3PXHV8cnGvOhbxXSm7n2nyOZG+6tDgkjQzmHbECU5tSCkpOK71nhQBuAcB
 TPQw9prfkZhqstzQiC6bQGeRRetb0eaAiCjnD3Ja5iytqpOycI5uZ5gassIKH/GGn5MN+zx+jhm
 p3rd63lCKiZ9owLMN3mYoS1tA0RRfrSieOXoNah09Rf7vmFE4O4luRQT85Xunsi7uaJfTaLvpmS
 YoN2hUuUOlB23OdrCCFraH5C3I0g/4QGXk0kAHyVpCyt34Ldu3+GrAYeouMqY7+eqdGBNcZCNqz
 3J1Gf6vWMsnMh8KzuO3NYWQ11neUUiYoHF+uTct/Ugt9W9/Zunrk9
X-Received: by 2002:a17:903:41cd:b0:2df:9556:6848 with SMTP id
 d9443c01a7336-2f03ef594famr297209105ad.4.1796068970035; 
 Mon, 30 Nov 2026 12:02:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/11] hw/usb: Convert USB host controllers and PHY to
 Resettable interface
Date: Mon, 30 Nov 2026 20:02:42 +0000
Message-Id: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJrcCCqxgXDPzVMQZMpyUkh
 LtbdPkt3tvJEBVGfbVTxKqmy1zgLhWNz2F+gHUqJl/7zrlrzdJwNuEIQ0qDvMGAb1wXQitoqXS
 fiKDb73m7/21ZXhjTOaLj+AKxDbJtdQAAAA==
X-Change-ID: 20261130-b4-usb-resettable-ee2416ff5be5
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the USB host controllers (DWC3, EHCI, OHCI, UHCI, xHCI) and the
i.MX USB PHY from the transitional device_class_set_legacy_reset()
wrapper to the ResettableClass interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (11):
      hw/usb/hcd-dwc3: Convert to Resettable interface
      hw/usb/hcd-ehci-pci: Convert to Resettable interface
      hw/usb/hcd-ehci-sysbus: Convert to Resettable interface
      hw/usb/hcd-ohci-pci: Convert to Resettable interface
      hw/usb/hcd-ohci-sysbus: Convert to Resettable interface
      hw/usb/hcd-uhci: Convert to Resettable interface
      hw/usb/hcd-xhci-pci: Convert to Resettable interface
      hw/usb/hcd-xhci-sysbus: Convert to Resettable interface
      hw/usb/hcd-xhci: Convert to Resettable interface
      hw/usb/imx-usb-phy: Convert to Resettable interface
      hw/usb/pc87560-ohci: Convert to Resettable interface

 hw/usb/hcd-dwc3.c        |  7 ++++---
 hw/usb/hcd-ehci-pci.c    |  8 ++++----
 hw/usb/hcd-ehci-sysbus.c |  8 ++++----
 hw/usb/hcd-ohci-pci.c    |  8 ++++----
 hw/usb/hcd-ohci-sysbus.c |  7 ++++---
 hw/usb/hcd-uhci.c        | 16 ++++++++++------
 hw/usb/hcd-xhci-pci.c    |  7 ++++---
 hw/usb/hcd-xhci-sysbus.c |  8 +++++++-
 hw/usb/hcd-xhci.c        | 13 +++++++++----
 hw/usb/imx-usb-phy.c     |  7 ++++---
 hw/usb/pc87560-ohci.c    |  8 ++++----
 11 files changed, 58 insertions(+), 39 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-b4-usb-resettable-ee2416ff5be5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


