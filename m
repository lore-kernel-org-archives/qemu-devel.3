Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C342606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=XSECi18x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJtC-0006rP-GC; Thu, 17 Dec 2026 17:23:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEdo-0001S4-8w; Thu, 17 Dec 2026 11:49:10 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEdE-0005nr-DE; Thu, 17 Dec 2026 11:47:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797520457; bh=g2IGBLRS2tlkJuXuzGg0+pALQ7P+awRppceswP7M+NM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=XSECi18x+7nwPAhu0q/bhAN02qtkCK3cOHPqAc1vhyBMnQru8rCHCwAEkx8m1vetm
 aurqcWGz1xssh7Hk1yveUlBc2T+ejFrj+ZLY/4pTRLJpUjpk/OTG/AyFRQQLXF0tTL
 eqGzLdvNePIRZ42OoX4pfoJkzhXB2pb2bDRnDCR4Wm/7/vlvzEw4riMFVwoJ1QA/RC
 lGidHMxb/EJGVdp7ogndbJ8Cf5RxrVgFELpUp7vOrQKBCgXkVNj1UwpTc6tLDGS6c7
 ElJRh0yttCGZ2R5Itb0N4o5ycIhoYWjmsDMKm+aQ6r9FumE51Szvn3XPgyZbbt17kR
 EI/zBtPw58Kxg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 5448B1F09CB;
 Thu, 17 Dec 2026 18:14:17 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 2ED8647B75F;
 Thu, 17 Dec 2026 18:14:17 +0300 (MSK)
Message-ID: <6ace210b-07fd-4b14-a896-99e5a514c767@tls.msk.ru>
Date: Thu, 17 Dec 2026 18:14:16 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/11] hexagon: qfloat fixes
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 18:49, Brian Cain wrote:
> When running more comprehensive tests, some HVX QFloat issues were
> discovered.  The implementation of QFloat has very significant per
> DSP-arch-revision behavior changes which were overlooked when testing against
> only the newest DSP architecture revision.
> 
> Brian Cain (11):
>    target/hexagon: fix the pre-v79 QFloat ops
>    target/hexagon: fix the zero of v79+ QFloat ops
>    target/hexagon: fix the rounding of negative v79+ QFloat results
>    target/hexagon: fix the exponent of a negative power of two in QFloat
>    target/hexagon: fix QFloat overflow at the largest exponent
>    target/hexagon: fix the QFloat to subnormal IEEE rounding
>    tests/tcg/hexagon: add a QFloat sweep and an hf round trip test
>    target/hexagon: pass hvx_fp_status to HVX int-to-hf conversions
>    tests/tcg/hexagon: fix the qf32 test of qfloat_v81 with some compilers
>    target/hexagon: fix vilog2 of a negative qf16 NaN or Inf
>    target/hexagon: fix vmax and vmin of NaNs

I'm picking up this whole series for qemu-stable (11.2.x).
 From 11 patches, only 2 hasn't been Cc'ed to qemu-stable:

  07/11 tests/tcg/hexagon: add a QFloat sweep and an hf round trip test
  09/11 tests/tcg/hexagon: fix the qf32 test of qfloat_v81 with some compilers

it feels like both are okay in the stable series too.
Please let me know if I shouldn't do that :)

Thanks,

/mjt

