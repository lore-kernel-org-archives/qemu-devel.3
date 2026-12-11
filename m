Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62512606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:43:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4e8-0001ka-14; Fri, 11 Dec 2026 12:43:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e3-0001jB-GT; Fri, 11 Dec 2026 12:42:59 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4e0-0007Sf-Po; Fri, 11 Dec 2026 12:42:59 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 12EE2C92FA; Sat, 12 Dec 2026 02:42:53 +0900 (JST)
Message-ID: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:04 +0900
Subject: [PATCH 00/10] target/ppc: MSR[HV] for the 970, POWER5+ and POWER7
To: qemu-ppc@nongnu.org
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, zakinko@snowrabbit.org
Received-SPF: pass client-ip=182.48.54.220;
 envelope-from=zakinko@snowrabbit.org; helo=bambi.snowrabbit.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The 970, POWER5+ and POWER7 models leave MSR[HV] out of their
msr_mask, so 'sc 1' on any of them trips the assertion in
powerpc_set_excp_state(). On a 970, -M none with 'sc 1' at 0 is
enough to see it.

I ran into this while bringing up NetBSD and OpenBSD on a G5 model.
Apple's 970 runs with MSR[HV] set, and the firmware and kernels
expect it.

The bit itself comes in patches 7 and 8. POWER7 has a patch of its
own because it changes what a TCG pseries guest sees: without
HFLAGS_HV, SDR1, the time base writes, the LPCR and tlbsync are no
longer available to the guest, as is already the case on POWER8.
The same holds for 970 and POWER5+ pseries guests in patch 7.

Patches 1-4 make the paths the bit opens follow Power ISA 2.02 for
the 970 and POWER5+: the interrupt endianness, the External
interrupt, LPES (held in HID4 on the 970), and HSRR0/1, HSPRG0/1
and hrfid. Patch 5 starts mac99's 970 in hypervisor state under
TCG, as pnv does for its cores, and patch 6 creates the HDEC timer
only for CPUs that can take its interrupt. Patch 9 sets MSR[HV] on
the interrupts that Figure 35 of 2.02 marks for LPES1=0.

The HID4 bits follow the 970MP User's Manual and Linux, with LPES0
as bit 0; the 970FX manual's table disagrees with itself there.

The new ppc-hv-test covers patches 1-3 and 7-9; patch 10 adds the
cases for 1 and 2. With the code changes of any of those reverted
and the test kept, it fails. Each commit builds without warnings
on master (7223ad1), and check-qtest-ppc64 and check-qtest-ppc
show no new failures.

Not modelled for the 970: HDEC, HRMOR, and RMLR/RMOR/LPID.

Showta Ishizaki (10):
  target/ppc: Clear MSR[LE] on hypervisor interrupts before POWER8
  target/ppc: Take the 970's External interrupt as Power ISA 2.02 has it
  target/ppc: Carry the 970's LPES from HID4 into the LPCR
  target/ppc: Give the 970 and POWER5+ HSRR0/1, HSPRG0/1 and hrfid
  hw/ppc/mac_newworld: Run the 970 in hypervisor state as Apple's do
  hw/ppc: Create the HDEC timer only for CPUs with LPCR[HDICE]
  target/ppc: Give the 970 and POWER5+ their MSR[HV]
  target/ppc: Give POWER7 its MSR[HV]
  target/ppc: Set MSR[HV] on interrupts when LPES1=0 before ISA 2.06
  tests/qtest/ppc-hv-test: Cover LE and External interrupt changes

 MAINTAINERS               |   1 +
 hw/ppc/mac_newworld.c     |  14 ++
 hw/ppc/ppc.c              |   8 +-
 target/ppc/cpu.h          |  15 +-
 target/ppc/cpu_init.c     |  79 ++++---
 target/ppc/excp_helper.c  |  55 ++++-
 target/ppc/helper.h       |   1 +
 target/ppc/machine.c      |   6 +
 target/ppc/mmu-hash64.c   |  24 ++
 target/ppc/spr_common.h   |   1 +
 target/ppc/translate.c    |   6 +
 tests/qtest/meson.build   |   1 +
 tests/qtest/ppc-hv-test.c | 476 ++++++++++++++++++++++++++++++++++++++
 13 files changed, 650 insertions(+), 37 deletions(-)
 create mode 100644 tests/qtest/ppc-hv-test.c


base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
-- 
2.54.0 (Apple Git-157)


