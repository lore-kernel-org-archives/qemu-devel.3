Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEDD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PRV/qKsl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MiIhvvTC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpx4-0000OY-P6; Wed, 16 Dec 2026 09:25:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdpx2-0000Mo-0A
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:25:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdpwz-0007wr-4i
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:25:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797431148;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Sx9wPRHFw8A+3AyjAZLP0Rrf6e+dapTi9Znrm5zsj4g=;
 b=PRV/qKsl8w5OgSPgKx8XgLZtu9LM5k4gLcuWLAkaaQIy0uGFUKe8KUezB59DSYzHcic15t
 xmWP2CHUP3F8XqtEwM6jJK2tu/6y2PbPp/JR3UHx8J+T1eYkb42H4b7n07Fa0+mjFLCsyn
 yMXcE/SbrszeLxZikVTmi1cJXXJfoLQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-329-jkncpFRqO3KV6uzBSwGzIA-1; Wed, 16 Dec 2026 14:25:46 +0000
X-MC-Unique: jkncpFRqO3KV6uzBSwGzIA-1
X-Mimecast-MFC-AGG-ID: jkncpFRqO3KV6uzBSwGzIA_1797431145
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4915ba023d4so1499250f8f.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797431145; x=1798035945; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Sx9wPRHFw8A+3AyjAZLP0Rrf6e+dapTi9Znrm5zsj4g=;
 b=MiIhvvTC+PYLxAshblvX9EVXpXdM7egZQMusb0qFCBxy1DVoyioRaJyJsJpc5dl2qq
 nhY+IXt1CSBLet0RkKmZF7w1AcAclHQWNo8/gbBYvhmHwZzRumrxFLFpUx8PCF74FR3q
 1KrNBy/1RcABAKUVImxmcYPYsfE6qMt+CQjSPyf6hufjYJD+eArIz9ooiCwebLSPXQ3e
 VFTifYGk31fMAy9aeG57brqm9We9dTwUrVxE+gQcxc7uCieADP30mt+bdNg3CUX3fXKF
 PxR4Scq6j/dpGfqbkdyQWC7iNIW6ooWBB3ybkpK75W5aSZ9KLP/INLm0Fojt3pY+hPEH
 8Pxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431145; x=1798035945;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sx9wPRHFw8A+3AyjAZLP0Rrf6e+dapTi9Znrm5zsj4g=;
 b=PKr1jiz4PF/NSZ5zXiIyurrygmYR62/LK/xnoOJKVjoszrdYobTn7+4YCEWUEUmZ+Z
 lO/fh3i15JxGuFY4i/ykNXX+VQNe7LvX7gEmeiWZCWlQSkoqmZW5UXzeazN9Je9KSwr7
 Bs5ri6iq4SEfIFQFn+ADvlQlKPQ0DYVVLisYaA7ecH77pN2LX7it8nObG+zS2mDCNEUn
 DaQddwbPcKsXGGglIq18wBFRHJh/71qed4rD9lY0vS0wDlgEluRd7RoWRdhi2pLSOBTI
 Q96R7rOMuRkt7m+Woo/si/S1wlDNMqevgoYCLx7n7Df1UCRXHaAci/TZlxPtBsW9Rtme
 zvDw==
X-Gm-Message-State: AB4q+uErwtZLHskhblMjpoX591T1LqI2iqhNfxPdGAqa9UclRSRb15XE
 bGsuS6eAgapiiDyeJtpzeS8xPfoUfTi4kNGLmUOfMJX17ZCjO4zLpb79fy6zIFCCl1eEurTk4xq
 LBlhKqER96okzrzh80VaORy/o37ValcKKRC4p8N1VcylVK+7Mchip/zTO
