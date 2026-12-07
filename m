Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE1C606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0Hyng0d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaN1v-0005b0-AA; Sun, 06 Dec 2026 19:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN1t-0005aW-9L
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:56:33 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gustavogyn@gmail.com>)
 id 1xaN1r-0004gL-72
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 19:56:33 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-385c497bf94so1126650eec.1
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 16:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796604989; x=1797209789; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SM8kGwY000qvuyWWdsFHGgVRgFXQt2g55E8dGxLFaJU=;
 b=N0Hyng0djgcMv7mWtW837vwXdp2ZvUlrFd10Ty+E2xN34Wr+TZjvQwzZdk3XE0b2Nj
 Qty8ERvLA0l320DOrWRvsHwJlnu9qbHdSYz7lL+ELrt/GVww/w38dD8XhUjbtTgtd6Zr
 M08OtAdms7+Fknk7n1F0AlKBrmfQoRYDntk79OUWapDF8spODiGvAqnpoeegZ+PABnEO
 QyNLgSPAN4XDb/z8qaqcKwPWHf1lOW7stIzxrexKH7sfnJg6pB0TEQce5jwmcAc6wQG1
 vEL/KO12RpBu8gX51Kw7iivY6gfZWyS4BC4hb5naj59cn4m2eKYW8Sx7Y/ilJbPrtce8
 6SuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796604989; x=1797209789;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SM8kGwY000qvuyWWdsFHGgVRgFXQt2g55E8dGxLFaJU=;
 b=0ue8S+FimmvTtx8IAiCByeuePcrr5SStzucoPTNCOFG84hGeNNlH3cluBc7yt5xGAO
 U93FyoSqP4Q9AOmfoflAMPxITnpjHjgFXuWN4stUPnVl7EACWzmby/tXo15DgVYrRJbT
 xpEZq9EiLcj5OePuMGIwf0WACAPbmg009qpcSvfDJM/1EkWtQr4Xl4JAP3Gkx33vVEUb
 UsL9tXrIN8LqTN41bWlJC3uIgPRLHGnbIrWEJKfKAjKi9VBlaG9696llPZbKy5QOJrlx
 GMnuduLd17N80MGg9ku2V6+kn9PjdCAMMNWEddM3PCVgfuP0UnKQHGdghgD/lW2HOlUh
 IRNg==
X-Forwarded-Encrypted: i=1;
 AL+hErHz1mawAGNDcy+RaqTw2PsJHrV4fuGhdCubnIKfTovckCHpXeKx1Ttf56mca+0VX/0XvO5ayOIraZvM@nongnu.org
X-Gm-Message-State: AB4q+uG2LoK3k6RveAjuu6mOLrUXVBRnFpy5fJ7OEAKA+1LevjuF5Ddg
 wxNCm2m2KQ1UzIikvrhtZ8XG8KSva4G5TrLlfXaAGasOTLhj1cXLDy28
X-Gm-Gg: AZFdTZewpp7caj/TdYkH3kxX7HFjh802E0Hxn0+VpFq93EZAdzq7AnE2iamiw2fKeF0
 9O+b3ElyLAtahDB6aJPRkQ61hWjaq/d7Nr2LZwKu+xZn+eBSge7bp9GaSS2s3yOHcGFSwYA6+hO
 ZqiPO7ylNJ8BDFFzxMDCbAESHpW5jlrreO+2kRMLrXFraS0i4lNxcrIh4gKW9qLNhS5LonkrZNk
 qsneAahdklwXqTx3ZaSu+A1M/HgEuZWwcZy1n/SgGyrM4XTL+BrhWBhtg886KN7h52jmymCnNjn
 G9ZjDBknXRaH/xM+l5tQ5ximG6RiNtrHJWwhDWxKifl038vAKUYzfOVSmACeccvBPamQ9fwcylm
 sPaPJEehYYbOdWbALo2eYTNiMDZW8tvxR2QpZ5efUICXn53ggtH9LOuGblTCrPhcCbp9bg/2wmK
 RUWgx1qmo8yb7uDMHBaXlz0ixl7CBrWuAs6qhj6PT8frwWLP8zIcLEGcmUIL78pyl7ys3oaKLPB
 LEKxC3X6s6x/ACX/yCiwQ6FI6ijsrqdjUf7mt1S2iZAp1nTQUzmF/Ubt3y0IyMnfjMoo0NkJrcb
 Id0IvjVHlbTPhy9p21ly+aQtv5ydNbXjMm5byapao59Nmec0/rDSLZHIg8o=
