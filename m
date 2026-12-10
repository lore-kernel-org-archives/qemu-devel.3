Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B0D606A695
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=go55gldQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkIm-00028C-Ez; Thu, 10 Dec 2026 14:59:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xbkIk-00027s-2M; Thu, 10 Dec 2026 14:59:38 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xbkIh-0002Cc-Ob; Thu, 10 Dec 2026 14:59:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796932771; bh=Ku/s44ywJUqnrh+XKemBes+UCd03LZraAOgFpqOtJ+g=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=go55gldQaD1rZXXbx1mNyFW4cpDRqd/tg0TLY0PWiSgzydFRZHL86rJtiL9nf+Khe
 Ir7xdVp1cKxVOFMl/3wVCIMWxKJ8gllJUxefT3RMFbjrYjy3eF6RkZ4vrqqBbhcZww
 k6DZjQLD1ka6g+12dnvIkMYEyIBBeGBmszpiA92/XYYdyrb9T4O64yImT66s6AwsYR
 nlpn7xzn0CNU071cEj+SbI3dxaoFvHPatsG41ILwF4Tc7Sci2wklf+cQ98YVjzm1V4
 szeXaKKjbe4QJY6dFWqEXMBYhqwQ7CUk5fFOmHZWjAB56lZ3D9ACux9hHii9uPktO0
 sFDOZ8pj2NWtg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id DD6291EEB48;
 Thu, 10 Dec 2026 22:59:31 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id C911A475925;
 Thu, 10 Dec 2026 22:59:31 +0300 (MSK)
Message-ID: <d8c04eb0-c423-41f6-884f-ddcdab259dc6@tls.msk.ru>
Date: Thu, 10 Dec 2026 22:59:31 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/ufs: Complete rejected query requests with OCS SUCCESS
To: nayeoni.kim@samsung.com, "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, "farosas@suse.de" <farosas@suse.de>,
 "lvivier@redhat.com" <lvivier@redhat.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <CGME20261113042310epcms2p7ebd28a583ec7a5b7af016f674d88d63c@epcms2p7>
 <20261113042310epcms2p7ebd28a583ec7a5b7af016f674d88d63c@epcms2p7>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261113042310epcms2p7ebd28a583ec7a5b7af016f674d88d63c@epcms2p7>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/13/26 07:23, Nayeon Kim wrote:
> When the device rejects a QUERY REQUEST, ufs_exec_query_cmd() puts the
> Query Response code in the QUERY RESPONSE UPIU but also returns
> UFS_REQUEST_FAIL, so the UTRD OCS becomes INVALID COMMAND TABLE
> ATTRIBUTES. A rejected query is a device response, not a host
> controller error. UFSHCI states that the QUERY RESPONSE UPIU completes
> the request.
> 
> A Linux guest reads the Query Response code only when OCS is
> SUCCESS, so it sees every rejected query as a transfer error.
> 
> Report query failures only in the Query Response field and update the
> qtest expectations. The tests still check each Query Response code.
> 
> Signed-off-by: Nayeon Kim <nayeoni.kim@samsung.com>
> ---
>   hw/ufs/ufs.c           |  3 ---
>   tests/qtest/ufs-test.c | 26 +++++++++++++-------------
>   2 files changed, 13 insertions(+), 16 deletions(-)
I'm picking this one up for the currently active qemu stable series
too.  Please let me know if I shouldn't.

Thanks,

/mjt

