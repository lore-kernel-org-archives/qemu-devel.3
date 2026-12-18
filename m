Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00E0606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RKBLXomv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZ5t-0002ok-MQ; Fri, 18 Dec 2026 09:38:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeZ5l-0002ka-Ka
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:37:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeZ5d-0001xs-Rm
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:37:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797604654;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=CfwWzsA1olZShxzWSB4aa5U9Mfoejqodm2oA0h5FxUQ=;
 b=RKBLXomvlRDeYMLvL/6ZujzveyaCH34DxmZczJGeZ01V8BrWNpZs84Gc4R+/wLuMPIKsbB
 AlOdSru8xN9CNHQTNKQcqoYPh7O+hQ5rFodG+JiOU30gjzJhgmul6kACuyRcMC9n+dfM3/
 5sh3yaS9w2Ev3U0uItDHOtwdPWr7WEM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-642-Afga_-waP6KAYwq9ieyGxA-1; Fri,
 18 Dec 2026 14:37:32 +0000
X-MC-Unique: Afga_-waP6KAYwq9ieyGxA-1
X-Mimecast-MFC-AGG-ID: Afga_-waP6KAYwq9ieyGxA_1797604651
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 88B0A195609D; Fri, 18 Dec 2026 14:37:31 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EF882195608C; Fri, 18 Dec 2026 14:37:28 +0000 (UTC)
Date: Fri, 18 Dec 2026 14:37:25 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, Jiri Denemark <jdenemar@redhat.com>,
 Serge Hallyn <sergeh@kernel.org>, Fabiano Rosas <farosas@suse.de>,
 Juraj Marcin <jmarcin@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 19/21] migration/handshake: Introduce sub-feature
 "channel-sync"
Message-ID: <ayVFJaKzc3f-Tw7B@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-20-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207191644.1521268-20-peterx@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:16:42PM -0500, Peter Xu wrote:
> Add the major, and essentially required, sub-feature "channel-sync".  Its
> job is to synchronously create all migration related channels.
> 
> By following the protocol, no special extra header is required for each
> channel.  The old headers, if existed (like multifd), works like before.
> 
> Protocol
> ========
> 
> The sub-feature runs a protocol like this, which should hopefully be simple
> and clear:
> 
>   # Source request for channel setup for a specific type
>   Send: { "type": "setup-channels-start",
>           "contents": { "channel-type": "multifd", "channel-num": 8 } }
> 
>   # Dest responds, after this, source can safely start connect()s
>   Recv: { "type": "ok" }
> 
>   (Source initiates connections to the other side...)
> 
>   # Source sends ready event saying all connections initiated
>   Send: { "type": "setup-channels-ready" }
> 
>   (Dest accept()s all the channels one by one until all done...)
> 
>   # Dest ack, all connections are correctly established
>   Recv: { "type": "ok" }
> 
>   (Source repeats setup all kinds of channels... finally...)
> 
>   # This is the ending message
>   Send: { "type": "setup-channels-complete" }
> 
>   # Dest ack
>   Recv: { "type": "ok" }

This is tieing together the creation of channels with telling
QEMU what to use channels for, which is an unneccessary
association.

I'd suggest the following

  * Every new connection has an "id" defined by the src QEMU
    included in the first negotiation message sent.

  * When the primary channel is negotiated, a unique randomly
    generated "session token" should be provided by the src
    QEMU.

  * When non-primary channels are opened, the src QEMU must
    provide the same "session token" as the primary channel
    
  * Dest QEMU should accept incoming connections at all times,
    but drop any which don't provide the "session token"
    matching the current primary channel.

This way the src QEMU can open up as many channels to the dest at
it likes, at any point in time, assigning them all 'id' strings.

Src QEMU knows when the non-primary channels are ready for use,
as every channel would use the exact same initial handshake
process.

Thus, it can then assign roles to channels via other negotiation
messages, either before the start of migration, or at any time
while migration is running.

When enabling multifd for example, it could start off with two
channels and if progress is too slow, dynamically add more
channels simply by opening them, and then assigning a role to
the new channel "id".

Likewise for postcopy, or for vfio helpers.

Essentially get away from a static, synchronous model of channel
setup. Design the framework to be asynchronous, dynamic and thus
responsive to runtime changes.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


