Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C0B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=tn6tgJcJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYGuU-0005Zw-IC; Tue, 01 Dec 2026 01:00:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYGuS-0005Yo-Db; Tue, 01 Dec 2026 01:00:12 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYGuO-0004OC-Ul; Tue, 01 Dec 2026 01:00:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796104798; bh=jflgh9hoRvK54XhkJG//4boEdVCHGoyWurD1gMPWjeo=;
 h=From:To:Cc:Subject:Date;
 b=tn6tgJcJshJGk+LVOuZ1Bxy0AphaX96V5svZc0ZCoRVaXvOhRw9CgAE1cAsh18ik1
 nxJZirLQLdujfoq06tNnJ0peHDfONA0bsVtY0zN/fdNwYQtHAc9LOUoqHIlrDAezBZ
 oMXEBGumM9FTJnF7jIGcdygTYS9dYlDnt+q6dpGdpsywhy1f8bOno8b8BKLRfg+aLB
 1TWO7LqlSZfHu2Lj4iOKSFUPZTrJXNn1siFE1f+xi3edmDaKKRoELlEc0itTjJ2gkf
 7rba7xGCyGF4+IUDN5wP8I/y+AhG56i0Zg07DBU2K6BZTkFRY/cbGpz0K/dDHASPt2
 w9Dav8Fz+eWmQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 54CF91EB70E;
 Tue, 01 Dec 2026 08:59:58 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 511BA46CE33;
 Tue, 01 Dec 2026 08:59:58 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 4B00DD2AA7; Tue, 01 Dec 2026 08:59:58 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
	Michael Tokarev <mjt@tls.msk.ru>
Subject: [ANNOUNCE] QEMU 11.1.4 Stable released
Date: Tue,  1 Dec 2026 08:59:57 +0300
Message-ID: <20261201055957.971825-1-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

The QEMU v11.1.4 stable release is now available.

You can grab the tarball from our download page here:

  https://www.qemu.org/download/#source

  https://download.qemu.org/qemu-11.1.4.tar.xz
  https://download.qemu.org/qemu-11.1.4.tar.xz.sig (signature)

v11.1.4 is now tagged in the official qemu.git repository, and the
stable-11.1 branch has been updated accordingly:

  https://gitlab.com/qemu-project/qemu/-/commits/stable-11.1

There are 152 changes since the previous v11.1.3 release.

Thank you everyone who has been involved and helped with the stable series!

/mjt

Changelog (stable-11.1-hash master-hash Author Name: Commmit-Subject):

d82d1839975 Michael Tokarev:
 Update version for 11.1.4 release
26935e83be5 da70db241d Philippe Mathieu-Daudé:
 target/ppc: Test CF_NO_GOTO_PTR in cflags, not in TB flags
8567ad917d4 c380030266 Philippe Mathieu-Daudé:
 hw/ppc/amigaone: Invalidate TBs on NVRAM write
9c26c16743d 7dcf2a7955 Philippe Mathieu-Daudé:
 hw/block/pflash_cfi01: Reject out-of-range blk_offset on load
a1dedd2d088 c12cd67241 Philippe Mathieu-Daudé:
 hw/block/pflash_cfi01: Allow zero-count buffer write
0734caf0bbe 0522a9457b Philippe Mathieu-Daudé:
 hw/block/pflash_cfi01: Register VM change handler once
7992ce0cfdc 808365500e Peter Maydell:
 hw/display/vmware-vga: Check incoming migration width and height
f3fba8146ef 555c5af38c Peter Maydell:
 hw/display/vmware_vga: Reject attempts to set resolution outside VRAM size
e04b72bad6a 0b3a666499 Peter Maydell:
 hw/display/vmware_vga: Check for bogus FIFO_STOP and FIFO_NEXT values
fd82ed6ae75 fe8c3c7149 Peter Maydell:
 hw/display/vmware_vga: Zero-initialize scratch space
