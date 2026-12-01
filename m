Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D0B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=PdC+AX7s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYGuT-0005Za-5O; Tue, 01 Dec 2026 01:00:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYGuQ-0005Wd-M9; Tue, 01 Dec 2026 01:00:10 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYGuN-0004Nx-4R; Tue, 01 Dec 2026 01:00:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796104794; bh=iv0IcFhqaEDrSF1YDSWfm1tA+BKoPLmmvSZu6T/yhZY=;
 h=From:To:Cc:Subject:Date;
 b=PdC+AX7s2mi1CAwiZoAnJZOrHCR+qyaIxUyhhfPH3MatINS/gJhF+eeWDDHnDud/Z
 wwSBvUn/tt0Mv+yBjCsrXt7QOcEqsAqiHrKhXQdeXAQtgeDVMqRj9IVkz3zuEWxcUL
 7CJkP2d6V9S4NFvLw0plIZ0k4d5uo7Ta8n0Xw5C9VFSwKaYk832/GTZRl//6WnLWfO
 xtIydR6JbrMXLr7o+OC+VKQB+tkcUfRjiXnKnWIfCngqpqGsNRtoJ/PD2nhjuN4yUA
 IAsvLqPkAOMhT+NIH6o7DAWUyc6KlGCgct7lWYAlTJm3ER4qUrpeT1PngO4AUI8T2D
 9S9JVluMkKQFA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 84DB31EB70D;
 Tue, 01 Dec 2026 08:59:54 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 72B6446CE32;
 Tue, 01 Dec 2026 08:59:54 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 66CAFD2AA5; Tue, 01 Dec 2026 08:59:54 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
	Michael Tokarev <mjt@tls.msk.ru>
Subject: [ANNOUNCE] QEMU 10.0.16 Stable released
Date: Tue,  1 Dec 2026 08:59:47 +0300
Message-ID: <20261201055949.971794-1-mjt@tls.msk.ru>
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

The QEMU v10.0.16 stable release is now available.

You can grab the tarball from our download page here:

  https://www.qemu.org/download/#source

  https://download.qemu.org/qemu-10.0.16.tar.xz
  https://download.qemu.org/qemu-10.0.16.tar.xz.sig (signature)

v10.0.16 is now tagged in the official qemu.git repository, and the
stable-10.0 branch has been updated accordingly:

  https://gitlab.com/qemu-project/qemu/-/commits/stable-10.0

There are 140 changes since the previous v10.0.15 release.

Thank you everyone who has been involved and helped with the stable series!

/mjt

Changelog (stable-10.0-hash master-hash Author Name: Commmit-Subject):

b4752c6b57d Michael Tokarev:
 Update version for 10.0.16 release
bb34d1c6a08 da70db241d Philippe Mathieu-Daudé:
 target/ppc: Test CF_NO_GOTO_PTR in cflags, not in TB flags
5ceaeff5320 c380030266 Philippe Mathieu-Daudé:
 hw/ppc/amigaone: Invalidate TBs on NVRAM write
a718afd6bc3 7dcf2a7955 Philippe Mathieu-Daudé:
 hw/block/pflash_cfi01: Reject out-of-range blk_offset on load
1bcddd6f047 c12cd67241 Philippe Mathieu-Daudé:
 hw/block/pflash_cfi01: Allow zero-count buffer write
ddc79797752 0522a9457b Philippe Mathieu-Daudé:
 hw/block/pflash_cfi01: Register VM change handler once
045303e3251 808365500e Peter Maydell:
 hw/display/vmware-vga: Check incoming migration width and height
d9a68435f6e 555c5af38c Peter Maydell:
 hw/display/vmware_vga: Reject attempts to set resolution outside VRAM size
af28a149946 0b3a666499 Peter Maydell:
 hw/display/vmware_vga: Check for bogus FIFO_STOP and FIFO_NEXT values
6d6ee605fa1 fe8c3c7149 Peter Maydell:
 hw/display/vmware_vga: Zero-initialize scratch space
c6825a3f04e f2a3eb6bcf Denis V. Lunev:
 hw/ide/atapi: fix abort on CD-ROM reads past LBA 2^31
c7767ca09de bbfb3b2b08 Philippe Mathieu-Daudé:
 hw/sd/sdhci: Report Auto CMD12 response timeout in error status
