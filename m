Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D536606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=ucPGtjR5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdotY-00070M-7y; Wed, 16 Dec 2026 08:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xdotQ-0006yY-42; Wed, 16 Dec 2026 08:18:04 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xdotL-0001kf-2N; Wed, 16 Dec 2026 08:18:02 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 7836260C0AB;
 Wed, 16 Dec 2026 14:17:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797427072;
 bh=cuuQg7lc5qS9yDSHbRcWzTU63Q6lH73ly/gOk54MNNw=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=ucPGtjR5PoXgDyqQkCX/j/Gsig19PxsHGxHd1sWrvRIhjCDbzHnPgOicpTIu2gg6H
 Gibfa8d8zAAraZapKWF3tH1iNhXsSAoHsTdyAeeev1yH2muZGDL8CrruB1KLkLlrVy
 QQQ2BrX4hJyriPRvtb9DNnveKi6g2E96f/RgLHwCGr/NY7GKJc0o+HQXnkr7tPAjec
 b3okSqrO5tMEd/UR14VL7hNd06K+oCO5XrHOIqoD5uF2/yKJAx8dyu71uVIJBClCsW
 hz17HzO0Qx1j4mhoyhSC1ve56A6FISH06xIjHy1DaU/6/Pbo3il8HJcxwawB71rOT5
 62StYkRPcncHw==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id 9NwgI79KMeJ3; Wed, 16 Dec 2026 14:17:50 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 5775860C0A6; Wed, 16 Dec 2026 14:17:50 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 55733139BDE;
 Wed, 16 Dec 2026 14:17:50 +0100 (CET)
Date: Wed, 16 Dec 2026 14:17:50 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Chinmay Rath <rathc@linux.ibm.com>
cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, harshpb@linux.ibm.com, 
 milesg@linux.ibm.com
Subject: Re: [PATCH 0/7] target/ppc: CPU code refactor
In-Reply-To: <20261216115615.1612422-1-rathc@linux.ibm.com>
Message-ID: <34f14731-44f9-31e3-df8b-1220b4161507@eik.bme.hu>
References: <20261216115615.1612422-1-rathc@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Chinmay Rath wrote:
> The cpu_init.c file is about 8000 lines long as of now and consists of
> a myriad list of functions that can be categorized into specific types.
> This series aims to split/refactor cpu_init.c into multiple smaller files
> based on the functionality of routines and the CPU type for better maintainability.
>
> Split details :
> 1. Routines initializing exception vectors into a new file; ~ 500 lines.
> 2. Routines registering SPRs for CPUs into 3 new files. One for book3s
>   32 bit, book3s 64 bit and embedded cpus each; ~ 500, 1000 and 1000
>   lines respectively.
> 3. Routines initializing processors and CPU family definitions into 3
>   files. One for book3s 32 bit, book3s 64 bit and embedded cpus each;
>   ~ 2000, 900 and 1000 lines respectively.
>
> New length of cpu_init.c is ~1100 lines.
>
> The series does no functional change.
>
> Since the new files are under target/ppc, there is no need to update the
> MAINTAINERS file. They by default fall under the PowerPC TCG CPUs module.
>
> Since the new files are splits from an existing file, I have retained
> the license boilerplate header of the original file in all the new
> files. SPDX license identifier is added, mentioning LGPL-2.1-or-later,
> as indicated in the original file's license boilerplate header.
>
> The checkpatch script judges one ERROR and one WARNING due to this, but
> mentions that this is permissible in case of code derived from a source
> file with an existing declared license, which is precisely the case in
> this series.
>
> Refactor efforts are assisted by AI.
>
> Chinmay Rath (7):
>  target/ppc: cpu_init_excp: split out exception vector initializers
>  target/ppc: cpu_spr_book3s32: split out classic 32-bit SPR register
>    initializers
>  target/ppc: cpu_spr_embedded: split out embedded SPR register
>    initializers
>  target/ppc: cpu_spr_book3s64: split out Book3S 64-bit SPR register
>    initializers
>  target/ppc: cpu_proc_book3s32: split out classic 32-bit CPU proc
>    initializers
>  target/ppc: cpu_proc_embedded: split out embedded CPU proc
>    initializers
>  target/ppc: cpu_proc_book3s64: split out Book3S 64-bit CPU proc
>    initializers
>
> target/ppc/cpu_init.c          | 6667 +-------------------------------
> target/ppc/cpu_init.h          |    5 +
> target/ppc/cpu_init_excp.c     |  498 +++
> target/ppc/cpu_init_excp.h     |   50 +
> target/ppc/cpu_proc_book3s32.c | 1939 ++++++++++
> target/ppc/cpu_proc_book3s64.c |  840 ++++
> target/ppc/cpu_proc_embedded.c |  998 +++++
> target/ppc/cpu_spr_book3s32.c  |  572 +++
> target/ppc/cpu_spr_book3s32.h  |   38 +
> target/ppc/cpu_spr_book3s64.c  |  943 +++++
> target/ppc/cpu_spr_book3s64.h  |   78 +
> target/ppc/cpu_spr_embedded.c  | 1047 +++++
> target/ppc/cpu_spr_embedded.h  |   51 +
> target/ppc/meson.build         |    7 +
> 14 files changed, 7084 insertions(+), 6649 deletions(-)

We could do this but I'm not sure we should. The cpu_init.c file is indeed 
looks a bit big but it's fairly simple and rarely needs looking at or 
modifying. Splitting it removes static from functions that otherwise may 
be inlined or optimised by the compiler if compiled together with their 
usage; after splitting it needs to compile more files which may take 
longer and be less optimised. Also if somebody has out of tree changes 
this forces them a rebase or makes it harder to pick those changes if we 
want to upstream them. And after this split we have more lines than 
before. So all in all I think we should leave this alone even if AI makes 
it simple to make such changes. I don't see how this would make it easier 
to maintain these functions other than you need to scroll less.

Regards,
BALATON Zoltan