7b52779a50c f2a3eb6bcf Denis V. Lunev:
 hw/ide/atapi: fix abort on CD-ROM reads past LBA 2^31
ad1bf811151 bbfb3b2b08 Philippe Mathieu-Daudé:
 hw/sd/sdhci: Report Auto CMD12 response timeout in error status
f97229adef1 3ff2400ba1 Philippe Mathieu-Daudé:
 hw/sd/sdcard: Reject zero block length (CMD16)
4cb8ef60d02 4bcf8c5b6e Philippe Mathieu-Daudé:
 hw/sd/sdcard: Fill SPI R1 response for rejected commands
adc896b7269 2a9bd40be7 Harshit Mukhedkar:
 hw/sd/sdcard: Validate migrated blk_len in post_load
5f02ea4a989 a814ba092e Philippe Mathieu-Daudé:
 hw/sd/sdcard: Do not abort when writing DAT lines on invalid cmd state
36a4ed1c63e d8be4d3166 Thomas Lamprecht:
 fdmon-io_uring: avoid idle event loop being accounted as IO wait
06cd7d58ca7 2bfbe39d0f Thomas Huth:
 gitlab-ci: Switch the msys2 job to use ucrt
967babddee4 c020bf4696 Zenghui Yu:
 hw/intc/arm_gicv5: Fix value of the IRS_DEVARCH register
97ba31f8cc6 9b00833dfd Fuad Tabba:
 hw/intc/arm_gicv3_cpuif: Don't count a virtual EOI in EOImode 1
522408e1941 4ffa12178c Peter Maydell:
 hw/net/rtl8139: Limit DMA transfers to plain memory
b55cf98a4b9 811ec415a6 Peter Maydell:
 net/checksum: Correct handling of checksums when IP options present
4fc2fbb1450 434b0d52dc Peter Maydell:
 net/checksum.c: Correct handling of IP header length
671a29b1ca2 31b27c0b64 Barnabás Pőcze:
 linux-user: do not emulate PI futexes given endianness mismatch
16cdcf1b9a1 8f18c59c01 WANG Xuerui:
 host/include/loongarch64: Fix build with 128-bit LL/SC enabled
3cf984d0caa 7e20372641 Klaus Jensen:
 hw/nvme: advance zone write pointer only once the write is committed
860d307ecb4 d31a68f013 Klaus Jensen:
 hw/nvme: bound zrwa flush by the write area and zone write boundary
85e6176d1fd 86d136c484 Klaus Jensen:
 hw/nvme: fix open zone zrwa allocation
b549c62ced5 63c9653696 Klaus Jensen:
 hw/nvme: fix zone descriptor extension allocation overflow
81a542f2888 c448f7d212 Klaus Jensen:
 hw/nvme: report data transfer error on failed dma
714d0390dc7 2bf4854e79 Brian Cain:
 linux-user: copy nanosleep's remaining time on EINTR
a44f36f919e 8e4906087e Vladimir Sementsov-Ogievskiy:
 qapi/monitor: Handle missing vhost-user protocol features
1920a3ae25e b501f21312 Vladimir Sementsov-Ogievskiy:
 qapi/virtio: Restore backend features in x-query-virtio-status
387f1dec68f 470888ffb0 Eric Blake:
 nbd/client: Don't leak uninitialized memory on malicious server
7fcfd12509d b96bec51a5 Eric Blake:
 nbd: Pass back offset/length for all structured read replies
7a4794870ac 369852b536 Eric Blake:
 nbd: Refactor structured payload interpretation
ec0e531b6e7 8a91c8327c Chinmay Rath:
 hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc()
9da5784a4c3 902c849979 Thomas Huth:
 hw/virtio/virtio-crypto: Drain in-flight operations before unrealizing (CVE-2026-50625)
6fc0b5ad64b b35d34e3cc GuoHan Zhao:
 virtio-crypto: clean up every data queue
