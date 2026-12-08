Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F30606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aMFwlWse;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rJl7/F5S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb44j-0001a9-3T; Tue, 08 Dec 2026 17:54:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb44h-0001Zj-9P
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:54:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xb44d-0000eE-Fh
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:54:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796770454;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zGCsfwRfnzQqqHZfIsZnP04qd19HJtYAGL/oIfyAEIE=;
 b=aMFwlWsehwKS5yzOuI5wyYxWggxSURq+XN2/96j5fdCQ/c3cVaGBB4QAlFXLYPiJRS9E9F
 G86ZL3KE0yoBAPXjVXMpfttqe1z/g4GbUCk2fFfam9XSRvVU4QtJMK4iY7XEUGFjfHribc
 19mXwn8sANz+mZDxlgl2tPX8waikvm8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-50-oRSxjwt9M6eZZWhv2N5yYA-1; Tue, 8 Dec 2026 22:54:12 +0000
X-MC-Unique: oRSxjwt9M6eZZWhv2N5yYA-1
X-Mimecast-MFC-AGG-ID: oRSxjwt9M6eZZWhv2N5yYA_1796770451
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4b9f361d9b8so234989f8f.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796770451; x=1797375251; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zGCsfwRfnzQqqHZfIsZnP04qd19HJtYAGL/oIfyAEIE=;
 b=rJl7/F5SRg/+AQRpGEA71fYzP8qw7WTytCk/m52aarki+aGCyPf4tkSMaV4ckqy13U
 BMh3pwgk6HOY9Yi0OWJ6Y+TIUt0GpWPTn/7SIBn4pLMRwGk2QfLZ/gBvRCV9wsUpQWtX
 NJ/1d48sOIVH7YDqvmt0m4vV+cAGUKpWxqU2APlc5iQfsypM90iz4ZHh3pp96syuvzhs
 fRjtYgkZB7X7+qfBMO9Ydeu/kZ7KZzfg4bzmavRFaQFe9nfX8Y7z9aS4gvNIJiOpFoxC
 dDcFx3L8xuaps9wRQ5UtDRmr7FIIXCN8jsXNhmYgkhos8PoBhpFOaCsvbUMJjBH8WWrf
 85vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770451; x=1797375251;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zGCsfwRfnzQqqHZfIsZnP04qd19HJtYAGL/oIfyAEIE=;
 b=hjZCCSmj9cPY748cYX9Ua4tP1ju/yfLKrvDdWcAWyI/gQymdnqi+VnRjzFi9HFw0l3
 Px4CTmF21v7S8PZMlQzrjEfz3OfaKJ/7daRqvoePK/h7SuQmZxdCoZmG4VirJKgh4B0u
 AXDQUVb0tLIyf3UU5DLnyUtK2d/uMneCCxdKTYlB1bpNOFyMYo8BBsW1wiA677DfNclv
 w2X4KENe7Lg8KRj32JDu3MGwxo7XdGrcym87mRgvO2p1BLW75UXuNh0X1TQZ7slsEt7I
 3pcDIKyLcC9MS7sT/oKROqHCbBBeLnYETp05Yx3IP39VIEJlITwO03ZW+OZHD6ROkE+z
 O6Yg==
X-Gm-Message-State: APuU4Z/jVl7N/jpXiid9DGSfnfwGCjSfGc69AeqNs7tuz3CBRB3DIuYN
 KGeGyCgJlUvuMZN0Ndt85Eqv67lui+atTYTvqntIVbY+cLPiaE0FCEXZ1Csu4B9SHB4/MYQHlDB
 ee6i30Ohvj0PxJzPblJlTn3BvFhu3jjvnVVbA6Zm4UBVsX6F6Z73yvpGL
