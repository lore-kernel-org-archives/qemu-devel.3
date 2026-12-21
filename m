Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A444606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=AoIxWX24;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=osdev.it header.i=@osdev.it header.a=rsa-sha256 header.s=purelymail3 header.b=lN/+zNpb;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=gWi5J4f1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:In-Reply-To:MIME-Version:References:Subject:To:
	Date; bh=n1CuuXcfC0OKyqYdU6DWwEKQeumL6WBu+GhWZCuWZKI=; b=AoIxWX24lmuyEz7BeN2w
	Sk7nc2FLQSmmLZVwmdRiOW1AzoEpXtvhiOE2YvHQBTFwvvjZY8hNHesaOrqbqvm5LM6FnsQwNHquh
	2oUcxumk7vqiqIKOqZHEEEAf4JlKyIO734AXIsyqL3foza2UoQ0+h+3sr0C9raAABfrKQX9deihSg
	Yv903I/Ruc0dsSpdyyroD2Z4TTvfaCPZP0AbzHOuZ6EHex59e7KDaAcsI4TlkJnd6C/Brgs9wxP7U
	8JS8d0PXJCvB0qDKc7sr9mCajARKP8YmpxdZTs1Cglh3VxlkzS1SR6r1cNP7JNPf4bLB97uM7u70X
	QhEKEkJZCaKZRQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xflzl-0004Mw-G6; Mon, 21 Dec 2026 17:36:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xflzi-0004Mf-2h
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:36:39 -0500
Received: from sendmail.purelymail.com ([34.202.193.197])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xflzg-0004aN-Hm
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:36:37 -0500
DKIM-Signature: a=rsa-sha256;
 b=lN/+zNpboUDY6pcX2HlAW/odX7lICpBJlDXuF+/ZL0JT7oOjzONY01o5bxTO04S89eSxW1mBH69V5kbVIE7qF2pjJzO6VdBhxZHYnXCxBIXsE023w+r5Uqdh9I8jgEqdFLKn+u6b1oOTkCbl0J3eHDUrg36672QHAMutfUTczdobaqV/OaIllVAZ4I78jMFLIsMa+g27kKGoa5nKrYGxxnYvHF6qMy7yLWoqNQMYG3dA/hl+mYcNyxEdnjorI1TW0uMjoMf49AhuNKp3KkoDac7UBgEhkRV2ioZv/ME6B093/YZNPDE9YtSzPP7IdQ6cLOrX9+F3zpq6kmLT0tZi5w==;
 s=purelymail3; d=osdev.it; v=1;
 bh=d/kxMjEnD9qka1Cd6cgcXw8EBMVlgPnN0j7EVxVlAkY=;
 h=Received:Date:From:To:Subject:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=gWi5J4f1WZr919pnTD4S5i3C8n8vh8OFOIy7v8b6RtNk4EX2bxsGVWgZD8JLhDTNzCnVHmEQJ5drpyXWrmooK5r+JgNNRRD0GkdDcmxheaxBaVT5EBhoNO0ecWSL60qW/TOLxcI+w+CYIMK8suzgpAsTK3FYODzDve5PD+HlCzWN8xknfn8OL9X4e3NFnFqJRtywPCvWCGz8aMdcTOybq7v2IoE2GFAEIWJVQq+Jf8vvF45fn43UvRkwhNplKg4FYW51yLTV2I1pqXtbVCnn3VvIg1l3gATj0Gzb4Vqz1JNdINq34rL68uNvh6/s8eHtZX40swJVh6IESPMMZiUkaA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=d/kxMjEnD9qka1Cd6cgcXw8EBMVlgPnN0j7EVxVlAkY=;
 h=Feedback-ID:Received:Date:From:To:Subject:Message-ID; 
Feedback-ID: 1915243:72369:null:purelymail
X-Pm-Original-To: qemu-devel@nongnu.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 371572710; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 21 Dec 2026 22:36:29 +0000 (UTC)
Date: Mon, 21 Dec 2026 23:36:26 +0100
To: Gerd Hoffmann <kraxel@redhat.com>, 
 "Michael S . Tsirkin" <mst@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>
Cc: qemu-devel@nongnu.org, Stefano Garzarella <sgarzare@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>
Subject: Re: [PATCH] MAINTAINERS: Update Stefano Garzarella's email address
Message-ID: <aympbW9k5VlfbNCX@sgarzare-osdev>
References: <20261217152801.745877-1-sgarzare@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261217152801.745877-1-sgarzare@redhat.com>
Received-SPF: pass client-ip=34.202.193.197; envelope-from=sgarzare@osdev.it;
 helo=sendmail.purelymail.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Stefano Garzarella <sgarzare@osdev.it>
From:  Stefano Garzarella via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:28:01PM +0100, Stefano Garzarella wrote:
>From: Stefano Garzarella <sgarzare@redhat.com>
>
>Switch to a personal email account.
>
>Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
>---
> MAINTAINERS | 8 ++++----
> .mailmap    | 1 +
> 2 files changed, 5 insertions(+), 4 deletions(-)

Gerd, Michael, Stefan, can one of you queue this?

Thanks,
Stefano

