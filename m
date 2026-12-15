Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C51606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=bEgo6+sr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNB-00068l-NP; Tue, 15 Dec 2026 14:39:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN9-00067L-Nn
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:39 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN7-0007oK-EV
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:39 -0500
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-4c5d8c7f326so456453b6e.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363576; x=1797968376; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3JdFBQTSsTps6tQtdx9tuBRxTCxyp/TOi1NwadCmpeA=;
 b=bEgo6+srMB5sEzvlTFQs5D93OW9WvudmwSZoQxwziTQmEmjPXotjDHGFEvt1E7zTVC
 DgbgLRfb5fJ/Cd5ZGm8UKdgLe0CtmlHUruyKF2cb1Oqp5j2fVpvauwF37eso49sBWT+U
 hSUbeodVtEVvX4vSuIa0dxog0iugY1+a8525AYBs49cZPasyEbtqJPvc9sJDn7iLwZPL
 Xitfezgfk+d2DkKttGeeJCmFkq9c+1YbJBLttxjY1xq75APcPOo3667AWmLpPSSPbWlG
 sFB3CtSTIaZjgveFfAzL2yHDM/I7Iueebmd9O/G9QSgAEvGkmqwEcalATNhm6wX3Hh+E
 u2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363576; x=1797968376;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3JdFBQTSsTps6tQtdx9tuBRxTCxyp/TOi1NwadCmpeA=;
 b=qqCfHgKP7jmbA5NWNvR8Ar0TtiXdY85loSfBt8EkUkKj7U7xj4/WnpCPJdYHBbOB+4
 4wZ5OvgDOeorcf63E9JcOZT9gn4ehB4wdWBDfixVsG7xX1Z17LG+qg5ZI85OGY6ImtsM
 /6Rd8qPaqMf78gu+3ZWNrwtzyiZk8YswsHQ0hilCBk53lNhMTFvB07YP+S0e2qqk01k9
 lCQusoF9FzzjB/ZUlQPbBnUPRwd9fQKqYpGEYTiTko97aVgzhsinPywXRL0Iod4TWo46
 9ClBLzRbN+J68e46elziAIno+c1CJiKPGNHRcOydGHZDHtJcD1NDRPTlCnc731zJHkdm
 anIg==
X-Gm-Message-State: AB4q+uEybdrlV6OEVDgsL6mcb5Clwjc5jwAHW0+94R6VB5IU3iQpTbs4
 3gISKsPIEofuv+RG54gJt26Hf2MVgOE5c2ARKfHxiBouV1S2ALuGp1xZT4pdPJmavnU=
X-Gm-Gg: AZFdTZcvBKdGQnzqT0SI1yxhjI8NhFrrxqIJtXGm9v2LGdLoLpb9D856fL7YLIZyLPC
 u7HyX8RuMkDkVYrVdBj/ubNl/t7nyzUcwXY46eWLvvLlWIq51fXuCCLIgdYLlfFzWd/78g9XXYF
 S5JmUiRSkDPvqjbMgO3pff7uJvXkc9agmEMnIqtHH64cGQFB74KvKK8OE0B3CSVs+C5u18etqFU
 1xt1qWgDZtaqnEcumbHRAFOljonCyAAhBArdL6D/5pLiSGxFZ+iw8lyylffkDg2VWAM3rK1F27t
 k4ZVmlZMwV8v9pOV5LLxwOxeoDDKmkf4h+Ua9kY0ZAqFzoAYXvg0A9SG5gv7s1N4eSPYHJtyKJd
 7rdA/D/r+zMEzFdkzuNiHpXggU/RpVsNOWqmpNXV6dtAWK9DBWWMjxIKcaXEO7PoWgoC6oFjCxb
 7z2Q/XhWnnw7pkCF//VjOKi/o0qbgs1WnkaPYE6rxt3CUa4xt+CtJdM1Z9cxzlEXR3pGZ2F3bxd
 5yDqKSbMoEfNmpq8+RcPgeRqXzshgQATtfQJyDAS5bAJlHPeqktVMn2deu+Kwonpgbo+cjJlCTP
 qbgVIaAi7y8s20ZaJ56RivkpZoZgm0wnbJDhs02MSddXqD0cgnZ6xoZPsY1GYjBgT0m+TnPbLr4
 5Dz4=
