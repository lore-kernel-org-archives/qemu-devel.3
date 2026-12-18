Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B767606A68F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 02:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=ZvbzNujC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeNL3-0001z5-Bp; Thu, 17 Dec 2026 21:04:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xeNKt-0001xv-HW; Thu, 17 Dec 2026 21:04:45 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xeNKq-00065R-Ie; Thu, 17 Dec 2026 21:04:43 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 4B53260C092;
 Fri, 18 Dec 2026 03:04:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797559474;
 bh=smsF3SlWvfXjvDgSeggN4BRw1UOzTyeEzZsBuR0B3Ng=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=ZvbzNujCK6VmF94RCT/Ax68sApxyBh6tHdpAR3llebuhZhUU3oKDw8HLxsF8pm3Nr
 jF5ZhKt7TgcnITLabRf6wlJBG5U6tOnSx77iTAKdmx4Ol2RdEdFMyJVqIuQcWoW5iR
 3BJu7CptHXKgRfz8MemP7YtxGSdYtVdvkqXPw3umf0b9uqSbYYb3pbSroXp0wlW1Ko
 oRVtm06QABguqUvfqEqE9mtkJkDW54x0oZXPdUa55y/IVqA8uhqtOLQ+bwla/L/TPm
 mt1k5PFksLaeX1JtFqPXfJk5BG2McPIAi/VeNidJu2EwEFDqsFrnM05MESNbejKjCC
 v0N8ISMKO2H4A==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id kUgDxcuwf4e6; Fri, 18 Dec 2026 03:04:32 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 34D9560C0A9; Fri, 18 Dec 2026 03:04:32 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 327FC139924;
 Fri, 18 Dec 2026 03:04:32 +0100 (CET)
Date: Fri, 18 Dec 2026 03:04:32 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: =?ISO-8859-15?Q?Alex_Benn=E9e?= <alex.bennee@linaro.org>
cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Eric Farman <farman@linux.ibm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>, 
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org, 
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>, 
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Xudong Zhang <boxzxd@gmail.com>, 
 =?ISO-8859-15?Q?Ole_Andr=E9_Vadla_Ravn=E5s?= <oleavr@frida.re>, 
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Song Gao <17746591750@163.com>, 
 =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 1/9] accel/tcg: factor out allocation of page
 collection
In-Reply-To: <20261217232203.679653-2-alex.bennee@linaro.org>
Message-ID: <7b3d1444-2e8a-815a-7bba-a4d1e7acc859@eik.bme.hu>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
 <20261217232203.679653-2-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-227416962-1797559472=:49533"
Received-SPF: pass client-ip=2001:738:2001:2001::2001;
 envelope-from=balaton@eik.bme.hu; helo=zero.eik.bme.hu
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-227416962-1797559472=:49533
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Thu, 17 Dec 2026, Alex Bennée wrote:
> We will soon want to allocate only if we don't already have a set.
>
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
> accel/tcg/tb-maint.c | 19 +++++++++++++------
> 1 file changed, 13 insertions(+), 6 deletions(-)
>
> diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
> index 4313864d2c5..2085cbe3580 100644
> --- a/accel/tcg/tb-maint.c
> +++ b/accel/tcg/tb-maint.c
> @@ -606,10 +606,22 @@ static gint tb_page_addr_cmp(gconstpointer ap, gconstpointer bp, gpointer udata)
>  * intersecting TBs.
>  * Locking order: acquire locks in ascending order of page index.
>  */
> +
> +static struct page_collection *alloc_page_collection(void)
> +{
> +    struct page_collection *set = g_malloc(sizeof(*set));
> +    set->tree = q_tree_new_full(tb_page_addr_cmp, NULL, NULL,
> +                                page_entry_destroy);
> +    set->max = NULL;
> +    assert_no_pages_locked();

Is this assert_no_pages_locked call meant to be moved here? In a later 
patch it's only called when allocating new collection and not when using 
current. But I don't know anything about this so I'm not sure how it 
should work but having the assert here while the locking in the caller 
function looks like this may better be there too.

Regards,
BALATON Zoltan

> +
> +    return set;
> +}
> +
> static struct page_collection *page_collection_lock(tb_page_addr_t start,
>                                                     tb_page_addr_t last)
> {
> -    struct page_collection *set = g_malloc(sizeof(*set));
> +    struct page_collection *set = alloc_page_collection();
>     tb_page_addr_t index;
>     PageDesc *pd;
>
> @@ -617,11 +629,6 @@ static struct page_collection *page_collection_lock(tb_page_addr_t start,
>     last >>= TARGET_PAGE_BITS;
>     g_assert(start <= last);
>
> -    set->tree = q_tree_new_full(tb_page_addr_cmp, NULL, NULL,
> -                                page_entry_destroy);
> -    set->max = NULL;
> -    assert_no_pages_locked();
> -
>  retry:
>     q_tree_foreach(set->tree, page_entry_lock, NULL);
>
>
--3866299591-227416962-1797559472=:49533--