X-Gm-Gg: AZFdTZcL3nZODsVA2+YnA133Sh2YAeWAZhREm5lpzhnq2fVA+jJdt8rtDmU6Wzaoun8
 9ocaUGvA/+IrwX9hUMjjDU0/ED7GuUrtwZGO+7bhoLPuB8lzYf6D1jCIkFeaYTUiIUNN6oH2Iuj
 JJAuM+BWoStRbjS9AnINlrZxqW4zPkoShCTBj7bxrbkRMxLrBmJkYPf18j58W1Pc8fHB1rjy8q9
 5em5kUU98l2xDbKFubRCtIqeBwTyxkd0BR/idhs00nKNOsXyQhTwxAHsvhhnaCrLXK1eeJkoG5B
 QMocCFsNoZtuPLBn9dDf6AofyXGPsZ19UgNxGin607uW6hIs/5WGkMMOIcjRA4QbNIWcdh8R8sG
 /qLZkMJVt8x4EbLPdcBBjR/MdKrdwwO5NuSA4cbUx
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id
 5b1f17b1804b1-4bc0ed40976mr16299955e9.11.1796770451132; 
 Tue, 08 Dec 2026 14:54:11 -0800 (PST)
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id
 5b1f17b1804b1-4bc0ed40976mr16299685e9.11.1796770450596; 
 Tue, 08 Dec 2026 14:54:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ec1536fsm20494755e9.0.2026.12.08.14.54.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:54:09 -0800 (PST)
Date: Tue, 8 Dec 2026 17:54:07 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH] pcie: block DMA access to ECAM
Message-ID: <20261208175300-mutt-send-email-mst@kernel.org>
References: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
 <CAFEAcA8JqP9KtvchHCLxOO1O7Z4yo5ZjsiJvCKRLvDNqBCK_wg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA8JqP9KtvchHCLxOO1O7Z4yo5ZjsiJvCKRLvDNqBCK_wg@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 05:56:41PM +0000, Peter Maydell wrote:
> On Tue, 8 Dec 2026 at 17:42, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > PCIe devices normally should not be able to target the ECAM with DMA:
> > the PCI express spec says things like (emphasis mine):
> >     For those systems that implement the ECAM, the PCI Express Host
> >     Bridge is required to translate the memory-mapped PCI Express
> >     Configuration Space *accesses from the host processor* to PCI Express
> >     configuration transactions.
> >
> > But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
> > for devices as for the CPU (esp when no IOMMU).  Thus, any device that
> > can issue a memory access can corrupt PCI config, triggering things like
> > reset,hotplug etc which we never envisioned to be device-triggerable.
> >
> > To fix, add is_dma flag to MemTxAttrs, make DMA helpers set it, and
> > make ECAM reject it.  This way, device accesses to ECAM fail like they
> > do on real hardware.
> >
> > Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to handle MMIO for pcie extended config space")
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
> > CVE: CVE-2026-144214
> > AI-used-for: code
> > Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> 
> > diff --git a/include/system/dma.h b/include/system/dma.h
> > index 82e7ad54374..e35136ce475 100644
> > --- a/include/system/dma.h
> > +++ b/include/system/dma.h
> > @@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
> >                                                  DMADirection dir,
> >                                                  MemTxAttrs attrs)
> >  {
> > +    attrs.is_dma = 1;
> >      return address_space_rw(as, addr, attrs,
> >                              buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
> >  }
> 
> Lots of device DMA doesn't go through this function, so this
> won't catch all the cases that have been reported.
> 
> For concrete examples, try bug #4889, where a virtio device does
> writeback in address_space_unmap(), or #5108, where the write is
> an MSI-X interrupt via pci_msi_trigger(), which uses
> address_space_stl_le().
> 
> I've been playing around with something today that tries to
> extend the use of the MemReentrancyGuard to catch these. I
> might have something postable later this week.
> 
> thanks
> -- PMM
> 

Good point.  Seems easier. I'll post a version that addresses
your point just so we have something to compare to, but let's
wait for your version.


-- 
MST