X-Gm-Gg: AZFdTZdpsx9GZeF59pUhPaSGhD+bEWu+MHVC+x5NAv8r4c5DDdD46LW55pWFHo9wUgP
 zg8qbE7ImpY6jCb3bVttVnSdKDaS8t6OuKSgzm6/LvXvyotnasVT02XsgqxEJ3/XCKFMvXbdT/5
 XU5XzLQGX0NrPOm6E7wK9EWUbo03nngbb+RICChJIIn+ceKlc7QGUgfiMyiCTl9XYpPd8iWO/bn
 /iw5IuvBjQXFkl9cb6p4y4lCJELlvJduL9ZpVbLV8z7hiY6LgQwkC4TGgpdg37Rni+t+aJAl0t2
 f+KqpyXNGgj7as/DD+FBufjOt3p2T9JyDcEX93mW/T1HHox0rOOdA0Oolmr+FcZZywR31tfF4jb
 zNyLzqb6/XvhcPj/5NVO7x8cY3ZlwMMAsNNrxjpxwICUzTL+K4pcZ
X-Received: by 2002:a05:600c:4e42:b0:4bb:6b6b:fbaa with SMTP id
 5b1f17b1804b1-4bd92d0a76emr52966685e9.16.1797431145055; 
 Wed, 16 Dec 2026 06:25:45 -0800 (PST)
X-Received: by 2002:a05:600c:4e42:b0:4bb:6b6b:fbaa with SMTP id
 5b1f17b1804b1-4bd92d0a76emr52966105e9.16.1797431144457; 
 Wed, 16 Dec 2026 06:25:44 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd934852a2sm29170885e9.2.2026.12.16.06.25.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:25:43 -0800 (PST)
Date: Wed, 16 Dec 2026 09:25:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>,
 Peter Xu <peterx@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>
Subject: Re: [PATCH 00/15] pci: Forbid self-eject, self-reset via
 MemRentrancyGuard
Message-ID: <20261216092530-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> This series extends our use of reentrancy guards to close some classes
> of bugs (which have been reported multiple times over by different
> reporters for different devices). Specifically, at the moment it is
> possible for a device to be programmed to do DMA to its own PCIe root
> port control registers, triggering either a hot-unplug (unrealize) or
> a device reset. The device code does not expect or handle this
> reentrancy well and the result is typically a crash or occasionally a
> deadlock.


series:
Acked-by: Michael S. Tsirkin <mst@redhat.com>

