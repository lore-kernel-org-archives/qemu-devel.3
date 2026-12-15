Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57C3606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ymdKIN52
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXrb-0007nM-Ij; Tue, 15 Dec 2026 14:07:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrF-0007iD-KG
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:42 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXr8-0003lk-Aw
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:37 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4ea2128ddc9so222066f8f.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361590; x=1797966390; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vKTOW7XnD5Mt3HtU3WLNCKQN5BN6YRZ+wBYtThUUTV0=;
 b=ymdKIN52kOSDW2uO/N4oKRJvBnqJBzs2je1+FuTl66qa6yG8js/2k9y8ZYhvwpl75R
 HE/ancWh759+secm8/EkhCjg5v3bkR8IyrBqIpBPgO6lzLbfu46Zz0g7wl31yTYhlZql
 pje1Sh/tQAw3SdK6fapZadP8HHh99Ox+R0Pt0inlyhSIvNe8kldgmXKgd1yXE3NfAQfo
 g2nSFJ1nHkEoN8iZ46zI1tzmk6s4pXPVeYZaYN7MGKwWHvx+dfDB/IvNbx1D3c43ZXqz
 oAVy0Mf4Vozk2bD4KLWRIautGqFcIgH94D20Kv4998AbEJOwiWvjP4ZGtmQWJwzwsVET
 J5TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361590; x=1797966390;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vKTOW7XnD5Mt3HtU3WLNCKQN5BN6YRZ+wBYtThUUTV0=;
 b=QfYCrrc39LV0Fl9eEMIUXzO4xQggd3gFBDTm6hKkT9kP6sWiJZdpdWQ61Dbve3xPDK
 qSYraFj8pg/nMvx1CCAkiGBaXJQkrVA2wP4zCkHCDrgFiYaaPIXtqjV19tioJc/WElJl
 HHpBFxDBNvJ/gc5Mo4x5YviegwD/gqjamsyi+RsKUN+P8Pa6zoswm2aC8C3tBw04KeXS
 2k4JPUHyaUJkb0RaGrRu6qhswnB2vvttT6BmgTgv4QfItJbVbYduy2qfOy/744txUo+u
 epehOt0gzHXA6EN1J7pAGn3v4nuRe1MlhOZ6H4o1ZCATE82JKInRGB+V9NuyXR4OHdmJ
 3R6w==
X-Gm-Message-State: AB4q+uGc8AOUybwW7wn4igcXtcAyXqb+K2a3jjX8g3Wg83u7ibFTNl1k
 pDz5HbHG5MTxx0wHdEXiPxwT5/6OKQs2jmQOqYT0gyibqZR7B+RoDNEJHKny/8IIjUYzKHWLlGG
 CcC6fSn8=
X-Gm-Gg: AZFdTZf4huW8+BUscRIXlR7Bb7ANN7BjpO/mrpKIFtnBVdWhemAcNbPr99DEuNrwfAR
 EEL7wIKYkw+T2vPT/NQ7btV4VRJX7rItPLlOu2vU8H866pr586AjbXU65XRdSgelQPmD+a1DDjv
 EjJ4KrUORf5xYbJdsE3jvOlQbclUzPi2KHwHQXHcxt+sxRWSnuRPrqU6FaYMT0rr2guWRRP0H1w
 OycpAcphXMJvFIIwrGnAufLh6kv4WZOZrChQG31BtDYCxj7iWAy9WDrOCLru2AJRVV0nLrE08kn
 2Qv5rWhlWkn3gJZwTLH1647uaZFWpgHNSFr5HJDsdF2nNLd8TaQWFmwO/ZAMO4zzqEfuT0+OKuk
 AimAIMpPx/g1CcvgKMOyYbDtQVuolAoA9EPwpOoucQTTU/QsrnZR0fHH1ecNzAGt7CoG9XouiQI
 zWHkQcVPWB2rpDOBw0Ha6z6MSxTrvBQUwCp8aXZT1z4sZaPLgX3r0ATtVj4YFKFRPmYVP4D10qm
 MeOW2UqUL2DOB1wXBYh/kO6Z6TMkmqq2YWgLorGBN461p/M2LZr2wXPJNbiL81zwjXhiFmbaPJm
 gJPDWhvV9VeU4V3W0rjG2AiH4OMSbOMNMjf2t9surMBE9+kSOQn29Cit4AS5wtu7c0Rvy6ZItAs
 2WSNoutIrwsxr2NAF2agBDDEbeOq0etNxYZWroFgvyqqHMMMvDLEaMVw=
X-Received: by 2002:a5d:5888:0:b0:492:b221:ac38 with SMTP id
 ffacd0b85a97d-4ea5d18a792mr353063f8f.26.1797361589609; 
 Tue, 15 Dec 2026 11:06:29 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:28 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 00/15] pci: Forbid self-eject, self-reset via MemRentrancyGuard
Date: Tue, 15 Dec 2026 19:06:12 +0000
Message-ID: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series extends our use of reentrancy guards to close some classes
of bugs (which have been reported multiple times over by different
reporters for different devices). Specifically, at the moment it is
possible for a device to be programmed to do DMA to its own PCIe root
port control registers, triggering either a hot-unplug (unrealize) or
a device reset. The device code does not expect or handle this
reentrancy well and the result is typically a crash or occasionally a
deadlock.

