Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E84E606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=oa1/pWoi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6rE-0006n2-GZ; Mon, 14 Dec 2026 09:16:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xd6r1-0006f5-C2
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 09:16:44 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xd6qy-0005DK-Gy
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 09:16:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797257772; bh=G0ce8L87z5d10YNDAX0nxEqT1M0+34LO7bRgXNzuqoc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=oa1/pWoir3NJK8r6uoOF8WN6ObEPyCdenY6Q+L3KTlVHy+XqdqZxLWmt48sVGYHk7
 PXQViBzcvHnr2GlulxsQUYKhJSIBmF2dN5FrPuJrAKpo24TgCOa5EbO+70LJgBIATP
 FcaHAOsnsHHnom6/dE1FblQU7qFZ5/RPDaMCfHos=
Received: from blackfin.pond.sub.org
 (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 3121E1FF3D;
 Mon, 14 Dec 2026 15:16:12 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 0310321E6A04; Mon, 14 Dec 2026 15:16:28 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org,  Michael Roth <michael.roth@amd.com>
Subject: Re: [PATCH] qapi: Fix memory leak in string_output_set()
In-Reply-To: <20261211-qapi-string-output-leak-v1-1-152d627bab0d@gmail.com>
 ("Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero"'s message of "Fri, 11
 Dec 2026 15:49:47 +0000")
References: <20261211-qapi-string-output-leak-v1-1-152d627bab0d@gmail.com>
Date: Mon, 14 Dec 2026 15:16:27 +0100
Message-ID: <871p7k54n8.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> writes:

> string_output_set() frees the passed string pointer on LM_NONE and LM_STA=
RTED, but leaks it on LM_IN_PROGRESS and LM_END. Free it in all list states=
 and cover strList in test-string-output-visitor.
>

Fixes: ea7ec158c1de ("string-output-visitor: Support lists for non-integer =
types")

> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> ---
>  qapi/string-output-visitor.c            |  3 ++-
>  tests/unit/test-string-output-visitor.c | 26 ++++++++++++++++++++++++++
>  2 files changed, 28 insertions(+), 1 deletion(-)
>
> diff --git a/qapi/string-output-visitor.c b/qapi/string-output-visitor.c
> index 5115536b15..3fd8303f75 100644
> --- a/qapi/string-output-visitor.c
> +++ b/qapi/string-output-visitor.c
> @@ -84,7 +84,6 @@ static void string_output_set(StringOutputVisitor *sov,=
 char *string)
>              g_string_free(sov->string, true);
>          }
>          sov->string =3D g_string_new(string);
> -        g_free(string);

g_string_new_take() would avoid the copy, but it's still too new.

>          break;
>=20=20
>      case LM_IN_PROGRESS:
> @@ -96,6 +95,8 @@ static void string_output_set(StringOutputVisitor *sov,=
 char *string)
>      default:
>          abort();
>      }
> +
> +    g_free(string);
>  }
>=20=20
>  static void string_output_append(StringOutputVisitor *sov, int64_t a)

[...]

With the commit message amended:
Reviewed-by: Markus Armbruster <armbru@redhat.com>

No respin necessary just for that.

