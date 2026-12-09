Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAFD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GnpIaPRc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3O-0005jZ-WA; Wed, 09 Dec 2026 02:25:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3C-0005ep-3G
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3A-0003pK-EQ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801116;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dq2IRUkrU1iFeUbreF96LGGcM5Yyp+lVV8AbP/Uc5h0=;
 b=GnpIaPRc4cMh/3vJxlO+3UmJJNG9JMVWZV3ZadKiiRTKpfrCcUSC5nfr8ONhLX2U0nXHfS
 mEbFt0/HblpfrVpJGEZ24VD8TE2jPZrtThkRF9KA2CtBXhQm7/LpOFKvAs+cucv6K4zEe+
 o7ZaK2GzqN+0y6yb96ovJHBcKPHaGqE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-588-cFS09-DqNI2kKUn0CeBYrA-1; Wed,
 9 Dec 2026 07:25:10 +0000
X-MC-Unique: cFS09-DqNI2kKUn0CeBYrA-1
X-Mimecast-MFC-AGG-ID: cFS09-DqNI2kKUn0CeBYrA_1796801109
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6DB541944E40; Wed,  9 Dec 2026 07:25:09 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8D9733000B4E; Wed,  9 Dec 2026 07:25:08 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 05/16] qapi/net: add NetdevUserHostFwd types for user
 mode host forwarding
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-5-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-5-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108674.1222164.16121277667603797647.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4185;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=l4qdrOKrgNbjpm5xrChjRZbsSinDrJ4lHQ+E1CViOXI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCtAoO/Un2mdf3e6RzcsId+tInopLfiLH/n
 e4DHEXeWS6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5XLLD/42ukzWJB1TRaNYuExPKED2eQ+CXZVSSyr+YR8gmSBSZoywdLx1JtT189rwANALjfyqfEI
 trUqp/w9V20Cy8j/Opl0fS5iXtLu9udR0CPClvIQajKtMi8ulhVnrjykS12y3AXVZNRMZ57cO+i
 PYwRzLqEVDZ03k5kFaf73MRPADFHuEnXsKNoVr/GLlJt6eE3s016P8SECb1WcNustSzD4Nuw8K1
 zf9KRC8lisJckeUSUGPVjibFXy2Yb+06UbYrjpjD0AnHfkrMu9aNjCvIXYajlwNKfbqV/DqTXMa
 ulgxooM43BelIdv6vsApyM2sy58E55ElHDdPTVqvWu4PscJwULgMPwdnoiOS7Yxabsm8JLnwZDJ
 Sws6wydvz8W8XHScza26ncI8I9GDnl8h+yUJmLXabEn5bd8GORB4+02BcaeyKy3cjpnAQohPtv9
 lJl3Qi1lccc8K21kgypwPaqAz0YEDJXUg1mRdJ5f+5i4Mk15Uf/M4aMK0kBr6LDvovxOhn8UMOC
 k6YB1/DJIx3Me563BkyDHzIh5AdipjdFYSwxAWLRByV824Iv4s25bUsToxjTbmL0j2QLioyF4Ox
 N7kTiUJgg/NJliYSA6qgL6xdE5BUZU98b2ljyNL7AzIiFz+2T8AK6XAlcxl23Tcllm+xJOMPDmN
 T+T01ULt5hkTNuw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
> Message-ID: <20261204-adrianf-netdev-user-hostfwd-v1-5-4b4c3b50290f@siemens.com>
> ---
>  qapi/net.json | 85 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 85 insertions(+)
>
> diff --git a/qapi/net.json b/qapi/net.json
> index f0312dfb714f..71d2ae4cf3ce 100644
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

Worth documenting that 0 is not allowed

> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'NetdevUserHostFwd',
> +  'data': { 'host': 'NetdevUserHostFwdHost',
> +            '*guest-addr': 'str',
> +            'guest-port': 'uint16' },
> +  'if': 'CONFIG_SLIRP' }

It would be worthwhile to explain the relation with
@NetdevUserHostForward. Unfortunately, we can't switch the existing type
to an alternate form, that's not supported by qopt visitor.

May be we should deprecate "-netdev user,hostfwd=.." ? Alternatively,
if that syntax is really ingrained in user habits, add a translation
layer to convert legacy syntax. Because

"-netdev user,hostfwd=tcp:127.0.0.1:0-:22" 

would become something like:

"-netdev user,hostfwd-rules.0.host.protocol=tcp,hostfwd-rules.0.host.addr=127.0.0.1,hostfwd-rules.0.host.port=0,hostfwd-rules.0.guest-port=22"

sigh..

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


