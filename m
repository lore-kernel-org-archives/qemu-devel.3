Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B28606A32F
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fFH+lLz5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Xk5efrv8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9Ii-0000vE-K8; Thu, 17 Dec 2026 06:05:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe9Ih-0000v2-5r
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:05:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe9If-0008Kn-Kj
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:05:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797505528;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=4402/uQ7WdrJFsRmXS7tLZku08/CqGxHweEL8xa/SlM=;
 b=fFH+lLz5DZiAHz/0+CaPgCAUW2jOtaVQ/FxHsvHJtwu61vc8jUTB3UHCTTY+g/12xHmWQB
 0bADXwryCJeFohcR7eHAi3urWG8BgAhCJJPEzWgviv4B38YBwcJVRiKCKwQY4MhVhdIiVA
 qP8yr6OBurgxu1dszznZWnycBH2etcw=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-223-1163-Z_UOvWVmx-Vvj0adw-1; Thu, 17 Dec 2026 11:05:26 +0000
X-MC-Unique: 1163-Z_UOvWVmx-Vvj0adw-1
X-Mimecast-MFC-AGG-ID: 1163-Z_UOvWVmx-Vvj0adw_1797505525
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bbc325f62cso4514535e9.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 03:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797505525; x=1798110325; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4402/uQ7WdrJFsRmXS7tLZku08/CqGxHweEL8xa/SlM=;
 b=Xk5efrv8swYoRmpHJIeKOswhduVy0JIXpUQGW+uZ9vF44GEzInd+dX93Wsw8J45/Mm
 xW/lRgNYnoLnaRbvCCFIrsn/yFUwlbjGgH8PmNwu4LYEZ9rCV2TksNH1y6ToQwipDKRD
 qA7EY4to18ME7zvvn+2S2Ed56mmnTvBgy+Td/RlQPIgArvhMjgqaRhmp4xIqvKcz9Xjm
 gXfzbsI/zfFxypyE8QWuvnwfWmYnuh4tmI26lhFOPaHsO0LkqCEzfLS7cmDCnuDNSZzY
 0Iku+JYThJ09Q4cJsnuFrzcOPAp71+RAZxmZLWiMOXt9CEFsNXQdMvCBT1p3esXtYmm+
 fj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505525; x=1798110325;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4402/uQ7WdrJFsRmXS7tLZku08/CqGxHweEL8xa/SlM=;
 b=tY1RvCuXmK+a31bBQ2vLATbZMiZx0XhAgPF2CpgqkbkaDbbGiiI8f4X09syBw9LIQL
 arEzNqKxVPBjRh7Ws+e+prVGt3Pp5DbWTkrArE67ml3eTQ3Gbmzk3xz3cX6C9RTL216o
 12MLLTFT7/EmZY0bRq0Wr1+s0EPhI0ACAGL53fGPJJTIhPrQVED5zonriYOxFLsidr/M
 gFA7HXpXuUANu1lTXOi4Ymt727CCkxxbDNKNNZBpcWP5M02HgeCO8S8BBQfZuP0MR7Zq
 EsDzjsrVnHR4xmwDYg56HUWu+hd042yUsh8qUnK7EEXSsjHvLsKFEoUGyFjN4H78B4AZ
 e2CA==
X-Gm-Message-State: AB4q+uGwZ5D7g5DvVKre1fuqiSfje/wM7XIDJBeq5OVwAQkdPooJStYa
 sA7BDbk3tdMCM3vhwIMFnMpUbA6taSfg8MUKViOKIFJEO/GKJvrJCkReDY7hnS1j+RrWqQENwtz
 nBfWqoHdlnUHVxxwIj/aBDjJe8n5BHJWmr1Ucj6oCZeZB8TkBOnCITBWj
X-Gm-Gg: AZFdTZf9izGLFt6yobeitT3Ix3wh9hU3a6aSwy+OHggZaLZLO8nWHvJ87fzOBWBCMtX
 8XMJx5vYuoecza+b3Z7itf3xIAN1Kl2Os5Bhji0cFOoFoQZGkPwewIQoCHy0itEX4bTftMJv8wr
 iJl5fqPotK+V0n9yTZHgDJCUiynFnnB+w04+X6u/1M2/AjWMrYFWMHv62T1zIcA1NWTky4M5etQ
 5CeU7qem22AdldZ6N94+ZdYFYjtSUMsIXBd0tDc+1Nvmy4jOA8O9ZHdMXCpNqeMtdTWBunH9xf4
 lAsrtuJ1jztvym4a0EDqO6FDUfGwRsCtlcsar3t/S6nECCrINa1n3rGMk8hPZVmi3eIhTFasdDO
 T4pVY8Q+7cm4eyU82NDzyk2o7RHRTPlwpLIT5T8ksjLZVsHjJnmTI
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bd9e139c9amr27185625e9.33.1797505524858; 
 Thu, 17 Dec 2026 03:05:24 -0800 (PST)
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bd9e139c9amr27185055e9.33.1797505524355; 
 Thu, 17 Dec 2026 03:05:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8968fc11sm198274465e9.0.2026.12.17.03.05.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:05:23 -0800 (PST)