X-Received: by 2002:a05:7301:9e48:b0:386:98bf:c6c1 with SMTP id
 5a478bee46e88-387521d242dmr13323949eec.26.1796604989099; 
 Sun, 06 Dec 2026 16:56:29 -0800 (PST)
Received: from [127.0.1.1] ([200.9.19.104]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5626sm32319687eec.17.2026.12.06.16.56.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:56:28 -0800 (PST)
From: "Gustavo A." <gustavogyn@gmail.com>
To: =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
Subject: Re: [RFC PATCH v3] vfio/pci: Wait for RTX 5090 firmware after reset
Date: Sun, 06 Dec 2026 21:53:01 -0300
Message-ID: <179660478174.2270691.15199265260379370067@gmail.com>
In-Reply-To: <10e9a5c0-383c-451b-88d1-bd71aac9ece6@redhat.com>
References: <179633817067.680876.16902876821555166101@gmail.com>
 <10e9a5c0-383c-451b-88d1-bd71aac9ece6@redhat.com>
 <7c80b9a2-5a6d-432e-82d6-a6517bcfacca@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=gustavogyn@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cédric,

Thanks very much for the reply! I'm new to these formal emails to 
kernel/qemu upstream, this is why I used the help of AI (I didn't want to
look stupid). I'll write below with my own words with the data I gathered.

On 12/4/26 16:11, Cédric Le Goater wrote:
> Did you try bisecting the kernel to identify the root cause ?
>

Yes, I tried to find the root cause in the kernel but no luck.

> So it seems related to huge pfnmap changes in the kernel ?
>
> could it be commit e384abeb559d "mm/huge_memory: bypass THP tuneables for
> huge pfnmap mappings" ?

That commit is already present in working CachyOS 7.2.10, the host
THP is set to always, and working 7.2.10 already used 1G BAR1 and 2M
MMIO mappings.


> With 4K mappings, the fault overhead slows the guest firmware display setup
> enough for the FSP to finish its init. The issue becomes "visible" with
> huge page faults.

With 1G host BAR1, first guest KVM BAR1 fault lands at ~2.52-2.57s after mmap
while FSP is still at 0x15 (0.71-0.86s short of 0xff).
With 4K host BAR1, first BAR1 fault shifts to 6.99s (+4.46s), clearing FSP init.
It is host VFIO 4K BAR1 faulting/pinning overhead (4K KVM NPT with 1G host
BAR1 still hit at 2.52s and went grey; 2M host BAR1 also went grey).

> > Run the wait in the reset exit phase rather than a device resetfn.
>
> Should be done separately. There is a series converting VFIO devices
> to Resettable.

I have v4 patch ready as 3 standalone patches on top of master, where patch 1
matches Oscar's Resettable conversion, and it's ok to drop it and base
patches 2+3 on his series if you prefer.

> There are no exception to the policy. But it evolves with time. Let's
> work on cleaning up this proposal, without AI please.
>
> For the next version, please read:
> https://lore.kernel.org/qemu-devel/20261204075824.1776941-2-pbonzini@redhat.com/

I've read the new policy and I rewrote the simplified v4 version myself addressing the
review comments and tested on my RTX 5090 (cold boot + reboot).

Thanks,
Gustavo

