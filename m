Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09820606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bfdeD3la;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bKaKQ7cD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdq0q-0002i0-GT; Wed, 16 Dec 2026 09:29:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdq0U-0002Zu-3T
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdq0M-0002DH-4R
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797431357;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LlFStc3WUr4MMBmodPokeXGs4/dt4epqYAz93OkEz4w=;
 b=bfdeD3larOikISJwDjvnqFQebEjPDHJDvB+K8pjeheN7EK2DGnsWaaQXhIPpxJZ93pCw52
 Zwbx9B1hPoNti4NVm7fLErGfJu5+1YT5CmFkvZkansLvRim0hlGNngd/tYUbup7kOsTZxZ
 YtRhyRAw2KJ+BWETWzvLCo1lkEa1BGs=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-627-6MVeKfdyPvSx1tbKL6NPog-1; Wed, 16 Dec 2026 14:29:13 +0000
X-MC-Unique: 6MVeKfdyPvSx1tbKL6NPog-1
X-Mimecast-MFC-AGG-ID: 6MVeKfdyPvSx1tbKL6NPog_1797431352
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4deca7972c7so1680682f8f.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797431352; x=1798036152; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LlFStc3WUr4MMBmodPokeXGs4/dt4epqYAz93OkEz4w=;
 b=bKaKQ7cDfKBAWVL5SnSdidicAIOV1c1uL0xPEiTBpTOT77qChjM/b/lGj+8408Rwa2
 zB8UA1yEUF5hvLKjp+87myQJPGpaIZXmlSjc8Daqp8a2yHWyMvT+jRZzft+/0DIV8NEY
 o/EEhG7gWO0G9Ifcx6wMlQm82rh5CT91UwqmVMKc3h8tBHND/j/0HwkhU53fq7/6/jrB
 q6iOOi8K2xttLYEAyB9C4eW73SP4b2xXU47OvkNNq8SuyD9wkpCR09pxlCV9Nj03HJeP
 FPo1YxKS2Rx/68CL0jKz6l1YW00obpEO1pUQytOOKgUIs69RPa83bHSydJRJ0+E6KLTZ
 3egA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431352; x=1798036152;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LlFStc3WUr4MMBmodPokeXGs4/dt4epqYAz93OkEz4w=;
 b=bdvjSQ7Sx5JmRHYeKh8WAHScSLbrRLTcxZaZ4D+qKtTgu2nskMX9pd17e2ctpyYMmB
 ML75+frLHzBZf54hYUiFlZXurJoJKbq99Aa7PktBdywy5pR2sagm5mSacqQHFJJPgK07
 C3DOMT9fk3j5Lii9YZoxW9USMnyx81Qb2vuZ5nQybLBllVMMbY1+0sCKDKpPRwNzg8ft
 snz7PNLHSSgt41yu7cy3W0WtB5UTeVus3ZMqrL3dSmIIwYSQH0K11/xanmKLHP5uZqA8
 sAdQ7F407ZTS5Ta6nqAs0GiQq7MMmtn93NPtWAzdOxL4MwU5KBVc62DGBjcQeYsANej5
 f86A==
X-Gm-Message-State: AB4q+uHRrN2z2PR6LxiNS5DvX8gFxU0wixzRGRWoplUSHFNMH/qiIuDu
 f4l8YLDHKIcGRvOPiyYYORBcfcK4Bv8C11O5yKAaM2SeZ2w4vCMSmr1y5I7R+D5QKVf/I8Nv40t
 K9i1RvqGsjIoAIKWbpeqIiTjKO55HYRpGOuQi7Z0l8UVXwi9KcbGE1lHM
X-Gm-Gg: AZFdTZf2WL2M+xTbHhaEWE/m8X4hnlHQIS+n4Y4pk13b2LZrf88l27bG3n0tXPKN3e3
 jG1ct6hgqHPTvCqyGhG/NF8yuuTW94JN59nPHleO1fxueqxdISbivg049B9/m8BzWYHxGfWMNx6
 n1Nxi4nKrwNqDjE1n8K5kjsX4fSsWM1oar/qtsZXfuqgLIUCMfjyy4OEiSZ3TK0hwMFXVUs5haT
 imK9ySVJcZDB5sQ+U8UiYauRu6HqA3N17bzL/VXOv7CytfFt7G4qfq9ukNLkPKAkeEDFp1aHUrR
 4eQALGGPme3mtfECC5IlzK3gSgYRH1l9SrhOtKUXQ5AjDQZpwszMzPcJqwIOFfpt8uUGWJmW6s6
 Z9zJsoJWnH2zf2NnURHoEWLrxwefyypsyUD1LIxsMWwbNYM5YIwo7
X-Received: by 2002:a05:6000:4304:b0:4ea:7aa7:17cc with SMTP id
 ffacd0b85a97d-4ea7aa71811mr5073423f8f.19.1797431352077; 
 Wed, 16 Dec 2026 06:29:12 -0800 (PST)
X-Received: by 2002:a05:6000:4304:b0:4ea:7aa7:17cc with SMTP id
 ffacd0b85a97d-4ea7aa71811mr5073373f8f.19.1797431351536; 
 Wed, 16 Dec 2026 06:29:11 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm6128580f8f.32.2026.12.16.06.29.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:29:10 -0800 (PST)
Date: Wed, 16 Dec 2026 09:29:08 -0500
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
Message-ID: <20261216092621-mutt-send-email-mst@kernel.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> This series extends our use of reentrancy guards to close some classes
> of bugs (which have been reported multiple times over by different
> reporters for different devices). Specifically, at the moment it is
> possible for a device to be programmed to do DMA to its own PCIe root
> port control registers, triggering either a hot-unplug (unrealize) or
> a device reset.

I am not sure this closes all reset paths btw.
What about FLR for example? Device specific resets like virtio
status register?

I am not saying they are problems but they are not all
closed are they?

But really devices should not be able to poke at their own memory,
with some special cases like the virtio pci config cap designed
just for that, as an exception.


> The device code does not expect or handle this
> reentrancy well and the result is typically a crash or occasionally a
> deadlock.
> 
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