96196238b94 1d0777c4b6 Li RongQing:
 virtio: Reset free_head on shadow virtqueue start
3f54609a1a4 b8619010fc Dongli Zhang:
 target/i386/kvm: set VM ioctl KVM_SET_TSC_KHZ to maintain TSC synchronization
5e86ecc69ce 75b2b67e6a Paolo Bonzini:
 tests/tcg: fix load/restore for test-avx and test-mmx
c1fca70d99a 12b2682224 Mark Cave-Ayland:
 target/i386/tcg: fix lea address calculation for CS register
37cd6b845a6 40a6c128be Zixin Wang:
 target/i386/tcg: treat ENTER's size operand as unsigned
bd064668598 4e61c4bb17 Jiang Yuxuan:
 target/i386: raise #DE for INT_MIN / -1 in IDIV helpers
328cfbdc4f5 d348cc1e52 Denis V. Lunev:
 target/i386/kvm: fix latched INIT lost in kvm_put_vcpu_events()
41cdc7adc28 2a4384b4ef Thomas Huth:
 block/vhdx: Add alignment checks for region tables
8e6ea8599a8 95c27a042a Thomas Huth:
 block/vhdx-log: Improve sanity checks to avoid OOB accesses with bad images
83b86b7f956 c3af4e0af1 Peter Maydell:
 hw/i386/amd_iommu: Mask address when calculating large PTE page size
68748e0c458 e777dac725 malike:
 block/bochs: validate bitmap size and compute extent_blocks after validation
cb0ea83ad24 5c33a72bde LIU Zhiwei:
 target/arm: Fix barrier polarity of A32 LDA load-acquire
3391d0d0d8d 9567b4d2c3 LIU Zhiwei:
 target/arm: Fix RCsc ordering of store-release instructions
c6ea981001c 1f19e0dea1 LIU Zhiwei:
 target/riscv: Fix RCsc ordering of Zalasr store-release
5f8a7907ad3 a1c20b516f Peter Maydell:
 target/arm: Get HVC UNDEF cases for Secure mode right
91e10a3b70d f445ebd9d7 Eric Auger:
 hw/virtio/virtio-iommu: Fix IOVA address lookup
c0889023994 8c40d4495d Peng Fan:
 hw/xen: Mark legacy Xen backends as hotpluggable
afbfee335ba 81ce8c16ee Chao Liu:
 hw/block/m25p80: fix write enable latch after WRSR2
225c77c64ee fe2a7966db Tommaso Califano:
 hw/usb/dev-mtp: Stop processing SendObjectInfo after an error
1e0319fdd61 69aedf407d Tommaso Califano:
 hw/usb/dev-mtp: Check length of class control request
c8c03d8c9d6 224899c3d3 Tommaso Califano:
 hw/usb/dev-mtp: Fix recursive delete of directories
c3c4989c30d 09f671d804 Bin Guo:
 hw/usb/u2f: validate ring buffer indices on migration load
a51bfb39c80 16e9879ed2 Philippe Mathieu-Daudé:
 tests/tcg/aarch64: Add vector immediate regression tests
e8d928c5932 d472efd0f1 Philippe Mathieu-Daudé:
 tcg/riscv64: Fix logical vector immediate matching and emission
9be1d79a339 c0080f5603 Klaus Jensen:
 hw/nvme: fix broadcast fdp events handling
d283d7d958f f7d61b4064 Klaus Jensen:
 hw/nvme: fix fdp reclaim unit accounting
4c3ba109cb7 e095e8baaa Klaus Jensen:
 hw/nvme: reject fdp.runs smaller than the lba data size
0813d409ef3 0b9935a847 Klaus Jensen:
 hw/nvme: verify source and destination lba size for copy
1ba5e7f7038 ada720d1e8 Markku Ahvenjärvi:
 hw/nvme: clear interrupts on controller reset
