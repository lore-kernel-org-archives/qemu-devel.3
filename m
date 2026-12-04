Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA71606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SE4+/jyd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTQ7-00073Z-4Z; Fri, 04 Dec 2026 08:33:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xZTQ5-000738-Rs
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:33:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xZTQ3-00063L-O0
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:33:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796391227;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RnjT+I4VqPU8mG4PVO4pMSYXeHcI64EUNkn6znlDyiM=;
 b=SE4+/jydds0ohbC/WRgDbGx4a9HpbxRFaccmWgRLSrUbH3xFLDpMZzzhcdYMc+njxjL2Jx
 t+jLvXBYueCXU2wnmuPWG6KsbFu2Y4Y5e1My+D9N7OJu3nOmRmoXuBaxlDlT8XvQQa2ojV
 rzzAw2l/WQs0MeRbGGmZ9jX+kv/iICI=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-491-4e5QyXCJO76AIriFpOljNg-1; Fri,
 4 Dec 2026 13:33:43 +0000
X-MC-Unique: 4e5QyXCJO76AIriFpOljNg-1
X-Mimecast-MFC-AGG-ID: 4e5QyXCJO76AIriFpOljNg_1796391222
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2918118AC383
 for <qemu-devel@nongnu.org>; Fri,  4 Dec 2026 13:33:42 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.9])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A66E218019CE; Fri,  4 Dec 2026 13:33:40 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:33:38 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: Eric Blake <eblake@redhat.com>, qemu-devel@nongnu.org,
 Hanna Czenczek <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
Message-ID: <axLBMnpuT2sgK0zL@redhat.com>
References: <87ik1ably8.fsf@pond.sub.org> <axGc9JNQ27ey9Ddq@redhat.com>
 <87ik198k92.fsf@pond.sub.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87ik198k92.fsf@pond.sub.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.2026 um 10:31 hat Markus Armbruster geschrieben:
> Eric Blake <eblake@redhat.com> writes:
> 
> > On Thu, Dec 03, 2026 at 01:14:23PM +0100, Markus Armbruster wrote:
> >> It's been years since commit 443127e81b9b (nbd: Deprecate
> >> nbd-server-add/remove) went into v5.2.0.  I tried to remove it, but
> >> there are speedbumps:
> >> 
> >> (1) The HMP commands still wrap around the deprecated QMP commands
> >>     instead of their replacements or the internal interface.
> >> 
> >> (2) There are several occurences in docs/.
> >> 
> >> (3) There are quite a few occurences in tests/qemu-iotests/.
> >
> > Instances in qemu-iotests are internal, so we should be able to update
> > them without holding up any deprecation action. More telling is
> > whether the out-of-date places in the iotests have been copied and
> > pasted into clients outside of QEMU, where our internal use of old
> > practices is prolonging their external use.
> 
> I started looking into this with a "time to finish the job, should be
> easy, just collect the garbage" attitude.  I've since come to to realize
> the deprecation was flawed: we left internal uses alone, and because of
> that didn't realize that converting from the deprecated interface to its
> proposed replacement is unreasonably hard.  I now think the job that
> needs finishing is the deprecation, and that we probably should restart
> the grace period once that's done.
> 
> [...]
> >> * "node name of @device" is the spicy one:
> >> 
> >>   - If @device is a node name, I need to pass that.  Not a problem.
> >> 
> >>   - If @device is a device name, I need to figure out its node name, and
> >>     pass that.
> >> 
> >>     · If the thing was created with a user-specified node name, I need
> >>       to find the command that created it in the test / the doc example.
> >>       Not a problem.
> >> 
> >>     · Else, the node name is something QEMU made up on the spot, such as
> >>       "#block158".  Problem: I can't predict that name.
> >> 
> >>       Is block-export-add missing a way to specify a device name?
> >
> > Is it possible to see if a given string is a node name, and if not,
> > automatically check if it is a device name?

It is possible, but no, I definitely don't think we should make an
option ambiguous. Other commands that need to accept both a node-name or
a device ID just have two separate options.

Note that nbd-server-add doesn't actually accept a device (i.e. qdev)
ID, but just a BlockBackend name. BlockBackend names shouldn't exist in
modern interfaces, it's either node-names if the command operates on
the backend or qdev IDs if the command operates on the device.

