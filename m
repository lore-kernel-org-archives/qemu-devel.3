Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA665606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD8qdMFw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSx2-0002W3-E9; Fri, 04 Dec 2026 08:03:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xZSwF-0002JF-MJ; Fri, 04 Dec 2026 08:03:01 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mani@kernel.org>)
 id 1xZSw9-0002br-4U; Fri, 04 Dec 2026 08:02:56 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1ABA76337D;
 Fri,  4 Dec 2026 13:02:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796389370;
 b=uLRYRHK7O2mPlT03rZpKCAn4wxiykUUvBI/p0vztbwp3JPGMMcWopxHKahYnXYQDK6Ck
 JvKQcDlGF5Fz8PhctFpcOMXlgBtD5KjWRk4QTETwDeO2P8295fBKNsBYiEhr6u8t9lmiY
 BZobf8Lznm9GXewKeRPa/6PvCNljyPg2xDNin7o1l80PDJWy+ekfr51tkAqLRqrK8Vxks
 o9ICeMUfHOjxeH0wB1UF8517LhiwmhlZQaXD5HO02x0ohFF5oFafpkw+7NDHX1ymH2Eqs
 4ABLPthS9UDr7poYmn+h+KTiK0i1rBnfD2AzJNaseBqa4wz96NDeSGySdf+KLuyxm5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796389370;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
 X-Endpoint-Received;
 bh=Yg77tkeRl/C9FAiO939aFuy5cDKoVxoQGiFVpoM1piY=;
 b=RF1QFQ5Po4f1hHv1BKLSooijNibg86BIHxVAK7Wg+S2PDoyRdOtPH9cYyuGq409hXElT
 CgwsnP3zMUD8Ajl0BT4HT+B0o+guKbcJvao5FFSFuQ/jiINVIyFoK9lNSukbMHcfyRv/Q
 W0dluj84QkKxr8j7yYMDc6wNWaGc43NzETLGSI/PKiF8SX0pQFNVt46OYGAhIrMwJ7Nz3
 3kCX5NTz8sb6IGUscTEqI7685Y8Xr4XbbRbsm2aaaa0epsE/FjoUtRsuPxdq2yVw9wtdo
 k5c1+o/1ttSPZK5wM6AodLnVjkuuR0ii8Bq/74IWwvTEH/evxSLFEgIvCLbQcAtee/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D812F1F00934;
 Fri,  4 Dec 2026 13:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796389370;
 bh=Yg77tkeRl/C9FAiO939aFuy5cDKoVxoQGiFVpoM1piY=;
 h=From:Subject:Date:To:Cc;
 b=WD8qdMFw73nxdQ/A3Zts2D8JoQzKE8OtPur4MdJJTeoIaf2SlPq1zH5aAs1XOQjul
 u7CAYeLfAoTqDN7uqHHK1Xx1cw5C6Jj8qTTGV1V6VPenttPcE5NSqED0YBX3b5kicI
 id+dM2cyHN217gvVbvKQqX10FAFmLywRnbfsPhmpZoTHYoNdAu7MgSUN75Mp7RvOuR
 es7u/ShIWp5l0/tGGyyLQrJ5rxXr8/yFdrOVY2wLhFBdkf9TngLyya6krkRJaojW5E
 UeghZKB5Ujj87SzjL19S+YAiOx4yRLLOyJX8tUE6ZAjWWSdLsNxWffWmL2uMg3T1l3
 2EJBSHUnbxYaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 360C14DAD7;
 Fri,  4 Dec 2026 13:02:28 +0000 (UTC)
From: Manivannan Sadhasivam <mani@kernel.org>
Subject: [PATCH v2 0/5] Add PCIe Endpoint emulation for the Linux PCI
 Endpoint framework
Date: Fri, 04 Dec 2026 18:32:15 +0530
Message-Id: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3YLkzFTd1ALd1NzSnMQSoGrdxDQzizTLJENTIFYC6isoSk3LrAC
 bGR0L4ReXJmWlJpeADFKqrQUAn8W4QXUAAAA=
