Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49525606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jablonski.xyz header.i=@jablonski.xyz header.a=rsa-sha256 header.s=fm2 header.b=LHiGQUeW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1CE6Na/R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3QL-0000CZ-1b; Mon, 30 Nov 2026 10:36:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chad@jablonski.xyz>)
 id 1xY3QJ-0000Aa-69
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:36:11 -0500
Received: from fhigh-a6-smtp.messagingengine.com ([103.168.172.157])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chad@jablonski.xyz>)
 id 1xY3QH-0004az-CD
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:36:10 -0500
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 70284140094A
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:36:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 10:36:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jablonski.xyz;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm2;
 t=1796052968; x=1796139368; bh=wbYF+RXlXnezt9YL43eJ2zI3Own0tk7U
 vaPw8eNwsgM=; b=LHiGQUeWXyJOw3pfhhOKxQ/w35TIoA99//4lqvKqjW0B1ifQ
 iDv6urD1ebnwDV6xu3kSdtDcN9b7eDOuDtrGXPbbRBF5oKubmEqJAfbQA/QltCQe
 BqmomcvgD6RSf2JCw/fuH7AeHH5r7WX23vTNjITg3FSJ5TyVN6UO4g5h9ogTRmN1
 TJ/3fObckJxvCMrD282H3wnTK1jSYfWt1kr6L7kKuIp1mGhdfjlY74NAbH0Kq+ky
 7NSDw8t0LE/IYFwJaTJqjqahm1cTt5BVwBotDFvRoFzCXVqMl4FKmocRmv+SuNDY
 zq+CmEJSgClB214wQoGaGke9PSXsDaE0DJPjeQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796052968; x=
 1796139368; bh=wbYF+RXlXnezt9YL43eJ2zI3Own0tk7UvaPw8eNwsgM=; b=1
 CE6Na/RJzerO2241Oq4QLf40korBNtmJHgdSG2rLlakRvHXl5kl5C8QiTW6PnHf+
 krMagEh9BcNQoy0bcD/DX5+VRv/E4iBerIU+GcYm0KpEsTANrhC6810dZntRkJGw
 6W4J/bAJA81VfpFCXNvWjxQjoFm/5aWpYQbbb9KXcLuZNtaIS8rSvnm4Sw5WlcSj
 oXFcSrHOf70hWQf8XR6Bxy8LnxJ+6ESpSp3szoFqpaKGPQjDC+jycuMZItJbvBg2
 V5lh5LhYulQBRAVHBbLxc8xdDcVBjNYhGpcNHxSt/UqCTiXQ9AlvH8hVsKz8QHO0
 qh1ajgGepF/cZL1YwSaEA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jablonski.xyz a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796052968; d=jablonski.xyz;
 mf=PGNoYWRAamFibG9uc2tpLnh5ej4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm2:rsa-sha256:fzhWOa0uKh+OIavLycm5RVDhLLf2ewSYunMkVvAZS1FpMeb
 knD8ZqJZV0gtvX8jAZh46wAUocFvlkTD4j6/7lL4ksblIQxK3GQZpsKFEqiQPa7Y
 Z5XtOPcK0bxaEDmi4LaPuBwgChLm0mumr7e1g85A9qSLv8Y1GPKEFVDmlHjdRENU
 CYVfEwXQsQbMr6HkfHXvIMeA/BblIMjt1ciaa7H4SrG0dfJ6gfdiEP9y1F8Qq+i/
 vtQBhHrGvBkXh+VdU5LyfJgXaSE92G6AoQiyoQBFqjp6RD8E7WcdlI1IGNhua6md
 8xSDh5fi2M9+FRTC/DxyDc0XlIqiWMbabS/Mt8g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:vi8IzwRbr56LenBAuPCuNfxOl0gHlVtbPH8F4maXuUo=:wbYF+RXlXnezt9YL43eJ2zI3Own0tk7UvaPw8eNwsgM=;
X-ME-Sender: <xms:6JcNa9SKfbaP5LasvG8jGvp26gs_5Bk6wKpDxEhtAG7K5_Ro85nPNQ>
 <xme:6JcNa9xUzbRAIy8UdfBweL58eFkgznHJMZbHw4iPJvohvaGJfOYoin3I_CpXpXbmb
 SFAvuWszLqMZrnPc_oipqoMeVDZJtxQyknVtgueFq8G8QuAU2NgpY7M>
