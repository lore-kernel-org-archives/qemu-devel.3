Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97019606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=defmacro.it header.i=@defmacro.it header.a=rsa-sha256 header.s=fm1 header.b=RMIfvSDq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=g1+IaMAQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdOtH-0007Dd-IV; Tue, 15 Dec 2026 04:32:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <foss@defmacro.it>) id 1xdOsx-0007CY-9x
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:31:51 -0500
Received: from fhigh-b7-smtp.messagingengine.com ([202.12.124.158])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <foss@defmacro.it>) id 1xdOsu-0001a5-QR
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:31:51 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 7B3D17A001C
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 04:31:46 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 04:31:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=defmacro.it; h=
 cc:cc:content-type:content-type:date:date:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:mime-version:references
 :reply-to:subject:subject:to:to; s=fm1; t=1797327106; x=
 1797413506; bh=iUuhA3cR8K2BtmuEu9IR9yDsLM++sMIjRK6soFt0S50=; b=R
 MIfvSDqJILDVFDj+uqORkuXOgi4kr0MB9MUnJzB2iRc4pHeP65/9p9RzwMImrLYW
 zU/5PtLfM5c7tdUFqZrFso1u1Ent0VMUVnCp70uE4AEShfjFtRCUPhmQ3gqCpo4f
 z1GzLRGpKGRCXdvPEeE+Zz5owlAglnvWKafcXrNGxelhuM6Pq+xwGu2x4bqcog+v
 MQHpUGX4GZQ7vOpOBNIgjIAOgWa7EpzliU9qVrJeIyOpt3UikEdi210oFo/VT8e9
 +JUg/XagtQDPQ1JbHdE/2aZcUjVtD108ZduUECos+hxMVY7F0YCXZCD1C5/BoHKu
 v+5l0f4U0SJYL12aHC/Rw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:mime-version:references:reply-to
 :subject:subject:to:to:x-me-proxy:x-me-sender:x-me-sender
 :x-sasl-enc; s=fm1; t=1797327106; x=1797413506; bh=iUuhA3cR8K2Bt
 muEu9IR9yDsLM++sMIjRK6soFt0S50=; b=g1+IaMAQKwR5t43au+QxII4hCUQ06
 oQjLF/DC03o6pHRRz3Ajr/SOch3X5gq+zPzgkGeeNm8TtFaMrSDS4AuvR7/5zZeh
 91l4NPdeOB1uFzlWq8LzDIeT1n+kCFP/w9+fmpHcJ9rQ0k/NBCMNzXZwkJwY4yM3
 ecbItsFOnuYEMVA68+o5uD7mLaETZkCFKnWbGUqJQxQej8o6VN1TZgSNSk+/q9KS
 Ita9hUcNlxiSDXuWuXa0MXdRq5VM/4uoLtzgT83ws4Oe4VtmKGaRFAl9mpnmFGfL
 +W8Q83LhpTpu8ESWadj7dHS9/FjfPoYoONcCq/k7l//Uq9ergPBApP3ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=defmacro.it a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797327106; d=defmacro.it;
 mf=PGZvc3NAZGVmbWFjcm8uaXQ+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:RhHObQG+OQqSr2m7zoWcoFpi6tMM3f0b4B2cIpPtRaex3T8
 LgQDggYu+yOLsU9PVbkJA228PFJalpTViQaQ/LYyi5uQzlk4SAdXuvJHeSiRkTEw
 vtroqIKCPEsmvxpB3fOL+1gsPWLWjCYTGDUYE1n7O+2Q+V35H97quziT24kQG5bJ
 JjBYE6HKIViAQmxTXsbZQI4hOw1gVV/swexkiA30E0ncAvlHFfdLS7HY8qqddLkc
 +XaP15eeBiNgvOviWz3mafdCye+ds5br4ZTbowqNWFK3ErddcHDT2bHWmue3EPZI
 LblYOVtNpWM+llNW9iPsyTUL5xcqOd7tpfnOy7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
 mime-version,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:u2YileIVDVSM9grChuXRQjoGeftJTt5a6I+XDKEq9nk=:qTA8T/UcP0NV/JOwnCG0wk8AG2gomqMExc8IZAl+KFM=;
X-ME-Sender: <xms:AQkha77WFMZbrgF9Nyl2qW2qK36v5QxRE2yb9XKtLUZnAEhTVRuVQw>
 <xme:AQkha5188s5NuWnRr76JszsSrUymZOkJBHoPN8JhUFtI0J6kOejMO4LG8UZF6L6f7
 geQY98XZXzCFkdJy47YrhHbNa9u7E4RKxMu5Ez8_cu_hohrr1ulCFAl>
