Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB710606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=burd.me header.i=@burd.me header.a=rsa-sha256 header.s=protonmail header.b=TMLPRaD5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1rt-0000Ow-1j; Mon, 30 Nov 2026 08:56:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <greg@burd.me>) id 1xY0Sa-0007Sg-4X
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:26:20 -0500
Received: from mail-4323.protonmail.ch ([185.70.43.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <greg@burd.me>) id 1xY0SW-0006BW-Jm
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:26:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=burd.me;
 s=protonmail; t=1796041572; x=1796300772;
 bh=lJRukQ+QexG7UjuYzkvQ19Pc3DbbRaeK5RDy7cmDUpA=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=TMLPRaD5+0iwdCwhAXcuF/BCPSnaZlHLRu1030tejxysLUxbBmukxTsxGESfYaH1T
 CiPUlk9vMXj8wBpuxc0coQSQrJ1VU6AB8i0qDEtBUow62wOaagvDSSvFlDvcZuYBwx
 /s1u8hhQK5naOYeSoRQdqwwmeAUJTzGj4bZMQ+R9UQUBtfEWHlniPEG88CtAwkmK97
 GdCyaDzrOyE6UZzU7OV87nZS1s14LeNUsN0aLS5/D5/NxAGp6MzgduBl50m3aAxYB4
 54dyID3yLDNZmbAcqYNAecC/mQcXpKPAJ3nrgC95YSxEI2sbQuUQtXLf7RWcuDSzmg
 0nIuWES8tOZzQ==
Date: Mon, 30 Nov 2026 12:26:07 +0000
To: Peter Maydell <peter.maydell@linaro.org>
From: Greg Burd <greg@burd.me>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org
Subject: [PATCH] hw/arm/boot: add NUMA memory nodes to the DTB in ascending
 order
Message-ID: <179598212256.40590.12329204514708436028@burd.me>
Feedback-ID: 2668248:user:proton
X-Pm-Message-ID: 9c7dad73320d7a58115558a8cd7374d17de04683
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=greg@burd.me;
 helo=mail-4323.protonmail.ch
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 08:56:27 -0500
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm_load_dtb() adds one /memory@<base> node per non-empty NUMA node,
in ascending address order, through fdt_add_memory_node() and
qemu_fdt_add_subnode().  libfdt's fdt_add_subnode() places each new
subnode right after its parent's properties, i.e., ahead of the subnodes
already there, so the finished device tree lists the memory nodes
highest address first.  For example, with two 1 GB nodes on virt:

    memory@80000000 { numa-node-id =3D <0x01>; ... };
    memory@40000000 { numa-node-id =3D <0x00>; ... };

The devicetree specification does not require any order, and Linux
reads every memory node whatever the order.  A guest that takes the
first memory node as the RAM that holds its image does depend on it,
though: the OSv unikernel looks up "/memory", gets memory@80000000
while it was loaded at 0x40000000, and hangs at boot whenever -numa
splits RAM into two or more nodes.  Without -numa there is a single
memory node and nothing changes.

hw/arm/virt.c already adds its virtio-mmio transports in reverse order
for the same reason, so that they appear lowest address first.  Do the
same for the memory nodes: compute the end of the last node, then walk
the NUMA nodes backwards, so that memory@40000000 comes first.  The
nodes keep the same addresses, sizes and numa-node-id values; only
their order in the tree changes.

Signed-off-by: Greg Burd <greg@burd.me>
---
 hw/arm/boot.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 9b7553dde5..581151eabc 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -551,9 +551,18 @@ int arm_load_dtb(hwaddr addr, const struct arm_boot_in=
fo *binfo,
      * Linux's default distance map isn't sufficient.
      */
     if (ms->numa_state !=3D NULL && ms->numa_state->num_nodes > 0) {
+        /*
+         * We add the memory nodes in reverse order so that they appear in
+         * the finished device tree lowest address first: libfdt inserts
+         * each new subnode ahead of the ones already there.
+         */
         mem_base =3D binfo->loader_start;
         for (i =3D 0; i < ms->numa_state->num_nodes; i++) {
+            mem_base +=3D ms->numa_state->nodes[i].node_mem;
+        }
+        for (i =3D ms->numa_state->num_nodes; i-- > 0;) {
             mem_len =3D ms->numa_state->nodes[i].node_mem;
+            mem_base -=3D mem_len;
             if (!mem_len) {
                 continue;
             }
@@ -565,8 +574,6 @@ int arm_load_dtb(hwaddr addr, const struct arm_boot_inf=
o *binfo,
                         mem_base);
                 goto fail;
             }
-
-            mem_base +=3D mem_len;
         }
     } else {
         rc =3D fdt_add_memory_node(fdt, acells, binfo->loader_start,
--=20
2.52.0



