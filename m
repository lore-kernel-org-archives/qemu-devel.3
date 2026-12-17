Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEA4606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=Sf83aeKM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJlm-0004sV-Bo; Thu, 17 Dec 2026 17:16:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeERR-0008M6-V3; Thu, 17 Dec 2026 11:35:29 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeERE-0004Es-G4; Thu, 17 Dec 2026 11:34:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522928; bh=i1SopnK13LXa1J4gyxvkKiZ1h7m9Aj+sjTdm+DNnsmY=;
 h=From:To:Cc:Subject:Date;
 b=Sf83aeKM4LHrRvDFvFOJ2S00Z/BpJUtT7JPVoHloRial4oj/66iDFSNltDGToh6qh
 fF5yPdKZRXhPzjGRrPDK+6wQJJ5F/SuNwt04eD3juEkTSTg7BZl+5OPyEuMeIIaJtb
 3IvIxAZNN7c8Y2+MyNULvs0G9vz6AoXHFsJSffmcKYuAi62nIvUJx6AK2CILycquti
 uIoHTh6AEP4vKa8eQkc6ut8v7pmCvoWuCzhpbfxDnXdlXgvT0whcosu2C57v5Mn1Ha
 nE+M271sqfTyCF/+3q0aE//maZLhX33K35fdfvG2L3LV0VOFV0ewsu3rnvIztYdwu8
 MLKGPoqLNCRIw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 0C8D71F0A13;
 Thu, 17 Dec 2026 18:55:28 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 03BD147BD00;
 Thu, 17 Dec 2026 18:55:28 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id EB93BF0226; Thu, 17 Dec 2026 18:55:27 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
	Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 00/52] Patch Round-up for stable 10.0.17,
 freeze on 2026-12-26
Date: Thu, 17 Dec 2026 18:54:21 +0300
Message-ID: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following patches are queued for QEMU stable v10.0.17:

  https://gitlab.com/qemu-project/qemu/-/commits/staging-10.0

Patch freeze is 2026-12-26, and the release is planned for 2026-12-28:

  https://wiki.qemu.org/Planning/10.0

Please respond here or CC qemu-stable@nongnu.org on any additional patches
you think should (or shouldn't) be included in the release.

The changes which are staging for inclusion, with the original commit hash
from master branch, are given below the bottom line.

Thanks!

/mjt

--------------------------------------
01 b04f29e78cc2 Philippe Mathieu-Daudé:
   hw/sd/sdcard: Fix incoming migration of SPI mode cards
02 93e8960718e5 Peter Maydell:
   hw/misc/mac_via: register VM change state handler once
03 4c3e4cd88527 Peter Maydell:
   hw/nvram/spapr_nvram: register VM change state handler once
04 1e5e440e9652 John Snow:
   python: fix license configuration
05 556f52f5fb60 Cédric Le Goater:
   qemu-vmsr-helper: Actually drop privileges
06 9f9b43838440 Cédric Le Goater:
   vfio/pci: Fix crash when BAR has zero size
07 6345efb9f3fa Peter Maydell:
   block/qcow2: Detect corrupt images where first refcount block is empty
08 3af4d0a0593d Peter Maydell:
   tests/qemu-iotest: Add test for qcow2 image with empty reftable
09 462cfd7b7659 Kevin Wolf:
   block: Restore fast path for non-serialising requests
10 37553c2db772 Peter Maydell:
   block/vhdx-log: Fix loop index type in vhdx_log_flush_desc()
11 0bc215484d66 Julio Faracco:
   block/dmg-lzfse: reject truncated LZFSE decodes
12 c06e442945b8 Julio Faracco:
   tests/qemu-iotests: cover the dmg LZFSE truncated-decode fix
13 2541bb7d28f0 David Woodhouse:
   hw/xen: Fix partial request header handling in emulated XenStore
14 e875866edf1a David Woodhouse:
   i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
15 ae7b83833c50 David Woodhouse:
   i386/xen: Free Xen vCPU timers when a vCPU is destroyed
16 1143191d55b2 David Woodhouse:
   hw/xen: Publish backend features before setting state to InitWait
17 c5b271d4a5e3 David Woodhouse:
   hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
18 3956cee34f3a David Woodhouse:
   hw/xen: Validate grant copy segments against the page size
19 41f4a4554a6e David Woodhouse:
   hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
20 c8cf485ff6ab David Woodhouse:
   hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
21 20233b744d3b David Woodhouse:
   i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
22 17879693d815 David Woodhouse:
   hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
23 7b365dc81dd5 David Woodhouse:
   hw/i386/kvm/xen: Don't leak gnttab handle on reset
24 56456b0ef9c7 David Woodhouse:
   hw/i386/kvm/xen_xenstore: Apply offset before truncation in 
   xs_append_strings()
25 de0a9f21b45d David Woodhouse:
   hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
26 2d52226f8029 David Woodhouse:
   hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
27 dcc10e504629 David Woodhouse:
   hw/9pfs/xen-9p-backend: Validate the request header size field
28 d9718fd3cfd3 David Woodhouse:
   hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
29 795d5978b276 David Woodhouse:
   hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
30 e8b434c8465b David Woodhouse:
   hw/net/xen_nic: Bound the TX and RX rings' producer index
31 bc1237db3472 David Woodhouse:
   hw/xen: Bound the rep count of PIO and MMIO ioreqs
32 48dd923e01ab David Woodhouse:
   hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ
33 bd107c56027e Kirill A. Korinsky:
   target/hppa: Fix tcg_gen_goto_tb assertion
34 36dcd51bbd87 Pierrick Bouvier:
   meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) 
   __mingw_setjmp
35 74581bbcea69 Daniel P. Berrangé:
   io: fix EOF check in websocket decoding code
36 427cee693e97 Manos Pitsidianakis:
   virtio-console: skip NUL terminator in port name
37 96ac69c9e9d3 Andrew Nguyen:
   hw/net/vmxnet3: at least one TX queue and RX queue
38 1ec51a500b4f Shubham Antil:
   hw/usb: reject a transfer whose direction contradicts its endpoint
39 e4724157f016 Nayeon Kim:
   hw/ufs: Complete rejected query requests with OCS SUCCESS
40 5b88a0279907 Philippe Mathieu-Daudé:
   net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send()
41 2f19344d0343 Peter Maydell:
   net: Don't assert when net_socket_send() hits EWOULDBLOCK
42 fb0331402b13 Dongwon Kim:
   usb-host: Reset device state before updating endpoints
43 b9231366aa6c Daniel P. Berrangé:
   tests/functional: update URL to rs6000 firmware
44 3792ba5544f2 Tristan Madani:
   hw/display/g364fb: validate display window against VRAM size
45 a09e5b8b9df2 Tristan Madani:
   hw/display/sm501: validate framebuffer and cursor addresses against VRAM 
   size
46 4001fd18de2d Tristan Madani:
   hw/display/tcx: validate blit source address against VRAM size
47 49d5541cb0eb Tristan Madani:
   hw/display/artist: fix off-by-one in VRAM read bounds check
48 ac332a3c25cf Thomas Huth:
   hw/uefi: Fix double-free in build_trust_list_authvar() (CVE-2026-149289)
49 88b73373110b Richard Henderson:
   target/arm: Introduce do_[us]sat_[bhs] macros
50 63b2c8de7139 Richard Henderson:
   target/arm: Use do_[us]sat_[bhs] in sve_helper.c
51 7cc373428841 Matt Turner:
   target/hppa: Fix base modification of PA 2.0 prefetches
52 d204ae41d616 Matt Turner:
   tests/tcg/hppa: Test base modification of prefetches

