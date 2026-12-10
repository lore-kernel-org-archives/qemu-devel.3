Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9697F606A327
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lw0uBwb6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfr-0006qS-GV; Thu, 10 Dec 2026 07:55:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfo-0006oX-BK
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:55:00 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfm-0004cq-Ko
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:55:00 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-387486ad5abso4026078eec.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907297; x=1797512097; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YV43DaHetz1ZUIzeFfOsQoN+UiO3L+8vBv5Hfk1wmd4=;
 b=lw0uBwb66Dnne98VVY4BEQ9YpdUYI12dgJ+QwrgWahzVhd4A+A4aPVW228yLuZOcKS
 pobaP0Z1jqzyo3m6Zeyqaf31lRtpUYGC4pqijBo35S6M7z5y8ekcUBT6qHpdT+JappRC
 T7ZNgjXcK4C+kV0a7rSpF7hgj0oYfqd829k0oNT0nsg8SkloB+xnKjJtqwPrdaguMu0g
 593D3AFJnOKNmEURNvZgVt8fsTJ+Zd4lGDIHsvbx9HomzGREIqS6CKgNt6UekXJuPRza
 su2q56oNa7yUa8ERr/48wTZnumLIM8HugPHbvPxR/7hZtbaKRT41qAy1pVWLIbpz3hy3
 47Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907297; x=1797512097;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YV43DaHetz1ZUIzeFfOsQoN+UiO3L+8vBv5Hfk1wmd4=;
 b=tPV5saebQGrAkn50iiXp+zuGHuBGQ1Z/8oeV5jPnuXZfVhAUSkr49sArzziyGvimI5
 JPDXd4GlqIVrxjN7rl+Mj6hDuT47J7+Q15XeLQFjVLcawc/amXFiEHk0piLAoO9UjpmD
 9pOzSv/n2i/dnO3Uh6XtbdjRZfGdIjfKHirFV0hLxySoDqUZEnEHUhQDCbNQX5a5Ngj6
 3HvFf1zIfK00L3SCt9Fhgn0D253k/P+KNlQxnh1STsC/ixV1jyeeVsu4yp2obHx43+p0
 elDIICktrnT/S57uPA/Ho2ntQPo9y0SBMkZKraDTDL7a8bWfkEcfTdHBDLnX881j+grh
 inlA==
X-Gm-Message-State: AB4q+uG/qwS4wL82RteBWKZrmF2nbC0av7qpORFfNEbASfBjdUnOfXMe
 D+U/Lgw1H2pWh0BBkSOEfhvlNmmSU6ICQXbIEUK9iiVQNhQRvyj5mXSLkjUqdGQ4
X-Gm-Gg: AZFdTZcDjM5z9AgnHs2sYUPoh4ZAC+VN6j3lT9MyRE/V3SbCXvP925yMjzjyvmXVNiX
 +ZTTvs9fmRHjQTE2GWmru4H3WffZl8shsDCFHqT4cWutqqpSItUPezY11v3Q2EQzZokG3T7ej4X
 Ixnvnxuxx10MICjjwcSeo5PO5BpEgRbK5SOGYgwISRslZEJ+6TbR96jIF6C7KHQj+zYFokmLepF
 zmEv6YXgxW0u1Mn2OrWXzhNcIXONjU2TTZhjOzfQ33+TV4N8PxTHcdLCy2mKfXXRPLD4eE4U61F
 VGPBDK4KqQjMDjhoGljoxkRWNmEX1Xkoh/w6XNXC5ti9/pMtjD+HphFHTsCK3sbkY6LIlt14J20
 aS76h/evo6zbw5OU8oGAoTss0Dznn8lF9rZbBuW+0yz0OMmRYb3cEE12oL4SG031W/JMtRaR+Td
 046G/llfOSZv7X03ilqG8LIstw9ebN8q6IvJFYI1qHyvk/PGITOcnIupRIoA0GJ2aFe6SslU/nD
 65ivZnSLEza5k4Ka5kwJmWPW5Xnic5GmSsNr2sGAgrAM3ccZvTBHEUES3Gwu80+ZNv62ry9jSNH
 fVglD0UX4yoE8Tp07dZ5VKk1CcNzV2+F6jxYvyE22P7i4CTMzjGH+GaHsX6/XKCf49s21uKAhVh
 2NB0G0oRNrQi2Sx2WHZgTAwvokwGkrDwAlwLWwuU3agFh1nv9Etbkzc7shsCMQjiZ7yqHnE24Ul
 19EdFkrNqvSpEn9mjICa+nvQoiG7mnpEVhLSApzT29lWX7to+3HhdXHS50bkHy/InDYY3EZRAV8
 idi9uB95b9xhNaVkwlIIeIG
