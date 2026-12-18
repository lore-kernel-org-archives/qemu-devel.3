Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D00606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=Vn7e0weN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYvY-00079N-Tv; Fri, 18 Dec 2026 09:27:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeYvW-000794-3Y; Fri, 18 Dec 2026 09:27:18 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeYvT-0000Hc-RM; Fri, 18 Dec 2026 09:27:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797604033; bh=lxV1//Jk+jO/9KlgRXQ8fKZZun7Rlu6tCjJCeHZY36s=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Vn7e0weNj2uYOA8QkF43/aLrQOtwah2qK0/95UMCFWYVbcXbndbA4+AwnSaT/hIxS
 LcAW5qMizdvBGNjAIExoghmv9rvPBzUtq7Xxp4X6zRaVE4xVkq00vNP24No5mIV84h
 qm1MmhkHtvNElsW1lQBATGgN7QU9G+EFBSbhBxowmN2e+2/vErv3rM+U1ZQ5TzShdN
 T5JSVtkid8nUzyCJN+0gqQc9Rs4Q69uqrRkU0cfgjqw8xiHJHFLRo4VV6uujLW5f6H
 WKXSM+YklSrDxN5kq/UNraXOYOYolYA4g2+itjQJTQfHXiMmGG4HuLz3Yulc8Y6Buy
 YoYsTFo5ygRjw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 428331F1666;
 Fri, 18 Dec 2026 17:27:13 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 2D48A47C76A;
 Fri, 18 Dec 2026 17:27:13 +0300 (MSK)
Message-ID: <441b1ab0-fe0e-4249-836f-1a6ed024f7dd@tls.msk.ru>
Date: Fri, 18 Dec 2026 17:27:13 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] crypto: robustness fixes to handling of SM3 hash
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261102122343.3348956-1-berrange@redhat.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261102122343.3348956-1-berrange@redhat.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/2/26 15:23, Daniel P. Berrangé wrote:
> Note that patch 4 is best reviewed by applying to git and then using
> 'git show -b' to hide the huge whitespace indentation change.
> 
> Changed in v2:
> 
>   * Use array range initializer for setting default value
>   * Drop redundant countermeasures now we can gurantee a
>     correct default initializer value
>   * Drop SM3 conditions in tests
>   * Refactor tests to register one test per algorithm
> 
> Daniel P. Berrangé (4):
>    crypto: set default initializer hmac/hash arrays to -1
>    crypto: unconditionally report SM3 hash length
>    tests/unit: drop conditionals for SM3
>    tests/unit: register one test per hash/hmac algorithm

SM3 hash were introduced in v9.1.0-1452-gd078da86d61 (v9.2.0) -
should this patch set be picked up for the stable qemu series
too?

Note to self: this is merge

commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
Merge: b0dfa4604a6 cc53210eef5

     Merge tag 'misc-next-pull-request' of https://gitlab.com/berrange/qemu into staging

and commits:

7bb23897621 tests/unit: register one test per hash/hmac algorithm
d0dcdcae9a5 tests/unit: drop conditionals for SM3
01a190feb2d crypto: unconditionally report SM3 hash length
72599f1b1b4 crypto: set default initializer hmac/hash arrays to -1

Thanks,

/mjt

>   crypto/hash-glib.c            |   3 +-
>   crypto/hash.c                 |   4 +-
>   crypto/hmac-glib.c            |   4 +-
>   tests/unit/test-crypto-hash.c | 325 +++++++++++++++-------------------
>   tests/unit/test-crypto-hmac.c | 272 +++++++++++++---------------
>   5 files changed, 275 insertions(+), 333 deletions(-)
> 


