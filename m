Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77F5606A332
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=OO+14ZHn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfDta-0003V9-I2; Sun, 20 Dec 2026 05:12:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xfDtP-0003UN-9f
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 05:11:54 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xfDtN-0002k9-6O
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 05:11:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=CXEEcJISrUF6BilPAdAdWjh/cwQxP3XacY3q4mrarxc=; b=OO+14ZHnqVT1ufN2ESHze8Wt/G
 SST21C+oxcywW6H2CmVT0yG5c9C1RyWwzI8zw03zGPVD1DfIGAwZqYQlC4ogfV2iyTwvQs6wNd5SX
 mY70L0Rm467WUwXxFK8KYmLaHLKDdegh9co33yqr9Nh9t86AyJ212dpJ0pa8cnhTo53BDE4fG7rHg
 4qJdPpNG5Ktf95Z5Rh43z5+BC6PEfx8PI8tKtt1Zwpom6Myu5LeSi/sAyOv5tq2L4ZL9AHTylJx7I
 I34Fsv+JwlWP8Hry0gwKu57YqrCVsSYlUjuXZ2RIZ7JvXWDafhsHdJyJ+rNzpIcT1gee1ztHJLugj
 D4fS4ohVvsamyhvcoprlKCnV0TjipyNnyCDuA2dxOgk4jpwbbtb9pTI9VGoqi1g9Y1ZkKozJtkkhT
 n5aaTkct3Av7DRHCJuig+dmmrJ++gm7F8dG9t5mvQE644kBWMiImN4BRbiAR7Sni1oLj77m3yq6dP
 OyM+vvhN8BXOW0uZxzwY0ZZxw6SOkxRHm8Wf6GmBbURbnoeN7bUBsLHAwY8ej3eqZS/NLuebSsCkP
 8iaYI1uuYpbCci41vEMgwF1Nraqtavgb/qAeucLtETpkXZjESuzxIQ39ht0S4vYzA5XlJa+/Y+eTq
 dvGNW5/MJHZ8zEzRDHLS9aCwN5iKWOVYBIT9Y5ksU=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH] tests/unit/test-9p-internals: assert opened fd is
 non-negative
Date: Sun, 20 Dec 2026 11:11:46 +0100
Message-ID: <1977391.tdWV9SEqCh@weasel>
In-Reply-To: <E1xf3Mf-00000000HLB-01qp@kylie.crudebyte.com>
References: <E1xf3Mf-00000000HLB-01qp@kylie.crudebyte.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Saturday, 19 December 2026 23:51:18 CET Christian Schoenebeck wrote:
> The fd returned by local_open_nofollow() is already asserted by a
> `fd != -1` check, however coverity assumes local_open_nofollow() to
> potentially return any negative value.
> 
> That's actually not true, and therefore this is actually a false positive
> by coverity, because the local_open_nofollow() function (e.g. the syscalls
> involved) only returns -1 on error case, never any other negative value.
> 
> However addressing this is simple, and who knows what might change in
> future with other potential host system support being added to 9pfs (and
> their syscalls), so let's just extend the assert to entire negative range
> to make coverity happy.
> 
> Resolves: Coverity CID 1696071
> Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> ---
>  tests/unit/test-9p-internals.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tests/unit/test-9p-internals.c b/tests/unit/test-9p-internals.c
> index 30c7c58afc..aa5238d1ef 100644
> --- a/tests/unit/test-9p-internals.c
> +++ b/tests/unit/test-9p-internals.c
> @@ -168,7 +168,7 @@ static void
> v9p_internals_local_open_nofollow_legal_paths(void *data) const char *path
> = v9p_internals_legal_paths[i];
> 
>          fd = local_open_nofollow(&s->ctx, path, O_RDONLY, 0);
> -        g_assert_cmpint(fd, !=, -1);
> +        g_assert_cmpint(fd, >=, 0);
>          close(fd);
>      }
>  }

Ignore this patch. It is useless. I'll drop it and instead mark this coverity 
issue as false positive instead:

Coverity complaints that the file descriptor `fd` passed to close() might be 
any negative value (not just -1 that is asserted already). However POSIX 
actually only defines exactly -1 as "invalid file descriptor", not the entire 
negative range.

So there are exactly two possibilities:

- either host does *not* support negative file descriptors, then the only 
negative fd value returned by its open() call (and consequently returned by 
local_open_nofollow()) is exactly -1, never any other negative value (that's 
the case on Linux).

or

- host *does* support negative file descriptors (other than -1), and might 
return them from its open() call, then it must be assumed though that its 
close() implementation must accept those negative fds in turn.

Either way, the entire 9p code base is already built on that agnostic 
assumption to only treat exactly -1 as invalid fd, and not care whether or not 
negative file descriptors are supported by host.

/Christian



