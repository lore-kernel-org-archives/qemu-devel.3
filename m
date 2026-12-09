Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BBB606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=RTIzPtCh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbBWG-0006YT-KR; Wed, 09 Dec 2026 01:51:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBWE-0006YI-Rm
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 01:51:14 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBWD-0001q9-Ch
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 01:51:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796799057; bh=DAdYC4owbMMrQ6fp26ql91orhzS9c5CvqdRUrv/fwqA=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=RTIzPtChg5mY6vrHXomh7Ly7SL9nQkkciR418DyHAxFvzO+G3OVUKxA1ZJBb/EE6P
 i5gp2b7h0rdT/hSlK9ZxTHl8igNDqQSHo6cAtOJ2UDBH10UqnQYA4sjzx0/xAOdTzu
 S/NyobTY6IDxcGdp61mYrZblTzozdtHXLSvsxCQ0=
Received: from blackfin.pond.sub.org
 (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id EE32220E99;
 Wed, 09 Dec 2026 07:50:57 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id B4DA221E6A04; Wed, 09 Dec 2026 07:51:11 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org,  Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Jason Wang <jasowangio@gmail.com>,  Eric Blake <eblake@redhat.com>,  "Dr.
 David Alan Gilbert" <dave@treblig.org>,  Thomas Huth
 <th.huth+qemu@posteo.eu>,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,  Daniel P. =?utf-8?Q?Berrang=C3=A9?=
 <berrange@redhat.com>
Subject: Re: [PATCH 03/16] net/slirp: move slirp_lookup() and
 hmp_hostfwd_remove() down
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-3-4b4c3b50290f@siemens.com>
 (Adrian Freihofer's message of "Fri, 04 Dec 2026 11:44:55 +0100")
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-3-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 07:51:11 +0100
Message-ID: <87wlpjne00.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

Adrian Freihofer <adrian.freihofer@siemens.com> writes:

> Move slirp_lookup() and hmp_hostfwd_remove() below slirp_hostfwd(), into
> the CONFIG_HMP block of hmp_hostfwd_add(), so that the HMP host
> forwarding commands are next to each other and can use helpers defined
> after slirp_hostfwd() in later patches.
>
> Pure code motion, no functional change.
>
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>

Reviewed-by: Markus Armbruster <armbru@redhat.com>

