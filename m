Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3CE606A32F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=d2Nc269C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZk2z-0007JP-2i; Sat, 05 Dec 2026 02:19:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZk2x-0007Io-Bm
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:19:03 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZk2u-0005KM-GL
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:19:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796455122; bh=bGBG2AzlF02LtGnkpd1XZdve61TU0GdSl97tzfl/xnE=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=d2Nc269C4/4+OezgdyLth/7WBl/tbqY/vD2pC09X6tI+bZVbKF9xfkciroTbAfE9f
 CbJxiLzX1dXUGs7ZD+IzOzFrVYfzmyY2kpdXcjzaenn/eP5pHZeG0bIvlw8OP8x6lM
 nnubk0YkhonWGjSp9siilJgJxg7vU793T7JxsP/U=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 39166200D9
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 08:18:41 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 4E17421E6A04; Sat, 05 Dec 2026 08:18:54 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Kevin Wolf <kwolf@redhat.com>
Cc: Markus Armbruster <armbru@redhat.com>,  Eric Blake <eblake@redhat.com>,
 qemu-devel@nongnu.org,  Hanna Czenczek <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
In-Reply-To: <axLBMnpuT2sgK0zL@redhat.com> (Kevin Wolf's message of "Fri, 4
 Dec 2026 14:33:38 +0100")
References: <87ik1ably8.fsf@pond.sub.org> <axGc9JNQ27ey9Ddq@redhat.com>
 <87ik198k92.fsf@pond.sub.org> <axLBMnpuT2sgK0zL@redhat.com>
Date: Sat, 05 Dec 2026 08:18:54 +0100
Message-ID: <87mrqk42ld.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kevin Wolf <kwolf@redhat.com> writes:

> Am 04.12.2026 um 10:31 hat Markus Armbruster geschrieben:
>> Eric Blake <eblake@redhat.com> writes:
>>=20
>> > On Thu, Dec 03, 2026 at 01:14:23PM +0100, Markus Armbruster wrote:
>> >> It's been years since commit 443127e81b9b (nbd: Deprecate
>> >> nbd-server-add/remove) went into v5.2.0.  I tried to remove it, but
>> >> there are speedbumps:
>> >>=20
>> >> (1) The HMP commands still wrap around the deprecated QMP commands
>> >>     instead of their replacements or the internal interface.
>> >>=20
>> >> (2) There are several occurences in docs/.
>> >>=20
>> >> (3) There are quite a few occurences in tests/qemu-iotests/.
>> >
>> > Instances in qemu-iotests are internal, so we should be able to update
>> > them without holding up any deprecation action. More telling is
>> > whether the out-of-date places in the iotests have been copied and
>> > pasted into clients outside of QEMU, where our internal use of old
>> > practices is prolonging their external use.
>>=20
>> I started looking into this with a "time to finish the job, should be
>> easy, just collect the garbage" attitude.  I've since come to to realize
>> the deprecation was flawed: we left internal uses alone, and because of
>> that didn't realize that converting from the deprecated interface to its
>> proposed replacement is unreasonably hard.  I now think the job that
>> needs finishing is the deprecation, and that we probably should restart
>> the grace period once that's done.
>>=20
>> [...]
>> >> * "node name of @device" is the spicy one:
>> >>=20
>> >>   - If @device is a node name, I need to pass that.  Not a problem.
>> >>=20
>> >>   - If @device is a device name, I need to figure out its node name, =
and
>> >>     pass that.
>> >>=20
>> >>     =C2=B7 If the thing was created with a user-specified node name, =
I need
>> >>       to find the command that created it in the test / the doc examp=
le.
>> >>       Not a problem.
>> >>=20
>> >>     =C2=B7 Else, the node name is something QEMU made up on the spot,=
 such as
>> >>       "#block158".  Problem: I can't predict that name.
>> >>=20
>> >>       Is block-export-add missing a way to specify a device name?
>> >
>> > Is it possible to see if a given string is a node name, and if not,
>> > automatically check if it is a device name?
>
> It is possible, but no, I definitely don't think we should make an
> option ambiguous. Other commands that need to accept both a node-name or
> a device ID just have two separate options.

Such commands exist, but even more commands take a single option.  See
[*] below.

> Note that nbd-server-add doesn't actually accept a device (i.e. qdev)
> ID, but just a BlockBackend name.

Yes. but the QAPI schema doc comments still call it device, and the
schema name is often @device.  Example:

    # In case @device is a filter node, `block-stream` modifies the first
    # non-filter overlay node below it to point to the new backing node
    # instead of modifying @device itself.
    [...]
    # @device: the device or node name of the top image

qmp_block_stream()'s use of device is

    bs =3D bdrv_lookup_bs(device, device, errp);

which confirms my reading of "device name" as block backend name.