1c1f13f3be5 b82e7a2a1d Philippe Mathieu-Daudé:
 hw/sd/sdbus: Provide buffer size to sdbus_do_command()
4906c79d9d8 3025ea65bd Philippe Mathieu-Daudé:
 hw/sd/sdcard: Factor sd_response_size() out
bcc684f1938 3ff2400ba1 Philippe Mathieu-Daudé:
 hw/sd/sdcard: Reject zero block length (CMD16)
3ddfe29fcc5 2a9bd40be7 Harshit Mukhedkar:
 hw/sd/sdcard: Validate migrated blk_len in post_load
4ef0d4e0ebc a814ba092e Philippe Mathieu-Daudé:
 hw/sd/sdcard: Do not abort when writing DAT lines on invalid cmd state
665714ff3bc 2bfbe39d0f Thomas Huth:
 gitlab-ci: Switch the msys2 job to use ucrt
f354d070d88 fe26463d7b Stefan Weil:
 CI: Use mingw-w64-x86_64-curl-winssl instead of mingw-w64-x86_64-curl for Windows build
d1dbd449c51 9b00833dfd Fuad Tabba:
 hw/intc/arm_gicv3_cpuif: Don't count a virtual EOI in EOImode 1
bde11447556 4ffa12178c Peter Maydell:
 hw/net/rtl8139: Limit DMA transfers to plain memory
b63ad7fc7e5 811ec415a6 Peter Maydell:
 net/checksum: Correct handling of checksums when IP options present
20741460ae4 434b0d52dc Peter Maydell:
 net/checksum.c: Correct handling of IP header length
20e021a8e38 31b27c0b64 Barnabás Pőcze:
 linux-user: do not emulate PI futexes given endianness mismatch
8e89b2bf96d 8f18c59c01 WANG Xuerui:
 host/include/loongarch64: Fix build with 128-bit LL/SC enabled
9316bf058c6 7e20372641 Klaus Jensen:
 hw/nvme: advance zone write pointer only once the write is committed
bda3b44455a d31a68f013 Klaus Jensen:
 hw/nvme: bound zrwa flush by the write area and zone write boundary
7dd26af17a8 86d136c484 Klaus Jensen:
 hw/nvme: fix open zone zrwa allocation
2f02ebeb3b7 63c9653696 Klaus Jensen:
 hw/nvme: fix zone descriptor extension allocation overflow
4f5f1aa99d6 c448f7d212 Klaus Jensen:
 hw/nvme: report data transfer error on failed dma
f4817bc06f2 2bf4854e79 Brian Cain:
 linux-user: copy nanosleep's remaining time on EINTR
a2c1bbb2e1c 470888ffb0 Eric Blake:
 nbd/client: Don't leak uninitialized memory on malicious server
a3a96879158 b96bec51a5 Eric Blake:
 nbd: Pass back offset/length for all structured read replies
f33a4db490c 369852b536 Eric Blake:
 nbd: Refactor structured payload interpretation
0f0c9b60e36 8a91c8327c Chinmay Rath:
 hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc()
a3771000f41 902c849979 Thomas Huth:
 hw/virtio/virtio-crypto: Drain in-flight operations before unrealizing (CVE-2026-50625)
2c74b5ada43 b35d34e3cc GuoHan Zhao:
 virtio-crypto: clean up every data queue
e702a8be3df 1d0777c4b6 Li RongQing:
 virtio: Reset free_head on shadow virtqueue start
ec77eccf171 75b2b67e6a Paolo Bonzini:
 tests/tcg: fix load/restore for test-avx and test-mmx
2e5d4c6d5e9 40a6c128be Zixin Wang:
 target/i386/tcg: treat ENTER's size operand as unsigned
0d95f4c2d00 4e61c4bb17 Jiang Yuxuan:
 target/i386: raise #DE for INT_MIN / -1 in IDIV helpers
3c3cd7c7727 d348cc1e52 Denis V. Lunev:
 target/i386/kvm: fix latched INIT lost in kvm_put_vcpu_events()
3fefe2edd77 2a4384b4ef Thomas Huth:
 block/vhdx: Add alignment checks for region tables
efde791cbf2 95c27a042a Thomas Huth:
 block/vhdx-log: Improve sanity checks to avoid OOB accesses with bad images
70f73870fa1 e777dac725 malike:
 block/bochs: validate bitmap size and compute extent_blocks after validation
