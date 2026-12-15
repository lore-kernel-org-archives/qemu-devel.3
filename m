Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BB5606A331
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aDdZhVBL;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=k1NtWvJk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbie-0003sx-CV; Tue, 15 Dec 2026 18:14:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdbia-0003r0-Vm
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:14:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdbiY-00031m-Hi
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:14:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797376436;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IaKI94ArKCu0X0ca5vloIIUasCXsuf6OXuJ3o31xeCo=;
 b=aDdZhVBLPBqrK7xV/tyqE7Q6lNsKOGC6H1DRnPsN3qfcse5Fzw+xfZpykBWkwqNu+b20cU
 0ZH7Da+9WzW1D4BQtss2gR9ljRrHlUhqN07QOCX617L++EAMbJpCO4Wb1ZLyRw/CGxP0YN
 keQNx92xZfdyHKG3nnPYAXsG+mnwtng=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-421-u55yf811NFa9L7OA4C2NJg-1; Tue, 15 Dec 2026 23:13:54 +0000
X-MC-Unique: u55yf811NFa9L7OA4C2NJg-1
X-Mimecast-MFC-AGG-ID: u55yf811NFa9L7OA4C2NJg_1797376434
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc1c59895aso9476705e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797376433; x=1797981233; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IaKI94ArKCu0X0ca5vloIIUasCXsuf6OXuJ3o31xeCo=;
 b=k1NtWvJkCw7f8W3c24SKyvUhihBH7mhFRZ9JOn0g2E6FEQxe7X8wK1ZZ2yPObUVb99
 h06DB6H3aPUSql4s2Rfl5TUaqwcFr+A2btSDrlsWZ55LN7OTK9VyN00N90kfp3u3L2gQ
 SzLMs24unXsHG08OWL9gzFD/899RvWyfaUc8GwdSQ5MwrJRVwbX7jl0OtIZKpPEG+Cex
 3n+xO2Nsbw6pah0e4++NTS/XwIpS5AMOXW378kED/L47ml4HhpCIDEUmH5T8Huj0aFov
 NavyOLU0BHzIVDuv2cR/Viz0FIceHYnGMnrbmVmS5BSkKglpCSbEu4+7u/vwj2Nmv3Uf
 /F4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376433; x=1797981233;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IaKI94ArKCu0X0ca5vloIIUasCXsuf6OXuJ3o31xeCo=;
 b=wuEBV315vlTInv1JtpZG9ixMkv9vsQm1IkhL9XbLGokIxzRdygRkIvnQ3gS/YXl9Al
 vV6RiQ1OE98pvyYdRKLlc3uTHmvVZsV1pHw/DGorgG/MNZHkz8WFpawQkn8z+cAO7xaY
 wkZ1Oxz5YK9QPaN1HU3TBSy/Z/jMG7L5cjkfmFOU2OhrGvdsB9r3rHG3boe3NziwAGAu
 OoPyJg31xRxDZaf6L44oYALByWOXFRLkAdds6SWclZ0uh8xSO1N3vvdjBjpbEgwULO1q
 flVdM1KYC+BfiNjr25JRKXINuilWpU9cR9tk6JgYMFGZWCk109P9RoyvOowSS1phvyhi
 4Iuw==
X-Gm-Message-State: AB4q+uFc6k+YMNNtlriUo4SwzXjMj8apBWijM8EkQWIZ3N79npzGHDPx
 /IcW2CQPNayclWIp7MS6CpgxS56KUYnxW+HwSlEK084u2hRITf537ijIvRYknIyvo3jvhZPukPk
 Kk5jxWe3p0O88DUjJiFOd+F4YKQsPnWs05/KxaB91ExgtPo2gwnRDs2oG