>                                   BlockBackend names shouldn't exist in
> modern interfaces, it's either node-names if the command operates on
> the backend or qdev IDs if the command operates on the device.

Should we deprecate use of block backend names?

> I haven't actually tried it out, but at first sight it seems the
> semantics of nbd-server-add with a BlockBackend is unexpected: It
> figures out the root node of the BlockBackend when it runs and then just
> attaches to that node. If a filter is inserted later or the root node
> changes (e.g. media change), it doesn't stay on top as you would expect
> if it were really attached to a BlockBackend, but it sticks to the
> original root node.
>
> So it clearly operates on the node level and I believe only accepting
> node-names is the right interface.
>
>> We do that, but the other way round.
>>=20
>> We look up nodes by node name with bdrv_find_node(), and block backends
>> by name with blk_by_name().  There's also bdrv_lookup_bs(), which looks
>> up nodes by block backend or node name.  It takes two arguments, block
>> backend name @device and node name @node_name.  If @device isn't null
>> and blk_by_name(device) succeeds, it returns its node.  Else if
>> @node_name isn't null and bdrv_find_node(nodename) succeeds, it returns
>> that.
>
> Not that blk_by_name() is only non-NULL for BlockBackends created with
> -drive, so in practice it's irrelevant in most modern configurations.

-drive (or its sugar-buddies -hda, -fda, -mtdblock, -sd, ...) is still
*required* to configure onboard devices.  These create a block backend
(and its block node(s)) and ask board code to create the onboard
frontend and connect it to the backend.

What's the recommended way to configure onboard devices so that
node-name only interfaces work for the backend's block node?

If there is none, then the "most" in "most modern configurations" does a
lot of work ;)

More on this below.

>> This enables several kinds of interfaces:
>>=20
>> * Accept both a device and a node name.  This is problematic.  What if
>>   you give both, and they resolve to different nodes?  The device name
>>   would take precedence.  Can't find examples in the schema, but see the
>>   next item.
>>=20
>> * Accept either a device or a node name, but not both.  Example:
>>   block_resize, blockdev-snapshot-sync.  As far as I can tell, these do
>>   not enforce "not both".  Instead, the device name takes precedence.
>>   So this is actually the previous item's problematic interface.
>>=20
>> * Accept a single name with overloaded meaning, i.e. device or else node
>>   name.  The parameter is commonly called @node-name, which could
>>   perhaps be confusing.  Example: drive-backup, blockdev-backup,
>>   change-backing-file, block-commit, drive-mirror, blockdev-mirror,
>>   block-stream, blockdev-snapshot-internal-sync,
>>   blockdev-snapshot-delete-internal-sync, nbd-server-add.

[*] Ten commands that take a single option vs. five that take two (next
list item).

>> * Accept only node name.  Example: blockdev-del, blockdev-set-active,
>>   block-set-write-threshold, blockdev-insert-medium, block-export-add.
>>=20
>> * Accept only device name.  Can't find examples offhand.

I made this list based on a relatively quick reading of the QAPI schema.
Its use of "device" for both block backends and device frontends might
confuse me, so let's look for calls bdrv_lookup_bs(NAME, NAME, ...) in
the code:

    blockdev.c:1047:    bs =3D bdrv_lookup_bs(name, name, errp);