I haven't actually tried it out, but at first sight it seems the
semantics of nbd-server-add with a BlockBackend is unexpected: It
figures out the root node of the BlockBackend when it runs and then just
attaches to that node. If a filter is inserted later or the root node
changes (e.g. media change), it doesn't stay on top as you would expect
if it were really attached to a BlockBackend, but it sticks to the
original root node.

So it clearly operates on the node level and I believe only accepting
node-names is the right interface.

> We do that, but the other way round.
> 
> We look up nodes by node name with bdrv_find_node(), and block backends
> by name with blk_by_name().  There's also bdrv_lookup_bs(), which looks
> up nodes by block backend or node name.  It takes two arguments, block
> backend name @device and node name @node_name.  If @device isn't null
> and blk_by_name(device) succeeds, it returns its node.  Else if
> @node_name isn't null and bdrv_find_node(nodename) succeeds, it returns
> that.

Not that blk_by_name() is only non-NULL for BlockBackends created with
-drive, so in practice it's irrelevant in most modern configurations.

> This enables several kinds of interfaces:
> 
> * Accept both a device and a node name.  This is problematic.  What if
>   you give both, and they resolve to different nodes?  The device name
>   would take precedence.  Can't find examples in the schema, but see the
>   next item.
> 
> * Accept either a device or a node name, but not both.  Example:
>   block_resize, blockdev-snapshot-sync.  As far as I can tell, these do
>   not enforce "not both".  Instead, the device name takes precedence.
>   So this is actually the previous item's problematic interface.
> 
> * Accept a single name with overloaded meaning, i.e. device or else node
>   name.  The parameter is commonly called @node-name, which could
>   perhaps be confusing.  Example: drive-backup, blockdev-backup,
>   change-backing-file, block-commit, drive-mirror, blockdev-mirror,
>   block-stream, blockdev-snapshot-internal-sync,
>   blockdev-snapshot-delete-internal-sync, nbd-server-add.
> 
> * Accept only node name.  Example: blockdev-del, blockdev-set-active,
>   block-set-write-threshold, blockdev-insert-medium, block-export-add.
> 
> * Accept only device name.  Can't find examples offhand.
> 
> Having three kinds is unfortunate.  But it is what it is.
> 
> Changing block-export-add from "accept only node name" to "single name
> with overloaded meaning" would would take care of the spicy part of
> nbd-server-add to block-export-add conversion.
> 
> But is this the interface we want for block-export-add?

Absolutely not.

> > You're right that node names are not always predictable, although
> > we've been encouraging people to use node names rather than rely on
> > generated ones.  The generated node names cannot match device names,
> > but I recall that was intentional - the leading # is not valid in a
> > device name, so we gave ourselves a namespace such that any device
> > without a node name is guaranteed that it picks a node name that does
> > not collide; although the choice of names is non-deterministic to
> > avoid reliance on that algorithm.
> >
> >> 
> >>       Or is exporting something without a node-name deprecated without
> >>       replacement?
> >
> > The libvirt folks would need to double check that they have been
> > naming every node, and thus not relying on generated node names. I
> > think another way to word your question is "Have we reached the point
> > where use of generated node names is no longer supported", at which
> > point we can get rid of ALL support for #block158 naming in the code
> > base (a larger cleanup than just nbd-server-add changing to
> > block-export-add).
> 
> I do not think we have reached this point.  -hda, -cdrom, -drive, and so
> forth still create nodes with generated node names.

Yes, but we also stated that in order to use new QMP interfaces, you
have to assign node names, so it's expected that some functionality just
isn't accessible with -hda and friends.

> > I think we've documented our intentions long enough, that I would be
> > in favor of eliminating support for generated node names. Whether we
> > can do it right away, or still need a couple more releases (but this
> > time with actual warning messages being output any time a name is
> > generated) may depend on what else we can dig up in the way of users
> > that did not create devices with explicit node names.
> 
> I don't think we can eliminate now.  Even deprecation would take
> additional work.  We'd first have to make -hda and the like create node
> names, not just device names.  And either do the same for -drive, or
> find a way to deprecate it.
> 
> If deprecating -drive was easy, we would've done it years ago, I
> believe.

It's worse than being hard. We don't even know how to figure out how
hard it is.

Kevin


