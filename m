Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FC2606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rl6Ivm6C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYrK-00053q-BU; Fri, 18 Dec 2026 09:22:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeYrI-00053h-K5
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:22:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeYrG-0007oz-G4
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:22:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797603773;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=8tejur8a3gIIPP+7BKJ6AsaPS25II3RAgON3h7OHr9k=;
 b=Rl6Ivm6CrsblQld8W4j9W3sBLrNFLMrwjUTfQwOBKFZonmlvC4F1qciFVOmdXTlMpqfqk0
 IVqkW9XGY3U3oZdTCD/7EMTc57jo2yoO1NXj7Y2q6tOCWgDShIfh9QVdM6Aamms+kjG3YF
 lbgwae2yWTxWNuK4tjIovUbM8OHVjFA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-2-fBHmSWqQOeeD9PAxqx74oA-1; Fri,
 18 Dec 2026 14:22:48 +0000
X-MC-Unique: fBHmSWqQOeeD9PAxqx74oA-1
X-Mimecast-MFC-AGG-ID: fBHmSWqQOeeD9PAxqx74oA_1797603767
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3EFC31956046; Fri, 18 Dec 2026 14:22:47 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 18DC51800BFB; Fri, 18 Dec 2026 14:22:44 +0000 (UTC)
Date: Fri, 18 Dec 2026 14:22:42 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, Jiri Denemark <jdenemar@redhat.com>,
 Serge Hallyn <sergeh@kernel.org>, Fabiano Rosas <farosas@suse.de>,
 Juraj Marcin <jmarcin@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 00/21] migration: Handshake feature
Message-ID: <ayVBsrniZm4MKN76@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

On Mon, Dec 07, 2026 at 02:16:23PM -0500, Peter Xu wrote:
> Sync capabilities / parameters
> ------------------------------
> 
> Migration requires both sides of QEMUs to setup exactly the same migration
> parameters and capabilities.  If some of them not set right, then things
> can explode in weird ways.
> 
> That is the kind of thing that when we do with Libvirt we don't need to
> worry at all, but whenever we do migration with QEMU it feels slightly odd.

To put it another way, libvirt enabled QEMU to ignore the feature
negotiation problem in migration for 20 years, at the cost that
whenever QEMU wants a new feature in migration, it has to wire
the negotiation up to libvirt instead of handling it itself.
This is turn means QEMU can't tie feature negotiation to machine
type versions too. Elminating the depedency on libvirt for
feature negotation is a headline benefit of this work, but
helps QEMU, libvirt and all other mgmt apps.

> The other one is TLS where it is used even before handshake happens: if we
> say the handshake should happen on a TLS encrypted channel, then we may
> need to have a whitelist not syncing because TLS will need to be specified
> correctly on both sides (even if we can sync most of the rest).

Don't think of TLS as part of the migration protocol.

Migration requires a channel to run its protocol over. That
channel can be UNIX socket, IP socket or an IP sock with TLS.

When dealing with TLS, something inescapably has to setup the
TLS credentials on both sides of the migration, and that
something will always have to be the mgmt app, as it is outside
the scope of QEMU.

IOW, the use of TLS (or not) is part of telling QEMU what
channel to run migration over and has no impact on the
migration protocol that is then run. 

> Main channel isolation
> ----------------------
> 
> The first thing this series does (roughly what the initial 15 patches do)
> is to paving way for a handshake to happen either in the migration thread
> (source QEMU) or the loadvm coroutine (dest QEMU).  It's still a shame that
> we haven't landed threadify loadvm work or I don't need to make some code
> work for both, but it's still not a lot of code, so it's less of a concern,
> almost about a `QemuEvent' variance that works for both cases (`MigEvent').
> 
> The isolation work is to postpone QEMUFile creation and setup until after
> one point, so that it'll be easy for me to start injecting the handshake
> logic to be before it but after the main channel is ready (in form of
> QIOChannel, not QEMUFile).
> 
> Handshake core
> --------------
> 
> Due to the attributes I listed for a handshake process, this proposal is
> based on a full JSON scheme to do handshake.  It means, source and dest
> QEMUs will talk in JSON blobs.  It might be slow, which hopefully isn't a
> major issue.  OTOH, it's extremely flexible and extensible.
> 
> And it definitely looks very like QMP, but a simpler version.  We have the
> json parser already around to use, reliable and well tested.  Those are
> major reasons I didn't go further to explore something like Protobuf from
> discussion with Fabiano offlist, but still happy to change if there're good
> reasons I didn't find.
> 
> I still introduced a very small header to make recv() of JSON easier (to
> include a length, also this actually trivially work for binary blob too,
> but maybe not necessarily needed).  Message Format:
> 
>   +------------+--------------+------------------------------+
>   | MAGIC (4B) | MSG_LEN (4B) |       Message Body (JSON)    |
>   +------------+--------------+------------------------------+
> 
> I introduced another 32bit magic for it ("XMIG", represents "eXchange
> MIGration") dumped into the main channel to say handshake enabled.
> Following it, there will be a trivial version handshake and that's it.
> 
> For each JSON, it can be anything in form of (TYPE required, CONTENTS
> optional):
> 
>   {"type": TYPE, "*contents": { CONTENTS } }
> 
> Currently it looks like this:
> 
>   # Source sends its handshake version
>   Send: { "type": "handshake-init", "contents": { "version": v_src } }
> 
>   # Dest sends back its handshake version
>   Recv: { "type": "handshake-init", "contents": { "version": v_dst } }
> 
>   # Source sends the final version to use
>   Send: { "type": "handshake-init", "contents": { "version": v_final } }
> 
>   # Dest acknowledge
>   Recv: { "type": "ok" }
> 
> Note that even if it's a conversation, it's still the source QEMU that is
> driving the talk.
> 
> All of it is implemented in patch "migration/handshake: core".

I see all this and the code implementing the serialization/deserialization
and my overwhealming feeling is that this should all be using QAPI.
IMHO, implementing a custom messaging protocol by hand is not a good
idea

Using QAPI gives us a formal definition of the migration protocol,
and gives us code generation for the code boilerplate which will
lead to clearer & simpler code in migration.

The formal definition will help us in future understanding the
further changes made, and whether they're going to accidentally
cause compatibility problems.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


