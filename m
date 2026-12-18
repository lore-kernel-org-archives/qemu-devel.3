Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C4A606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PoWD2bRF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVxj-0002pv-Ao; Fri, 18 Dec 2026 06:17:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxd-0002oR-Kk
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxa-0000Ga-Jt
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592633;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=4q0IymtbtT89nU4nm5Qj343Et5GtxhZngEfxZV1SMrQ=;
 b=PoWD2bRFUZjJU8rokZ0NoxQZ9ETSRx1Ml6Z8DTB69u0U8ucYeqkSb1fkN25MkweC3j7Pte
 S98IBGZeAbe7VHcWzcQg+1jQN6jP8ayhEQKyq4hv6lHMp5I5cGMgTWgTbfieHkTLyItOUb
 vhYf65ywqfjbG37CKPtP0g3lONZkwu8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-613-xgKIz2ytMCeH_8WsNnTgYA-1; Fri,
 18 Dec 2026 11:17:07 +0000
X-MC-Unique: xgKIz2ytMCeH_8WsNnTgYA-1
X-Mimecast-MFC-AGG-ID: xgKIz2ytMCeH_8WsNnTgYA_1797592626
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A588219560AD
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:06 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DEEB818004F8; Fri, 18 Dec 2026 11:17:05 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 00/27] system: security tagging of parents, interfaces,
 built-in devs & buses
Date: Fri, 18 Dec 2026 11:16:37 +0000
Message-ID: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current security tagging release in 11.2 only marked user
creatable devices, accelerators and machine types.

Lots of other stuff was implicitly secure as a result of being
used indirectly, but was not tagged.

This series turns all the implicitly secure types into explicitly
secure types.

Specifically

  * All parent types of a secure type
  * All built-in devices and buses for a machine type
  * All interfaces implemented by a secure type

In this series

 * The first few patches are docs changes
 * Then a few misc fixes/improvements
 * Tagging of all parent devices
 * Tagging of built-in devices
 * Testing of machines with built-in devices
 * Tagging of buses
 * Tagging of interfaces