Date: Thu, 17 Dec 2026 06:05:20 -0500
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
Message-ID: <20261217060057-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
 <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
 <20261216111728-mutt-send-email-mst@kernel.org>
 <CAFEAcA9f2nWgPNCpXXSiqgx_=_qGvpY4Lvy4zxmtbrJ_GMB2Gg@mail.gmail.com>
 <20261217053225-mutt-send-email-mst@kernel.org>
 <CAFEAcA_DPV=26dMXRnBfyS0ErAKnRs-uy3HJ4u21zHSxJ38BfA@mail.gmail.com>
 <20261217053850-mutt-send-email-mst@kernel.org>
 <CAFEAcA8623HyV=JM6_UMDcCXH3gCU1m_x=k+Rqbt_8v_oNb+3g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA8623HyV=JM6_UMDcCXH3gCU1m_x=k+Rqbt_8v_oNb+3g@mail.gmail.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:51:32AM +0000, Peter Maydell wrote:
> On Thu, 17 Dec 2026 at 10:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Thu, Dec 17, 2026 at 10:37:21AM +0000, Peter Maydell wrote:
> > > On Thu, 17 Dec 2026 at 10:33, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > >
> > > > On Thu, Dec 17, 2026 at 10:30:51AM +0000, Peter Maydell wrote:
> > > > > On Wed, 16 Dec 2026 at 16:21, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > > > > But how then do we use this to fix virtio reset without breaking pci config cap?
> > > > > >
> > > > > >
> > > > > > virtio PCI config cap can be a memory write through ECAM and doing reset
> > > > > > through that is fine.
> > > > >
> > > > > But the virtio device itself isn't expected to do that write, is it?
> > > > > The reentrancy guards only trigger if something further up the
> > > > > callstack was already inside the device.
> > >
> > > > CPU writes into config cap and that writes into BAR.
> > >
> > > You're going to have to point me at some specific code: I don't
> > > know what exactly the PCI config cap is or how it's implemented.
> > >
> > > -- PMM
> >
> >
> > Apologies.
> > This thingy:
> > virtio_write_config:
> >     if (proxy->config_cap &&
> >         ranges_overlap(address, len, proxy->config_cap + offsetof(struct virtio_pci_cfg_cap,
> >                                                                   pci_cfg_data),
> >                        sizeof cfg->pci_cfg_data)) {
> >         uint32_t off;
> >         uint32_t caplen;
> >
> >         cfg = (void *)(proxy->pci_dev.config + proxy->config_cap);
> >         off = le32_to_cpu(cfg->cap.offset);
> >         caplen = le32_to_cpu(cfg->cap.length);
> >
> >         if (caplen == 1 || caplen == 2 || caplen == 4) {
> >             assert(caplen <= sizeof cfg->pci_cfg_data);
> >             virtio_address_space_write(proxy, off, cfg->pci_cfg_data, caplen);
> >         }
> >     }
> >
> > and similarly:
> > virtio_read_config
> >
> >         if (caplen == 1 || caplen == 2 || caplen == 4) {
> >             assert(caplen <= sizeof cfg->pci_cfg_data);
> >             virtio_address_space_read(proxy, off, cfg->pci_cfg_data, caplen);
> >         }
> >
> >
> > so we can have:
> > ecam->config read/write->address space read/write
> >
> > and it's valid.
> 
> I think that should be OK, because writing to the ECAM doesn't
> engage the guard for the target PCI device, it only checks it.
> 
> Do we have a test case somewhere in tests/ that exercises this
> so we can be confident we don't break it by accident?

Not directly, no. It's used by bios if there is no space below 4G

> (But also if we need to we can add something to the MemReentrancyGuard
> API to do "temporarily disable this guard, we know this specific
> recursive access is safe because we validated its offset and
> length and we know the callee can handle it".)
> c
> -- PMM

