Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E64606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=korins.ky header.i=@korins.ky header.a=rsa-sha256 header.s=20240125rsa header.b=Ian8dtHI;
	dkim=fail reason="signature verification failed" header.d=korins.ky header.i=@korins.ky header.a=ed25519-sha256 header.s=20240125ed25519 header.b=ba+uzOPE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxF7-0002zH-9Z; Wed, 16 Dec 2026 17:13:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xdxEz-0002yp-D0
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 17:12:53 -0500
Received: from mx1.catap.net ([2a01:4f8:271:125e::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xdxEx-0000NE-AW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 17:12:53 -0500
ARC-Seal: i=1; a=rsa-sha256; s=20240125rsa; cv=none; d=mx.catap.net; b=kpOdQwp
 2/373ACqYd+KmUlwOep8Kdkn/VWxaYL+J/DXazuajRsLWcr85/rKISA/+Ap0AS1rkaK6YX
 4xGCu1PZJiOBcEPuWD676QtQuuuj/JHogH7uPfOxNrOWWCaeTJPMDKBGVMtsLD39GkpD2j
 qzOq+JpBgSXlJoqXT2ZcPYZRAyXqLPArP4lbUdX6ffd/9jkWgjMyucg3wxL93do5OQr2Qb
 HOdx0LpIQptusZnqMttXQMf8SEma7Snaf7Z6DkKCz5ihxJFT8wHuzgttCx/NXG2jYLjB16
 OCOTHlcZES9nd9GIkNCpGuhAeUOPpf7OR5pV1Q+ttjg4DEhSOHk4wyg==
ARC-Message-Signature: i=1; a=rsa-sha256; s=20240125rsa; c=simple/simple; bh=m
 D8JjGdL69fy6nrICZy/xs8Nhau7LjfihGpTVKoasjU=;
 h=references:in-reply-to:
 subject:to:from:date:dkim-signature:dkim-signature; d=mx.catap.net; b=
 kYsn3LqyMDsJ7NnWwkwOmerWRpKr7dA+ZruJtZZAljR9GaKvTY7cD8WDZXpKdyAQVO8d0h
 WL81LBFTSOv4Z0vr12sg9ceqLP5gxebqao90cSsqC6Q0XwaM6D4rtfmafkSmkCB0j4LEgT
 BlyGSyUc79BFDo0vR2lgngSXiAvtWVwu2NiWlL05OTXma6ksboVxz86iOHhmk69ELzycXa
 ZYvtVMSchOB0jQNVaJNeCRD574CvPVNhxodF9ZCzRvdEIyIkEy7xpB/VYcnuT7cCAy3YeU
 PEFLgTXPSPrmhqZfd/FtDr+jnZDVgGUJ70Gn+cIJrIEUGOhD2Wb4oazJG7E7IA==
ARC-Authentication-Results: i=1; mx.catap.net; dkim=pass
 header.s=20240125rsa header.d=korins.ky header.a=rsa-sha256 
 header.b=Ian8dtHI; dkim=pass header.s=20240125ed25519 
 header.d=korins.ky header.a=ed25519-sha256 header.b=ba+uzOPE;
 arc=none; iprev=pass; spf=none
 smtp.helo=postmaster@matebook.home.arpa; spf=softfail
 smtp.mailfrom=kirill@korins.ky
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=20240125rsa; bh=mD8JjGdL
 69fy6nrICZy/xs8Nhau7LjfihGpTVKoasjU=; h=references:in-reply-to:
 subject:to:from:date; d=korins.ky;
 b=Ian8dtHIOdNxrstudQlQb1SHgyhdsPtvB
 131QHfg766Jr49AtkfulDmtAo3ilEh/9sFS/fK/DgEHiwd4mBs/pLBJATYsgbuYIr6RaMt
 atVRz5qurxXrAqybfVgBLrouWJ4Y8FW5w68ZxvqzxXCYGQ6+Z8TussIee5xQ8evqCalhky
 vrnRv8xoKqIMwxCPCgbqdg6L1Mb8GWPw1C+RVNT0PjNm/W+OFMLefRSsPd8z8oRCFj27G5
 pqZpxlfM4zIwohdq3irP5XlCA1JXdsRj4wpRuL5OFH5DtSdaBxXFMGOW+C/RnRfFjy7fta
 T2a+JIBiJqGL+aIfa0RPXTtb1qS3Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=simple/simple; s=20240125ed25519;
 bh=mD8JjGdL69fy6nrICZy/xs8Nhau7LjfihGpTVKoasjU=; h=references:
 in-reply-to:subject:to:from:date; d=korins.ky; b=ba+uzOPErV0IrlW2+ujrw
 Hk2G2F46Vbm3ll8Mhnwzywfu1io849RqlNGRF/g32gk9ItO+UhpTCwn4/O8MQS6Dw==
Received: by mx1.catap.net (OpenSMTPD) id 8b7e5ed9;
 Wed, 16 Dec 2026 23:12:42 +0100 (CET)
Received: by matebook.home.arpa (OpenSMTPD) id 76dc74c4;
 Wed, 16 Dec 2026 23:12:41 +0100 (CET)
Date: Wed, 16 Dec 2026 23:12:41 +0100
Message-ID: <87bj6kx4bq.wl-kirill@korins.ky>
From: Kirill A. Korinsky <kirill@korins.ky>
To: philmd@oss.qualcomm.com, pbonzini@redhat.com, philmd@mailo.com,
 mst@redhat.com, aurelien@aurel32.net, jiaxun.yang@flygoat.com,
 arikalo@gmail.com, qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org, Kirill A. Korinsky <kirill@korins.ky>
Subject: Re: [PATCH v8 00/26] hw/mips: add Octeon III EBB7304 support
In-Reply-To: <875wx6v2f1.wl-kirill@korins.ky>
References: <20261113214926.98536-1-kirill@korins.ky>
 <da3e7b28-1ac8-4263-ac36-6e97d760082a@oss.qualcomm.com>
 <875wx6v2f1.wl-kirill@korins.ky>
User-Agent: Wanderlust
Mail-Followup-To: philmd@oss.qualcomm.com, pbonzini@redhat.com,
 philmd@mailo.com, mst@redhat.com, aurelien@aurel32.net,
 jiaxun.yang@flygoat.com, arikalo@gmail.com,
 qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org, kirill@korins.ky
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a01:4f8:271:125e::2;
 envelope-from=kirill@korins.ky; helo=mx1.catap.net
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

On Sun, 06 Dec 2026 16:45:06 +0100,
Kirill A. Korinsky <kirill@korins.ky> wrote:
> 
> Dear Philippe,
> 
> thanks for review and sory for a very long reply.
> 
> It was longer that I thought.
> 
> On Mon, 16 Nov 2026 10:10:58 +0100,
> Philippe Mathieu-Daudé <philmd@oss.qualcomm.com> wrote:
> > 
> > Hi Kirill,
> > 
> > On 13/11/26 22:45, Kirill A. Korinsky wrote:
> > > Greetings,
> > > 
> > > This is rebased to 29760efaf96bbe5928f8111881eddbf5ac06439e
> > > (v11.2.0-rc0) and addressed a few remarks from Philippe Mathieu-Daudé,
> > > and additional fix of two typos.
> > 
> > Thanks, I was reviewing v7 last week and you respan faster than I
> > can process. So far my first comments were:
> > 
> > -- >8 --
> > diff --git a/target/mips/tcg/tcg-internal.h b/target/mips/tcg/tcg-internal.h
> > index 5e4341003ae4..c86e0d6ecbea 100644
> > --- a/target/mips/tcg/tcg-internal.h
> > +++ b/target/mips/tcg/tcg-internal.h
> > @@ -47,3 +47,3 @@ void mmu_init(CPUMIPSState *env, const mips_def_t *def);
> > 
> > -uint32_t compute_pagemask(CPUMIPSState *env, uint32_t val);
> > +uint32_t compute_pagemask(const CPUMIPSState *env, uint32_t val);
> > 
> > diff --git a/target/mips/system/physaddr.c b/target/mips/system/physaddr.c
> > index e9e233d3b366..ecf9109a4576 100644
> > --- a/target/mips/system/physaddr.c
> > +++ b/target/mips/system/physaddr.c
> > @@ -144,3 +144,3 @@ int get_physical_address(const CPUMIPSState *env,
> > hwaddr *physical,
> >          address <= 0xffffffffffffbfffULL) {
> > -        MIPSCPU *cpu = env_archcpu(env);
> > +        const MIPSCPU *cpu = env_archcpu(env);
> > 
> > ---
> > 
> > And rdhwr_cvmcount() breaks all non-Octeon CPU models.
> > 
> > Please list the change between versions in your cover letter.
> >
> 
> This one locally fixed, and I'll sent the update with "changelog" after we
> clearify this.
> 
> > 
> > I ended adding the CN71xx instead which is the one I could test,
> > why start with the CN73xx, do you really need this one?
> >
> 
> I've used CN73xx and not CN71xx to which device I do have access because I
> don't see any version of uboot which has one. Official uboot from
> https://github.com/u-boot/u-boot have board only for cavium,ebb7304, inside
> tests I've used uboot that uboot:
> https://kirill.korins.ky/pub/qemu-mips64-openbsd/u-boot.bin
> 
> I've tried, at begining, modeling a device which I do have access, but it
> ends that u-boot simple doesn't work.
> 
> I don't recall exactly reason, but I tried your patch and u-boot doesn't
> boot with attached PCI e1000 NIC with error liek that:
> 
> __cvmx_pcie_rc_initialize_gen2: Invalid reference clock for qlm 1 No ethernet found.
> 
> and after that I do dump which ends as:
> 
> Cause : 5000802c (ExcCode 0b)
> PrId  : 000d9602
> ### ERROR ### Please RESET the board ###
> 
> Because getting u-boot from real device is not that easy, I decided to model
> CN73xx, and at some point I had remote access to a device which allows to
> get bits.
> 
> So, I have moved with that I can do to boot it with available u-boot.
> 
> I can include your CPU as well into series, or we need to find some uboot
> somewhere which can be used, better with e1000 nic because modeling octeon
> NIC is separate and large work.
> 
> Not sure that to do.
> 

Friendly ping

-- 
wbr, Kirill

