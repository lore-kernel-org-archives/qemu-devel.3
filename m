Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AD2606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LKhQqiT1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsBK-0003zq-HZ; Wed, 02 Dec 2026 16:48:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYsBH-0003zB-Ef; Wed, 02 Dec 2026 16:48:04 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYsBE-00049u-IO; Wed, 02 Dec 2026 16:48:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796248076; bh=0vMdSrmT7D5DLFrnNtoqHarLqShSFPI4tOOsywOoakI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=LKhQqiT1jqHPq/vz2UcVQ0iCNXNqnjm59muZOZoeSsx982vwRE4hRU3TXQ9O+Fkro
 gpwUTeloyu5XlCL4QBD3ckOz+hm6O4hAwhV/rMkaPKC8sG4HIKfJCk/OvkxKcihFnH
 TT/FzE9gO4o7+AlHOQQaVA5BDjEoc98sGVAwCKVVO2t3jJTcdNVm+aZ+42x6Q8KcMx
 SEC6Mdol3Qc8QvMLW40gbciPGFHAmEP/QjiUVuzXvaMpnEMgtrLieZD28CGNBnozmV
 Lr3DLLuewHkQYoruA/gqlNwknl0Jv+osIFbcbkhdqXL/R01ICnarleNQUqJxCL8o/T
 9YCCjeTDqMvxQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 0E7921EC26E;
 Thu, 03 Dec 2026 00:47:56 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D484D46E686;
 Thu, 03 Dec 2026 00:47:55 +0300 (MSK)
Message-ID: <dacba9ce-4692-4393-9414-ae8f5f8b204e@tls.msk.ru>
Date: Thu, 3 Dec 2026 00:47:55 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
 Feifan Qian <bea1e@proton.me>, David Woodhouse <dwmw@amazon.co.uk>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 17:35, David Woodhouse wrote:

> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in
> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written *before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.
> 
> ----------------------------------------------------------------
> David Woodhouse (21):
>        hw/xen: Fix partial request header handling in emulated XenStore
>        i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
>        i386/xen: Free Xen vCPU timers when a vCPU is destroyed
>        hw/xen: Publish backend features before setting state to InitWait
>        hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
>        hw/xen: Validate grant copy segments against the page size
>        hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
>        hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
>        i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
>        hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
>        hw/i386/kvm/xen: Don't leak gnttab handle on reset
>        hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
>        hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
>        hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
>        hw/9pfs/xen-9p-backend: Validate the request header size field
>        hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
>        hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
>        hw/net/xen_nic: Bound the TX and RX rings' producer index
>        hw/xen: Bound the rep count of PIO and MMIO ioreqs
>        hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
>        hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ
Ok.  From this list of 21 patches, which ones should *not* be picked up for
the active qemu stable series?

I'm not sure about the following:

  i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
  hw/xen: Publish backend features before setting state to InitWait
  hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
  hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ

should anything from these 4 be picked up?

The rest seems to be something which should be in current stable series.

Thanks,

/mjt