e2665ddabfb 5c33a72bde LIU Zhiwei:
 target/arm: Fix barrier polarity of A32 LDA load-acquire
710bb352a82 9567b4d2c3 LIU Zhiwei:
 target/arm: Fix RCsc ordering of store-release instructions
320f33f62b2 a1c20b516f Peter Maydell:
 target/arm: Get HVC UNDEF cases for Secure mode right
764e441450a f445ebd9d7 Eric Auger:
 hw/virtio/virtio-iommu: Fix IOVA address lookup
6a5357389ff 8c40d4495d Peng Fan:
 hw/xen: Mark legacy Xen backends as hotpluggable
18cea45c9f2 81ce8c16ee Chao Liu:
 hw/block/m25p80: fix write enable latch after WRSR2
0eed6b996ef fe2a7966db Tommaso Califano:
 hw/usb/dev-mtp: Stop processing SendObjectInfo after an error
e0eee34c1af 69aedf407d Tommaso Califano:
 hw/usb/dev-mtp: Check length of class control request
466fbcfad93 224899c3d3 Tommaso Califano:
 hw/usb/dev-mtp: Fix recursive delete of directories
cc56fdd574c 09f671d804 Bin Guo:
 hw/usb/u2f: validate ring buffer indices on migration load
c6bfae30262 16e9879ed2 Philippe Mathieu-Daudé:
 tests/tcg/aarch64: Add vector immediate regression tests
4ef4be2aee7 d472efd0f1 Philippe Mathieu-Daudé:
 tcg/riscv64: Fix logical vector immediate matching and emission
ef8715b6728 c0080f5603 Klaus Jensen:
 hw/nvme: fix broadcast fdp events handling
693da96656c f7d61b4064 Klaus Jensen:
 hw/nvme: fix fdp reclaim unit accounting
407aa499723 e095e8baaa Klaus Jensen:
 hw/nvme: reject fdp.runs smaller than the lba data size
8b0b5a00c77 0b9935a847 Klaus Jensen:
 hw/nvme: verify source and destination lba size for copy
e527fbe0b23 ada720d1e8 Markku Ahvenjärvi:
 hw/nvme: clear interrupts on controller reset
7f90178155e c5d75e36cd Markku Ahvenjärvi:
 hw/nvme: fix missed CQ updates
327ffb735c8 e019b94a0b Markku Ahvenjärvi:
 hw/nvme: prevent cq_pending underflow
b3ffcce665f e17590ca62 Stefan Weil:
 hw/net/eepro100: fix use-after-free on reset after hot-unplug
5d5b686451f f448e6d9cf Peter Maydell:
 net: Pad short packets consistently regardless of backend
a47cc4409cc f996ee991c Peter Maydell:
 tests/qtest: Make netfilter tests accept padded ethernet packets
286b72bb320 e4236a7e87 Peter Maydell:
 hw/net/net_rx_pkt: Check for overflow in _net_rx_pkt_calc_l4_csum()
5b6c5aeb87a fda35a236c Peter Maydell:
 hw/net/net_tx_pkt: Sanity check L2+L3 header len in net_tx_pkt_parse_headers()
cdb9b1853fa d95e10195a Peter Maydell:
 hw/net/net_tx_pkt: Sanity check virt hdr len in net_tx_tcp_fragment_init
2712f2e6ad7 bd649f019f Peter Maydell:
 hw/net/net_tx_pkt: Sanity check GSO headers in net_tx_pkt_build_vheader()
ef46b8b64e8 5251fee208 Peter Maydell:
 include/net/eth.h: Make eth_get_l2_hdr_length_iov() check protocol
9afb6bfd1b2 2dd4094cfb Peter Maydell:
 net/eth.c: Tighten size checks in eth_get_l3_proto()
49d65555269 b5e0b450fc Peter Maydell:
 net/eth.c: Harden _eth_tcp_has_data() against short lengths
50ded0502ab 34bca63769 Akihiko Odaki:
 net/eth.c: Move the Routing Header Hdr Ext Len check
482bbf6e9a0 4828fff27b Akihiko Odaki:
 net/eth.c: In eth_parse_ipv6_hdr(), fix check of input size
1d0fdb4c3ee a80bcdb2ad Peter Maydell:
 net/eth.c: In eth_get_protocols(), don't report SCTP header off end of packet
