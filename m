Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D51606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=lcLgsmSo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaXWG-00045e-QY; Mon, 07 Dec 2026 07:08:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xaXWC-00045J-QU; Mon, 07 Dec 2026 07:08:32 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xaXW7-0001ju-4v; Mon, 07 Dec 2026 07:08:30 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id B7FA460C16B;
 Mon, 07 Dec 2026 13:08:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1796645302;
 bh=gkC0Ic21zQ9yGtoMouL66g0QLwYN51YmyRwvkrugXR4=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=lcLgsmSop7fDub+d/rGJ195O95CUlP/M6rIHz0eZZjvSj5y3hljt6SdolwNi72vd0
 5QkW6bmbPPsAN94yFJeLDCBdwZo1Y5lm7wO2whECynfeTDm1+xRrhCACK8hPTVENkn
 qfNFAFHqdcC17ijep6kY5pxZ3QzSzbqpyUQPgPd8RzblwQScuYhZTmuaI78UaymGBA
 eS783IaO+T96Pr8rPq1e/StiQHETXVdAWYx0aCY2yG6Z5pBnkgWUef12seDDBuPvYp
 oA06vjjahvMNQyrUA4wCl1JEqYxw2YboR+oQ+PYyCu8VSu6gPZTxZkcIdXAksg6fFF
 rKeWhe3++hmkw==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id QF2WBVPXVjz0; Mon,  7 Dec 2026 13:08:20 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 2FE3560C167; Mon, 07 Dec 2026 13:08:20 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 2E54D13993B;
 Mon, 07 Dec 2026 13:08:20 +0100 (CET)
Date: Mon, 7 Dec 2026 13:08:20 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: "quintin.kong" <quintin.kong@foxmail.com>
cc: qemu-devel <qemu-devel@nongnu.org>, qemu-ppc <qemu-ppc@nongnu.org>
Subject: Re: [PATCH] linux-user/ppc: Report SEGV_ACCERR for permission faults
In-Reply-To: <tencent_892A8E2649C7B3F39D60CE390D8D63EFD106@qq.com>
Message-ID: <e790ab21-b66f-4bb5-e9f4-abe1f4e4b154@eik.bme.hu>
References: <tencent_892A8E2649C7B3F39D60CE390D8D63EFD106@qq.com>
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026, quintin.kong wrote:
> On PPC64LE, a write to a read-only page reports SEGV_MAPERR instead of SEGV_ACCERR.
>
> My fix: Using the maperr flag in ppc_cpu_record_sigsegv() to record DSISR_NOPTE or DSISR_PROTFAULT and checking the protection bit in the Linux-user signal handler so permission faults report SEGV_ACCERR and unmapped accesses still report SEGV_MAPERR.
>
> I added a regression test that writes to writable, read-only, PROT_NONE, and unmapped memory. It fails on unpatched QEMU and passes with the fix on PPC64LE and 32-bit PowerPC.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5127
> AI-used-for: partial code and tests.
> Signed-off-by: Quintin <quintin.kong@foxmail.com>
>
>
> ---
>
> diff --git a/linux-user/ppc/cpu_loop.c b/linux-user/ppc/cpu_loop.c
> index 7c53e25a..ca7fa04d 100644
> --- a/linux-user/ppc/cpu_loop.c
> +++ b/linux-user/ppc/cpu_loop.c
> @@ -94,9 +94,9 @@ void cpu_loop(CPUPPCState *env)
>             break;
>         case POWERPC_EXCP_DSI:      /* Data storage exception                */
>         case POWERPC_EXCP_ISI:      /* Instruction storage exception         */
> -            /* FIXME: handle maperr in ppc_cpu_record_sigsegv. */

This patch only seems to fix user mode. Does it already work properly for 
system emulation (in which case the commit message should be clarified 
that the problem is only in user mode) or if system emulation still has 
the same issue should this comment be left here saying that? I guess I 
could try the test case in system emulation but it's easier to ask.

Regards,
BALATON Zoltan

