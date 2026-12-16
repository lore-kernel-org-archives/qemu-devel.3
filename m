Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83271606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AFJ5hDTG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ac7nWfJy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpws-0000FK-90; Wed, 16 Dec 2026 09:25:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdpwk-0000CF-EF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:25:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdpwi-0007vb-4G
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:25:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797431129;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Ww4k1ADjgirk1A89XSL7Jtk1rltpykYyD5I92hwbt4g=;
 b=AFJ5hDTG7EZ0H4OB5SKZwuikUmiizqVQufx7RLPtYBj8phqboY4L8Ru+GP4gENMIQCEpj/
 9jjF2VQFSJvQ2z1jgSpXDmXo4HIm4y0Q+s4l+9auabfm5liNrQs/2CyANaqYNKjEqcuACM
 7q9AJMtByExZ8auejJNHLEN1xuS6NKU=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-470-8jO3f7uNONyo-DQBJvKsCw-1; Wed, 16 Dec 2026 14:25:27 +0000
X-MC-Unique: 8jO3f7uNONyo-DQBJvKsCw-1
X-Mimecast-MFC-AGG-ID: 8jO3f7uNONyo-DQBJvKsCw_1797431126
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4e99ee03b6eso1068587f8f.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797431126; x=1798035926; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ww4k1ADjgirk1A89XSL7Jtk1rltpykYyD5I92hwbt4g=;
 b=Ac7nWfJyevpmBHOI9DT8fFoc+OoLVZO0PRDav/6/qgMoC4tq/nwjJynGIym2uaYmmK
 wVlMYcHK3yuzrqgyF7LN/T72ZcCpzCUOdNph0ln5tyUbg4rfG6HjMPE/+96xHnqyNbv3
 zJtwpo+rvimtf15bTMpcHgsZJVF+i932KtmIvaST5tNuNr6ru/YFdJXRNfU8rZsEcQLd
 GfJT05Gk2qdT3dNVyJJ900Hj3ilHmmGbLBjmXAGt4QRrx2hRYC1jHAvCOiPX7c5eg1Fh
 oaK4U8Jh3NEcnDSHQylU6dkeTw1xkgjJu7BoisjQ5wSChYOOpc/rFzQQN64xlENFIMoH
 y3Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431126; x=1798035926;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ww4k1ADjgirk1A89XSL7Jtk1rltpykYyD5I92hwbt4g=;
 b=Dj9CAaNAQQ0Cm4780y84R83Fy0oukJrkb1Tu3E1snrBTLbfPp375uUg/bQD6o37qv7
 0tj3jPXigZhGHxCSv065apd02/OdLUDA1LtMamrcPtob1QhQM+j9yv45NyWJ5U4Hc1+9
 U89OWLtNL3FYiEEqoXDoMQ+H5QGELt4Q0UlFm/BTUO53x+b1I+KnQzpoN0Oc+5ilgaEG
 bBJceOgCWpP/HGMKW3JdvODYSjujK3PGhIG+ZccE1sHkurvUipNAEmK/WZffKj2NTcpF
 3ECXkFDOBl/TieYp5GabB9D1sc+Wq9+/j7j6B40R/pYS2it74VPjSilsgbxS0/gvECm9
 qYXg==
X-Gm-Message-State: AB4q+uFH7T4j/NRN/I53Rm+8zb6moagKYEyMofY3r5JjGKlPGTpYKe0Q
 D5wtJ+BwXC01FPAiX8JOL8hXLzipEytxxV4cBY7zetL4bYz+lrpU+SNRJ8v2M9K9tsmdWeqQl1a
 CWb5UcgYata49nwaTVrxxbOF+/KFI7pGKEXYGjMHVCdEOdMGv6pi0WmgH