48ebcf3fa73 c27a586b8b Akihiko Odaki:
 net/eth.c: In eth_get_protocols(), don't report TCP data offset off end of packet
3b173541955 987f5bc647 Peter Maydell:
 net/eth.c: Check for undersized IPv4 headers in eth_get_protocols()
1a7cf88df40 ba4bf52024 Akihiko Odaki:
 net/eth.c: Check for undersized L2 headers in eth_get_protocols()
4a46b9b44b6 7149c66149 Peter Maydell:
 hw/net/net_rx_pkt: Handle bogus l4hdr_off when validating SCTP checksum
6aea624a2dc fc8bb17e47 Peter Maydell:
 hw/core/qdev-properties-system.c: Don't leak str in set_drive_helper()
b3c8e9adb31 e682c0e570 Eric Blake:
 iotests: Add another nbd-robustness test
189990493b0 325b8b75d5 Eric Blake:
 nbd/server: Reject rather than assert on non-compliant NBD_OPT_SET_META_CONTEXT
a8a7d07ccda 3e6759157e Eric Blake:
 iotests: Add new nbd-robustness test
ac4ec9f9655 3ec7bb1935 Eric Blake:
 nbd/server: Reject rather than assert on non-compliant BLOCK_STATUS
91acf45f8e9 9bc9e737a3 Eric Blake:
 iotests: Refactor python NBD server setup
c7a3178ece5 fd2cee4c2e Eric Blake:
 docs: Mention security considerations for NBD
1158e0e1841 74e68729ca Chinmay Rath:
 spapr-vscsi: clamp adapter info DMA write length to struct size
f3b2e7ae62b 67198583a1 Thomas Huth:
 block/vhdx: Prevent out-of-bounds BAT accesses with malicious vhdx files
122ecfbd133 8f23f50082 Andrey Drobyshev:
 iotests/290: add 'discard' and 'write -z -u' case with a snapshot
75104c23e68 3fe45543bf Andrey Drobyshev:
 qcow2: fix snapshot data corruption with discard-no-unref=on
1e27fd13ae6 26aae51023 Andrey Drobyshev:
 iotests/290: add test case to check 'discard-no-unref' option behavior
3fb6058c3df c49dda7254 Eric Blake:
 iotests: Filter out ZFS in several tests
6d61ab94736 be9bac072e Andrey Drobyshev:
 iotests/common.rc: add disk_usage function
8464407507f 43d614ab3a Peter Maydell:
 block/vmdk: Avoid overflowing multiplication in vmdk_open_vmdk4()
3d084643aa5 09153b7e5f Peter Maydell:
 block/vmdk: Reject a zero cluster_sectors parameter
241540a392e 53c06d5239 Peter Maydell:
 block/vmdk: Use larger types for byte counts in vmdk_read_extent()
bfd6422ab68 fe2cbdda07 Peter Maydell:
 block/vmdk: Avoid reading off the end of descriptor memory
b2617d4dd5b fdf80a4f51 Peter Maydell:
 block/vmdk: Avoid assertion if image file has no extents
290e2c5f058 bf67d56f28 Anton Johansson:
 target/riscv: Fix CPU state access on big-endian hosts
8d78e91adfe 47ecb80041 Chris Copeland:
 target/arm: Clear the local monitor on AArch32 (v8) exception returns
7ff2e32a4c3 4352300804 Manos Pitsidianakis:
 hw/intc/arm_gic: do not hardcode GICv2 minimum binary point
f235f9b940d 2527d73807 Manos Pitsidianakis:
 hw/intc/arm_gic: move num-priority-bits check
4cb7a7af65a e766674577 Ferdinand Schober:
 arm/cpu: fix GIC v3 flag for a64fx
cfbee0e3016 7eacd04f49 Manos Pitsidianakis:
 target/arm/ptw: check XN for ARMv6 in get_S1prot()
a5b9630ba19 fa9e186ab6 Michael S. Tsirkin:
 virtio-net: validate IHL in virtio_net_rsc_extract_unit4 before use
e1044ab4171 94c862925d Bibo Mao:
 target/loongarch: Fix memory access address with fldle
16071441316 4e61c89262 Vladimir Sementsov-Ogievskiy:
 vhost: final refactoring of vhost vrings map/unmap
220ef0eb678 4801e50cf1 Vladimir Sementsov-Ogievskiy:
 vhost: vhost_virtqueue_start(): drop extra local variables
