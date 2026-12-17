Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B51606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=o5nZfqEl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe58e-0001Ru-Rk; Thu, 17 Dec 2026 01:38:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xe58V-0001RS-Jj
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 01:38:45 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xe58T-0000fT-9l
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 01:38:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797489497; bh=HTlQBrWe5ReAlMtHBVdqq2c3IL1J0iWi8TTNJ+4Ga6k=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=o5nZfqElXbMtrzI7n4m7P+SD7sUqnxP7Akv51n4FwkdchJtMK3ozwh11OZnRWkySK
 d5yMuxq5D3NM8AZoLaJt57nmIAGXkXXZLncKlFizEj3ePR7oDGY2KR1eFTFQBEIE7q
 I8Nw2RXxeuFbbManmFGwIdEux9VUNI88iMDwiASE=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 05A3A215BA;
 Thu, 17 Dec 2026 07:38:16 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 37C6421E6A04; Thu, 17 Dec 2026 07:38:32 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org,  Michael Roth <michael.roth@amd.com>
Subject: Re: [PATCH] qapi: Fix memory leak in string_output_set()
In-Reply-To: <20261211-qapi-string-output-leak-v1-1-152d627bab0d@gmail.com>
 ("Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero"'s message of "Fri, 11
 Dec 2026 15:49:47 +0000")
References: <20261211-qapi-string-output-leak-v1-1-152d627bab0d@gmail.com>
Date: Thu, 17 Dec 2026 07:38:32 +0100
Message-ID: <87a4m4tnrr.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> writes:

> string_output_set() frees the passed string pointer on LM_NONE and LM_STA=
RTED, but leaks it on LM_IN_PROGRESS and LM_END. Free it in all list states=
 and cover strList in test-string-output-visitor.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

Queued.