X-ME-Received: <xmr:6JcNa33XZOZDM1sM0sg7-a31JV60XV0tCimW13pfhILKg8gPGNpPih1czw>
X-ME-Proxy-Cause: dmFkZTFAxEfXHiCy8OsVP5F4uhXAHxoJgCipt2IxOM7d9S+2G/ClzHrBMmb8QK1hkOgaEL
 ZVR3s/FsQfjnpikNwkmITIgXuAwXQUyueWtEq4dLH3gwWMAq/lVFdd0z+2dz1tohgbN1i9
 GPAWUc0kiip7QO5evdfwFnSdYnU4UK68xyHbqJfnNhs+hg3k6L0E58IxCV2mujyl0QtkDj
 oWZAhNy6sR3U5IKSbs5bK4vtwrZTxKYoorKy0cjMAQVtSI6ek/vcAHiuzw2nnDildYkRG7
 r9FTnXoamX8yi9z+ADjXngbNBmYotBTLboyyWs/C0mJuiNZNyKJU62e22IntojbK2wkyUU
 QWhvi8JABsuQjTwhqEpcBjdF+85sehfWP+IFd5FKA6J+cV8/liT/IvrPGMHM4O2AK341Kb
 hHPAPRydM8mUyIOqJvqy5xIZ1hRpbfVpInc6sYNthOcSF601X6s1z+BDR/2UIEsnky3p8m
 Rw2SCJcu6/MRQP/qCeAKcKf6C2ofpACPoMdUOriTxxyWh8kv674SjRLQ3dbvlvj2jtAT8s
 vHMIjEp4KUVCl01w+KDhC+DN+wIOQRgfQMZNFUPoUqQfP8MsO4iD+qEYooVVbUNRZiTNJL
 wB9FREkfcEg9D0Y0RXrOO9NDU6mXTi0IwtU3Kk6h3dGvZW40TdkMVe7fmFsw
X-ME-Proxy: <xmx:6JcNaz4c5pgLBKhMFZHLz3a7C8iUjmjzJ3IiQracAiYRgYoz47mpYg>
 <xmx:6JcNayXwwlGtqUXlOxjwJck8WMhBzX9-1WsJbY9sTZ7XQX00enQ5pQ>
 <xmx:6JcNa6DLc7ojsFnwjGwgEh7-ZTZZDHI5WXAQiPDOeV5te87hDfgs0g>
 <xmx:6JcNa56GqmvF-fD_QLQJ4zuh3h-svyTO_TvfDAxQ8MjAWTpFzAzrZw>
 <xmx:6JcNaxbcZnu8L_VumZ_LfonJqF5GI1BKhlroRCNDHULsVTGf1W512dBb>
Feedback-ID: ib26944c1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 10:36:07 -0500 (EST)
Received: from localhost (chomposaur [local])
 by chomposaur (OpenSMTPD) with ESMTPA id b12943e5;
 Mon, 30 Nov 2026 15:36:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 10:36:06 -0500
Message-Id: <DN8NN2FJF7TU.VE0N5ID6P8S3@jablonski.xyz>
Cc: <qemu-devel@nongnu.org>,
 <qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org>
Subject: Re: [PATCH 2/9] ati-vga: r100 does not latch defaults on
 DP_GUI_MASTER_CNTL
From: "Chad Jablonski" <chad@jablonski.xyz>
To: "BALATON Zoltan" <balaton@eik.bme.hu>, "Chad Jablonski"
 <chad@jablonski.xyz>
X-Mailer: aerc 0.22.0
References: <20260719161536.774061-1-chad@jablonski.xyz>
 <20260719161536.774061-3-chad@jablonski.xyz>
 <00c92bc9-d3b6-c58b-9e3f-7444f1f19300@eik.bme.hu>
In-Reply-To: <00c92bc9-d3b6-c58b-9e3f-7444f1f19300@eik.bme.hu>
Received-SPF: pass client-ip=103.168.172.157; envelope-from=chad@jablonski.xyz;
 helo=fhigh-a6-smtp.messagingengine.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FROM_SUSPICIOUS_NTLD=0.499, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_PDS_OTHER_BAD_TLD=0.01,
 UNPARSEABLE_RELAY=0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>
> Does the R100 do the same for other defaults? In that case we might need=
=20
> to revert or fix 3ab35ff519b95cb too.
>
> This patch
>
> Fixes: 1b079e183d4 (ati-vga: Add scissor clipping register support)
>

Yep! All four of the default flags in DP_GUI_MASTER_CNTL do this for
r100. Tests here:
https://codeberg.org/cjab/ati-tests/src/commit/c0a2dc1a47d9432f1b734389ad7a=
de13da905158/tests/r100/pitch_offset_cntl.c

This patch should cover them all. GMC_SRC_CLIPPING isn't used when blitting
right now so it isn't included in the blit context. It _is_ latched
for r128 in the write handler though.

>
> Here it could be simplified the same way as in previous patch by splittin=
g=20
> out common part and fixing up in a device specific if.
>

Doing this in v2.

>
> Previously we had macros for this. Would it look simpler to bring those=
=20
> back?
>

Adding this back in for v2 too. In the past it looks like we just had
a generic DEFAULT_CNTL macro and it was (incorrectly) used for both src
and dst. We'll now have SRC_DEFAULTS, DST_DEFAULTS, and DST_CLIP_DEFAULTS.