X-ME-Received: <xmr:AQkha-BkKVbu1h7GaCWmNOfMmlWNJovVvygTzk5nTybICOcnK3rG61g4A3xe>
X-ME-Proxy-Cause: dmFkZTE+OMT3bS1DwB2FtbHy1jJqFtR2VX/iDjWY22CcwzGTDubilidu1XDXO7lQrI2QXe
 dkIDunZfRuTQOLPJkVBZbcFYn6wLPtAEXYatQx15A8HoP7KNdTiVfG67+jpgZgxyd0psjI
 v8ggYnZAXfRtJUmlIGC/RFyTMNHWdpVeUiLjVhiMZvySB9jyGxtzQKN/vlSv2XccawrRmI
 Zm478sgV0xmEPN8ZvB8BpbomNPHokJ9/2NoNB0lEc+UJloqQzzjxvV03CEelAr9x1Yccx1
 9oLVDNoF7UKT10r3oL4dVilF675oyHykFjdwDX1nA4eTmSeS4mSgoSAm7xHSkW1+iea/iW
 0kO7/Qi7+f+RoTBl916ahOj+HQwN+7LVwgXbvv1/O/01xYYzCGuB/NlYAu+SCt5Zt8+jgA
 Jq+KWKKpYPKQvHgIhT9rWsIEXsNjbpOD3JL8BID8ToPd2xTtE9uCnK+4bEaX3GvcH2NVE+
 3X56f5MNeFAB9aQ36gDC4YK4JCIxzbyq3TGKNlPYdc/yE41CLMFBBIvH3Q4AvZ0KQ4YIbp
 gUtyRECXSDRt9DXF1gbuCNUY5isPTN7m/RxmfD81be9D9tStV464xGHY1Ob8V2WDec1npW
 PEpLSZZkWAY8jMFZAk2vquOGoPaSepsb/JJmlwqnKspoe2dZD/2fdFCj5BJg
X-ME-Proxy: <xmx:AQkha8N0MhYaukz9Jb5kuhhcYu9_gmpFIZBgg-60QVDbmBK4DCzFmg>
 <xmx:AQkha7ZD6s5g_Gsse81J57iDknVZM9z2S7aT6jcnYhv9MiS28WAEsg>
 <xmx:AQkhazvISbbgU87M3F5V7qIVDnJwqXZEOgh9071lRFjSS35EYIiXLA>
 <xmx:AQkha1MSKQ7Km6hYKsMVRmJYPdYil7ZAQKSE1hHLDCPya89uizWttA>
 <xmx:Agkha-fAsvN6WRHmHUSOtwArbdFfG7sNhdGnNlu6QBeFFsYXTDuiRdyB>
Feedback-ID: ic0014905:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 04:31:44 -0500 (EST)
Date: Tue, 15 Dec 2026 09:31:30 +0000
From: Jesper Wendel Devantier <foss@defmacro.it>
To: Klaus Jensen <its@irrelevant.dk>
Cc: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>,
 qemu-block@nongnu.org, Klaus Jensen <k.jensen@samsung.com>,
 qemu-stable@nongnu.org
Subject: Re: [PATCH 0/5] hw/nvme: format nvm race fixes
Message-ID: <20261215103130.0-foss@defmacro.it>
In-Reply-To: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
References: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0
X-Mailer: neolore
X-OriginalDate: 2026-12-15T10:31:30+01:00
Received-SPF: pass client-ip=202.12.124.158; envelope-from=foss@defmacro.it;
 helo=fhigh-b7-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Fri, 11 Dec 2026 12:26:41 +0100, Klaus Jensen <its@irrelevant.dk> wrote:
> Several bugs are filed that all circel around an inherent race between
> the format command and "multi request" commands (Copy and other commands
> that bounce data).
>
> The bug reports comes up with various variations of snapshotting the
> namespace geometry to deter potential heap OOBs, but that is a temporary
> bandaid because we need to modify all potential multi-req callbacks, and
> the risk that we introduce the same bug again is high.
>
> Instead, the suggested fix here is to start tracking if or not a
> namespace is "busy" (i.e., by counting outstanding I/O commands). Format
> can then check if the namespace is busy, and if so, reject the command
> with a Command Sequence Error.
>
> Additionally, a range of bugs (concurrent namespace attachment and
> missing cleanup) related to broadcast format are fixed by properly
> keeping track of what namespaces are affected ahead of dispatching the
> format.
>
> Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
> ---
> Klaus Jensen (5):
>       hw/nvme: fix stale source namespace in copy
>       hw/nvme: reject Namespace Attachment of a formatting namespace
>       hw/nvme: fix namespaces stuck in format-in-progress
>       hw/nvme: reject formatting if commands are outstanding
>       hw/nvme: reject a copy reading from a formatting source
>
>  hw/nvme/ctrl.c | 104 ++++++++++++++++++++++++++++++++++++++++++++++-----------
>  hw/nvme/ns.c   |   2 +-
>  hw/nvme/nvme.h |   7 ++++
>  3 files changed, 92 insertions(+), 21 deletions(-)
> ---
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
> change-id: 20261126-fix-format-race-e4fc894496ce
>
> Best regards,
> --  
> Klaus Jensen <k.jensen@samsung.com>
>
>
>

Reviewed-by: Jesper Wendel Devantier <foss@defmacro.it>