f63c9ea8086 c5d75e36cd Markku Ahvenjärvi:
 hw/nvme: fix missed CQ updates
405b0a2f19b e019b94a0b Markku Ahvenjärvi:
 hw/nvme: prevent cq_pending underflow
ead91b30016 64593b5ca1 Peter Maydell:
 docs/about/deprecated: Add missing "since" marker for OABI/NWFPE
3815b380fe6 e17590ca62 Stefan Weil:
 hw/net/eepro100: fix use-after-free on reset after hot-unplug
301fe359728 f448e6d9cf Peter Maydell:
 net: Pad short packets consistently regardless of backend
3e7902ebea0 f996ee991c Peter Maydell:
 tests/qtest: Make netfilter tests accept padded ethernet packets
a451cf2ac61 e4236a7e87 Peter Maydell:
 hw/net/net_rx_pkt: Check for overflow in _net_rx_pkt_calc_l4_csum()
249f1b04900 fda35a236c Peter Maydell:
 hw/net/net_tx_pkt: Sanity check L2+L3 header len in net_tx_pkt_parse_headers()
674b725d9ab d95e10195a Peter Maydell:
 hw/net/net_tx_pkt: Sanity check virt hdr len in net_tx_tcp_fragment_init
6b6eb93c1d7 bd649f019f Peter Maydell:
 hw/net/net_tx_pkt: Sanity check GSO headers in net_tx_pkt_build_vheader()
179340b151f 5251fee208 Peter Maydell:
 include/net/eth.h: Make eth_get_l2_hdr_length_iov() check protocol
534ea6aa7b9 2dd4094cfb Peter Maydell:
 net/eth.c: Tighten size checks in eth_get_l3_proto()
6e5784fb2bc b5e0b450fc Peter Maydell:
 net/eth.c: Harden _eth_tcp_has_data() against short lengths
42609f1aa80 34bca63769 Akihiko Odaki:
 net/eth.c: Move the Routing Header Hdr Ext Len check
9b0a1c31e12 4828fff27b Akihiko Odaki:
 net/eth.c: In eth_parse_ipv6_hdr(), fix check of input size
5eb21ccf2b2 a80bcdb2ad Peter Maydell:
 net/eth.c: In eth_get_protocols(), don't report SCTP header off end of packet
fd2dfd649ef c27a586b8b Akihiko Odaki:
 net/eth.c: In eth_get_protocols(), don't report TCP data offset off end of packet
f95de9023dd 987f5bc647 Peter Maydell:
 net/eth.c: Check for undersized IPv4 headers in eth_get_protocols()
b1bf74c98c2 ba4bf52024 Akihiko Odaki:
 net/eth.c: Check for undersized L2 headers in eth_get_protocols()
fa5c62e6b82 7149c66149 Peter Maydell:
 hw/net/net_rx_pkt: Handle bogus l4hdr_off when validating SCTP checksum
2c1ad496165 fc8bb17e47 Peter Maydell:
 hw/core/qdev-properties-system.c: Don't leak str in set_drive_helper()
e8fee690bb0 a378b4701c Peter Maydell:
 hw/intc/arm_gicv5: Use correct type for value in lpi_cache_get_hppi()
6b3ae8caea0 e682c0e570 Eric Blake:
 iotests: Add another nbd-robustness test
3acea01a25b 325b8b75d5 Eric Blake:
 nbd/server: Reject rather than assert on non-compliant NBD_OPT_SET_META_CONTEXT
bc9d094ecf7 3e6759157e Eric Blake:
 iotests: Add new nbd-robustness test
59a9cfd6a48 3ec7bb1935 Eric Blake:
 nbd/server: Reject rather than assert on non-compliant BLOCK_STATUS
b60dd8776fe 9bc9e737a3 Eric Blake:
 iotests: Refactor python NBD server setup
b09f928e96d fd2cee4c2e Eric Blake:
 docs: Mention security considerations for NBD
