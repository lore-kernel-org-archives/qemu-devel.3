Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3E6606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=korins.ky header.i=@korins.ky header.a=rsa-sha256 header.s=20240125rsa header.b=Bfp8R+6v;
	dkim=fail reason="signature verification failed" header.d=korins.ky header.i=@korins.ky header.a=ed25519-sha256 header.s=20240125ed25519 header.b=KBh599Ww
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdxFl-0003GC-08; Wed, 16 Dec 2026 17:13:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xdxFf-0003Cf-IZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 17:13:36 -0500
Received: from mx1.catap.net ([2a01:4f8:271:125e::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xdxFc-0007Sw-9z
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 17:13:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=20240125rsa; cv=none; d=mx.catap.net; b=axS3BuJ
 xPzH3O9pa5XuZPM4ayI1PIe29kzUUqsgF8IfaH+4Zc5so4FNiaWo1S+ZAEnI71QO7OIgNU
 5RhzHZWVuj8w/sfcoNKNcwvqSX1MZoxLxm7YGec+7eahF/6tZRxJkjHGcnYmTxDw3TThDU
 +eaoPxs7SZhXHJdpwaAnHQFj6u4/iMhY/B4vs5FHhRbw60YljEYEBLrK9OnwapxcDdbCV/
 srvRQx6zuOraiXv7/snfDKJyt0jcxmUtlsW5H8c1WOUIoEOfBEh1Tgv6AWLo6TT3AMpwkR
 i3KQL2+niWyLlu6AnI+aUAQW2DbDRTapozldgcUJc7A3+sxYr/bBsEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; s=20240125rsa; c=simple/simple; bh=a
 H89zXX478uZjMRlrpGsLBUIAkH3jBf3UMIMgRFXmTY=;
 h=references:in-reply-to:
 subject:to:from:date:dkim-signature:dkim-signature; d=mx.catap.net; b=
 EYC6LFhnsONSEXhylYxpaJspLg0MH9IOByVKeWMGsbKHgnHP2iMTxbG+IR8Yldx4U1lfxk
 p3S5a9H8HN1Wpi3egycUT6NIv3zLOqYcX3qZ6RvjyyFu12BVipmZlQh4uPAzqDgBg/gVRB
 QiGjDI5yvXn+WhBqtcZwemn+xozA/XsqBtCVxILWsCmjZNNpdKqvx5YwOTt1idbfb+4Wpm
 PuIr+zUBPoB7w4FFBdS1BMudx8//i77VyVbFs6KpKNUdY0FTx2qhj3a7H19yt3ybrPoEtY
 0hFDOanaMBQ+7vo/9YK/j9vtafP/ofKFtazcYmb6U2pKwLlVkZlIOtgbfZCKPg==
ARC-Authentication-Results: i=1; mx.catap.net; dkim=pass
 header.s=20240125rsa header.d=korins.ky header.a=rsa-sha256 
 header.b=Bfp8R+6v; dkim=pass header.s=20240125ed25519 
 header.d=korins.ky header.a=ed25519-sha256 header.b=KBh599Ww;
 arc=none; iprev=pass; spf=none
 smtp.helo=postmaster@matebook.home.arpa; spf=softfail
 smtp.mailfrom=kirill@korins.ky
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=20240125rsa; bh=aH89zXX4
 78uZjMRlrpGsLBUIAkH3jBf3UMIMgRFXmTY=; h=references:in-reply-to:
 subject:to:from:date; d=korins.ky;
 b=Bfp8R+6v1yW/JgSjDCqZn2/aa06bT7NRy
 FibA8D7VBQ6ExIDCWTKoLFXbbLMRKrsNdtz4hkNEJoKD8lIDCnZLKRh675YvVlGgaxvqTK
 1xI3SkojPKXUBnfCxO+/k5IS98K8C3zVwbmBe4KQwH72ZC8nFs6FzZx9Nzg2J5HM3i/hoB
 cCdIr6xwFcse0w76ZpHrPGkAZqUUbYUBRpt8XsbFGltOHdWLTyIdBoF+U3jmmWvYScsROX
 hKRjClM8iEzq3oNWYrMJuhJ7CqEzqiO3C9XGb6UEocpEx7nFnzgikDd89eDgJikR7VuCXR
 5op8tnSt/BxDjHM0mhrjmAC+fQiiA==
DKIM-Signature: v=1; a=ed25519-sha256; c=simple/simple; s=20240125ed25519;
 bh=aH89zXX478uZjMRlrpGsLBUIAkH3jBf3UMIMgRFXmTY=; h=references:
 in-reply-to:subject:to:from:date; d=korins.ky; b=KBh599Ww7sKYhYOtCjdk1
 I6lMDLwmcGIjnQx5mujTWfdnRNW64Q9EcGcWYDznw9cS7tPNx2hNmxkkH19Q6SmCw==
Received: by mx1.catap.net (OpenSMTPD) id c006c620;
 Wed, 16 Dec 2026 23:13:27 +0100 (CET)
Received: by matebook.home.arpa (OpenSMTPD) id b0e1af27;
 Wed, 16 Dec 2026 23:13:26 +0100 (CET)
Date: Wed, 16 Dec 2026 23:13:26 +0100
Message-ID: <87a4m4x4ah.wl-kirill@korins.ky>
From: Kirill A. Korinsky <kirill@korins.ky>
To: philmd@oss.qualcomm.com, pbonzini@redhat.com, philmd@mailo.com,
 mst@redhat.com, aurelien@aurel32.net, jiaxun.yang@flygoat.com,
 arikalo@gmail.com, qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org, Kirill A. Korinsky <kirill@korins.ky>
Subject: Re: [PATCH v8 02/26] target/mips: fix MIPS64 segment access checks
In-Reply-To: <874icqv2dx.wl-kirill@korins.ky>
References: <20261113214926.98536-1-kirill@korins.ky>
 <20261113214926.98536-3-kirill@korins.ky>
 <c0c6e448-bddd-4593-a041-4ba8ad41981d@oss.qualcomm.com>
 <795f7e08-67d0-4544-ba89-f283a0e52339@oss.qualcomm.com>
 <874icqv2dx.wl-kirill@korins.ky>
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
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 06 Dec 2026 16:45:46 +0100,
Kirill A. Korinsky <kirill@korins.ky> wrote:
> 
> On Mon, 16 Nov 2026 10:14:51 +0100,
> Philippe Mathieu-Daudé <philmd@oss.qualcomm.com> wrote:
> > 
> > On 16/11/26 10:13, Philippe Mathieu-DaudÃ© wrote:
> > > On 13/11/26 22:45, Kirill A. Korinsky wrote:
> > >> From: "Kirill A. Korinsky" <kirill@korins.ky>
> > >> 
> > >> The xuseg and xsseg checks only tested UX and SX respectively; kernel
> > >> and supervisor accesses must instead use the mode bit that applies to
> > >> the current execution mode.
> > >> 
> > >> Allow supervisor and kernel mode to use xuseg when SX or KX is set, and
> > >> allow kernel mode to use xsseg when KX is set.
> > >> 
> > >> Signed-off-by: Kirill A. Korinsky <kirill@korins.ky>
> > >> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> > > 
> > > Now that I found the Octeon CN71XX manual I couldn't verify this claim
> > > so I'm putting this patch on hold (along with my R-b).
> > 
> > (I had the description reworded as:)
> > 
> >   target/mips: Fix MIPS64 xuseg/xsseg access checks per mode
> > 
> >   xuseg and xsseg checked only UX and SX, regardless of mode. Check
> >   the extension bit that matches the current mode: UX for user, SX for
> >   supervisor, KX for kernel (xuseg), and SX or KX as above for xsseg.
> > 
> >   Commit 480e79aedd32 fixed xkphys but left these two segments
> >   unchanged.
> >
> 
> I completley lost about that patch.
> 
> Shall I drop it? Shall I keep it with your wording but without your Reviewed-by?
>

Ping here as well

> > >> ---
> > >>   target/mips/system/physaddr.c | 8 +++++---
> > >>   1 file changed, 5 insertions(+), 3 deletions(-)
> > >> 
> > >> diff --git a/target/mips/system/physaddr.c b/target/mips/system/
> > >> physaddr.c
> > >> index 523197f020..b9f44c27bc 100644
> > >> --- a/target/mips/system/physaddr.c
> > >> +++ b/target/mips/system/physaddr.c
> > >> @@ -145,7 +145,9 @@ int get_physical_address(const CPUMIPSState *env,
> > >> hwaddr *physical,
> > >>   #if defined(TARGET_MIPS64)
> > >>       } else if (address < 0x4000000000000000ULL) {
> > >>           /* xuseg */
> > >> -        if (UX && address <= (0x3FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> > >> +        if (((user_mode && UX) || (supervisor_mode && SX) ||
> > >> +             (kernel_mode && KX)) &&
> > >> +            address <= (0x3FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> > >>               ret = env->tlb->map_address(env, physical, prot,
> > >>                                           real_address, access_type);
> > >>           } else {
> > >> @@ -153,8 +155,8 @@ int get_physical_address(const CPUMIPSState *env,
> > >> hwaddr *physical,
> > >>           }
> > >>       } else if (address < 0x8000000000000000ULL) {
> > >>           /* xsseg */
> > >> -        if ((supervisor_mode || kernel_mode) &&
> > >> -            SX && address <= (0x7FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> > >> +        if (((supervisor_mode && SX) || (kernel_mode && KX)) &&
> > >> +            address <= (0x7FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> > >>               ret = env->tlb->map_address(env, physical, prot,
> > >>                                           real_address, access_type);
> > >>           } else {
> > > 
> > > 
> > 
> 
> -- 
> wbr, Kirill

-- 
wbr, Kirill

