Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F81E606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yz8kFAlW;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CdZF822U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrl9-0003KI-NM; Wed, 16 Dec 2026 11:21:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdrkf-00038N-NB
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:21:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdrka-0005Fd-E9
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:21:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797438066;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=V2D/lR1MQn7zraiwt41tNawshZcCb/oJrHbNlIjHt5g=;
 b=Yz8kFAlWAfkObs+IR1Vm4lO18IXM76pSh70sQQtZjwnWC7NAVF5zcv80Ab/nhZ13/5KkvR
 /X8x5JAwA9W5iQ+xYGKZCCnLnvXV3gOuhyCdlKsGylYxkEFIL1RtPbSha6aiCqNbtu9Ud4
 YDK79gZR37aZ8aJQn16kpCLl6AErjF4=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-6fokOjdWPi2ZtndmO1pEPA-1; Wed, 16 Dec 2026 16:21:04 +0000
X-MC-Unique: 6fokOjdWPi2ZtndmO1pEPA-1
X-Mimecast-MFC-AGG-ID: 6fokOjdWPi2ZtndmO1pEPA_1797438064
Received: by mail-ed1-f70.google.com with SMTP id
 4fb4d7f45d1cf-6b8b0fffdb9so1871481a12.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 08:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797438063; x=1798042863; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V2D/lR1MQn7zraiwt41tNawshZcCb/oJrHbNlIjHt5g=;
 b=CdZF822UlQL2bRENQ31Im0MQzNXGGChyF/NIVhlQdYdhQ+HpnNQxu82z6hhIHY7V2n
 OW8Hd5wCNhFtiIc1ixLX8S5S4DiaLWesX9bC6Z0k7Pw+ienvr1pejLxYeAw1iNgl9DHc
 dy76pDXL9/an1FWvyYxeQMc+W572n39mOXlyx0GFWYJDAuDRlxDnN52aNiEdxxmPeu5z
 Knso2zWEG+eeuLyE5Es26F93A/ztX6PjA+gI9YDeU0+mtey8Mjw3zbW5MBiBWKe2vTWz
 j4unCz53G4Vh9JXKKnv0wvvzE0dOFoKPMxW7yc28z/oS0WCfCqy/8A4nMnomoy+4OrVA
 +6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797438063; x=1798042863;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V2D/lR1MQn7zraiwt41tNawshZcCb/oJrHbNlIjHt5g=;
 b=PRu8Y8htoaw4OjGSOXlGupWuIVCZ9tirMrRQUqDo2VVENpcQLwcXrvGw71WNAFS/hs
 ZB1o55I1geMbSVoZXdGWUBzwI/ZYrsBQeiknn/SLmaKc433ic0q0I/NuxhoB6loICo1E
 YmcR8uak1UgrrYmeJReppAS5CSC6GYdi21JccypKqfYA0zTxFu+sqN56y+IKcFn7YDJk
 Ag6Tnduc9VOI77KQWyQ78kn0jG8hSgY8tT331XJS6oebeXFnQjBKHUQ+yel7y6RDCGtg
 ihwuOv1l3phccAE0UnkktKkt6By3swRgjdJzknp1tvi+1GjjdpB3PYI2eizGbeFW4LTs
 +OqQ==
X-Gm-Message-State: AB4q+uEnmbRxlXQXjHE0tXqvm6Q1tTi0Fuh3ZqVmxVup02mJcLMh8vOo
 r5xMjarIbheZ66xkNuzDn7c1/KfXAPd1bTVqrNVUGhbKzgLOOmA9usQ1rRggbOj2MqdjS3M3xzy
 qjfaeLzBchKKs87M6Gf1/pULwIlMNz5GxfSbm7Prm8Vf/Kg/303eXajGe
X-Gm-Gg: AZFdTZcWn11iUYFqNBfFysK2v1dBpHvb1TJU7QFoe9r9B2CZFBl1tBzuBCLwHefi11+
 sCkwNvZJWqygUOXU1fLyiXDexec8Rmd+UVvrbElgAyWvXg9drBhZCGnIjsoF+m/7WMQ7amKx5sH
 UIMdC+VqY+OLFN76kRatsw1yKKa4MDJrpPU5DFpldFwf8rXCT5I9Z2uR6Ei8ut7Phyv2QK6Aswp
 vqrb1F00aqxiBOrVhaNfeir6gl/TMwTzztob1YBNY2wpOVb2A0bPpyv+vatfmxYLA867lPpGJp7
 GGHFwss841EaNNpt0q8BzLEqd4T9HPjeGZHx9KaPycKcKCCvnVifFwQqdIeWtIPs7cPE6S7GNW1
 /pli77RU+mYECCBp8PvDfmGJqntmU5SfmRdpExu7We+UXK6wT/qlX
X-Received: by 2002:a05:6402:c70c:10b0:6c8:b250:c094 with SMTP id
 4fb4d7f45d1cf-6c93209f047mr1769504a12.20.1797438063263; 
 Wed, 16 Dec 2026 08:21:03 -0800 (PST)
X-Received: by 2002:a05:6402:c70c:10b0:6c8:b250:c094 with SMTP id
 4fb4d7f45d1cf-6c93209f047mr1769455a12.20.1797438062536; 
 Wed, 16 Dec 2026 08:21:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327e5fsm7384038f8f.38.2026.12.16.08.21.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:21:01 -0800 (PST)
Date: Wed, 16 Dec 2026 11:20:59 -0500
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
Message-ID: <20261216111728-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
 <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:09:57PM +0000, Peter Maydell wrote:
> On Wed, 16 Dec 2026 at 14:29, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> > > This series extends our use of reentrancy guards to close some classes
> > > of bugs (which have been reported multiple times over by different
> > > reporters for different devices). Specifically, at the moment it is
> > > possible for a device to be programmed to do DMA to its own PCIe root
> > > port control registers, triggering either a hot-unplug (unrealize) or
> > > a device reset.
> >
> > I am not sure this closes all reset paths btw.
> > What about FLR for example? Device specific resets like virtio
> > status register?
> >
> > I am not saying they are problems but they are not all
> > closed are they?
> 
> Yeah, there are some other classes of similar things (you can
> find some of them in the bug tracker). I think that the basic
> principle of "make those places check the reentrancy guard"
> will likely apply also; but I thought it would be easier to
> review by starting with what we have in this series, and
> then doing the "check here also to close off this extra class
> of problems" patches once these have been reviewed and landed.
> 
> thanks
> -- PMM


So let's add them in pci_host_config_write_common/pci_host_config_read_common
additionally? Will close most of it...


But how then do we use this to fix virtio reset without breaking pci config cap?


virtio PCI config cap can be a memory write through ECAM and doing reset
through that is fine.

-- 
MST

