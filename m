Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF0B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=YsEXzAME
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeA0Q-00044L-40; Thu, 17 Dec 2026 06:50:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xeA0N-000440-Vk
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:50:40 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xeA0L-0006Os-Uh
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:50:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797508215; bh=4sJoe6+MAE63u3Vp5diaVo1Wg5hK+PjNgsJeocULhbc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=YsEXzAMEAAxpEHOk1xVsQfU24nu2gJFyxtBaYoe7jSfM6cI82z/cIg9KBSggGiDpB
 dURVMvPT+cz/tnHQfJTjbjs8LX4LIIpngKCVXRh4bOw36uenEmXKeHVl+lHV3qc0IE
 XLtxwboWand3Tj92kOPhikZExNLH0uit4BcGylls=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 661452017D;
 Thu, 17 Dec 2026 12:50:15 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 48BD921E6A04; Thu, 17 Dec 2026 12:50:32 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: david@kernel.org,  imammedo@redhat.com
Cc: qemu-devel@nongnu.org,  berrange@redhat.com,  peter.maydell@linaro.org
Subject: Re: [PATCH 0/7] backends/hostmem: Make QOM types and properties
 unconditional
In-Reply-To: <20261111122342.634370-1-armbru@redhat.com> (Markus Armbruster's
 message of "Wed, 11 Nov 2026 13:23:35 +0100")
References: <20261111122342.634370-1-armbru@redhat.com>
Date: Thu, 17 Dec 2026 12:50:32 +0100
Message-ID: <87sdzwrurb.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David, Igor, would you like me to post a pull request for this?  I could
throw in "[PATCH] backends/hostmem: Factor out "property still settable"
check" then.

Markus Armbruster <armbru@redhat.com> writes:

> I recently checked qom introspection for dangling child and link
> types, and found one from sgx-epc to memory-backend-epc.  I reported
>
>     Subject: qemu-system-x86_64 appears to have sgx-epc, but not memory-backend-epc
>     Date: Thu, 22 Oct 2026 14:58:16 +0200
>     Message-ID: <87zew5j3iv.fsf@pond.sub.org>
>
> Daniel identified why: we register QOM type "memory-backend-epc"
> conditionally.  He called that "rather dubious".  We found similar
> conditional registration of "hostmem-memfd".
>
> This series makes them both unconditional, along with a two class
> properties.  It also improves error reporting.
>
> Markus Armbruster (7):
>   backends/hostmem: Drop redundant validation of property "size"
>   backends/hostmem-file: Drop useless validation of property "mem-path"
>   backends/hostmem: Improve error reporting when method alloc() fails
>   backends/hostmem-epc: Register QOM type unconditionally
>   backends/hostmem-memfd: Register QOM type unconditionally
>   util/memfd: Improve error message when memfd_create() fails
>   backends/hostmem-memfd: Add huge TLB properties unconditionally
>
>  backends/hostmem-epc.c   | 12 +-----------
>  backends/hostmem-file.c  |  9 ---------
>  backends/hostmem-memfd.c | 35 +++++++++++++----------------------
>  backends/hostmem-ram.c   |  5 -----
>  backends/hostmem-shm.c   |  7 +------
>  backends/hostmem.c       |  3 +++
>  util/memfd.c             |  5 ++++-
>  7 files changed, 22 insertions(+), 54 deletions(-)

