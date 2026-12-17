Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D841A606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=hc1USI1x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7vf-0001q5-Lc; Thu, 17 Dec 2026 04:37:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xe7vZ-0001o4-2l
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:37:33 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xe7vX-0006tm-7W
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:37:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797500230; bh=9jHqaSwW++YU01YrySSpK3t8B/EWRZbW4mFiF0G7XrM=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=hc1USI1x1jg1zcLEtMKomKg/G6y+H+QXuR7M8qLbCIa+H+xONDYI1wpgIyHRTCz7V
 3/cuR5D6I1yliIHY2pkDQsu9AvQmTVkaFWg7w5q6eifBTiyVjFWe+hJ/kJjcgjHog8
 HWu45GrxAijCiWr6sFJSUnLXchmZss70RxYmbZTc=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 9C8E321575
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 10:37:10 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 75EFE21E6A04; Thu, 17 Dec 2026 10:37:27 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: qemu-devel@nongnu.org
Cc: marcandre.lureau@redhat.com,  pbonzini@redhat.com,  berrange@redhat.com
Subject: Re: [PATCH v3 0/3] qdev: Typed array properties for better QOM
 introspection
In-Reply-To: <20261117105945.2802923-1-armbru@redhat.com> (Markus Armbruster's
 message of "Tue, 17 Nov 2026 11:59:42 +0100")
References: <20261117105945.2802923-1-armbru@redhat.com>
Date: Thu, 17 Dec 2026 10:37:27 +0100
Message-ID: <874icctfhk.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Markus Armbruster <armbru@redhat.com> writes:

> In my "[PATCH v8 RESEND 00/56] qom/qdev: associate properties with
> QAPI schema types", I noted under "Changes in v8":
>
>     * Drop typed array PropertyInfos
>
>       Why?  They complicate matters, and I ran out of time.
>
> This series brings them back.  It's an updated version of PATCH 59+60
> and a small part of PATCH 61 from Marc-Andr=C3=A9's v7.  I managed to do
> without the QAPI generator changes from v7's PATCH 07+09.
>
> With this applied, @qapi-type is always present, and the QAPI schema
> reflects that.
>
> Based-on: <20261117103629.2612744-1-armbru@redhat.com>

Queued.

