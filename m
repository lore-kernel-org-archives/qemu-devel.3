Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B594606A331
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=eGg+8BTn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkMM-0002nv-Fg; Thu, 10 Dec 2026 15:03:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xbkLm-0002jA-84; Thu, 10 Dec 2026 15:02:54 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xbkLk-0000bF-Cn; Thu, 10 Dec 2026 15:02:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796932959; bh=k4qsXqoRmGAp1r78jKpB8RnDBl7RPZNjFr7UE1JQLgQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=eGg+8BTn82mIjzu7zdTpvTGSNMZGqAMl5EqJPiK6uhi+ww+IwGbPQpo+giWJf29WJ
 JYh93tKcT0eJoXPhxMulN7eTgilnMakx0DzxeKR9gPo3vi0vZG3AfTMo4h+t+o+veI
 lgQ9ngYEQb9267VHxO86GkJQ+6MAdJr0r+rirGJpNALxmUhN9N2DoLONQZARcjL59F
 5q99BmKa9+PytU/KUzilO0raDO0ORaVhL2jLZAVr+f0MEqhtpgJQsvvxB3jdoNRZck
 dYfqz17w+nBfXovjys5Ae/HVica/3S3HRXaJVR5T4FMeQKe7ATaF7T79Aaa9h6UF02
 TSgeZH8aMOKcg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E37861EEB54;
 Thu, 10 Dec 2026 23:02:39 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D5D8C47592B;
 Thu, 10 Dec 2026 23:02:39 +0300 (MSK)
Message-ID: <9183c798-d650-4704-81c2-98f10d44e5d5@tls.msk.ru>
Date: Thu, 10 Dec 2026 23:02:39 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/i386: report hyper-v crash info for KVM guests
To: marcandre.lureau@redhat.com, qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, Zhao Liu <zhao1.liu@intel.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261201140155.3589109-2-marcandre.lureau@redhat.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261201140155.3589109-2-marcandre.lureau@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 17:01, marcandre.lureau@redhat.com wrote:
> From: Marc-André Lureau <marcandre.lureau@redhat.com>
> 
> Commit 56d89db2cfd8 made the hyper-v block part of the else branch of
> the SEV check. It is therfore only reached when KVM is disabled, so KVM
> guests always report GUEST_PANICKED without the crash MSR details.
> 
> Fixes: 56d89db2cfd8 ("target/i386: convert SEV-ES termination requests to guest panic events")
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

I'm picking this up for stable-11.1 too, - maybe not a very important
change but it brings some correctness back.   Please let me know if I
shouldn't.

Thanks,

/mjt

