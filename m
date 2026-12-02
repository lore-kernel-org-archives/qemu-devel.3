Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A7D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=BOeFX8Xi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYi0r-0002Kp-59; Wed, 02 Dec 2026 05:56:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYi0p-0002KB-EI; Wed, 02 Dec 2026 05:56:35 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xYi0n-0005HV-6B; Wed, 02 Dec 2026 05:56:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796208982; bh=hm6hXaS50ft0MJ1/Jxdqi9bO17/hvtXhRii90U1ccz4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=BOeFX8Xift3bORWJCbuvPjMvTBv1+qEkJ8dM9wH0I8CSek+8ECf92BCaELKOf1GkM
 5BzBXQQ4RnbUVPC1EAwg3kkdTVmsxQqpc9VAZRSjME/qDT+XCEfHDDJy/lXmm7VguP
 yyf5KS1YAWM7kyb5gNCqG9o80iiVS1LZCAGzAQaBluThARMXc/CyT+DxXxbfG2RDGd
 DmWAZiHaBnHF+Lx5o3cGg7h+uXmC4AWg7xxhTD7RyUihvmtkb+Mql8c6iF3kHXclZU
 S+Mm0+ay4YTB4ED9MSlBREca0p9TVtnhKnm0zNFtXpvEjTdVlH8C9Gl0/VVLaBLmtC
 lLZONp8eJO30g==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 68B3B1EC0A0;
 Wed, 02 Dec 2026 13:56:22 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 38EE146E28B;
 Wed, 02 Dec 2026 13:56:22 +0300 (MSK)
Message-ID: <272b462e-a5f0-49b2-ad34-b6261cf2e724@tls.msk.ru>
Date: Wed, 2 Dec 2026 13:56:22 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] qemu-vmsr-helper: Actually drop privileges
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>, Anthony Harivel <aharivel@redhat.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261130125615.728947-1-clg@redhat.com>
 <20261130125615.728947-2-clg@redhat.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261130125615.728947-2-clg@redhat.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 15:56, Cédric Le Goater wrote:
> The uid and gid parsed from -u/--user and -g/--group are never used.
> clang 23 reports them as -Wunused-but-set-global:
> 
> ../tools/i386/qemu-vmsr-helper.c:59:12: error: variable 'uid' set but not used [-Werror,-Wunused-but-set-global]
>     59 | static int uid = -1;
>        |            ^
> ../tools/i386/qemu-vmsr-helper.c:60:12: error: variable 'gid' set but not used [-Werror,-Wunused-but-set-global]
>     60 | static int gid = -1;
>        |            ^
> 2 errors generated.
> 
> The warning hides a real bug: drop_privileges() never calls
> capng_apply() and never switches to the requested user. Call
> capng_change_id() before capng_apply() so CAP_SYS_RAWIO survives the
> uid change.
> 
> Fixes: 84369d762127 ("tools: build qemu-vmsr-helper")
> Cc: Anthony Harivel <aharivel@redhat.com>
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   tools/i386/qemu-vmsr-helper.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)

This feels like a good candidate for the stable qemu series,
and maybe even worth a CVE?

(I'm picking it up for the stable series).

Thanks,

/mjt

