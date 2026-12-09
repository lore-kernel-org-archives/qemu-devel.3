Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E4C606A334
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=ZPXtSwKZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbBUl-00062K-Ri; Wed, 09 Dec 2026 01:49:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBUk-00061c-3Z
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 01:49:42 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBUi-0001P0-ER
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 01:49:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796798962; bh=0N7us2UeAKEqFuZl+BjKpmC56V/MyHWOxRsaFQqu6d4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=ZPXtSwKZDHn0GR0T+K8+qe6DHhhnxjvpToNjLL3crR+9bksimr6Z3D9w4IZfb4rUn
 IlQJVkxgELxrJZym1E4/pGV6tioNt6D5SWsfyT9fjhjmPyXlkahZFRurylR7bSqKKp
 edQS0q/lGM/WXenrWrj8IYRG7uTRxgGvM2FggVtQ=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id AED1620E6D;
 Wed, 09 Dec 2026 07:49:22 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 944AF21E6A04; Wed, 09 Dec 2026 07:49:36 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org,  Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Jason Wang <jasowangio@gmail.com>,  Eric Blake <eblake@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,  "Dr. David Alan Gilbert"
 <dave@treblig.org>,  Thomas Huth <th.huth+qemu@posteo.eu>,  Philippe
 =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,  Daniel P.
 =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Subject: Re: [PATCH 02/16] net/slirp: report why a host forwarding rule
 could not be set up
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-2-4b4c3b50290f@siemens.com>
 (Adrian Freihofer's message of "Fri, 04 Dec 2026 11:44:54 +0100")
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-2-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 07:49:36 +0100
Message-ID: <871p7rosn3.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adrian Freihofer <adrian.freihofer@siemens.com> writes:

> When libslirp fails to set up a host forwarding rule, e.g. because the
> host port is already in use, the error only says "Could not set up host
> forwarding rule". libslirp leaves the reason in errno, so include it,
> e.g. "Address already in use".
>
> libslirp does not promise to set errno on every failure, so clear it
> before the call; otherwise a stale value from an unrelated earlier
> failure could be reported as the reason. If errno is still 0,
> error_setg_errno() leaves the reason out.
>
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> ---
>  net/slirp.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/net/slirp.c b/net/slirp.c
> index f0242961cb..3286598b59 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -925,6 +925,7 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
>      }
>      guest_addr.sin_port = htons(guest_port);
>  
> +    errno = 0;
>  #if SLIRP_CHECK_VERSION(4, 5, 0)
>      err = slirp_add_hostxfwd(s->slirp,
>              (struct sockaddr *) &host_addr, host_addr_size,
> @@ -938,8 +939,9 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
>  #endif
>  
>      if (err < 0) {
> -        error_setg(errp, "Could not set up host forwarding rule '%s'",
> -                   redir_str);
> +        error_setg_errno(errp, errno,
> +                         "Could not set up host forwarding rule '%s'",
> +                         redir_str);
>          return -1;
>      }
>      return 0;

Reviewed-by: Markus Armbruster <armbru@redhat.com>