X-Gm-Gg: AZFdTZcuHBhwpqQ9FR4kd8Axx/vfSddYX0ENK0AKxTRijYWr3GsWWFqDHHyw1L68IVy
 HR61T6roMACssXmiSYyKWAEVwzKm3xunBrsvOgaCqjWwFKEw4FB9KYB+lnZltD43f98RfZcd1An
 kDD/JZAGvCSCr116j308XMRu67DVdkPMGwcF7pJ575gVU5ZNIlaTLUj8SKbLBRQ5zkG8hWa4AGh
 ByasgVljorD0a4M4PDLKP/Rlta939fqafxL4xz1xCfDjZCXGqZoX6IZavfIFe/Xu9gEyl3QL/iH
 oUToIZNf5hz8ipOjQYmtKgDfdRqDSUUXQoZ88RkYR8Erw+yvc4jnpc08HEI1YiPpsDFGSDREWQE
 Yf3xgb+pYsLaym7IOOvi0Kz9RxhA05Cxn0w/gvyz4eg==
X-Received: by 2002:a05:600c:3e05:b0:4bd:93ff:caad with SMTP id
 5b1f17b1804b1-4bd93ffd18emr1994755e9.33.1797376433428; 
 Tue, 15 Dec 2026 15:13:53 -0800 (PST)
X-Received: by 2002:a05:600c:3e05:b0:4bd:93ff:caad with SMTP id
 5b1f17b1804b1-4bd93ffd18emr1994345e9.33.1797376432879; 
 Tue, 15 Dec 2026 15:13:52 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2898sm83257915e9.12.2026.12.15.15.13.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:13:52 -0800 (PST)
Date: Tue, 15 Dec 2026 18:13:49 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>,
 Peter Xu <peterx@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>
Subject: Re: [PATCH 14/15] hw/pci: Guard PCI control with
 pci_bridge_engaged_in_io()
Message-ID: <20261215181309-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-15-peter.maydell@linaro.org>
 <20261215155420-mutt-send-email-mst@kernel.org>
 <CAFEAcA8=Swk1oPQrpfAmAiJncv=PAMxUa_5pFFMhVdUw1hV8Aw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA8=Swk1oPQrpfAmAiJncv=PAMxUa_5pFFMhVdUw1hV8Aw@mail.gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:27:00PM +0000, Peter Maydell wrote:
> On Tue, 15 Dec 2026 at 20:56, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 07:06:26PM +0000, Peter Maydell wrote:
> > > The functions pci_bridge_write_config() and
> > > pcie_cap_slot_write_config() can both result in calling back into a
> > > PCI device: the first one via doing a bus reset on the downstream PCI
> > > bus, which calls into device reset methods, and the second via doing
> > > a hot-unplug, which calls into the device unrealize method.
> > >
> > > If a malicious guest sets up a PCI device to do this (for example by
> > > programming it to DMA to the PCIe root port control registers for
> > > itself, or by setting up the MSI interrupt to be written there) then
> > > this causes the device's code to be re-entered unexpectedly.
> > > Depending on the device this might cause QEMU to crash, to access
> > > memory that has already been freed, or otherwise misbehave.
> > >
> > > None of this should be possible for a real hardware PCI device,
> > > because in real hardware PCI bus memory transactions can't see the
> > > PCI controller's own registers.  In QEMU this can happen because of
> > > deficiencies in how we model the PCI address space.  Check for it in
> > > all the places which call either pci_bridge_write_config() or
> > > pcie_cap_slot_write_config() using the pci_bridge_engaged_in_io()
> > > function, and ignore the write if it is from a device downstream of
> > > the bridge.
> > >
> > > Cc: qemu-stable@nongnu.org
> > > Fixes: CVE-2026-144214
> > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5077
> > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5078
> > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4889
> > > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> >
> >
> > Can we completely block access to ECAM instead of this specific
> > register?
> 
> I was attempting to put this at a fairly broad location but also
> to guarantee that I got all the callsites that touched the reset
> and hot-unplug register handling that are the problems. I don't
> know our PCI code so I was guessing a little at the best place to
> put it. If you can suggest a better location or set of locations
> to put the checks we can certainly move them -- all we really
> need is to be able to get hold of the Bus pointer for everything
> downstream of that.
> 
> thanks
> -- PMM


pcie_mmcfg_ops, no?

