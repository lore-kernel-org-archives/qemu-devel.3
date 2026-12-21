Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0B0606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=PQ/uCqC9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfcr3-00018O-Cz; Mon, 21 Dec 2026 07:51:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfcqi-00014l-RP
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 07:50:48 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfcqc-0001u2-SN
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 07:50:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797857413; bh=85aQZSmpVKzuEB2U2h0pahIby+BoGAVsu7fCOklfwCo=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=PQ/uCqC9u55NabCXbBiJTndYHlfplNo0P43GPLYsNSe7a0kj0mX3IGVh1tSnivcic
 SBHpmzYR8cImmXvd4NGRPYQVxcJ9lZtCSpV1p2Qn2KdCcsqJqPp+LqzOYji0ho+n/3
 rqHNkU6qeWp0DbbDUO450MIg0Rp0mp0x1sBBG3hY=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 48F8920129
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 13:50:13 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 9EA8621E6693; Mon, 21 Dec 2026 13:50:31 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>
Cc: qemu-devel@nongnu.org,  Paolo Bonzini <pbonzini@redhat.com>,  Eric Blake
 <eblake@redhat.com>
Subject: Re: [PATCH 22/23] ui/vdagent: add max-clipboard option
In-Reply-To: <20261219-vdagent-v1-22-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
 <20261219-vdagent-v1-22-16c0418cff2d@redhat.com>
Date: Mon, 21 Dec 2026 13:50:31 +0100
Message-ID: <87bj6e7q7c.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com> writes:

> Allow host clipboard data up to max-clipboard instead of the 1 MiB
> message limit. The whole message is queued in outbuf, so leave room for
> one such message, including its chunk headers, on top of the 1 MiB used
> by the other messages.
>
> The option is 100 MiB by default, like spice-gtk. The protocol carries
> the limit as an int32_t, so reject larger values.
>
> Clipboard data received from the guest keeps the 1 MiB message limit for
> now.
>
> AI-used-for: code
> Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

QAPI schema
Acked-by: Markus Armbruster <armbru@redhat.com>