d9f56b57422 74e68729ca Chinmay Rath:
 spapr-vscsi: clamp adapter info DMA write length to struct size
539984108cc 67198583a1 Thomas Huth:
 block/vhdx: Prevent out-of-bounds BAT accesses with malicious vhdx files
bd67b62a017 8f23f50082 Andrey Drobyshev:
 iotests/290: add 'discard' and 'write -z -u' case with a snapshot
d5224415b82 3fe45543bf Andrey Drobyshev:
 qcow2: fix snapshot data corruption with discard-no-unref=on
7fb95b6854b 26aae51023 Andrey Drobyshev:
 iotests/290: add test case to check 'discard-no-unref' option behavior
0c63e835131 43d614ab3a Peter Maydell:
 block/vmdk: Avoid overflowing multiplication in vmdk_open_vmdk4()
08e154dd4f4 09153b7e5f Peter Maydell:
 block/vmdk: Reject a zero cluster_sectors parameter
a73c3aa027b 53c06d5239 Peter Maydell:
 block/vmdk: Use larger types for byte counts in vmdk_read_extent()
57c227e91c5 fe2cbdda07 Peter Maydell:
 block/vmdk: Avoid reading off the end of descriptor memory
2f04bd7f789 fdf80a4f51 Peter Maydell:
 block/vmdk: Avoid assertion if image file has no extents
2138d3c95fe bf67d56f28 Anton Johansson:
 target/riscv: Fix CPU state access on big-endian hosts
c8a1f06a5c6 47ecb80041 Chris Copeland:
 target/arm: Clear the local monitor on AArch32 (v8) exception returns
ca14d15eadc 4352300804 Manos Pitsidianakis:
 hw/intc/arm_gic: do not hardcode GICv2 minimum binary point
3746abbaa0b 2527d73807 Manos Pitsidianakis:
 hw/intc/arm_gic: move num-priority-bits check
b8ece737318 e766674577 Ferdinand Schober:
 arm/cpu: fix GIC v3 flag for a64fx
e9ff981261a 7eacd04f49 Manos Pitsidianakis:
 target/arm/ptw: check XN for ARMv6 in get_S1prot()
45128719229 fa9e186ab6 Michael S. Tsirkin:
 virtio-net: validate IHL in virtio_net_rsc_extract_unit4 before use
33e3b2667c8 07a4c09e4c Bibo Mao:
 target/loongarch: Clear PAGE_READ when PTE.NR is set
ac97a85e8e5 94c862925d Bibo Mao:
 target/loongarch: Fix memory access address with fldle
1a1441fc6c3 9f94fd68c8 Paolo Bonzini:
 target/i386/tcg: reject VEX.NP for MMX instructions
ec7f5d2f521 e1b6779cd4 Daniel Paziyski:
 pcie_sriov: fix null pointer dereference when initializing PFs in a system with user and device created VFs
0fd737b1acb 36bc5a879e Daniel Paziyski:
 pcie_sriov: perform additional checks after pci device realization
7ea5b003711 7ecad9ed2e Daniel Paziyski:
 pci: fix null pointer dereference on pci device registration failure
11ecc538c5b 432ea8cc7d Daniel Paziyski:
 pcie_sriov: register user created virtual function before realizing it
8f49ce44d56 213c716c58 Junjie Cao:
 tests/qtest/usb-hcd-xhci: test Address Device with an unreadable DCBAA
735d540467e 8b60473224 Junjie Cao:
 hw/usb/hcd-xhci: fail Address Device when the DCBAA entry is unreadable
27775ff442d ab46596975 Junjie Cao:
 usb-host: reset the open retry count after a successful open
ade4ee37c56 8def1f30d5 Alex Bennée:
 target/arm: hold bql when SEV sets the event_register
38bf3bdc5ff 753e24f55f Peter Maydell:
 target/arm: For linux-user, prioritize PC misalignment fault over insn abort