The assigned CVEs for this are CVE-2026-144214 (for issue #4895 about
e1000, but the fix is generic to all PCI devices) and CVE-2026-132203
(for xhci).

On real hardware, transactions from a PCI device can't ever get to the
PCIe controller's own registers, so this can't happen. QEMU doesn't
currently model the PCI device address space with enough fidelity for
the root port registers to not appear in those DMA ASes, though.
Rearranging things so it did would be a lot of work, so this series
instead makes the PCI controller check the MemReentrancyGuard of
devices underneath the root port or bridge before allowing an access
to the control registers.

Making that work requires us to invent a concept of "linking" two
MemReentrancyGuards so that there's only one "engaged" flag shared
between them.  We need this because in e.g.  a virtio device there
are two MemReentrancyGuard structs (one in the transport and one in
the backend device).  The link allows code which wants to enable or
check a guard to use a pointer to either struct.  This means that
code which doesn't directly know about the inner structure of a
device and sees only the outer "this is a PCI device" object can use
that outer device guard, and have it work even if the MemoryRegions
are owned by the inner device and system/memory.c will be looking at
the inner device guard.  It also means we don't need to be super
careful when writing code in this kind of device to avoid "oops, used
the wrong guard" bugs like #4746 (a guard mixup in the virtio-balloon
backend).

Series structure:

 * patches 1-6 are the "use guards in qemu-timer" patches that have
   already been on list and reviewed; they're here because the changes
   in the rest of the series also need to touch the code they add (and
   I needed to roll a v2 for them anyway; trivial fixes only)
 * patches 7-9 refactor the users of reentrancy guards to call
   functions to operate on them rather than directly touching the
   struct field; this gives us somewhere to put "do this any time we
   engage/disengage the guard" code
 * patch 10 adds the new "link two guards" functionality
 * patch 11 links the virtio transport and backend guards
 * patches 12-14 are the code to make the PCI control register
   implementation check whether any device under that bridge or root
   port has its guard engaged (fixing a whole pile of bugs)
 * patch 15 links the guard on the outer hcd-xhci PCI or sysbus
   devices with the guard on the inner xhci device, fixing a similar
   set of bugs where the XHCI controller writes to PCI root port
   control registers

thanks
-- PMM


Peter Maydell (15):
  util/qemu-timer: Make timerlist_run_timers() file local
  util/qemu-timer: Add optional reentrancy guard to the timer API
  util/qemu-timer: Add MemReentrancyGuard to timer_{init, new}_full()
  util/qemu_timer: Add timer_new_ns_guarded()
  hw/usb/hcd-xhci: Use timer reentrancy-guard API
  hw/net/pcnet: Use timer_new_ns_guarded()
  mem-reentrancy: Abstract out engage/restore to functions
  net/net: Convert to use engage_reentrancy_guard()
  system/memory.c: Convert to engage_reentrancy_guard()
  mem-reentrancy: Allow guards to be linked
  hw/virtio: Link transport and backend MemReentrancyGuards
  hw/core/bus: Implement qbus_engaged_in_io()
  hw/pci/pci_bridge: Implement pci_bridge_engaged_in_io()
  hw/pci: Guard PCI control with pci_bridge_engaged_in_io()
  hw/usb/hcd-xhci: Link MemReentrancyGuards

 include/hw/core/qdev.h                   |  12 +++
 include/hw/pci/pci_bridge.h              |  20 ++++
 include/qemu/aio.h                       |   8 +-
 include/qemu/mem-reentrancy.h            | 119 ++++++++++++++++++++++-
 include/qemu/timer.h                     |  57 ++++++++---
 hw/core/bus.c                            |  15 +++
 hw/net/pcnet.c                           |   4 +-
 hw/pci-bridge/cxl_downstream.c           |   3 +
 hw/pci-bridge/cxl_root_port.c            |   8 +-
 hw/pci-bridge/cxl_upstream.c             |   3 +
 hw/pci-bridge/gen_pcie_downstream_port.c |   3 +
 hw/pci-bridge/gen_pcie_upstream_port.c   |   3 +
 hw/pci-bridge/i82801b11.c                |  12 ++-
 hw/pci-bridge/pci_bridge_dev.c           |   3 +
 hw/pci-bridge/pcie_pci_bridge.c          |   3 +
 hw/pci-bridge/pcie_root_port.c           |   9 +-
 hw/pci-bridge/simba.c                    |  11 ++-
 hw/pci-bridge/xio3130_downstream.c       |   3 +
 hw/pci-bridge/xio3130_upstream.c         |   3 +
 hw/pci-host/designware.c                 |   4 +
 hw/pci/pci_bridge.c                      |  16 +++
 hw/usb/hcd-xhci-pci.c                    |  11 +++
 hw/usb/hcd-xhci-sysbus.c                 |  11 +++
 hw/usb/hcd-xhci.c                        |  27 ++---
 hw/virtio/virtio.c                       |  22 +++++
 net/net.c                                |  13 +--
 net/slirp.c                              |   4 +-
 system/memory.c                          |  14 +--
 tests/unit/ptimer-test-stubs.c           |   4 +-
 ui/input.c                               |   3 +-
 util/async.c                             |   7 +-
 util/qemu-timer.c                        |  42 +++++++-
 rust/util/src/timer.rs                   |   1 +
 util/trace-events                        |   3 +
 34 files changed, 407 insertions(+), 74 deletions(-)

-- 
2.43.0