99a227cfa66 60abdf60d5 Vladimir Sementsov-Ogievskiy:
 vhost: move vrings mapping to the top of vhost_virtqueue_start()
e47ca4e99b0 060ef8cac1 Vladimir Sementsov-Ogievskiy:
 vhost: simplify calls to vhost_memory_unmap()
64dfec36966 c85f42703d Vladimir Sementsov-Ogievskiy:
 vhost: vhost_virtqueue_start(): fix failure path
f73a2554ee8 558084367e Vladimir Sementsov-Ogievskiy:
 vhost: make vhost_memory_unmap() null-safe
3681af4c53d 41d5e37e0e Philippe Mathieu-Daudé:
 hw/virtio/vhost: Replace legacy cpu_physical_memory_*map() calls
33ecb0e42b0 9f94fd68c8 Paolo Bonzini:
 target/i386/tcg: reject VEX.NP for MMX instructions
3d9f9be71fa 213c716c58 Junjie Cao:
 tests/qtest/usb-hcd-xhci: test Address Device with an unreadable DCBAA
c1f096a4b96 8b60473224 Junjie Cao:
 hw/usb/hcd-xhci: fail Address Device when the DCBAA entry is unreadable
bf0de45970d ab46596975 Junjie Cao:
 usb-host: reset the open retry count after a successful open
1a396f4c055 753e24f55f Peter Maydell:
 target/arm: For linux-user, prioritize PC misalignment fault over insn abort
678c9120cdb c8b6ce2fa6 Peter Maydell:
 hw/dma/xlnx_dpdma: Don't allow DMA off end of host buffers
a8c4436421b b71287f007 Farhan Ali:
 s390x/pci: Change reset method from legacy to resettable exit
301bd065e3d e91d320a5b Farhan Ali:
 s390x/pci: Free FMB timer on zPCI device unplug
50714e0947c 03efcb7cfd Oleksij Samorukov:
 qga: set FreeBSD virtio-serial channel to raw mode
2d53af8c219 2a2fc7ea6c Stefan Hajnoczi:
 qed: fix incorrect denominator in qed_bytes_to_clusters() (CVE-2026-118594)
3a1ab9148bc e0c80f0b9c Keith Monahan:
 target/hppa: Use 32-bit load of PSW in rsm and ssm
1e1c7485b49 f9e0f4d949 Daejun Park:
 hw/ufs: Check the PRDT size against the transfer length of the CDB
984410d0805 ad2f77a00b Daejun Park:
 hw/ufs: Pass SYNCHRONIZE CACHE(16) to scsi-hd as SYNCHRONIZE CACHE(10)
74879587c2c 4992210c84 Daejun Park:
 hw/ufs: Fail SCSI commands that move data without a PRDT
91a551871ff Junjie Cao:
 hw/cxl: free the CCI background timer on Type-3 reset and exit
6e96d8ae7a1 b26d4302a8 Peter Maydell:
 hw/net/cadence_gem: Check guest-provided queue numbers in screening registers
210d08e1224 98d21eef2c Bernhard Beschow:
 hw/watchdog/wdt_imx2: Clear WDT lock on reset
333f7d4d57f 328d4c566a Bernhard Beschow:
 hw/watchdog/wdt_imx2: Fix handling of write one once WCR bits
e7f46f4466e c278e6dc1a Bernhard Beschow:
 hw/watchdog/wdt_imx2: Preserve own locked bits in WCR
5641e341a48 0b76df366b Nikhil Kumar Singh:
 hw/pci-host/pnv_phb4: fix guest-triggerable abort on 8-byte config access
d2efde3b1ff 9c20897e50 Tan Chi:
 hw/riscv/riscv-iommu: fix entry leak with ioatc-limit=0
7d9f82d191c 2b1b98f003 Peter Maydell:
 linux-user: Use QemuSemaphore to wait for clone child thread
90f50636eca 24f4453789 Omar Elghoul:
 s390x/pci: reclaim DMA slots upon IOMMU disable
1eefc81958e c341f8ce20 Peter Maydell:
 linux-user/loongarch64: In extframe_alloc, align before subtracting sctx_info size
6d402374ce4 5aff5b12b7 Collin Walling:
 target/s390x: mark feats dependent on deprecated feats as deprecated
1503b8811e2 349a5fa831 Collin Walling:
 target/s390x: externalize feat dependency array


