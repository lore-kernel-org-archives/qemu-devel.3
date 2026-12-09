Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C332606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=NkBywlg/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbBTN-0005XY-2l; Wed, 09 Dec 2026 01:48:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBTH-0005X3-HR
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 01:48:12 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBTE-00027i-PF
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 01:48:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796798871; bh=QzHmoMRbXvPt7zhcc1hnlwTQ4DEcDwcnmJUI5WPCZNc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=NkBywlg/bHYC+X+lGnbE067LMOZluFf0o8HcwuOb3+uhG2L0Jc1A3KpHRo0aciVh1
 CGYei7d0mdw9kRqR5n2HfsWTOcvIybKXuzgc4y0eX44h6YUMmVO0prCOp8l7a75lF0
 pkwAhDpt2HhhXWYEXm5x1s5fGtm8vqzGAJH/aeyg=
Received: from blackfin.pond.sub.org
 (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 36DEA200F0;
 Wed, 09 Dec 2026 07:47:51 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id F24CE21E6A04; Wed, 09 Dec 2026 07:48:04 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org,  Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Jason Wang <jasowangio@gmail.com>,  Eric Blake <eblake@redhat.com>,  "Dr.
 David Alan Gilbert" <dave@treblig.org>,  Thomas Huth
 <th.huth+qemu@posteo.eu>,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,  Daniel P. =?utf-8?Q?Berrang=C3=A9?=
 <berrange@redhat.com>
Subject: Re: [PATCH 01/16] net/slirp: don't set the error twice when
 unlinking a Unix socket fails
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-1-4b4c3b50290f@siemens.com>
 (Adrian Freihofer's message of "Fri, 04 Dec 2026 11:44:53 +0100")
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-1-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 07:48:04 +0100
Message-ID: <875wx3ospn.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adrian Freihofer <adrian.freihofer@siemens.com> writes:

> If a stale Unix domain socket of a "hostfwd=unix:..." rule can't be
> unlinked, slirp_hostfwd() sets an error and then jumps to fail_syntax,
> which sets another one. error_setg() asserts that the error isn't set
> yet, so QEMU aborts instead of reporting the failure.
>
> Return right after setting the error instead.
>
> Fixes: 6d10e021318b ("Add a feature for mapping a host unix socket to a guest tcp socket")
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> ---
>  net/slirp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/slirp.c b/net/slirp.c
> index eea12e7981..f0242961cb 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -872,7 +872,7 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
>  
>              if (unlink(buf) < 0) {
>                  error_setg_errno(errp, errno, "Failed to unlink '%s'", buf);
> -                goto fail_syntax;
> +                return -1;
>              }
>          }
>          host_addr.un.sun_family = AF_UNIX;

Reviewed-by: Markus Armbruster <armbru@redhat.com>

