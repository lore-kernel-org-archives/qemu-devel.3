Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086B5606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4eq-0002f0-NE; Fri, 11 Dec 2026 12:43:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eO-0002Ah-0I; Fri, 11 Dec 2026 12:43:22 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eL-0001L7-Ky; Fri, 11 Dec 2026 12:43:19 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 12AD2C937E; Sat, 12 Dec 2026 02:43:16 +0900 (JST)
Message-ID: <cover.1797010864.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:15 +0900
Subject: [PATCH 0/3] target/ppc: mfsr and mtsr on the 64-bit bridge
To: qemu-ppc@nongnu.org
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, zakinko@snowrabbit.org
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

On a CPU with an SLB, mfsr and mfsrin always read 0, and mtsr leaves
QEMU's TLB alone. NetBSD and OpenBSD/macppc on a 970 save and restore
Open Firmware's segment registers with these around every firmware
call, so they hang right after the boot loader hands over.

The first patch stops mtsr from taking the L bit into the VSID, the
second makes mfsr return what mtsr stored, as Power ISA 2.02 Book
III 9.1 has it, and the third flushes the TLB when mtsr changes an
entry, as slbie does. The new qtest runs on -M none with a 970; with
any of the three code changes reverted it fails on the value it
reads back.

Based-on: <cover.1797010849.git.zakinko@snowrabbit.org>

The test enters hypervisor state with 'sc 1', which needs the
MSR[HV] series, and both series add to the same lines of
MAINTAINERS and tests/qtest/meson.build.

Showta Ishizaki (3):
  target/ppc: Keep mtsr's L bit out of the 64-bit bridge's VSID
  target/ppc: Read the 64-bit bridge's segment registers with mfsr
  target/ppc: Flush the TLB when mtsr changes a 64-bit bridge segment

 MAINTAINERS                      |   1 +
 target/ppc/mmu_helper.c          |  28 +++-
 tests/qtest/meson.build          |   1 +
 tests/qtest/ppc-bridge-sr-test.c | 211 +++++++++++++++++++++++++++++++
 4 files changed, 236 insertions(+), 5 deletions(-)
 create mode 100644 tests/qtest/ppc-bridge-sr-test.c


base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
prerequisite-patch-id: 41ce98240754a3f76a32285466af7fe1f4c04433
prerequisite-patch-id: 206424cf65cef37724978eb2b73b68555715c189
prerequisite-patch-id: e49f32081b8630139f27e301ace2aad70dc7ee7d
prerequisite-patch-id: 8d2a4e5a47ac8ce56fc46b8269d04b08edd13ccc
prerequisite-patch-id: ad673983a3b17b8c18a983b4c75c8f08ee63bdc8
prerequisite-patch-id: aaf65da773889c42468d5e008548fe2ce6720369
prerequisite-patch-id: dbbce6f58ade71b6834fa1d894f407e59dc005f5
prerequisite-patch-id: bb322e7fa2deadbb20268449f8f023853289bc0f
prerequisite-patch-id: 4a843d4775fe5dab8eea53713d562b01eaac0d00
prerequisite-patch-id: df71ebbc255196ac07765f3bc2ba7b984cc46627
-- 
2.54.0 (Apple Git-157)