> The assigned CVEs for this are CVE-2026-144214 (for issue #4895 about
> e1000, but the fix is generic to all PCI devices) and CVE-2026-132203
> (for xhci).
> 
> On real hardware, transactions from a PCI device can't ever get to the
> PCIe controller's own registers, so this can't happen. QEMU doesn't
> currently model the PCI device address space with enough fidelity for
> the root port registers to not appear in those DMA ASes, though.
> Rearranging things so it did would be a lot of work, so this series
> instead makes the PCI controller check the MemReentrancyGuard of
> devices underneath the root port or bridge before allowing an access
> to the control registers.
> 
> Making that work requires us to invent a concept of "linking" two
> MemReentrancyGuards so that there's only one "engaged" flag shared
> between them.  We need this because in e.g.  a virtio device there
> are two MemReentrancyGuard structs (one in the transport and one in
> the backend device).  The link allows code which wants to enable or
> check a guard to use a pointer to either struct.  This means that
> code which doesn't directly know about the inner structure of a
> device and sees only the outer "this is a PCI device" object can use
> that outer device guard, and have it work even if the MemoryRegions
> are owned by the inner device and system/memory.c will be looking at
> the inner device guard.  It also means we don't need to be super
> careful when writing code in this kind of device to avoid "oops, used
> the wrong guard" bugs like #4746 (a guard mixup in the virtio-balloon
> backend).
> 
> Series structure:
> 
>  * patches 1-6 are the "use guards in qemu-timer" patches that have
>    already been on list and reviewed; they're here because the changes
>    in the rest of the series also need to touch the code they add (and
>    I needed to roll a v2 for them anyway; trivial fixes only)
>  * patches 7-9 refactor the users of reentrancy guards to call
>    functions to operate on them rather than directly touching the
>    struct field; this gives us somewhere to put "do this any time we
>    engage/disengage the guard" code
>  * patch 10 adds the new "link two guards" functionality
>  * patch 11 links the virtio transport and backend guards
>  * patches 12-14 are the code to make the PCI control register
>    implementation check whether any device under that bridge or root
>    port has its guard engaged (fixing a whole pile of bugs)
>  * patch 15 links the guard on the outer hcd-xhci PCI or sysbus
>    devices with the guard on the inner xhci device, fixing a similar
>    set of bugs where the XHCI controller writes to PCI root port
>    control registers
> 
> thanks
> -- PMM
> 
> 
> Peter Maydell (15):
>   util/qemu-timer: Make timerlist_run_timers() file local
>   util/qemu-timer: Add optional reentrancy guard to the timer API
>   util/qemu-timer: Add MemReentrancyGuard to timer_{init, new}_full()
>   util/qemu_timer: Add timer_new_ns_guarded()
>   hw/usb/hcd-xhci: Use timer reentrancy-guard API
>   hw/net/pcnet: Use timer_new_ns_guarded()
>   mem-reentrancy: Abstract out engage/restore to functions
>   net/net: Convert to use engage_reentrancy_guard()
>   system/memory.c: Convert to engage_reentrancy_guard()
>   mem-reentrancy: Allow guards to be linked
>   hw/virtio: Link transport and backend MemReentrancyGuards
>   hw/core/bus: Implement qbus_engaged_in_io()
>   hw/pci/pci_bridge: Implement pci_bridge_engaged_in_io()
>   hw/pci: Guard PCI control with pci_bridge_engaged_in_io()
>   hw/usb/hcd-xhci: Link MemReentrancyGuards
> 
>  include/hw/core/qdev.h                   |  12 +++
>  include/hw/pci/pci_bridge.h              |  20 ++++
>  include/qemu/aio.h                       |   8 +-
>  include/qemu/mem-reentrancy.h            | 119 ++++++++++++++++++++++-
>  include/qemu/timer.h                     |  57 ++++++++---
>  hw/core/bus.c                            |  15 +++
>  hw/net/pcnet.c                           |   4 +-
>  hw/pci-bridge/cxl_downstream.c           |   3 +
>  hw/pci-bridge/cxl_root_port.c            |   8 +-
>  hw/pci-bridge/cxl_upstream.c             |   3 +
>  hw/pci-bridge/gen_pcie_downstream_port.c |   3 +
>  hw/pci-bridge/gen_pcie_upstream_port.c   |   3 +
>  hw/pci-bridge/i82801b11.c                |  12 ++-
>  hw/pci-bridge/pci_bridge_dev.c           |   3 +
>  hw/pci-bridge/pcie_pci_bridge.c          |   3 +
>  hw/pci-bridge/pcie_root_port.c           |   9 +-
>  hw/pci-bridge/simba.c                    |  11 ++-
>  hw/pci-bridge/xio3130_downstream.c       |   3 +
>  hw/pci-bridge/xio3130_upstream.c         |   3 +
>  hw/pci-host/designware.c                 |   4 +
>  hw/pci/pci_bridge.c                      |  16 +++
>  hw/usb/hcd-xhci-pci.c                    |  11 +++
>  hw/usb/hcd-xhci-sysbus.c                 |  11 +++
>  hw/usb/hcd-xhci.c                        |  27 ++---
>  hw/virtio/virtio.c                       |  22 +++++
>  net/net.c                                |  13 +--
>  net/slirp.c                              |   4 +-
>  system/memory.c                          |  14 +--
>  tests/unit/ptimer-test-stubs.c           |   4 +-
>  ui/input.c                               |   3 +-
>  util/async.c                             |   7 +-
>  util/qemu-timer.c                        |  42 +++++++-
>  rust/util/src/timer.rs                   |   1 +
>  util/trace-events                        |   3 +
>  34 files changed, 407 insertions(+), 74 deletions(-)
> 
> -- 
> 2.43.0
> 

