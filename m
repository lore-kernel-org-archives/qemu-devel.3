Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52978606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=m/JMlpB3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbBwp-00045x-BC; Wed, 09 Dec 2026 02:18:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBwm-00044e-Jb
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:18:40 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbBwj-00024N-H8
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:18:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796800700; bh=CmXOd5fU/NUb9nBnC4b3VBrn4TGriqbBriKi10DVo/E=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=m/JMlpB3uQ3pN9H/xctJhCszYvoecMTMcr1qRbcYmlFI1+6WITqMOF25CqEIk2Wt/
 QmE2TQ1u1Wt8pV1sJf/6INVj6Wt4W5uZiaFMao2cxl63WiXWDgHKykHnUeiWJ/nFs8
 LuwYOHjb1N82AeXhAY0Qha2eVoSSeRle6YJxyZhg=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 12A31200F0;
 Wed, 09 Dec 2026 08:18:20 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 2FE7821E6A04; Wed, 09 Dec 2026 08:18:33 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org,  Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Jason Wang <jasowangio@gmail.com>,  Eric Blake <eblake@redhat.com>,  "Dr.
 David Alan Gilbert" <dave@treblig.org>,  Thomas Huth
 <th.huth+qemu@posteo.eu>,  Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,  Daniel P. =?utf-8?Q?Berrang=C3=A9?=
 <berrange@redhat.com>
Subject: Re: [PATCH 05/16] qapi/net: add NetdevUserHostFwd types for user
 mode host forwarding
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-5-4b4c3b50290f@siemens.com>
 (Adrian Freihofer's message of "Fri, 04 Dec 2026 11:44:57 +0100")
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-5-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 08:18:33 +0100
Message-ID: <87qzfqorau.fsf@pond.sub.org>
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

> The "hostfwd" option of "-netdev user" and the "hostfwd_add" HMP
> command take the host forwarding rule as a string. The QAPI schema
> notes that "Parsing structured configuration from strings is a no-no
> for QMP" and "This should really be a struct".
>
> Add NetdevUserHostFwd as the structured representation of a rule: a
> host endpoint, which is either a TCP/UDP IPv4 address and port or a
> Unix domain socket path, a guest address and a guest port. The types
> are only added here, users follow.
>
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> ---
>  qapi/net.json | 85 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 85 insertions(+)
>
> diff --git a/qapi/net.json b/qapi/net.json
> index f0312dfb71..71d2ae4cf3 100644
> --- a/qapi/net.json
> +++ b/qapi/net.json
> @@ -1430,3 +1430,88 @@
>  { 'command': 'x-query-network',
>    'returns': 'NetworkInfo',
>    'features': [ 'unstable' ] }
> +
> +##
> +# @NetdevUserHostFwdProtocol:
> +#
> +# Protocol of a user mode network host forwarding rule.

Please use the current style for introductions:

   ##
   # @name: introduction, best to keep it brief, but you may continue it
   #     like this if necessary.  If your text need to refer to
   #     arguments, it's almost certainly not brief introduction
   #     anymore.

Same elsewhere, not noting it again.

> +#
> +# @tcp: forward TCP connections from a host IPv4 address and port
> +#
> +# @udp: forward UDP datagrams from a host IPv4 address and port
> +#
> +# @unix: forward connections from a host Unix domain socket to a
> +#     guest TCP port
> +#
> +# Since: 12.0
> +##
> +{ 'enum': 'NetdevUserHostFwdProtocol',
> +  'data': [ 'tcp', 'udp', 'unix' ],
> +  'if': 'CONFIG_SLIRP' }
> +
> +##
> +# @NetdevUserHostFwdInet:
> +#
> +# Host IPv4 endpoint of a TCP or UDP host forwarding rule.
> +#
> +# @addr: host IPv4 address to listen on.  Default is to listen on
> +#     all host addresses.
> +#
> +# @port: host port to listen on.  0 lets the host pick a free port.

"Listen" is mildly problematic with UDP.  Same for "connections" above.
Not sure it's worth rephrasing.

> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'NetdevUserHostFwdInet',
> +  'data': { '*addr': 'str', 'port': 'uint16' },
> +  'if': 'CONFIG_SLIRP' }
> +
> +##
> +# @NetdevUserHostFwdUnix:
> +#
> +# Host Unix domain socket endpoint of a host forwarding rule.
> +#
> +# @path: absolute path of the Unix domain socket to listen on

Why does it have to be absolute?

> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'NetdevUserHostFwdUnix',
> +  'data': { 'path': 'str' },
> +  'if': 'CONFIG_SLIRP' }
> +
> +##
> +# @NetdevUserHostFwdHost:
> +#
> +# Host endpoint of a user mode network host forwarding rule.
> +#
> +# @protocol: the protocol of the rule
> +#
> +# Since: 12.0
> +##
> +{ 'union': 'NetdevUserHostFwdHost',
> +  'base': { 'protocol': 'NetdevUserHostFwdProtocol' },
> +  'discriminator': 'protocol',
> +  'data': { 'tcp': 'NetdevUserHostFwdInet',
> +            'udp': 'NetdevUserHostFwdInet',
> +            'unix': 'NetdevUserHostFwdUnix' },
> +  'if': 'CONFIG_SLIRP' }

This type resembles SocketAddress.  Can you explain why reusing that is
undesirable?

> +
> +##
> +# @NetdevUserHostFwd:
> +#
> +# A user mode network host forwarding rule.  This is the structured
> +# form of the "hostfwd" option of "-netdev user".
> +#
> +# @host: the host endpoint to listen on
> +#
> +# @guest-addr: guest IPv4 address to forward to.  Default is the
> +#     first address handed out by the built-in DHCP server.
> +#
> +# @guest-port: guest port to forward to
> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'NetdevUserHostFwd',
> +  'data': { 'host': 'NetdevUserHostFwdHost',
> +            '*guest-addr': 'str',
> +            'guest-port': 'uint16' },
> +  'if': 'CONFIG_SLIRP' }

The guest-FOO part resembles InetSocketAddressBase.  Can you explain why
reusing that or InetSocketAddress is undesirable?

