Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B57606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RWD9DDXN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tLYN7Kgq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbjY-0004MQ-0J; Tue, 15 Dec 2026 18:15:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdbjK-0004ET-PN
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:14:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdbjI-0003Q6-Va
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:14:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797376482;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=z5/twLr5vwcogispIFhsPI6t8rBnPp33AP4qbN+Nzks=;
 b=RWD9DDXNI1FwxssLfE1JAuNYbCFqHiBF6yiFLNPa5BGMR7lhYdJWST2Uq4Et4sCE4X5YMv
 Q4lCpVJ8xj4C7cigW+k7LWi83xqXq4+hf9aBozhK9+3PhNmDLLfxPjHRpvODudOUtDKVuz
 j7QejiGgyjLkjV2q2fSGtgjsLgdD77A=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-376-5FmjG5NUMHG0cyns6bijgg-1; Tue, 15 Dec 2026 23:14:40 +0000
X-MC-Unique: 5FmjG5NUMHG0cyns6bijgg-1
X-Mimecast-MFC-AGG-ID: 5FmjG5NUMHG0cyns6bijgg_1797376479
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48e1d839ddaso871906f8f.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797376479; x=1797981279; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z5/twLr5vwcogispIFhsPI6t8rBnPp33AP4qbN+Nzks=;
 b=tLYN7KgqaBaQRzkctJqpurLrsP06c8Qer2szVk0Rl0DTCsJigqy24sXL5yd8cKNExt
 5DEQTrJDOjx6iwOjUUdIthFxiDVK16C/vhjVNQ4AWeotT1Yn1HpG4jHlcwRULVjeYU8g
 5PatzuU0NDdlyTtFvogx8p7LmDfXprlEM5RfRllvxODVNlV3TKdljNKCRUqA+yecq5nG
 EeQ37n8ol8aiw43jtIdMBTVX7PNNMTWwWCNilfJ9blEqvjSSqPPr3ddejmKd5TXcAu96
 SoQmASkZqSxKtUZXKBSNGuHyOTEe80qpp2kA8t0cGSuNyQuVIuK6P+A9/sj6+B9PdjmB
 hgNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376479; x=1797981279;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z5/twLr5vwcogispIFhsPI6t8rBnPp33AP4qbN+Nzks=;
 b=giCuFxX2ZL3U2y9h6g+3ki0LKdTUSrFtjBxb3AKbyyHPTHjxpG1c2IvNO8qNS1CfdE
 YMZSSpA3qy3jwDXaPQIDmR/NFSEGfNTR3sXu5R12jSkuM/4lKw78xSahGy5DX2xfbDII
 gah9vx8Ts8VRSgz6e3rUQt8P6G0q/bpYy+S5vUKu14Z7uBpBDLufaf0B38gSg8Xurqs/
 e/sSzvTKUGdMlogi4rgfddmtODbCDt85XMDDtyPmlpqiF70fgbfpYJoTUuomRX5WLcDM
 xbnAxhoGV/SjwLtiE/9/BHddgZQo5RF30kMMWtmUoqbUeUAow7aOM50wfFZU3Lf6pek1
 Nd+A==
X-Gm-Message-State: AB4q+uH0P3Jy+jqVryCsYny65agjS0S1zLmrmshcseVkn6CExJQ+wPEu
 066osEahxpQDJETPB0hHcpWH8cFTIGwhjpWAktwP7Ur4h4bI0QcBIs8CKETAdd1PbG1gIYLNixI
 AwGhDh4puD59PM4gAFX3Adw5zrDPZC5o2otr2Chs5beVWj1qPapsOsm8J
X-Gm-Gg: AZFdTZcY6h1h079/tyTEUCZNIm/2ToK5JSBc874bH/GKt14C8EUIHVdPNzaLztAYOlW
 W8U7uVH16g8mMxQA1gGmTlErF9UI2su+gqbJs8OyCyt6X0ZerK+cgJwAYVmoiyl8kf7SFRCwKcW
 QW75H/W64Nqc4jWobC76+HwHy2q+Q5dADdenC0bvbTqoYQVd3Z6AY0/fktkj5M+11m81fVxSWqw
 6hUueDi/m7jom966NZF2aWUqVq90vx5G1pHVCQGTIhVWaBkqATFVjDcCN+Rk8BWE+ZVz3m5H1ay
 NmXI5uY5NbsLTOSa6On55gFlJu7NoG14frpW+l4SzRjp86ABVWy9Ynt31CjQWGRqyrDET4JqRkS
 T2aqrfxsYa2hzPfgY3oRy0pN6XQLtGgTL1nZfhsDA+w==
