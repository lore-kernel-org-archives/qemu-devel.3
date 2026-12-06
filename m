Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42616606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=korins.ky header.i=@korins.ky header.a=rsa-sha256 header.s=20240125rsa header.b=THp5ANqh;
	dkim=fail reason="signature verification failed" header.d=korins.ky header.i=@korins.ky header.a=ed25519-sha256 header.s=20240125ed25519 header.b=k5zgJaFD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaEQP-0000Em-D1; Sun, 06 Dec 2026 10:45:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xaEQN-0000EE-GQ
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 10:45:15 -0500
Received: from mx2.catap.net ([65.21.79.163])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xaEQL-00066s-27
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 10:45:15 -0500
ARC-Seal: i=1; a=rsa-sha256; s=20240125rsa; cv=none; d=mx.catap.net; b=lxbATko
 tbxmgeiNEz4XkbOmjCoS9WUY2VZsQ4zyu1ZTgmusjLdgExSrAsspCC55Re4aD0OqiVBRgi
 WUx2R9Hc4AvVfhK9q1TSr/0fntzPvvCVK+HLisp/Zqt4dwA7Rs563TXif4vxNTW+XZ6wXJ
 jxNYOcxes76bB/BWefCl+WvN+jW8mzlgs90bX6cst8H1kfKPaqCI2yhyf6pUn68hWfnDSb
 cQrTnhALcfTm2MH1cAMmE1//msfs5GDPwSiKx9NKBcjZbv1WMys7iA9rKxRkbwWaxM3j3q
 v9fXg8prZGao2gJ8JJsIwjrF/1SFlkCEmqM+Wnx859fAR/3UJ24wqQw==
ARC-Message-Signature: i=1; a=rsa-sha256; s=20240125rsa; c=simple/simple; bh=C
 BAzV5sItx/OMWQ35YaFvF7guML6S97dv5xRC+YTi7s=;
 h=references:in-reply-to:
 subject:cc:to:from:date:dkim-signature:dkim-signature; d=mx.catap.net;
 b=Eb47fPTZkDRAwcRE6CAe3/p7ePEiiPvaRsJ4BChgKrVECD9gOFhi3vuVZaWp5hSSTkSh
 98knGwuaBdDEmK7ayNJ/RZY8jIVBEM+ffggPfY4+P6stXe7UqUm3VjYQoweBQA3jnEuidR
 HqMtEz+kA1fIl77hnOGs0vp2WHYgDcNzUvNF7uBhF5NQpYMzBGHF+Ii6uxy5UIwwIR3bB6
 DdetCc9jeW8r1ibFGk1eFfIQANeV+XF9FxWVM6ovkJ7qMmwCx3etC/XtWiqgiSrZw/z2Vc
 mxRYnlSk5oG91NpVGPiyP195A95oYAb6Wu0+wTrzN5fDrEQK/QdcIxDAUeXpyAdg==
ARC-Authentication-Results: i=1; mx.catap.net; dkim=pass
 header.s=20240125rsa header.d=korins.ky header.a=rsa-sha256 
 header.b=THp5ANqh; dkim=pass header.s=20240125ed25519 
 header.d=korins.ky header.a=ed25519-sha256 header.b=k5zgJaFD;
 arc=none; iprev=pass; spf=none
 smtp.helo=postmaster@matebook.home.arpa; spf=softfail
 smtp.mailfrom=kirill@korins.ky
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=20240125rsa; bh=CBAzV5sI
 tx/OMWQ35YaFvF7guML6S97dv5xRC+YTi7s=; h=references:in-reply-to:
 subject:cc:to:from:date; d=korins.ky;
 b=THp5ANqherCZj7SB2O2DnnZUfhb3uU
 o2PULhh30CBTDAi+zRl4v/yHpVlUYJQBGuSwbPXQO+MSr/qXvwShOyzKl+G4HFOVZOduM+
 dJDZbWe1dZw4eD0vDr5LKBLzNFD/6cOdmE3hmZv8zpFsNEKQvQ2S3boRFwTrXyrbXKkzht
 419iS91xbqhQEKYrmY3v0YLhLVKCEs/shfOC+bqJcAdsrFKr65zcv2vyYxP7JtlVVDimb6
 A6qwMdrrmA+pJYJR84vkbj+oi+unusSY4yA7/g3sZ4dM12NLFuUR/dcrX9eaD2hPWD3KoD
 2G/QEwipTp6i7DHKdo42230OpeIN/19Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=simple/simple; s=20240125ed25519;
 bh=CBAzV5sItx/OMWQ35YaFvF7guML6S97dv5xRC+YTi7s=; h=references:
 in-reply-to:subject:cc:to:from:date; d=korins.ky; b=k5zgJaFD06aYEI5fy8
 TaNZ/+X0RuKDuCZmHaInuZE2pwkYJm7DQgMbqFtChZi93ZMLYCTB/cW1WGavQjPXQWCQ==
Received: by mx2.catap.net (OpenSMTPD) id 696fc851;
 Sun, 6 Dec 2026 16:45:08 +0100 (CET)