X-Change-ID: 20261204-pcie-ep-emulation-af68f9b159b1
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6265; i=mani@kernel.org;
 h=from:subject:message-id;
 bh=8RWLtXvFMYVA7ejoj2B3M+kghzlZJGXfNskax4vcbKE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrErnfpIvJwuqB6jNIbjGW8YTXGwmkCOjxsytM1
 iaE9WXNbdKJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxK53wAKCRBVnxHm/pHO
 9dpLB/4hAh3c8mA73v3K/QobRj0vp8ZYmc6JqzpweLDDTX1ggdOzQw2mIureGxgktpp3J1ZZTHE
 24PCN5O1/YpYYLRf5nbljNBivjlFE+BqXFgYJ11MJ8ILiH8AK50bjbZIJfx9sDG4r1jrUuTC2Rw
 w/QJNpTl0CJZBMK4CnrdkU2MbULPejiRYpmyigR739N+9yoSos9JEqLX7LLiOW7txH0tZLcyrIe
 Hgk28TfF3gsdNBiTK+8rbvvCox5O2KFT1jhzVdHgZdzOTJcYImJHNiBUIdXw6AwgbF4BqY6An/W
 lFXcshmTPJibqeoiK+LmUpRbN7Ptpc57koj2FKktY3Rd8i/X
X-Developer-Key: i=mani@kernel.org; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for mani@kernel.org/default with auth_id=787
Received-SPF: pass client-ip=172.105.4.254; envelope-from=mani@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Linux PCI Endpoint framework lets a Linux system act as the
peripheral side of a PCI link instead of the host. It runs on SoCs whose
PCIe controller supports Endpoint mode, with Linux running on the
Endpoint device itself. The kernel there uses the framework to set up the
PCI config space (vendor and device IDs, class), expose BARs backed by
local memory, negotiate MSI and MSI-X, map host memory, and raise
interrupts to the host. The personality the Endpoint presents is provided
by an Endpoint Function driver, for example pci-epf-test or pci-epf-nvme,
bound to an Endpoint Controller (EPC) driver through configfs. This is how
a Linux SoC can be turned into a device such as an NVMe drive or a test
function that a separate host enumerates as an ordinary PCI device.

Working on this code today requires real Endpoint-capable hardware and a
second host machine connected over a physical PCIe link. Such setups are
not widely available and are impractical for continuous integration, so
the framework, EPC drivers, and Endpoint Function drivers cannot be
exercised in a plain QEMU or CI environment.

This series closes that gap by emulating a PCIe Endpoint Controller and a
PCIe Endpoint Function in QEMU. It lets developers run the Linux Endpoint
stack, both EPC drivers and Endpoint Function drivers such as
pci-epf-test, entirely inside QEMU without real Endpoint hardware.

Two devices are added:

  - pcie-ep-ctrl (hw/misc): a SysBus platform device that emulates the
    Endpoint Controller. It exposes an MMIO register interface
    compatible with the pci-ep-generic Linux EPC driver and orchestrates
    the Endpoint Function.

  - pcie-ep-generic (hw/pci): the PCIe Endpoint Function. The controller
    builds it from the staged registers and hotplugs it onto a Root Port
    when the Endpoint driver starts the link.

Everything runs in a single QEMU instance. One guest kernel acts as both
the Endpoint Controller and the PCI host that enumerates the resulting
Function, sharing one guest address space. Outbound maps are memory
region aliases onto guest RAM and interrupts are raised directly on the
Function, so no second QEMU instance or inter-process protocol is
needed.

The controller is wired into the ARM virt machine, which emits the
device tree node the pci-ep-generic EPC driver binds to.

Testing
-------

The pci-ep-generic EPC driver that binds to this controller is not
upstream yet. The kernel used for testing includes this out-of-tree
commit:

  https://github.com/Mani-Sadhasivam/linux/commit/3c7b580b6df85dbaf6db63aeae49fa138b1752cb