X-Received: by 2002:a05:7300:8cac:b0:386:aff0:6109 with SMTP id
 5a478bee46e88-389bc42a672mr7843026eec.2.1796907296840; 
 Thu, 10 Dec 2026 04:54:56 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befa229dsm20759025eec.17.2026.12.10.04.54.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:54:56 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 1/2] hw/net/can/ctucan: OR the interrupt lines of the two cores
Date: Thu, 10 Dec 2026 18:24:45 +0530
Message-ID: <20261210125446.9703-2-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210125446.9703-1-puranikyashaswinsharma@gmail.com>
References: <20261210125446.9703-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x1334.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CTU CAN FD PCI card has two cores and one INTx pin. The card ORs the
interrupt outputs of the cores, so the pin stays high while any core has
an enabled bit set in INT_STAT. The Linux driver relies on this. It
requests the same IRQ for each core with IRQF_SHARED, and the handler of
a core reads only the INT_STAT of that core.

The model gave the one qemu_irq of the pin to both cores. After every
register write and every received frame, a core set the pin from its own
state alone. A core with nothing pending lowered the pin while the other
core still had an enabled interrupt bit set. The guest then got no
interrupt for the other core until that core updated the pin again. A
frame from core 0 to core 1 shows it at once: core 1 raises the pin
while it takes the frame, and core 0 lowers it at the end of the
TX_COMMAND write that sent the frame.

Give each core its own qemu_irq. Keep the level of each core in a bit
mask in the device, and set the pin to the OR of the levels with
pci_set_irq(). The mask is not saved. ctucan_post_load() of each core
drives the line of that core again, which rebuilds the mask, so the
migration stream does not change.

The next patch adds a qtest. It reads the Interrupt Status bit of the
PCI STATUS register while one core holds an interrupt and the other core
updates the pin.

Fixes: aa406e8b7ecd ("hw/net/can: CTU CAN FD IP open hardware core emulation.")
Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
---
 hw/net/can/ctucan_pci.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/hw/net/can/ctucan_pci.c b/hw/net/can/ctucan_pci.c
index 40654778a4..15ee6e778b 100644
--- a/hw/net/can/ctucan_pci.c
+++ b/hw/net/can/ctucan_pci.c
@@ -71,12 +71,26 @@ struct CtuCanPCIState {
     MemoryRegion    ctucan_io[CTUCAN_PCI_BAR_COUNT];
 
     CtuCanCoreState ctucan_state[CTUCAN_PCI_CORE_COUNT];
-    qemu_irq        irq;
+    qemu_irq        irq[CTUCAN_PCI_CORE_COUNT];
+    uint32_t        irq_levels; /* Bit n is the level of the line of core n. */
 
     char            *model; /* The model that support, only SJA1000 now. */
     CanBusState     *canbus[CTUCAN_PCI_CORE_COUNT];
 };
 
+/* The INTx pin is high while at least one core has its line high. */
+static void ctucan_pci_irq_handler(void *opaque, int core, int level)
+{
+    CtuCanPCIState *d = opaque;
+
+    if (level) {
+        d->irq_levels |= 1u << core;
+    } else {
+        d->irq_levels &= ~(1u << core);
+    }
+    pci_set_irq(&d->dev, d->irq_levels != 0);
+}
+
 static void ctucan_pci_reset(DeviceState *dev)
 {
     CtuCanPCIState *d = CTUCAN_PCI_DEV(dev);
@@ -169,10 +183,9 @@ static void ctucan_pci_realize(PCIDevice *pci_dev, Error **errp)
     pci_conf = pci_dev->config;
     pci_conf[PCI_INTERRUPT_PIN] = 0x01; /* interrupt pin A */
 
-    d->irq = pci_allocate_irq(&d->dev);
-
     for (i = 0 ; i < CTUCAN_PCI_CORE_COUNT; i++) {
-        ctucan_init(&d->ctucan_state[i], d->irq);
+        d->irq[i] = qemu_allocate_irq(ctucan_pci_irq_handler, d, i);
+        ctucan_init(&d->ctucan_state[i], d->irq[i]);
     }
 
     for (i = 0 ; i < CTUCAN_PCI_CORE_COUNT; i++) {
@@ -202,9 +215,8 @@ static void ctucan_pci_exit(PCIDevice *pci_dev)
 
     for (i = 0 ; i < CTUCAN_PCI_CORE_COUNT; i++) {
         ctucan_disconnect(&d->ctucan_state[i]);
+        qemu_free_irq(d->irq[i]);
     }
-
-    qemu_free_irq(d->irq);
 }
 
 static const VMStateDescription vmstate_ctucan_pci = {
-- 
2.56.1