This is qmp_get_root_bs(), called from
qmp_blockdev_snapshot_delete_internal_sync(), internal_snapshot_action()
on behalf of qmp_blockdev_snapshot_internal_sync(), qmp_block_commit(),
qmp_change_backing_file(),

    blockdev.c:1470:            bdrv_lookup_bs(snapshot_node_name, snapshot=
_node_name, NULL)) {

external_snapshot_action() on behalf of qmp_blockdev_snapshot_sync(),

    blockdev.c:1683:    bs =3D bdrv_lookup_bs(backup->device, backup->devic=
e, errp);

drive_backup_action() on behalf of qmp_drive_backup(),

    blockdev.c:1857:    bs =3D bdrv_lookup_bs(backup->device, backup->devic=
e, errp);
    blockdev.c:1862:    target_bs =3D bdrv_lookup_bs(backup->target, backup=
->target, errp);

blockdev_backup_action() on behalf of qmp_blockdev_backup().

    blockdev.c:2400:    bs =3D bdrv_lookup_bs(device, device, errp);

qmp_block_stream(),

    blockdev.c:2547:        bs =3D bdrv_lookup_bs(device, device, NULL);

qmp_block_commit(),

    blockdev.c:2991:    bs =3D bdrv_lookup_bs(arg->device, arg->device, err=
p);

qmp_drive_mirror(),

    blockdev.c:3160:    bs =3D bdrv_lookup_bs(device, device, errp);
    blockdev.c:3172:    target_bs =3D bdrv_lookup_bs(target, target, errp);

qmp_blockdev_mirror(),

    blockdev.c:3608:    parent_bs =3D bdrv_lookup_bs(parent, parent, errp);

qmp_x_blockdev_change(),

    block/replication.c:408:    top_bs =3D bdrv_lookup_bs(s->top_id, s->top=
_id, NULL);
    block/replication.c:570:        top_bs =3D bdrv_lookup_bs(s->top_id, s-=
>top_id, NULL);

backup_job_cleanup() and replication_start() on behalf of blockdev-add
with driver "replication",

    block/monitor/bitmap-qmp-cmds.c:71:    bs =3D bdrv_lookup_bs(node, node=
, NULL);

block_dirty_bitmap_lookup() on behalf of something, but I can't be
bothered to follow the threads right now, and

    block/monitor/bitmap-qmp-cmds.c:104:    bs =3D bdrv_lookup_bs(node, nod=
e, errp);

qmp_block_dirty_bitmap_add().

So it's even more than I found in the QAPI schema.

>> Having three kinds is unfortunate.  But it is what it is.
>>=20
>> Changing block-export-add from "accept only node name" to "single name
>> with overloaded meaning" would would take care of the spicy part of
>> nbd-server-add to block-export-add conversion.
>>=20
>> But is this the interface we want for block-export-add?
>
> Absolutely not.

Confirms my doubts.

What about the existing interfaces of this kind?  Should we deprecate
the use of block backend names there?

bdrv_lookup_bs(name, name, errp) now:

    If name isn't null and blk_by_name(name) succeeds:
        return its node
    else if name isn't null and bdrv_find_node(name) succeeds:
        return that

Maybe use logic like

    blk =3D blk_by_name(name) if name else null
    node =3D bdrv_find_node(name) if name else null
    if blk and blk !=3D node:
        deprecated!
    if blk:
        return blk's node
    return node

>> > You're right that node names are not always predictable, although
>> > we've been encouraging people to use node names rather than rely on
>> > generated ones.  The generated node names cannot match device names,
>> > but I recall that was intentional - the leading # is not valid in a
>> > device name, so we gave ourselves a namespace such that any device
>> > without a node name is guaranteed that it picks a node name that does
>> > not collide; although the choice of names is non-deterministic to
>> > avoid reliance on that algorithm.
>> >
>> >>=20
>> >>       Or is exporting something without a node-name deprecated without
>> >>       replacement?
>> >
>> > The libvirt folks would need to double check that they have been
>> > naming every node, and thus not relying on generated node names. I
>> > think another way to word your question is "Have we reached the point
>> > where use of generated node names is no longer supported", at which
>> > point we can get rid of ALL support for #block158 naming in the code
>> > base (a larger cleanup than just nbd-server-add changing to
>> > block-export-add).
>>=20
>> I do not think we have reached this point.  -hda, -cdrom, -drive, and so
>> forth still create nodes with generated node names.
>
> Yes, but we also stated that in order to use new QMP interfaces, you
> have to assign node names, so it's expected that some functionality just
> isn't accessible with -hda and friends.

Yes, but is it expected and acceptable that functionality that used to
be accessible ceases to be?

Is it okay that QMP block-export-add can't work with nodes created with
-hda and friends, but HMP nbd_server_add still can?  We normally demand
that HMP wraps around QMP.  This doesn't.  Delete the functionaility
there, too?

-hda and friends create block backends with well-known names.  For
instance:

    $ qemu-system-x86_64 -S -nodefaults -display none -monitor stdio -hda t=
mp.qcow2=20
    QEMU 11.1.92 monitor - type 'help' for more information
    (qemu) info block
    ide0-hd0 (#block173): tmp.qcow2 (qcow2)
        Attached to:      /machine/unattached/device[4]
        Cache mode:       writeback
        Backing file:     tmp.img (chain depth: 1)

This created a block backend named "ide-hd0" and a block node named
"#block173".  The former is a fixed, well-known name, the latter is
unstable.  Any particular reason why the latter cannot or should not be
a fixed, well-known name?

>> > I think we've documented our intentions long enough, that I would be
>> > in favor of eliminating support for generated node names. Whether we
>> > can do it right away, or still need a couple more releases (but this
>> > time with actual warning messages being output any time a name is
>> > generated) may depend on what else we can dig up in the way of users
>> > that did not create devices with explicit node names.
>>=20
>> I don't think we can eliminate now.  Even deprecation would take
>> additional work.  We'd first have to make -hda and the like create node
>> names, not just device names.  And either do the same for -drive, or
>> find a way to deprecate it.
>>=20
>> If deprecating -drive was easy, we would've done it years ago, I
>> believe.
>
> It's worse than being hard. We don't even know how to figure out how
> hard it is.
>
> Kevin

