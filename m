Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F662606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S8QmOXfW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qhpeN7IE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9sR-0006kO-Le; Thu, 17 Dec 2026 06:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe9sP-0006jc-EN
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:42:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe9sN-0005gy-NR
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:42:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797507741;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=DkvbIcJnerblqciYYpnqqYkJLShDaGhp0+ZiiEz5eUc=;
 b=S8QmOXfWlStA9kd0uDBJIsTyKLxiwgxWkLxcnrsWOh5YswitzO4h535QkkqbL42cs6o1OI
 Z1eULme3kgTAse7+AypCiGBmmsn8Yb8Yud8dzC335t+YIaYC0qyU51O9dvaBsSrIjidiVr
 6+wZYJrpmp+WiFhdBCN1NS3hLKjnozA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-GGDDQTB1M4-DKoBwt5abTQ-1; Thu, 17 Dec 2026 11:42:19 +0000
X-MC-Unique: GGDDQTB1M4-DKoBwt5abTQ-1
X-Mimecast-MFC-AGG-ID: GGDDQTB1M4-DKoBwt5abTQ_1797507738
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4a7c864000eso440204f8f.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 03:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797507738; x=1798112538; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DkvbIcJnerblqciYYpnqqYkJLShDaGhp0+ZiiEz5eUc=;
 b=qhpeN7IEFB/01tyq4yX61RcpOJEK45bzz5VtRPjyrUZKDYe4OUiwXX3xRS2eC3gQME
 M6NKeGzkKFPnWFqZxs4opHQaJv2Z6nPMu1ZJCkbutOpZwl2s8bmJR9K2lPrnVYqDL/lv
 t9TVzSBYaWsZ+hnzQ39hTbWD05OR/zB4mr/SCq1kDzcnQyC6lXGCGFlJJm/3H9kLk3Bh
 6K3cfVrs0DGMJb1/qKAmMf9Kzk96GxV5LDdqHloXFo6gV6nxRVdOnGipPxLZJmDKrMGH
 +BWk/EtwuQtaDKmN0CMjSAD/TDeZRR0z6bLOtODKETniQe/LVSQfG6OKg8n74Ne1Repb
 GdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797507738; x=1798112538;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DkvbIcJnerblqciYYpnqqYkJLShDaGhp0+ZiiEz5eUc=;
 b=aIDX38ovs8eczN9TyOdVzNHMh6tFGzh2PrK1qj6fT4DJvmyPKWdRba0doF3nLMv6q+
 H7AoXF+Pc/1uxtMsLg8ahxdZDISpOV49Tv1Xhz6imCx5hqR3ugccoiBsGyqMP53U/7KX
 niZvsZ7CEop038E2JstjQkGxSclp1KRlrKd68RSAfdbuvdeic7DBz2WKXeqew1Qtdx7l
 tacEaOB06uTIk+C+3hYWDGyrdoKeNRk0Pe+0QpmLaShUhcFjyoB0YQT8vfLeTPai45DC
 gOs0Fy1BpBtIwtsLcZj3PnakC7MlD0KL0VM5Gm9VcutK69ReFL9LFULf6FGFAioG96If
 ERwg==
X-Gm-Message-State: AB4q+uGXwP1uYlUmLNqHRtdesauVXFvQWBM8tmGwZ06lE7ViFiNEIvjq
 /MgF/hA7W4JBCsS95C1+JQK522uLft5pglkA8gs4Re5+nNQXW4jyiuge1cPOA6RBqoD3c+wLHuB
 simhlAN9mTM4SJf14tCxSYvY9rfLfmPXakhN9xUIif1bNLmKn+9n8qUvv
X-Gm-Gg: AZFdTZe1hOhg035svW/mv03B04yZ9KyTQKY+b7U2iq0/Klk2L0gqbdPZKGNe8zfkx7c
 qRqlQlXtN90MYmTBaL3IhRxtVRnjkXdUo6jjUTHc6Rlrc12IZziK4X3cPhwxsZ+XbZFoNzDVy9f
 KcSzf80370BnGtRbqXSSlfGfq6rI5r9UACT7rakgDphumUyijHo9iggcZfzjvk4N4aPH3TcBVdv
 xDu/qAh4cS218IAlfjMqld3HDBQGzjowF1FKigFuC1VcRrea3j2PshOjEBb3D3Ja+0BhGRzF132
 LgVdbIV084xEHEy5l88Zx9OQzPC+YgL6uvurxY6DEJ8wjEMEqtvH+FivYfVObEDx6u2MKHqxuCr
 yXKOCgIF7ySnWZJQ8gFd99AcIoXAeKP8p1UpoBMs/AwhuoDoCrEFF
X-Received: by 2002:a05:6000:2dc7:b0:492:5ef7:5d98 with SMTP id
 ffacd0b85a97d-4ec1d5ae4acmr2948593f8f.38.1797507738325; 
 Thu, 17 Dec 2026 03:42:18 -0800 (PST)
X-Received: by 2002:a05:6000:2dc7:b0:492:5ef7:5d98 with SMTP id
 ffacd0b85a97d-4ec1d5ae4acmr2948532f8f.38.1797507737795; 
 Thu, 17 Dec 2026 03:42:17 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c673sm11579228f8f.26.2026.12.17.03.42.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:42:17 -0800 (PST)
Date: Thu, 17 Dec 2026 06:42:13 -0500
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
Message-ID: <20261217064058-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261217060535-mutt-send-email-mst@kernel.org>
 <CAFEAcA_iBDgR9YfWikA1WmiCkZKQzyJdmqek1JrK3+8sg5CfFg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA_iBDgR9YfWikA1WmiCkZKQzyJdmqek1JrK3+8sg5CfFg@mail.gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:17:05AM +0000, Peter Maydell wrote:
> On Thu, 17 Dec 2026 at 11:07, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> > > This series extends our use of reentrancy guards to close some classes
> > > of bugs (which have been reported multiple times over by different
> > > reporters for different devices). Specifically, at the moment it is
> > > possible for a device to be programmed to do DMA to its own PCIe root
> > > port control registers, triggering either a hot-unplug (unrealize) or
> > > a device reset. The device code does not expect or handle this
> > > reentrancy well and the result is typically a crash or occasionally a
> > > deadlock.
> > >
> > > The assigned CVEs for this are CVE-2026-144214 (for issue #4895 about
> > > e1000, but the fix is generic to all PCI devices) and CVE-2026-132203
> > > (for xhci).
> >
> > I have been thinking that maybe we shouldn't. Yes typical PCI
> > does not allow this access but there is no knowing it is always true.
> >
> > What if instead we move the unplug/reset out to a BH?
> >
> > This solves the problem elegantly because it will take the BQL.
> >
> > I'll try?
> 
> Sure, that seems also worth looking at: I don't claim that this
> series approach is particularly elegant, it's just trying to
> fix the class of bugs in an expedient way.
> 
> Though for reset in particular presumably guest code can tell the
> difference between "I prod the reset register and it happens
> immediately and my next instruction reading from the device sees
> its reset state" and "I prod the reset register and it might
> be a bit delayed if the BH doesn't run yet and so the next
> instruction might read from the device's not-yet-reset state" --
> does the PCI spec give us the leeway to delay reset like that?
> 
> -- PMM

For PCI spec specified registers, it does, because it maps well
to the asynch nature of the hardware.

-- 
MST

