Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98AA606A33C
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KXU8nO4c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUs4-0000er-9p; Tue, 15 Dec 2026 10:55:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <matthew.leach@collabora.com>)
 id 1xdUrs-0000eH-Ak
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:55:08 -0500
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <matthew.leach@collabora.com>)
 id 1xdUrq-0003BC-5B
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:55:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797350097;
 bh=1JGVoTGZL9B1QISgOZiyOFxPw1kM8A9i2jGZHnYTm2c=;
 h=From:Date:Subject:To:Cc:From;
 b=KXU8nO4cccDrGbIXH0iDVsmH2rXWPBQlMy8X8ELZ8HSzsqb1B/SBjC489EjC5MygX
 dE7XbaCZ7hVWpIwMwlIzolu9iI+n1dehcwvuIRFfLNQ5/1UyNBgfPqHbbRGWI9AVGR
 zjoBam7w1myG8KX6mrJkLpPxsJ3fzPOfyUwEz1B5j3E5Jjk3IXNasMo/EqpzSGzQLK
 7DlB/tIPbesiWvktzN33R6KFhOuVq+9C3+notnvKn5BzjLjF7OIVLufL2iFIneqRiH
 422e9CbX1DBkxe7tioCVcve+X8T/LSjy3mk2SDkp02BKJ6M+vsC1wRLQGtCAJ05lgr
 xICpEUyx8+GtA==
Received: from [192.168.1.73] (unknown [100.64.0.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: mattl)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id AAA6F17E013F;
 Tue, 15 Dec 2026 16:54:57 +0100 (CET)
From: Matthew Leach <matthew.leach@collabora.com>
Date: Tue, 15 Dec 2026 15:54:51 +0000
Subject: [PATCH] hw/i386: remap ISA IRQ0 only on primary ioapic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-ioapic-virtio-bus-fix-v1-1-f12b9911ee55@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3YTW0MxvorxUNatjgdKukBIC
 O9uxeM3yfwbmRao0a3ZqOgCQx4q3KkhecfhpYxnNfmzD867lpHjCOEFZULmfjZOWLmLQS4+pWv
 ohOp3LFrno3t//G1z/1GZfjHa9y/k3pdneQAAAA==
X-Change-ID: 20261215-ioapic-virtio-bus-fix-7a6c32ff867c
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Matthew Leach <matthew.leach@collabora.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2a01:4f8:201:9162::2;
 envelope-from=matthew.leach@collabora.com; helo=bali.collaboradmins.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ioapic_set_irq() contains a remapping for ISA IRQ 0 to GSI 2; since this
function receives a pin number relative to the IOAPIC's GSI, the
translation occurs on both the primary and secondary IOAPIC. This remaps
GSI 24 to GSI 26, breaking interrupts on that pin.

Perform the remapping in gsi_handler() instead, which deals with the raw
GSI number, allowing us to exactly match on GSI 0.

Signed-off-by: Matthew Leach <matthew.leach@collabora.com>
---
This bug breaks virtio-mmio-bus 0 since that uses GSI 24. Reproducer:

--8<---------------cut here---------------start------------->8---
./build/qemu-system-x86_64 -M microvm -nographic -accel kvm -cpu host \
  -kernel <bzImage> \
  -append "console=ttyS0 root=/dev/vda rw" \
  -blockdev driver=file,node-name=disk0,filename=./rootfs.img \
  -device virtio-blk-device,drive=disk0,id=virtio0,bus=virtio-mmio-bus.0
--8<---------------cut here---------------end--------------->8---

Which then causes Linux to hang at:

--8<---------------cut here---------------start------------->8---
ACPI: button: Power Button [PWRB]
Serial: 8250/16550 driver, 4 ports, IRQ sharing disabled
00:00: ttyS0 at I/O 0x3f8 (irq = 50, base_baud = 115200) is a 16550A
virtio_blk virtio0: 1/0/0 default/read/poll queues
virtio_blk virtio0: [vda] 20971512 512-byte logical blocks (10.7 GB/10.00 GiB)
--8<---------------cut here---------------end--------------->8---
---
 hw/i386/x86-common.c | 6 ++++++
 hw/intc/ioapic.c     | 7 -------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/hw/i386/x86-common.c b/hw/i386/x86-common.c
index 350fcbc20e..8b207c40c3 100644
--- a/hw/i386/x86-common.c
+++ b/hw/i386/x86-common.c
@@ -489,6 +489,12 @@ void gsi_handler(void *opaque, int n, int level)
         /* fall through */
     case ISA_NUM_IRQS ... IOAPIC_NUM_PINS - 1:
         if (!bypass_ioapic) {
+
+            /* ISA IRQs map to GSI 1-1 except for IRQ0 which maps to GSI 2. */
+            if (n == 0 && !kvm_ioapic_in_kernel()) {
+                n = 2;
+            }
+
             qemu_set_irq(s->ioapic_irq[n], level);
         }
         break;
diff --git a/hw/intc/ioapic.c b/hw/intc/ioapic.c
index e171cf8432..8ea38f1839 100644
--- a/hw/intc/ioapic.c
+++ b/hw/intc/ioapic.c
@@ -161,15 +161,8 @@ static void ioapic_set_irq(void *opaque, int vector, int level)
 {
     IOAPICCommonState *s = opaque;
 
-    /* ISA IRQs map to GSI 1-1 except for IRQ0 which maps
-     * to GSI 2.  GSI maps to ioapic 1-1.  This is not
-     * the cleanest way of doing it but it should work. */
-
     trace_ioapic_set_irq(vector, level);
     ioapic_stat_update_irq(s, vector, level);
-    if (vector == 0) {
-        vector = 2;
-    }
     if (vector < IOAPIC_NUM_PINS) {
         uint32_t mask = 1 << vector;
         uint64_t entry = s->ioredtbl[vector];

---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261215-ioapic-virtio-bus-fix-7a6c32ff867c

Best regards,
--  
Matt


