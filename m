Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85E0606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 06:21:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfAI6-0004f5-VI; Sun, 20 Dec 2026 01:21:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1xfAHu-0004eQ-AV
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 01:20:55 -0500
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1xfAHs-0006bo-D9
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 01:20:54 -0500
Received: from [IPv6:::1] (localhost [127.0.0.1])
 by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6BK6KVH21620808;
 Sun, 20 Dec 2026 00:20:32 -0600
Message-ID: <e83eabb8ece70ab82b2e12118c9549312cf31f4f.camel@kernel.crashing.org>
Subject: Re: [PATCH 3/4] system/dma: Document dma_barrier() and the _relaxed
 helpers
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Philippe =?ISO-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Paolo Bonzini
 <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.caveayland@nutanix.com>
Date: Sun, 20 Dec 2026 17:20:31 +1100
In-Reply-To: <15950628-e9a4-4ab2-b6e3-c5b0b3c2e6a3@oss.qualcomm.com>
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
 <20261218140832.4251-4-philmd@oss.qualcomm.com>
 <CAFEAcA_KZ1o9LbDUaBMryLypvwu0EawRpA-EX3uvH02Uc4Oncg@mail.gmail.com>
 <15950628-e9a4-4ab2-b6e3-c5b0b3c2e6a3@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.0-0ubuntu1~ppa1~26.04 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> In 7a0bac4da9c6 ("Add a memory barrier to DMA functions") Benjamin
> added barriers because "devices run concurrently with the guest, so
> their loads and stores to guest memory must be observed in the right
> order.".

Wow it's been a while :-)

> He also added the _relaxed() variants (to skip the barrier), with no
> users. 12 years later I unknowingly added the first use in
> c9e0b9a59ce6
> ("hw/char/goldfish: Use DMA memory API"), doing a simple mechanical
> conversion.

The ideas for the relaxed versions was for device models that either
"knew what they are doing", used a piece of memory as their own
internal state that the guest doesn't look at, or wanted to batch a
bunch of accesses with only one barrier at the end.

> Plain address_space_* have no barrier, and the code comment says
> those callers must order accesses themselves.
>=20
> dma_* accessors are address_space_* plus a full blank smp_mb() before
> each access. Nobody has ever written down the rule.
>=20
> So removing _relaxed() is easy. Writting the DMA barrier rule is not
> (to me).

The rule is fundamentally the same as the rule between 2 CPUs from the
perspective of the device being a CPU. That said, the guests have a
tendency to treat emulated devices as real ones, and as such may use
different barriers than they would use against another CPU (typically
stronger ones).

The key thing is to understand where barriers are needed. When a device
writes data in a certain order, and that order needs to be visible to
the host is when a barrier is needed.

A poster child would be a network device writing packet data then
updating a descriptor. There would need a barrier at the very least
between those two operations.

For performances, qemu would benefit from having possibly finer grained
ones though, ie, read vs write vs full barriers at least, but again to
the extent they work and make sense against the corresponding barriers
used by the guest when it thinks it's talking to a HW devices.

Cheers,
Ben.

