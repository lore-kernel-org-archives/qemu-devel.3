Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1585F606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=korins.ky header.i=@korins.ky header.a=rsa-sha256 header.s=20240125rsa header.b=xvXTHdMR;
	dkim=fail reason="signature verification failed" header.d=korins.ky header.i=@korins.ky header.a=ed25519-sha256 header.s=20240125ed25519 header.b=9H6jJ+E3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaERB-0000Rv-00; Sun, 06 Dec 2026 10:46:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xaEQz-0000P9-JK
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 10:45:54 -0500
Received: from mx1.catap.net ([162.55.82.72])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kirill@korins.ky>) id 1xaEQx-0000Fr-Py
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 10:45:53 -0500
ARC-Seal: i=1; a=rsa-sha256; s=20240125rsa; cv=none; d=mx.catap.net; b=xgMopRZ
 ZZRyHG8A8WJsMsdpQ9Cm/LdqwE0uvvVOuT4tnZSBjtyyW4iuxkRdt2328oUmqVczb/W4E6
 cpc/Pbf8kXcf5oeuqjWMMdvQB8KePnxPKp6Mus4XCUZ3AhgdwAIs7vk72YhQFXMeEkZdQw
 qZCARcjUztsGzk2SSvlCpzmWwa3ZmBBh6UxAX3C7c/GaEU+E4bxteUbMrk2tWIo2ybWTl7
 xeYSnTgzNtaxIIJ9RVlOhAroNmm1ajHBz7yVtCn/Enigt+Vx4Fvz6ipyGZTqzW2/0JsnaD
 d6e6GHHIPkWoEqEfDjGoRKKTR/uZ+VPPcM1/b0zyzzWY+w0OdqgD9Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; s=20240125rsa; c=simple/simple; bh=s
 SyGJpbpUcD3iIxbtiBYFKxPSf2+EAoTXIReqtT+OdY=;
 h=references:in-reply-to:
 subject:cc:to:from:date:dkim-signature:dkim-signature; d=mx.catap.net;
 b=HylqGXHTdThauhigQ26IiqTjybmVJyBiFLZnT7lFYQ89iIbaftOM/XyNzH8+TY6eP9ND
 pvw8H2D2WAl1Erw3ppjCguUS9iA04tXrtbbx9LeHBnIFrJrknJPcwQ6SqW2jCvBPQPF7Do
 Y9kN6CFb+SsWjV1LvjURcPaUrnip/X6MAobldmCwrF///4BZai7p5SGmAoUPI+Y/5Yf3Wz
 NhZE6h14AalaouX/WZH00JZTfXSC346yvgy2fX9tom/j7kyOjDLG5I0eKsPHTo0ejYQdpC
 jHDXQtknXTiF3CoSi7OSKw5rd26ZvwPcttyAvi/nfwkBtBGNhrHp4if4bmf945qw==
ARC-Authentication-Results: i=1; mx.catap.net; dkim=pass
 header.s=20240125rsa header.d=korins.ky header.a=rsa-sha256 
 header.b=xvXTHdMR; dkim=pass header.s=20240125ed25519 
 header.d=korins.ky header.a=ed25519-sha256 header.b=9H6jJ+E3;
 arc=none; iprev=pass; spf=none
 smtp.helo=postmaster@matebook.home.arpa; spf=softfail
 smtp.mailfrom=kirill@korins.ky
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=20240125rsa; bh=sSyGJpbp
 UcD3iIxbtiBYFKxPSf2+EAoTXIReqtT+OdY=; h=references:in-reply-to:
 subject:cc:to:from:date; d=korins.ky;
 b=xvXTHdMRu60VARgLGN9j8L184I0OVn
 uMHaCPUfoElrMnt7nmfBm3R+ZaCFaqOvAyDyh+MmESybSLe2iEoIS2HvjrMrVgiAFgKPQR
 mDVJIPIJW5GU8XLs0jW6J39E2GM/QZ4ABFkcdo3lHLvMGn2LNQ3OTpZfpcibh9p6ImQ/qq
 BhbPbRCio7x80aEYpJc4NP7n/jpyNkGdVN548ukfMc+TiKj3Reb1znEVPvl6WB+kQ53rC7
 i8Hosh+4YM67/rHC8DQ4F+jCGq6eA0PV4Tf492nsp1yKYO1pde2Hx+wgUwnG7tyS/fdzn6
 l7IRu3uyaB+JeMEKRN4/W/229FOPQvZA==
DKIM-Signature: v=1; a=ed25519-sha256; c=simple/simple; s=20240125ed25519;
 bh=sSyGJpbpUcD3iIxbtiBYFKxPSf2+EAoTXIReqtT+OdY=; h=references:
 in-reply-to:subject:cc:to:from:date; d=korins.ky; b=9H6jJ+E3zAgIT/ZFrd
 Txp2TPAQbgsW/XsWwV+8owB+Ehm+waBdcERaMgJthFM2SkU8ScmUZLfzJJv/d/wY/8CQ==
