Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AD6606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NkaqcYTw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DO+BPr3e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9Kr-0001PT-Ce; Thu, 17 Dec 2026 06:07:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe9Kn-0001P3-UY
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:07:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xe9Kj-0000Hb-UJ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:07:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797505657;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cqfDU3DE9SdxD6ipE6s2D5eqbycbhRGL6xCc2a7Ateg=;
 b=NkaqcYTw7FgXBEPZ7jPXZELWgzth0Mx1OAYyOzfgpRRRAzMFIRGVfJdqGI4iL7qnK/2R36
 9dACI1ZdJjLpB1FoYZ2F/vcaD3doMTa1vg1V5lbncQSinZyJohXipo7CbCsP/YJWdoDoAs
 CR5FFtbbOk8KrZzoZSzTgC+kjk9cYxk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-215-3qXSNUn1M8SSIDNGcdYZvw-1; Thu, 17 Dec 2026 11:07:35 +0000
X-MC-Unique: 3qXSNUn1M8SSIDNGcdYZvw-1
X-Mimecast-MFC-AGG-ID: 3qXSNUn1M8SSIDNGcdYZvw_1797505654
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4eb00d2ee40so433298f8f.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 03:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797505654; x=1798110454; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cqfDU3DE9SdxD6ipE6s2D5eqbycbhRGL6xCc2a7Ateg=;
 b=DO+BPr3eNiNC/MhZjXnxBw3DxACT9xysY6vTK3u3OZkTUE/WJw1DAn3gqIRii7fLtO
 /TSJMvJ/GtFR5ghnxLdIXeGL5PLgnFDVlpy7pu7X3PQ5ElwSWUg3q2/nepzo32rf82PU
 jFlzUTj24aKBf4XVCDO93OsVcUpXlYQ0/We2iQENg/dRzRTOF94j8FUNOi3533T7ZT65
 6ff0neNFaj81WgCDMpxyJ/3Wv6e7J7MHfc6jGqyj6RJ4ed0SEd4qJXzru8GY2iynKIwC
 J2odZiU0Sc+XyXu1ORBV/UNbV68VY3dXQljQeHlmNi76CzBJ3xh8tMKHAWfKHAzBLTq2
 BYUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797505654; x=1798110454;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cqfDU3DE9SdxD6ipE6s2D5eqbycbhRGL6xCc2a7Ateg=;
 b=iyCZvY5lGjlJ1onASMNqiCOZCP86Eu67N2nJ87CCPNVb41pGSnrIuJ8mFKji0HzsXS
 TRgT024S75rAE69XAivdrzY1SlVm8t75fXZ4vWdpvkrwQwYMzkPluMMSWHSq/v/rVPvC
 DT/+2c1JZqo735pO9N3e0nWDZGnBR69kfpTZSdKszI19D30M0dADGONAVcMURt9olx/6
 9WhfAJEvw0ICZxO4+RGv1AKP3+G/AE25wYovGlDtM/uVmYWQKDPQugeLPATe/rdoaeAY
 aot3pZpn0D67I3fgAyw4XTLaO8PeGxFYkHYJ83w6FZWXrDbGiBxzGppBOtw5s1AZakgy
 fQjA==
X-Gm-Message-State: AB4q+uEFtYBEl91zzx8Ipsd/oLpKCt/RmBMRmP1JWlDOLxIkIuOg3By9
 kxxt6+63WwDeSQ5MMl5ZIz2nAN5fwf1CoHqJTWj379/mDC6ztqak1ru0RypXVw+fgbYNZf2dh40
 cTh9RL+AdV5jrJP7K+045g0mgm5WkTZ3Xz6YU85u6MfEYvEthu773GgU7
X-Gm-Gg: AZFdTZf09/xBOJwYsl4rcloIwbPgqFhl5JqpOsJEOR1eS23xrsbpHMgukVCrV3vCDjL
 v006Se/vVTikyWT/zAxP++WZ76BqYH79WYK0RO4gUnEhEVdSeFQMtP8io7rOfs05LhkTWKcWxsR
 xZo3th8+zxumqNJESkEUB1XM2VJexjmRCAkcNYy8iXw3hKzLwDjnzbQKsVBUmOk3AiQ/orI9khW
 PALZNTX9oqgNs8HROFMZHUVo6++L6LmEBLUtbtibaKcs3+z7dGAyW47DK2VE0HyaEsvMnY/J2yS
 Y3xCD3kHO4PEhHagFjF2J/qGv0FIbNmmfceRJ/lTLR2bTml30Rv6W5c9SJTCbo5OzaOqyJeJowH
 10ldZKJwIsmZztLxDWf95/2MWBvNwdeXwgM+p70kSqFkrFn2CyvkP
X-Received: by 2002:a05:6000:2889:b0:4ec:4dad:e44e with SMTP id
 ffacd0b85a97d-4ec4dade63cmr1878718f8f.57.1797505653292; 
 Thu, 17 Dec 2026 03:07:33 -0800 (PST)
X-Received: by 2002:a05:6000:2889:b0:4ec:4dad:e44e with SMTP id
 ffacd0b85a97d-4ec4dade63cmr1878570f8f.57.1797505651548; 
 Thu, 17 Dec 2026 03:07:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ad47sm13230315f8f.4.2026.12.17.03.07.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:07:30 -0800 (PST)
Date: Thu, 17 Dec 2026 06:07:28 -0500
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
Message-ID: <20261217060535-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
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

On Tue, Dec 15, 2026 at 07:06:12PM +0000, Peter Maydell wrote:
> This series extends our use of reentrancy guards to close some classes
> of bugs (which have been reported multiple times over by different
> reporters for different devices). Specifically, at the moment it is
> possible for a device to be programmed to do DMA to its own PCIe root
> port control registers, triggering either a hot-unplug (unrealize) or
> a device reset. The device code does not expect or handle this
> reentrancy well and the result is typically a crash or occasionally a
> deadlock.
> 
> The assigned CVEs for this are CVE-2026-144214 (for issue #4895 about
> e1000, but the fix is generic to all PCI devices) and CVE-2026-132203
> (for xhci).

I have been thinking that maybe we shouldn't. Yes typical PCI
does not allow this access but there is no knowing it is always true.

What if instead we move the unplug/reset out to a BH?

This solves the problem elegantly because it will take the BQL.

I'll try?

-- 
MST