X-Received: by 2002:a05:6808:1b24:b0:580:313b:1e44 with SMTP id
 5614622812f47-581e56cc52bmr698759b6e.37.1797363575852; 
 Tue, 15 Dec 2026 11:39:35 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:35 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH 00/17] Designware PCIe fixes and new functionality
Date: Tue, 15 Dec 2026 13:39:21 -0600
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGmXIWsC/yXMQQrCMBBG4auUWRtIQirqVUTKmP6t42IsmVqF0
 rsbdfnx4K1kKAKjU7NSwSImD60Iu4byjXWEk76aoo/7EEPr2IqoLGysrofJqC8u6KYs6AZ5w5x
 P4cjtwQ+JE9XPVPALdXO+/G3P6x15/o5p2z7H/4hkhQAAAA==
X-Change-ID: 20261215-asrinivasan-designware_pcie_fixes-0419a580f4a4
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22a.google.com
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

This series consists of fixes and feature enhancements to the designware
pcie controller model in QEMU. This controller is currently used by
some iMX6-8 machines, but endpoints connected to the controller do not
function once linux boots.

The first 8 patches are fixes to the controller to get it working on
these existing machines. A test is also added to the imx8mp-evk machine
that exercises the controller with virtio-blk (with iommu_platform=on)
and e1000 endpoints. These tests should ensure the MSI, DMA and IO
address space work properly with this controller. Some of these fixes
are adapted from Bernhard Beschow's series from last year [1].

The remaining 9 patches add additional functionality to the controller.
Some of the features added are: greater than 4G window sizes, IO address
space that sits on 32-bit addresses, unrolled iATU region, multiple RCs
in the same machine and instantiating the controller in a machine that
has it's own IOMMU. Many of these features are configurable options of
the designware IP, and qdev properties are used to enable/disable these
features.

These features are needed to get the designware pcie controller working
on RISC-V machines like the spacemit-k3 (being added to qemu here[2])
and tt-atlantis [3]. PCIe support will be added to these machines in
the future.

One missing feature from the controller (that these RISC-V systems
with this IP have) is support for more than 4 inbound/outbound
viewports. This is however not needed at the moment as the 4 outbound
viewports the controller implements covers the PCIe ranges that the host
needs to access(CFG, IO, MMIO32 and MMIO64).

[1] https://lore.kernel.org/qemu-devel/20250820211932.27302-1-shentey@gmail.com/
[2] https://lore.kernel.org/qemu-riscv/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/
[3] https://www.qemu.org/docs/master/system/riscv/tt_atlantis.html

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Anirudh Srinivasan (13):
      hw/pci-host/designware: check only the TYPE field of CR1 register
      hw/pci-host/designware: calculate viewport size correctly in 64-bit scenarios
      hw/pci-host/designware: Pass unmatched inbound accesses through to system memory
      tests/functional: Exercise the designware pcie controller in imx8mp_evk tests
      hw/pci-host/designware: Allow configuring IP version register
      hw/pci-host/designware: Add support for larger than 4G windows
      hw/pci-host/designware: Support multiple root complexes in a machine
      hw/pci-host/designware: Move atu register handling to separate function
      hw/pci-host/designware: Support unrolled iATU region
      hw/pci-host/designware: Support controllers that are behind an iommu
      hw/pci-host/designware: Allow customizing cpu-memory pointer used for configuring windows
      hw/pci: Clear upper 16 bits of IO base/limit register on bridge reset
      hw/pci-host/designware: Support 32-bit I/O addresses

Bernhard Beschow (4):
      hw/pci-host/designware: Implement I/O space
      hw/pci-host/designware: Fix I/O range
      hw/pci-host/designware: Implement device reset
      hw/arm/fsl-imx8mp: Do not map PCI window as unimplemented

 hw/arm/fsl-imx8mp.c                         |   1 +
 hw/pci-host/designware.c                    | 431 ++++++++++++++++++++++------
 hw/pci/pci_bridge.c                         |   2 +
 include/hw/pci-host/designware.h            |  23 +-
 tests/functional/aarch64/test_imx8mp_evk.py | 111 ++++---
 5 files changed, 444 insertions(+), 124 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261215-asrinivasan-designware_pcie_fixes-0419a580f4a4

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