X-Gm-Gg: AZFdTZfnHQEj8OciYsEhrYSN8hRfJqX7Wntn6DThD61tr5BzoT/mI8XiDaFPBUubJ7R
 CYJunjW0FJZe4wmLN80P3Tqf1y+AkZXeAC5wm8qComL6niguwU61tbDdtnFkk8THYX+pZp4gMkl
 XU9R9P31cp4Y3DjqcnIHcVPI0XSCIrgV+4oFBS9ARHcNlPT0afHYZZqhqtyJadnfZvtmnhmWv4C
 VmaEeY4NA9EgLwLWN2lnEuPFZ5pSQ5FMEy3St+RYlcPpV+5xhji4sKJmTe0g06exwPExFTS1d2s
 CChfYsQrb31WrhxRoRHP2VRmnKDobVr4SiOQJUu3IgYhYO8J05H/yISuEx0uAhKt+CGT6eM2/MN
 6k7N6KuKCFnIFqxSMQEFGXEvqiiwtrQSjAFEdkhsiCTMvYy566Lc8
X-Received: by 2002:a05:6000:603:b0:4a3:d1d0:a38a with SMTP id
 ffacd0b85a97d-4ea7c85270emr5356142f8f.14.1797431125662; 
 Wed, 16 Dec 2026 06:25:25 -0800 (PST)
X-Received: by 2002:a05:6000:603:b0:4a3:d1d0:a38a with SMTP id
 ffacd0b85a97d-4ea7c85270emr5356054f8f.14.1797431125019; 
 Wed, 16 Dec 2026 06:25:25 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb84ef5ae2sm187164f8f.34.2026.12.16.06.25.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:25:24 -0800 (PST)
Date: Wed, 16 Dec 2026 09:25:21 -0500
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
Message-ID: <20261216092010-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-15-peter.maydell@linaro.org>
 <20261215155420-mutt-send-email-mst@kernel.org>
 <CAFEAcA8=Swk1oPQrpfAmAiJncv=PAMxUa_5pFFMhVdUw1hV8Aw@mail.gmail.com>
 <20261215181309-mutt-send-email-mst@kernel.org>
 <20261215181408-mutt-send-email-mst@kernel.org>
 <CAFEAcA9mVSf-BzSX1J0afzmS4G=Q16WN5dgdfj2vmk9hTaH1tg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA9mVSf-BzSX1J0afzmS4G=Q16WN5dgdfj2vmk9hTaH1tg@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:05:41PM +0000, Peter Maydell wrote:
> On Tue, 15 Dec 2026 at 23:14, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 06:13:53PM -0500, Michael S. Tsirkin wrote:
> > > On Tue, Dec 15, 2026 at 09:27:00PM +0000, Peter Maydell wrote:
> > > > On Tue, 15 Dec 2026 at 20:56, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > > > Can we completely block access to ECAM instead of this specific
> > > > > register?
> > > >
> > > > I was attempting to put this at a fairly broad location but also
> > > > to guarantee that I got all the callsites that touched the reset
> > > > and hot-unplug register handling that are the problems. I don't
> > > > know our PCI code so I was guessing a little at the best place to
> > > > put it. If you can suggest a better location or set of locations
> > > > to put the checks we can certainly move them -- all we really
> > > > need is to be able to get hold of the Bus pointer for everything
> > > > downstream of that.
> 
> > > pcie_mmcfg_ops, no?
> >
> > But I don't object against having this in a couple of places
> > as a defence in depth thing.
> 
> Does pcie_mmcfg_ops definitely catch all the cases which
> can get to hot-unplug, including the "pci bridge" type ones?

good point, not all, no. At least these:

- hw/pci/pcie_host.c (ECAM, virt/q35/etc.)
- raven.c - both the idx/data pair and its own raven_mmcfg window (raven.c:276)
- bonito.c:673, sabre.c:437, dino.c:423, astro.c:469, uninorth.c:145, ppc440_pcix.c:509, gt64120.c:1208, sh_pci.c:135
- pnv PHB3/4 register files include config-cycle access


> (With this patch I was at least able to say "OK, every caller
> that can get to pci_bridge_write_config() or
> pcie_cap_slot_write_config() has a check in place". As we
> go further up the callstack it gets harder for me to be
> confident that we cover everything, given the various levels
> of indirection.)

It's likely best to keep both places.
But I agree. Let's separate the concerns. Yours fixes the unplug issue.

> Presumably we'd need to put the check also in every other
> caller to pci_host_config_write_common() ?
> 
> -- PMM

Why not inside it? and read too, for good measure.
But again, I agree at this point yours is more focused.

-- 
MST