Received: by mx1.catap.net (OpenSMTPD) id 34b4a58d;
 Sun, 6 Dec 2026 16:45:47 +0100 (CET)
Received: by matebook.home.arpa (OpenSMTPD) id 5aaa9052;
 Sun, 6 Dec 2026 16:45:46 +0100 (CET)
Date: Sun, 06 Dec 2026 16:45:46 +0100
Message-ID: <874icqv2dx.wl-kirill@korins.ky>
From: Kirill A. Korinsky <kirill@korins.ky>
To: Philippe =?UTF-8?B?TWF0aGlldS1EYXVkw6k=?= <philmd@oss.qualcomm.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,	Philippe =?UTF-8?B?TWF0aGlldS1E?=
 =?UTF-8?B?YXVkw6k=?= <philmd@mailo.com>,	"Michael S. Tsirkin"
 <mst@redhat.com>,	Aurelien Jarno <aurelien@aurel32.net>,	Jiaxun Yang
 <jiaxun.yang@flygoat.com>,	Aleksandar Rikalo <arikalo@gmail.com>,
 qemu-devel@nongnu.org,	Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH v8 02/26] target/mips: fix MIPS64 segment access checks
In-Reply-To: <795f7e08-67d0-4544-ba89-f283a0e52339@oss.qualcomm.com>
References: <20261113214926.98536-1-kirill@korins.ky>
 <20261113214926.98536-3-kirill@korins.ky>
 <c0c6e448-bddd-4593-a041-4ba8ad41981d@oss.qualcomm.com>
 <795f7e08-67d0-4544-ba89-f283a0e52339@oss.qualcomm.com>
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
Received-SPF: pass client-ip=162.55.82.72; envelope-from=kirill@korins.ky;
 helo=mx1.catap.net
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

On Mon, 16 Nov 2026 10:14:51 +0100,
Philippe Mathieu-Daudé <philmd@oss.qualcomm.com> wrote:
> 
> On 16/11/26 10:13, Philippe Mathieu-DaudÃ© wrote:
> > On 13/11/26 22:45, Kirill A. Korinsky wrote:
> >> From: "Kirill A. Korinsky" <kirill@korins.ky>
> >> 
> >> The xuseg and xsseg checks only tested UX and SX respectively; kernel
> >> and supervisor accesses must instead use the mode bit that applies to
> >> the current execution mode.
> >> 
> >> Allow supervisor and kernel mode to use xuseg when SX or KX is set, and
> >> allow kernel mode to use xsseg when KX is set.
> >> 
> >> Signed-off-by: Kirill A. Korinsky <kirill@korins.ky>
> >> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> > 
> > Now that I found the Octeon CN71XX manual I couldn't verify this claim
> > so I'm putting this patch on hold (along with my R-b).
> 
> (I had the description reworded as:)
> 
>   target/mips: Fix MIPS64 xuseg/xsseg access checks per mode
> 
>   xuseg and xsseg checked only UX and SX, regardless of mode. Check
>   the extension bit that matches the current mode: UX for user, SX for
>   supervisor, KX for kernel (xuseg), and SX or KX as above for xsseg.
> 
>   Commit 480e79aedd32 fixed xkphys but left these two segments
>   unchanged.
>

I completley lost about that patch.

Shall I drop it? Shall I keep it with your wording but without your Reviewed-by?

> >> ---
> >>   target/mips/system/physaddr.c | 8 +++++---
> >>   1 file changed, 5 insertions(+), 3 deletions(-)
> >> 
> >> diff --git a/target/mips/system/physaddr.c b/target/mips/system/
> >> physaddr.c
> >> index 523197f020..b9f44c27bc 100644
> >> --- a/target/mips/system/physaddr.c
> >> +++ b/target/mips/system/physaddr.c
> >> @@ -145,7 +145,9 @@ int get_physical_address(const CPUMIPSState *env,
> >> hwaddr *physical,
> >>   #if defined(TARGET_MIPS64)
> >>       } else if (address < 0x4000000000000000ULL) {
> >>           /* xuseg */
> >> -        if (UX && address <= (0x3FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> >> +        if (((user_mode && UX) || (supervisor_mode && SX) ||
> >> +             (kernel_mode && KX)) &&
> >> +            address <= (0x3FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> >>               ret = env->tlb->map_address(env, physical, prot,
> >>                                           real_address, access_type);
> >>           } else {
> >> @@ -153,8 +155,8 @@ int get_physical_address(const CPUMIPSState *env,
> >> hwaddr *physical,
> >>           }
> >>       } else if (address < 0x8000000000000000ULL) {
> >>           /* xsseg */
> >> -        if ((supervisor_mode || kernel_mode) &&
> >> -            SX && address <= (0x7FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> >> +        if (((supervisor_mode && SX) || (kernel_mode && KX)) &&
> >> +            address <= (0x7FFFFFFFFFFFFFFFULL & env->SEGMask)) {
> >>               ret = env->tlb->map_address(env, physical, prot,
> >>                                           real_address, access_type);
> >>           } else {
> > 
> > 
> 

-- 
wbr, Kirill

