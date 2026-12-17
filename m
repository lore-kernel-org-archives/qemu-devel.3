Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0AB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fVcp2XqH;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=L4vacBja
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe8nf-0006RV-8a; Thu, 17 Dec 2026 05:33:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe8ne-0006Qs-7q
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:33:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe8nc-00075a-L0
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 05:33:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797503601;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=U9eD655wxebXNxA6BFEUwFsURtkqQC0KLl5+lHCLVc0=;
 b=fVcp2XqH7fECiuIpyj9WkqHc97T9FykhBkzQ5zCekjdzlwvL2qdFNg42+7XULCUSJUdTvg
 pCsefd8GV+k7xHmTb0NH1eePm5gN9Wt5VPUpBLX8peBKxTBpkvHUUrWd8kkybt28M4w5e0
 4CE9VPPS1pQ0efbWR9Ey139FCOvRh8I=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-452-RfLeKGjaM5CY9zr-PIHPrQ-1; Thu, 17 Dec 2026 10:33:16 +0000
X-MC-Unique: RfLeKGjaM5CY9zr-PIHPrQ-1
X-Mimecast-MFC-AGG-ID: RfLeKGjaM5CY9zr-PIHPrQ_1797503593
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4ba01393800so3979495e9.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797503593; x=1798108393; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U9eD655wxebXNxA6BFEUwFsURtkqQC0KLl5+lHCLVc0=;
 b=L4vacBjaMwgSl9Mpk3dMcsct6kb61ihoPZ7EaNJR8K7IJUhaqUuRnyunEiyQWJBxs4
 atuhz8cRKVwgHOl6yQr/miueajXhF5fvpGqIH4H/WdRekTsQQuB64Q6sjPy1M4WqpVZm
 oGal63AGCxS94Ror9cZiuTcMJyS0EV/asuntXdmlZezx9KT9gKuTB97YEm4rhc1mk5+T
 HM+wXLh/xSQ0DqhpkdGeEBlkg7ykrHI7o+UOvgze0i0I5j7eEMKoLhL4HTZ/gmtZWhTa
 3NzGVVEZEiq2cv8H5lcTioxok8UsM6jQ62anko5nO6pJkIajJkeTVR2fPnzxixrwXqiG
 tZaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503593; x=1798108393;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U9eD655wxebXNxA6BFEUwFsURtkqQC0KLl5+lHCLVc0=;
 b=ND6Ems5nGYnOJkFfVSt+wPzIUZU2szVjf5uS+IQC6E0/vIxp3Mc2g3+z7t8DVEho0u
 kHe+jDVQW3h+nbNqo7GMKqadzvFLiIutp9W/pk3IpCH8ohtS6JkArL2dBAuCfsaw65HW
 QVEL2XHg6TYEBtHdl2bUQiWicVoOlRazzycApXJ4vbplOm+84GLQzDBsvZ7CvPE0nSGJ
 koeEPbWfaIYJNy67j5FRhi+3uSP034q5F/1exCRJCSN0WyatAHs/2wbzw8uQX5LdWf8T
 /pjxHKzEmlwKEyRTnBUcliZJj3abTxVNyUrLPs4789wCGNHJEzkbYPPgX1O1t7azfnHp
 okqA==
X-Gm-Message-State: AB4q+uG6Vy3f8Viy2IqSzU/HkXHUK06bgXib9GJLmw5T2IDFGEqnV8A7
 U4OMlHt13Z2Z133V2R7c8bqySBvpG3/RcvrhYRMpIvYvNIBejXl6ZUVIfV7IjaKtevV6SDkQTxw
 UemdgbAxrp6OfXK7bUmJxlRKKplwKmFVLgHKllH4BuBpWtUwk525eCUNF
