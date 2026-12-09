Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FDF606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lf7oN5+r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbPaq-0005tT-D3; Wed, 09 Dec 2026 16:52:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xbPak-0005sr-16
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 16:52:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xbPai-0008FH-FM
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 16:52:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796853165;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nbMVKr1PH6bbzsRbi52Xq+R5KfIc4de2blDpRFBdY+4=;
 b=Lf7oN5+rYjGfcNBdYRlQSK3+OSoxs5LEbGnowLM6xu18SaD5B8N89W4GeG9EqL4mufLmOO
 5W1XUtdYetIU6nfGF5JlC9gpIANeTOWRbWuTR8fvOBZ9EXk+tFrdy6GBlOc/6mOfsGtDbO
 IGE+cBpqVv4t91Cf+FSR+Z0f0kCQPaQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-449-og3acORTNj-3UAvzbibJfg-1; Wed,
 9 Dec 2026 21:52:43 +0000
X-MC-Unique: og3acORTNj-3UAvzbibJfg-1
X-Mimecast-MFC-AGG-ID: og3acORTNj-3UAvzbibJfg_1796853162
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BC21319B9A17; Wed,  9 Dec 2026 21:52:41 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 656DB3000DA1; Wed,  9 Dec 2026 21:52:39 +0000 (UTC)
Date: Wed, 9 Dec 2026 15:52:36 -0600
From: Eric Blake <eblake@redhat.com>
To: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Subject: Re: [PATCH v5 3/3] iotests: Add coverage for NBD connect thread
 start delay
Message-ID: <axnGRmCzR5cce39o@redhat.com>
References: <20261207154749.2403703-1-guillaume.vincke@ovhcloud.com>
 <20261207154749.2403703-4-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207154749.2403703-4-guillaume.vincke@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:47:49PM +0100, Guillaume Vincke wrote:
> Test the connect thread starting condition with reconnect-delay=0 when
> the server disconnects after a successful handshake but before running
> operations. Prior to watching the channel for peer disconnection, this
> test would demonstrate two I/O errors. The tests 264 and 277 covering
> reconnection do not use reconnect-delay=0 so this case is not exercised.
> 
> Add a test that provokes multiple errors in order to put an NBD client
> in the above-mentioned situation and shows that the first operation
> starts the connect thread and leads to successful subsequent I/O.
> 
> As a TCP socket, unlike a UNIX socket, does not raise G_IO_HUP when
> only the peer closes its side, the test runs for both cases
> independently.
> 
> Add a second test that runs the same actions on a TLS-backed
> connection. As NBD servers may, unlike qemu-nbd, send a close_notify
> before closing, this test uses a minimal custom NBD server to mimic
> them. Before shutting it down, the server socket is set to non-blocking
> to avoid waiting for a close_notify response from the client, as it
> will never arrive from a parked channel.
> 
> As in common.tls, a fixed key is used and the certificates are
> generated at each run.
> 
> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> ---
>  tests/qemu-iotests/tests/nbd-stale-connection | 101 +++++++++
>  .../tests/nbd-stale-connection.out            |  36 +++
>  .../tests/nbd-stale-tls-connection            | 208 ++++++++++++++++++
>  .../tests/nbd-stale-tls-connection.out        |  14 ++
>  4 files changed, 359 insertions(+)
>  create mode 100755 tests/qemu-iotests/tests/nbd-stale-connection
>  create mode 100644 tests/qemu-iotests/tests/nbd-stale-connection.out
>  create mode 100755 tests/qemu-iotests/tests/nbd-stale-tls-connection
>  create mode 100644 tests/qemu-iotests/tests/nbd-stale-tls-connection.out

I tried this series in isolation, and failed on:
| +Traceback (most recent call last):
| +  File "/home/eblake/qemu/tests/qemu-iotests/tests/nbd-stale-tls-connection", line 191, in <module>
| +    wait_for_connector_state(vm, 'nbd0', 'parked')
| +    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
| +  File "/home/eblake/qemu/tests/qemu-iotests/tests/nbd-stale-tls-connection", line 154, in wait_for_connector_state
| +    if client['return'].get('connector', {}).get('state') == state:
| +       ~~~~~~^^^^^^^^^^
| +KeyError: 'return'

before remembering that you have another series; obviously that one
needs to go in first (to be fair, your cover letter did include a
Based-on tag):
[PATCH v4 0/2] nbd: Add an unstable query for the client state

With that prereq series in place, I confirmed that this test passed
when I did not adjust anything else, so:

Tested-by: Eric Blake <eblake@redhat.com>
Reviewed-by: Eric Blake <eblake@redhat.com>

I am still playing with trying to either find a use-after-free race or
auditing why we don't need reference counting on conn in patch 2.
That merely means that if there is a race window, I have not properly
explained it yet; or I may have overlooked other guarantees in the
code that ensure the callback has always completed before conn's
lifetime can end.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