X-Received: by 2002:a5d:584c:0:b0:4a5:ebcc:2260 with SMTP id
 ffacd0b85a97d-4ea5c0472damr1284697f8f.29.1797376478756; 
 Tue, 15 Dec 2026 15:14:38 -0800 (PST)
X-Received: by 2002:a5d:584c:0:b0:4a5:ebcc:2260 with SMTP id
 ffacd0b85a97d-4ea5c0472damr1284661f8f.29.1797376478287; 
 Tue, 15 Dec 2026 15:14:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3280b0sm1526732f8f.39.2026.12.15.15.14.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:14:37 -0800 (PST)
Date: Tue, 15 Dec 2026 18:14:34 -0500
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
Message-ID: <20261215181408-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-15-peter.maydell@linaro.org>
 <20261215155420-mutt-send-email-mst@kernel.org>
 <CAFEAcA8=Swk1oPQrpfAmAiJncv=PAMxUa_5pFFMhVdUw1hV8Aw@mail.gmail.com>
 <20261215181309-mutt-send-email-mst@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215181309-mutt-send-email-mst@kernel.org>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:13:53PM -0500, Michael S. Tsirkin wrote:
> On Tue, Dec 15, 2026 at 09:27:00PM +0000, Peter Maydell wrote:
> > On Tue, 15 Dec 2026 at 20:56, Michael S. Tsirkin <mst@redhat.com> wrote:
> > >
> > > On Tue, Dec 15, 2026 at 07:06:26PM +0000, Peter Maydell wrote:
> > > > The functions pci_bridge_write_config() and
> > > > pcie_cap_slot_write_config() can both result in calling back into a
> > > > PCI device: the first one via doing a bus reset on the downstream PCI
> > > > bus, which calls into device reset methods, and the second via doing
> > > > a hot-unplug, which calls into the device unrealize method.
> > > >
> > > > If a malicious guest sets up a PCI device to do this (for example by
> > > > programming it to DMA to the PCIe root port control registers for
> > > > itself, or by setting up the MSI interrupt to be written there) then
> > > > this causes the device's code to be re-entered unexpectedly.
> > > > Depending on the device this might cause QEMU to crash, to access
> > > > memory that has already been freed, or otherwise misbehave.
> > > >
> > > > None of this should be possible for a real hardware PCI device,
> > > > because in real hardware PCI bus memory transactions can't see the
> > > > PCI controller's own registers.  In QEMU this can happen because of
> > > > deficiencies in how we model the PCI address space.  Check for it in
> > > > all the places which call either pci_bridge_write_config() or
> > > > pcie_cap_slot_write_config() using the pci_bridge_engaged_in_io()
> > > > function, and ignore the write if it is from a device downstream of
> > > > the bridge.
> > > >
> > > > Cc: qemu-stable@nongnu.org
> > > > Fixes: CVE-2026-144214
> > > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> > > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5077
> > > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5078
> > > > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4889
> > > > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> > >
> > >
> > > Can we completely block access to ECAM instead of this specific
> > > register?
> > 
> > I was attempting to put this at a fairly broad location but also
> > to guarantee that I got all the callsites that touched the reset
> > and hot-unplug register handling that are the problems. I don't
> > know our PCI code so I was guessing a little at the best place to
> > put it. If you can suggest a better location or set of locations
> > to put the checks we can certainly move them -- all we really
> > need is to be able to get hold of the Bus pointer for everything
> > downstream of that.
> > 
> > thanks
> > -- PMM
> 
> 
> pcie_mmcfg_ops, no?

But I don't object against having this in a couple of places
as a defence in depth thing.

-- 
MST