X-Gm-Gg: AZFdTZfarToXgM7/RvvXMFToDP6OrnyHNhpoMOq+eDCc656RiUHGz5JBxpRH1/JsyhL
 E3CmnJ8t5uv0ylIIuyBsoQ9+D0VvBfv/AZOXCCGWij7ldJyNltt/NXsJJJ7A//0lSLSMQfUhSrN
 UjV6zR7hvZ79x/HMXVbfEBbsG7ksEzDiKahhiGkX8O6JQ54fUe3FtjHbczzSfU/Y1prnCyK4ydn
 BNfKhHwhz1u1RvhSbYb+mA5U7SUjliQXFDMSN6TjkTqCGu6SZemVG2K1u8NtD8wzn1l4z2PRANJ
 A4/oIdcYK8onoAOUKMU9EZZAcHYxMTmw8KEreBhLcArBKa9ESvEXicmbOEtcaODCc7nOPn82GXH
 jwy2S0D++AlksU8LUsxM6cIcK8+D9pX0qoP5OoLvgJ26b0x334Fru
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id
 5b1f17b1804b1-4bd9e0db92bmr26699285e9.26.1797503592429; 
 Thu, 17 Dec 2026 02:33:12 -0800 (PST)
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id
 5b1f17b1804b1-4bd9e0db92bmr26698265e9.26.1797503591646; 
 Thu, 17 Dec 2026 02:33:11 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd928131b2sm114110015e9.0.2026.12.17.02.33.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:33:11 -0800 (PST)
Date: Thu, 17 Dec 2026 05:33:08 -0500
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
Message-ID: <20261217053225-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261216092621-mutt-send-email-mst@kernel.org>
 <CAFEAcA_TiKrD9gHQkQuDcpo7LhmebRZGs+Y+uqn7kp2caYvaUg@mail.gmail.com>
 <20261216111728-mutt-send-email-mst@kernel.org>
 <CAFEAcA9f2nWgPNCpXXSiqgx_=_qGvpY4Lvy4zxmtbrJ_GMB2Gg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFEAcA9f2nWgPNCpXXSiqgx_=_qGvpY4Lvy4zxmtbrJ_GMB2Gg@mail.gmail.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:30:51AM +0000, Peter Maydell wrote:
> On Wed, 16 Dec 2026 at 16:21, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > On Wed, Dec 16, 2026 at 04:09:57PM +0000, Peter Maydell wrote:
> > > On Wed, 16 Dec 2026 at 14:29, Michael S. Tsirkin <mst@redhat.com> wrote:
> > > >
> > > > On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> > > > > This series extends our use of reentrancy guards to close some classes
> > > > > of bugs (which have been reported multiple times over by different
> > > > > reporters for different devices). Specifically, at the moment it is
> > > > > possible for a device to be programmed to do DMA to its own PCIe root
> > > > > port control registers, triggering either a hot-unplug (unrealize) or
> > > > > a device reset.
> > > >
> > > > I am not sure this closes all reset paths btw.
> > > > What about FLR for example? Device specific resets like virtio
> > > > status register?
> > > >
> > > > I am not saying they are problems but they are not all
> > > > closed are they?
> > >
> > > Yeah, there are some other classes of similar things (you can
> > > find some of them in the bug tracker). I think that the basic
> > > principle of "make those places check the reentrancy guard"
> > > will likely apply also; but I thought it would be easier to
> > > review by starting with what we have in this series, and
> > > then doing the "check here also to close off this extra class
> > > of problems" patches once these have been reviewed and landed.
> 
> > So let's add them in pci_host_config_write_common/pci_host_config_read_common
> > additionally? Will close most of it...
> >
> >
> > But how then do we use this to fix virtio reset without breaking pci config cap?
> >
> >
> > virtio PCI config cap can be a memory write through ECAM and doing reset
> > through that is fine.
> 
> But the virtio device itself isn't expected to do that write, is it?
> The reentrancy guards only trigger if something further up the
> callstack was already inside the device.
> 
> -- PMM

CPU writes into config cap and that writes into BAR.


-- 
MST

