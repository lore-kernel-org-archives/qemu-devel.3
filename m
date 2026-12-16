Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488C1606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ft47zPAj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmY9-0002VP-95; Wed, 16 Dec 2026 05:47:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmY7-0002UH-LG
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:47:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmY5-0003ZP-FO
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:47:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797418071;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=2lvMt8xrj2tzLItej6IoOgQMuimUuK02mmEqwiqFrA4=;
 b=ft47zPAjXWNQ6ohhjGqrbKNIsB4arDd8TeI7SaedqMsYlkuhG9YV060MV7fNlPmPZ/xvcU
 H3Edd0sFulEfXaase+icHKOiqJfbhuDnXKsr0dvkWJ5NrDUFsryzLBIB9G3jT4XZ1HHcUH
 +suRSPFNmHTKPv6mk2Mi2+SI3CkXjcM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-379-1B9czS_6OAOuqc9Q-2tDzw-1; Wed,
 16 Dec 2026 10:47:49 +0000
X-MC-Unique: 1B9czS_6OAOuqc9Q-2tDzw-1
X-Mimecast-MFC-AGG-ID: 1B9czS_6OAOuqc9Q-2tDzw_1797418068
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6DF001956040; Wed, 16 Dec 2026 10:47:48 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.40])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 063A51956086; Wed, 16 Dec 2026 10:47:46 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 00/16] aspeed queue
Date: Wed, 16 Dec 2026 11:47:28 +0100
Message-ID: <20261216104744.4051142-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:

  Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)

are available in the Git repository at:

  https://github.com/legoater/qemu/ tags/pull-aspeed-20261216

for you to fetch changes up to 2c57048a3a09f70f9c6a02a62cfa5276e6f8300c:

  tests/functional/arm/aspeed: Update buildroot images to 2026.11 (2026-12-16 10:00:44 +0100)

----------------------------------------------------------------
aspeed queue:

* Fix the AST1700 SCU device to be the SCUIO variant
* Add SSP/TSP power control and SDRAM remap support
* Fix lost INTx interrupts in the ASPEED PCIe host
* Add AST2700 PCIe EHCI support
* Update the functional test eMMC image for the rainier machine
* Update the functional test buildroot images to 2026.11

----------------------------------------------------------------
Cédric Le Goater (2):
      tests/functional/arm/aspeed: Update rainier eMMC image
      tests/functional/arm/aspeed: Update buildroot images to 2026.11

Jamin Lin (14):
      hw/arm/aspeed_ast1700: Correct AST2700 SCU to SCUIO
      hw/arm/ast27x0: Start SSP in powered-off state to match hardware behavior
      hw/arm/ast27x0: Start TSP in powered-off state to match hardware behavior
      hw/arm/ast27x0: Add DRAM alias for SSP SDRAM remap
      hw/arm/ast27x0: Add DRAM alias for TSP SDRAM remap
      hw/misc/aspeed_scu: Implement SSP reset and power-on control via SCU registers
      hw/misc/aspeed_scu: Implement TSP reset and power-on control via SCU registers
      hw/misc/aspeed_scu: Add SCU support for SSP SDRAM remap
      hw/misc/aspeed_scu: Add SCU support for TSP SDRAM remap
      tests/functional/aarch64/test_aspeed_ast2700fc: Boot SSP/TSP via PSP and load binaries from DRAM
      docs: Add support vbootrom and update Manual boot for ast2700fc
      hw/pci-host/aspeed_pcie: Fix lost INTx interrupts
      hw/usb/hcd-ehci-pci: Use DEFINE_TYPES
      hw/usb/hcd-ehci-pci-aspeed: Add the AST2700 PCIe EHCI

 docs/system/arm/aspeed.rst                         |  42 +++-
 include/hw/arm/aspeed_ast1700.h                    |   2 +-
 include/hw/arm/aspeed_coprocessor.h                |   2 +
 include/hw/misc/aspeed_scu.h                       |   5 +
 include/hw/pci-host/aspeed_pcie.h                  |   3 +
 hw/arm/aspeed_ast1700.c                            |  22 +-
 hw/arm/aspeed_ast27x0-fc.c                         |  16 ++
 hw/arm/aspeed_ast27x0-ssp.c                        |  31 +++
 hw/arm/aspeed_ast27x0-tsp.c                        |  24 ++
 hw/misc/aspeed_scu.c                               | 259 ++++++++++++++++++++-
 hw/pci-host/aspeed_pcie.c                          |  63 +++--
 hw/usb/hcd-ehci-pci-aspeed.c                       | 118 ++++++++++
 hw/usb/hcd-ehci-pci.c                              |  99 ++++----
 hw/arm/Kconfig                                     |   1 +
 hw/pci-host/trace-events                           |   6 +-
 hw/usb/Kconfig                                     |   4 +
 hw/usb/meson.build                                 |   1 +
 tests/functional/aarch64/test_aspeed_ast2700fc.py  |  29 +--
 .../arm/test_aspeed_ast2500_buildroot.py           |   4 +-
 .../arm/test_aspeed_ast2600_buildroot.py           |   4 +-
 tests/functional/arm/test_aspeed_rainier.py        |   4 +-
 21 files changed, 628 insertions(+), 111 deletions(-)
 create mode 100644 hw/usb/hcd-ehci-pci-aspeed.c