Built for aarch64 and run under TCG on the virt machine with a single
guest kernel that provides both Endpoint and host support
(CONFIG_PCI_EP_GENERIC, CONFIG_PCI_EPF_TEST, CONFIG_PCI_ENDPOINT_TEST):

  qemu-system-aarch64 -machine virt -cpu cortex-a57 -m 1G \
    -kernel Image -initrd rootfs.cpio.gz -display none -no-reboot \
    -device pcie-root-port,id=rp0,bus=pcie.0,chassis=1,slot=1,hotplug=on \
    -device pcie-ep-ctrl,target-bus=rp0 \
    -append "console=ttyAMA0"

Bring up the Function through configfs, binding pci_epf_test to the
controller, then start the link:

  cd /sys/kernel/config/pci_ep
  CTRL=$(ls controllers/ | head -n 1)
  mkdir functions/pci_epf_test/ep0
  echo 0x104c > functions/pci_epf_test/ep0/vendorid
  echo 0xb00d > functions/pci_epf_test/ep0/deviceid
  echo 1 > functions/pci_epf_test/ep0/msi_interrupts
  echo 1 > functions/pci_epf_test/ep0/msix_interrupts
  ln -s functions/pci_epf_test/ep0 controllers/$CTRL/
  echo 1 > controllers/$CTRL/start

Once /dev/pci-endpoint-test.0 appears, run the kernel selftest at
tools/testing/selftests/pci_endpoint/pci_endpoint_test. Result on this
setup:

  Totals: pass:10 fail:10 skip:3

The passing cases include all six BAR tests and the memcpy READ, WRITE
and COPY transfers, which exercise the memory-aliasing data path. The
failures are environmental: the DMA subtests need a DMA engine that TCG
does not emulate, INTx is not routed on the virt machine, and the
doorbell test is not implemented.

For convenience, I also included a functional test with this series that
downloads the build artifacts like kernel, rootfs and executes the test:

  $ export QEMU_TEST_QEMU_BINARY=./build/qemu-system-aarch64
  $ ./build/run tests/functional/aarch64/test_pcie_ep.py

Expected output:

  TAP version 13
  ok 1 test_pcie_ep.Aarch64PcieEndpoint.test_pcie_ep
  1..1

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
Changes in v2:
- Added the functional test for testing the whole setup
- Moved the offsets due to change in the way Linux kernel driver handles
  multiple physical functions
- Minor cleanups

---
Manivannan Sadhasivam (5):
      docs/system/devices: Add PCIe Endpoint emulation documentation
      hw/pci: Add PCIe Endpoint Function device (pcie-ep-generic)
      hw/misc: Add PCIe Endpoint Controller emulation (pcie-ep-ctrl)
      hw/arm/virt: Add PCIe Endpoint Controller support
      tests/functional: Add a test for the PCIe Endpoint devices

 MAINTAINERS                              |  10 +
 docs/system/device-emulation.rst         |   1 +
 docs/system/devices/pcie-ep.rst          | 141 +++++++
 hw/arm/Kconfig                           |   1 +
 hw/arm/virt.c                            |  57 +++
 hw/core/sysbus-fdt.c                     |   2 +
 hw/misc/Kconfig                          |   4 +
 hw/misc/meson.build                      |   1 +
 hw/misc/pcie-ep-ctrl.c                   | 659 +++++++++++++++++++++++++++++++
 hw/pci/Kconfig                           |   4 +
 hw/pci/meson.build                       |   1 +
 hw/pci/pcie-ep-generic.c                 | 236 +++++++++++
 include/hw/misc/pcie-ep-ctrl.h           |  68 ++++
 include/hw/pci/pcie-ep-generic.h         |  64 +++
 tests/functional/aarch64/meson.build     |   2 +
 tests/functional/aarch64/test_pcie_ep.py | 114 ++++++
 16 files changed, 1365 insertions(+)
---
base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
change-id: 20261204-pcie-ep-emulation-af68f9b159b1

Best regards,
--  
மணிவண்ணன் சதாசிவம்



