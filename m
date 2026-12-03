Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE1C606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=MX9c4vwr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2cn-000340-Lj; Thu, 03 Dec 2026 03:57:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xZ2cj-00033Z-KL
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:57:05 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xZ2ch-00030m-2o
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:57:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796288218; bh=vBTHkS+AZ9gLp9wy/HzxREtUjKbPGDnqkr4TYRVkKP8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=MX9c4vwr5u2ptaKA3QnsyewH/Cgde9UpPzSntYzoId8aHmcdEGzhukxxbAQFWIhSA
 bkjLpLPtSItUILLV8q/auuKc5zS+TYX81NhRHOMILBQ1H7zUZ8aw13Whq/vAE7z/oy
 3gCBpSmUR1Ym28bPyjtJgSZgEieShumelyNRQTJztc8PeWbqaBsk6b2Cv/EOERqBa4
 ++64e+Etsm/eDmC+nDnp2gGzYZrdo65FA3YXXT4I9w7rS/REQqxOMcOZWcJxXwKi+1
 o5YpHSLqRRn4m9GkTR9Wrw26JbKlTpr8XtvsZDRXgYaiy9G0jx4i+7LrNMqONkSIad
 2f1zgopLjr4cQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id BA1661EC4B8;
 Thu, 03 Dec 2026 11:56:58 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id AB32746EB0E;
 Thu, 03 Dec 2026 11:56:58 +0300 (MSK)
Message-ID: <58d3179f-952f-4ee5-9106-4bddd3c8db89@tls.msk.ru>
Date: Thu, 3 Dec 2026 11:56:58 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 0/4] Hppa fixes patches
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: "Kirill A . Korinsky" <kirill@korins.ky>, Helge Deller <deller@gmx.de>
References: <20261201232154.3178-1-deller@kernel.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261201232154.3178-1-deller@kernel.org>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 02:21, Helge Deller wrote:
...
> target/hppa patches
> 
> Add the missing FREM asm instruction to fix OpenBSD, and
> one fix for goto_tb which prevented boot of some versions
> of HP-UX 10.20 on B160L (issue #4835).
> 
> ----------------------------------------------------------------
> 
> Kirill A. Korinsky (4):
>    target/hppa: Emulate FREM
>    target/hppa: Defer PA7300LC FCNVFF on NaNs
>    target/hppa: Defer PA7300LC multiply assists
>    target/hppa: Fix tcg_gen_goto_tb assertion

Hi!

Which changes from the above 4 should not be picked up for the
currently active stable qemu series?

The first 3 does not apply neither to 10.0.x nor to 11.1.x,
but the last one applies cleanly.  I'm not sure it's worth
the effort to back-port the first 3.  The main omission
seems to be

   508cfc77153 target/hppa: restore lazy FPU context isolation

which, when picked up too, makes everything to apply cleanly,
and this one feels like a bugfix too.

Or do we not care about hppa in stable series, especially in
older stable qemu series like 10.0.x?

Thanks,

/mjt