58cc2b0e317 c8b6ce2fa6 Peter Maydell:
 hw/dma/xlnx_dpdma: Don't allow DMA off end of host buffers
ca1ac0bca1a b71287f007 Farhan Ali:
 s390x/pci: Change reset method from legacy to resettable exit
5d85148463b e91d320a5b Farhan Ali:
 s390x/pci: Free FMB timer on zPCI device unplug
b4d0b32156a 03efcb7cfd Oleksij Samorukov:
 qga: set FreeBSD virtio-serial channel to raw mode
8b123e37e96 2a2fc7ea6c Stefan Hajnoczi:
 qed: fix incorrect denominator in qed_bytes_to_clusters() (CVE-2026-118594)
66463e07345 3992091713 Stian Halseth:
 accel/tcg: Do not flush and retry in place in tb_gen_code
7fcdad376b3 e0c80f0b9c Keith Monahan:
 target/hppa: Use 32-bit load of PSW in rsm and ssm
17e19e13354 f9e0f4d949 Daejun Park:
 hw/ufs: Check the PRDT size against the transfer length of the CDB
2773ed7bac9 ad2f77a00b Daejun Park:
 hw/ufs: Pass SYNCHRONIZE CACHE(16) to scsi-hd as SYNCHRONIZE CACHE(10)
91f17cc33d1 4992210c84 Daejun Park:
 hw/ufs: Fail SCSI commands that move data without a PRDT
b795f61dfe8 a004df0be5 Junjie Cao:
 hw/cxl: destroy primary CCI before re-initialization on reset
198700abeec e8953bf0be Marc-André Lureau:
 qga/vss: fix provider handling of snapshots
86bf4cc3740 b26d4302a8 Peter Maydell:
 hw/net/cadence_gem: Check guest-provided queue numbers in screening registers
86dfb2b66fa d60f2b9342 Peter Maydell:
 hw/net/can/flexcan: Fix FLEXCAN_CRCR_MBCRC definition
1ae7603290b 8cc795376e Jamin Lin:
 hw/pci-host/aspeed_pcie: Fix global MSI setting during class initialization
585495d235b c814f8c9f8 Bernhard Beschow:
 hw/arm/imx8mm-evk: Fix reference count of SoC object
e061425b797 98d21eef2c Bernhard Beschow:
 hw/watchdog/wdt_imx2: Clear WDT lock on reset
94281be8429 328d4c566a Bernhard Beschow:
 hw/watchdog/wdt_imx2: Fix handling of write one once WCR bits
fc6781e4541 c278e6dc1a Bernhard Beschow:
 hw/watchdog/wdt_imx2: Preserve own locked bits in WCR
2a2477f04ce b5424abaf8 Bin Meng:
 hw/sd/sdcard: Keep high-capacity memory blocks at 512 bytes
fbcd991c9ec 0b76df366b Nikhil Kumar Singh:
 hw/pci-host/pnv_phb4: fix guest-triggerable abort on 8-byte config access
b5a937568ce 9164d533ec Harshit Mukhedkar:
 target/riscv: fix uninitialised upper half in pmu_timer_trigger_irq()
900493d1f8c 9c20897e50 Tan Chi:
 hw/riscv/riscv-iommu: fix entry leak with ioatc-limit=0
0c4de34737c 2b1b98f003 Peter Maydell:
 linux-user: Use QemuSemaphore to wait for clone child thread
ce0b7658edc 24f4453789 Omar Elghoul:
 s390x/pci: reclaim DMA slots upon IOMMU disable
0570063df5e c341f8ce20 Peter Maydell:
 linux-user/loongarch64: In extframe_alloc, align before subtracting sctx_info size
fa8439a94e6 5aff5b12b7 Collin Walling:
 target/s390x: mark feats dependent on deprecated feats as deprecated
56129c6b0d2 349a5fa831 Collin Walling:
 target/s390x: externalize feat dependency array