Received: by matebook.home.arpa (OpenSMTPD) id d62cb1c2;
 Sun, 6 Dec 2026 16:45:06 +0100 (CET)
Date: Sun, 06 Dec 2026 16:45:06 +0100
Message-ID: <875wx6v2f1.wl-kirill@korins.ky>
From: Kirill A. Korinsky <kirill@korins.ky>
To: Philippe =?UTF-8?B?TWF0aGlldS1EYXVkw6k=?= <philmd@oss.qualcomm.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,	Philippe =?UTF-8?B?TWF0aGlldS1E?=
 =?UTF-8?B?YXVkw6k=?= <philmd@mailo.com>,	"Michael S. Tsirkin"
 <mst@redhat.com>,	Aurelien Jarno <aurelien@aurel32.net>,	Jiaxun Yang
 <jiaxun.yang@flygoat.com>,	Aleksandar Rikalo <arikalo@gmail.com>,
 qemu-devel@nongnu.org,	Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH v8 00/26] hw/mips: add Octeon III EBB7304 support
In-Reply-To: <da3e7b28-1ac8-4263-ac36-6e97d760082a@oss.qualcomm.com>
References: <20261113214926.98536-1-kirill@korins.ky>
 <da3e7b28-1ac8-4263-ac36-6e97d760082a@oss.qualcomm.com>
User-Agent: Wanderlust
Mail-Followup-To: philmd@oss.qualcomm.com, pbonzini@redhat.com,
 philmd@mailo.com, mst@redhat.com, aurelien@aurel32.net,
 jiaxun.yang@flygoat.com, arikalo@gmail.com,
 qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org,
 Kirill A. Korinsky <kirill@korins.ky>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=65.21.79.163; envelope-from=kirill@korins.ky;
 helo=mx2.catap.net
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Philippe,

thanks for review and sory for a very long reply.

It was longer that I thought.

On Mon, 16 Nov 2026 10:10:58 +0100,
Philippe Mathieu-Daudé <philmd@oss.qualcomm.com> wrote:
> 
> Hi Kirill,
> 
> On 13/11/26 22:45, Kirill A. Korinsky wrote:
> > Greetings,
> > 
> > This is rebased to 29760efaf96bbe5928f8111881eddbf5ac06439e
> > (v11.2.0-rc0) and addressed a few remarks from Philippe Mathieu-Daudé,
> > and additional fix of two typos.
> 
> Thanks, I was reviewing v7 last week and you respan faster than I
> can process. So far my first comments were:
> 
> -- >8 --
> diff --git a/target/mips/tcg/tcg-internal.h b/target/mips/tcg/tcg-internal.h
> index 5e4341003ae4..c86e0d6ecbea 100644
> --- a/target/mips/tcg/tcg-internal.h
> +++ b/target/mips/tcg/tcg-internal.h
> @@ -47,3 +47,3 @@ void mmu_init(CPUMIPSState *env, const mips_def_t *def);
> 
> -uint32_t compute_pagemask(CPUMIPSState *env, uint32_t val);
> +uint32_t compute_pagemask(const CPUMIPSState *env, uint32_t val);
> 
> diff --git a/target/mips/system/physaddr.c b/target/mips/system/physaddr.c
> index e9e233d3b366..ecf9109a4576 100644
> --- a/target/mips/system/physaddr.c
> +++ b/target/mips/system/physaddr.c
> @@ -144,3 +144,3 @@ int get_physical_address(const CPUMIPSState *env,
> hwaddr *physical,
>          address <= 0xffffffffffffbfffULL) {
> -        MIPSCPU *cpu = env_archcpu(env);
> +        const MIPSCPU *cpu = env_archcpu(env);
> 
> ---
> 
> And rdhwr_cvmcount() breaks all non-Octeon CPU models.
> 
> Please list the change between versions in your cover letter.
>

This one locally fixed, and I'll sent the update with "changelog" after we
clearify this.

> 
> I ended adding the CN71xx instead which is the one I could test,
> why start with the CN73xx, do you really need this one?
>

I've used CN73xx and not CN71xx to which device I do have access because I
don't see any version of uboot which has one. Official uboot from
https://github.com/u-boot/u-boot have board only for cavium,ebb7304, inside
tests I've used uboot that uboot:
https://kirill.korins.ky/pub/qemu-mips64-openbsd/u-boot.bin

I've tried, at begining, modeling a device which I do have access, but it
ends that u-boot simple doesn't work.

I don't recall exactly reason, but I tried your patch and u-boot doesn't
boot with attached PCI e1000 NIC with error liek that:

__cvmx_pcie_rc_initialize_gen2: Invalid reference clock for qlm 1 No ethernet found.

and after that I do dump which ends as:

Cause : 5000802c (ExcCode 0b)
PrId  : 000d9602
### ERROR ### Please RESET the board ###

Because getting u-boot from real device is not that easy, I decided to model
CN73xx, and at some point I had remote access to a device which allows to
get bits.

So, I have moved with that I can do to boot it with available u-boot.

I can include your CPU as well into series, or we need to find some uboot
somewhere which can be used, better with e1000 nic because modeling octeon
NIC is separate and large work.

Not sure that to do.

-- 
wbr, Kirill