Daniel P. Berrangé (27):
  qemu-options: fix formatting in 'insecure-input' param docs
  docs/system/security: remove list of accels/machines
  docs/system/security: mention 'crash' option for 'insecure-input'
  system: print "(secure)" marker for machine aliases too
  hw/vfio: remove 'secure' tag from iommufd objects
  target/i386: mark CPU models as secure
  rust: declare hpet and pl011 devices as secure
  system: mark parents of secure objects as secure
  qom: assert that the parent class is secure if object is
  hw: add 'secure' marker to built-in devices for x86 machines
  hw: add 'secure' marker to built-in devices for s390x machines
  hw: add 'secure' marker to built-in devices for ppc machines
  hw: add 'secure' marker to built-in devices for arm machines
  hw: add 'secure' marker to built-in devices for loongarch machines
  hw: add 'secure' marker to built-in devices for riscv machines
  hw/core: check security status in qdev_realize()
  tests/qtest: use QAPI MachineInfoList directly
  tests/qtest: pass full MachineInfo when iterating machines
  accel/qtest: declare qtest accelerator as secure
  tests/qtest: check security status of machine type
  hw: mark buses as secure if used from secure machines
  hw/core: check security status in bus_realize()
  hw: mark interfaces secure if used from secure x86 machines
  hw: mark interfaces secure if used from secure s390x machines
  hw: mark interfaces secure if used from secure ppc machines
  hw: mark interfaces secure if used from secure arm machines
  qom: assert that the interfaces are secure if object is

 accel/accel-common.c                 |   1 +
 accel/qtest/qtest.c                  |   1 +
 backends/tpm/tpm_backend.c           |   1 +
 docs/system/security.rst             |  37 +++------
 hw/acpi/acpi_interface.c             |   2 +
 hw/acpi/generic_event_device.c       |   1 +
 hw/acpi/piix4.c                      |   1 +
 hw/arm/boot.c                        |   1 +
 hw/arm/smmu-common.c                 |   1 +
 hw/arm/virt.c                        |   1 +
 hw/audio/hda-codec.c                 |   1 +
 hw/audio/intel-hda.c                 |   2 +
 hw/audio/pcspk.c                     |   1 +
 hw/block/fdc-isa.c                   |   1 +
 hw/block/fdc.c                       |   2 +
 hw/block/pflash_cfi01.c              |   1 +
 hw/block/xen-block.c                 |   1 +
 hw/char/parallel.c                   |   1 +
 hw/char/pl011.c                      |   1 +
 hw/char/serial-mm.c                  |   1 +
 hw/char/virtio-serial-bus.c          |   1 +
 hw/core/bus.c                        |   5 ++
 hw/core/cpu-common.c                 |   1 +
 hw/core/fw-path-provider.c           |   1 +
 hw/core/hotplug.c                    |   1 +
 hw/core/machine.c                    |   1 +
 hw/core/nmi.c                        |   1 +
 hw/core/platform-bus.c               |   1 +
 hw/core/qdev.c                       |   6 ++
 hw/core/resettable.c                 |   1 +
 hw/core/sysbus.c                     |   2 +
 hw/core/vmstate-if.c                 |   1 +
 hw/cpu/core.c                        |   1 +
 hw/display/vga-pci.c                 |   1 +
 hw/display/virtio-gpu-base.c         |   3 +-
 hw/display/virtio-gpu-pci.c          |   3 +-
 hw/display/virtio-vga.c              |   1 +
 hw/dma/i8257.c                       |   1 +
 hw/gpio/gpio_key.c                   |   1 +
 hw/gpio/pl061.c                      |   1 +
 hw/i2c/core.c                        |   2 +
 hw/i2c/smbus_eeprom.c                |   1 +
 hw/i2c/smbus_ich9.c                  |   1 +
 hw/i2c/smbus_slave.c                 |   1 +
 hw/i386/kvm/apic.c                   |   1 +
 hw/i386/kvm/i8254.c                  |   1 +
 hw/i386/kvm/i8259.c                  |   2 +
 hw/i386/kvm/ioapic.c                 |   1 +
 hw/i386/pc.c                         |   1 +
 hw/i386/port92.c                     |   1 +
 hw/i386/vapic.c                      |   1 +
 hw/i386/x86-iommu.c                  |   1 +
 hw/i386/x86.c                        |   1 +
 hw/i386/xen/xen_apic.c               |   1 +
 hw/ide/ide-bus.c                     |   1 +
 hw/ide/ide-dev.c                     |   1 +
 hw/ide/pci.c                         |   1 +
 hw/input/pckbd.c                     |   1 +
 hw/input/ps2.c                       |   3 +-
 hw/input/virtio-input-hid.c          |   1 +
 hw/input/virtio-input.c              |   1 +
 hw/intc/apic.c                       |   1 +
 hw/intc/apic_common.c                |   1 +
 hw/intc/arm_gic.c                    |   1 +
 hw/intc/arm_gic_common.c             |   1 +
 hw/intc/arm_gicv2m.c                 |   1 +
 hw/intc/i8259.c                      |   2 +
 hw/intc/i8259_common.c               |   1 +
 hw/intc/intc.c                       |   1 +
 hw/intc/ioapic.c                     |   1 +
 hw/intc/ioapic_common.c              |   1 +
 hw/intc/loongarch_extioi.c           |   1 +
 hw/intc/loongarch_extioi_common.c    |   1 +
 hw/intc/loongarch_ipi.c              |   1 +
 hw/intc/loongarch_pch_msi.c          |   1 +
 hw/intc/loongarch_pch_pic.c          |   1 +
 hw/intc/loongarch_pic_common.c       |   1 +
 hw/intc/loongson_ipi_common.c        |   1 +
 hw/intc/s390_flic.c                  |   2 +
 hw/intc/sifive_plic.c                |   1 +
 hw/intc/spapr_xive.c                 |   1 +
 hw/intc/xics.c                       |   3 +
 hw/intc/xics_spapr.c                 |   1 +
 hw/intc/xive.c                       |   7 ++
 hw/isa/isa-bus.c                     |   4 +
 hw/isa/lpc_ich9.c                    |   1 +
 hw/isa/piix.c                        |   2 +
 hw/loongarch/virt.c                  |   1 +
 hw/mem/memory-device.c               |   1 +
 hw/misc/sifive_test.c                |   1 +
 hw/misc/unimp.c                      |   1 +
 hw/net/e1000.c                       |   1 +
 hw/nvram/fw_cfg-interface.c          |   1 +
 hw/nvram/fw_cfg.c                    |   3 +
 hw/nvram/spapr_nvram.c               |   1 +
 hw/pci-bridge/pcie_root_port.c       |   1 +
 hw/pci/pci.c                         |   1 +
 hw/pci/pci_bridge.c                  |   1 +
 hw/pci/pci_host.c                    |   1 +
 hw/pci/pcie_host.c                   |   1 +
 hw/pci/pcie_port.c                   |   2 +
 hw/ppc/spapr.c                       |   1 +
 hw/ppc/spapr_cpu_core.c              |   2 +
 hw/ppc/spapr_drc.c                   |   6 ++
 hw/ppc/spapr_iommu.c                 |   1 +
 hw/ppc/spapr_irq.c                   |   1 +
 hw/ppc/spapr_rtc.c                   |   1 +
 hw/ppc/spapr_vio.c                   |   3 +
 hw/ppc/vof.c                         |   1 +
 hw/riscv/riscv_hart.c                |   1 +
 hw/rtc/goldfish_rtc.c                |   1 +
 hw/rtc/ls7a_rtc.c                    |   1 +
 hw/rtc/pl031.c                       |   1 +
 hw/s390x/ap-device.c                 |   1 +
 hw/s390x/ccw-device.c                |   1 +
 hw/s390x/css-bridge.c                |   2 +
 hw/s390x/event-facility.c            |   3 +
 hw/s390x/ipl.c                       |   1 +
 hw/s390x/s390-ccw.c                  |   1 +
 hw/s390x/s390-skeys.c                |   3 +
 hw/s390x/s390-stattrib.c             |   2 +
 hw/s390x/s390-virtio-ccw.c           |   1 +
 hw/s390x/sclp.c                      |   1 +
 hw/s390x/sclpcpi.c                   |   1 +
 hw/s390x/sclpcpu.c                   |   1 +
 hw/s390x/sclpquiesce.c               |   1 +
 hw/s390x/tod-kvm.c                   |   1 +
 hw/s390x/tod.c                       |   1 +
 hw/s390x/virtio-ccw-input.c          |   2 +
 hw/s390x/virtio-ccw-md.c             |   1 +
 hw/s390x/virtio-ccw.c                |   2 +
 hw/scsi/scsi-bus.c                   |   2 +
 hw/scsi/scsi-disk.c                  |   1 +
 hw/scsi/vhost-scsi-common.c          |   1 +
 hw/scsi/virtio-scsi.c                |   1 +
 hw/timer/hpet.c                      |   1 +
 hw/timer/i8254.c                     |   1 +
 hw/timer/i8254_common.c              |   1 +
 hw/usb/bus.c                         |   2 +
 hw/usb/dev-hid.c                     |   1 +
 hw/usb/dev-smartcard-reader.c        |   1 +
 hw/usb/dev-storage.c                 |   1 +
 hw/usb/hcd-xhci-pci.c                |   1 +
 hw/vfio/iommufd.c                    |   2 -
 hw/vfio/pci.c                        |   1 +
 hw/vfio/spapr.c                      |   1 -
 hw/virtio/vhost-user-base.c          |   3 +-
 hw/virtio/vhost-vsock-common.c       |   1 +
 hw/virtio/virtio-bus.c               |   1 +
 hw/virtio/virtio-input-pci.c         |   2 +
 hw/virtio/virtio-md-pci.c            |   1 +
 hw/virtio/virtio-pci.c               |   4 +
 hw/virtio/virtio.c                   |   1 +
 hw/xen/xen-bus.c                     |   1 +
 hw/xen/xen-pvh-common.c              |   1 +
 qemu-options.hx                      |   2 +-
 qom/object.c                         |  10 +++
 rust/hw/char/pl011/src/device.rs     |   1 +
 rust/hw/timer/hpet/src/device.rs     |   1 +
 system/memory.c                      |   2 +
 system/ram-discard-manager.c         |   1 +
 system/vl.c                          |   3 +-
 target/i386/cpu.c                    |   3 +
 target/ppc/cpu_init.c                |   1 +
 tests/qtest/cpu-plug-test.c          |  41 +++++-----
 tests/qtest/device-introspect-test.c |  12 +--
 tests/qtest/libqtest.c               | 117 +++++++++------------------
 tests/qtest/libqtest.h               |   5 +-
 tests/qtest/qom-test.c               |  26 +++---
 tests/qtest/test-hmp.c               |   9 +--
 170 files changed, 335 insertions(+), 153 deletions(-)

-- 
2.56.1


