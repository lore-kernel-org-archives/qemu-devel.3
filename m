Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AD0606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V+1WWAIo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbhhO-0007aE-Pi; Thu, 10 Dec 2026 12:12:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xbhhN-0007Zy-V1
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:12:53 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xbhhM-0004NS-21
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:12:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796922772;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+ToFuMNnylwGTuq0lxxOnzxlCrLCZcyjybXPUCJCWAI=;
 b=V+1WWAIoS/LZ2luyh5StEPAnFrI0wqGV94s23drDmYJsyJDqNXxUVWTY1xJa4Qk3vgl4kq
 m94lENZpqb2iDxWCXO03lNf/lPjN+fDP+RJaNUdh+t8R/x+0wdfJpeFl8+0YPXRjTRSZqE
 ZpUd65A6Cb7NsQk9879p8X5F3nDqp3c=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-593-ieFE4s4bN-SRTjLvSw8kiA-1; Thu,
 10 Dec 2026 17:12:48 +0000
X-MC-Unique: ieFE4s4bN-SRTjLvSw8kiA-1
X-Mimecast-MFC-AGG-ID: ieFE4s4bN-SRTjLvSw8kiA_1796922767
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E43A8188FECB
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 17:12:42 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 118481805CB3; Thu, 10 Dec 2026 17:12:40 +0000 (UTC)
Date: Thu, 10 Dec 2026 11:12:38 -0600
From: Eric Blake <eblake@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: Markus Armbruster <armbru@redhat.com>, qemu-devel@nongnu.org, 
 Hanna Czenczek <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
Message-ID: <axrKO8oyXX8zx19x@redhat.com>
References: <87ik1ably8.fsf@pond.sub.org> <axLDfTthRZrY2QxG@redhat.com>
 <87a4mhxvzb.fsf@pond.sub.org> <axaWc-pIRf1zar10@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axaWc-pIRf1zar10@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 12:20:19PM +0100, Kevin Wolf wrote:
> Am 07.12.2026 um 10:48 hat Markus Armbruster geschrieben:
> > Kevin Wolf <kwolf@redhat.com> writes:
> > 
> > > Am 03.12.2026 um 13:14 hat Markus Armbruster geschrieben:
> > >> When replacing an nbd-server-add command by a block_export_type_nbd
> > >> command
> > >> [...]
> > >> * "node name of @device" is the spicy one:
> > >> 
> > >>   - If @device is a node name, I need to pass that.  Not a problem.
> > >> 
> > >>   - If @device is a device name, I need to figure out its node name, and
> > >>     pass that.
> > >> 
> > >>     · If the thing was created with a user-specified node name, I need
> > >>       to find the command that created it in the test / the doc example.
> > >>       Not a problem.
> > >> 
> > >>     · Else, the node name is something QEMU made up on the spot, such as
> > >>       "#block158".  Problem: I can't predict that name.
> > >> 
> > >>       Is block-export-add missing a way to specify a device name?
> > >> 
> > >>       Or is exporting something without a node-name deprecated without
> > >>       replacement?
> > >
> > > Just setting a node-name is the easiest way, I don't think there is ever
> > > a reason not to do this. (It would also be a nice opportunity to stop
> > > using -drive, except maybe in test cases explicitly testing -drive, but
> > > that makes the change a bit bigger.)
> > 
> > There are quite a few tests that still use -drive.  I'm happy to
> > modernize the ones I touch anyway to replace nbd-server-add.
> > 
> > Tests using nbd-server-add without a node name:
> > 
> > * tests/qemu-iotests/140 "Test case for ejecting a BlockBackend with an
> >   NBD server attached to it"
> > 
> >   Uses -drive.  Need to replace by -blockdev, I guess.
> 
> Sounds like it's testing this part of nbd_server_add():
> 
>     /*
>      * nbd-server-add removes the export when the named BlockBackend used for
>      * @device goes away.
>      */
>     on_eject_blk = blk_by_name(arg->device);
>     if (on_eject_blk) {
>         nbd_export_set_on_eject_blk(export, on_eject_blk);
>     }
> 
> This is functionality that really has no replacement, so the test case
> probably doesn't make sense without nbd-server-add any more.

I suppose that if we use block-export-add instead, serving the NBD
export continues on even after a QMP 'eject' affects the device that
was sharing the same node (ie. an exported node is independent of
whether a device is using the node). Checking the history of 140, I
see we did modify the test in commit 1a9f7a80 (Oct 2020) to react to
our addition of the BLOCK_EXPORT_DELETED event.  Would that mean that
we can suggest that a management app that still wants to stop serving
NBD as soon a device is done with the same storage should listen for
that event as its trigger (as compared to the nbd-server-add way of
having it happen automatically)?  Or another approach - should the QMP
eject command have a way to trigger an error on an attempt to eject a
device whose corresponding block is not under sole control of the
device, as a way to prevent ejects until the block-export-add is
undone first?

I'm not sure if there are many users depending on an NBD export
disappearing the moment a block device is ejected; if a noisy
deprecation period doesn't turn up any complaints, I would be in favor
of removing this functionality; I don't know what we do with iotest
numbers that no longer have anything useful to test.

> 
> > * tests/qemu-iotests/194 "Non-shared storage migration test using NBD
> >   server and drive-mirror"
> > 
> >   Uses VM.add_drive() from iotests.py.  Need to replace by
> >   VM.add_blockdev(), I guess.
> 
> Either that, or just add a node name:
> 
>     dest_vm.add_drive(dest_img_path, opts='node-name=drive0-root')
> 
> And then refer to that node name in block-export-add.
> 
> > * tests/qemu-iotests/147 "Test case for NBD's blockdev-add interface"
> > * tests/qemu-iotests/205 "Tests for qmp command block-export-del"
> > 
> >   Are these redundant with 307 "Test the block export QAPI interfaces"?
> >   If yes, we don't convert them.
> 
> Unclear to me at first sight. The comment in 147 sounds more like it's
> focussed on the NBD block driver (the client side), but it seems to do a
> lot of server-side things, too. Is it about all the different ways you
> could connect to an NBD server?
> 
> Maybe some things could be merged, unclear to me at the first sight.
> Eric?

I'm not the original author of any of these three tests (147, 205,
307), but looking at them now, it looks like 147 still has some
independent use (checking whether the NBD server can start on various
interfaces), while 205 does seem to be more or less a duplicate of
307.  If we declare one or both tests as redundant, we're back at my
earlier question of what to do when we retire an iotest number.

> 
> > Tests using nbd-server-add with a node name:
> > 
> > * tests/qemu-iotests/041
> > * tests/qemu-iotests/182
> > * tests/qemu-iotests/208
> > * tests/qemu-iotests/223
> > * tests/qemu-iotests/240
> > * tests/qemu-iotests/281
> > * tests/qemu-iotests/299
> > * tests/qemu-iotests/tests/image-fleecing
> > * tests/qemu-iotests/tests/nbd-in-qcow2-chain
> > * tests/qemu-iotests/tests/vvfat
> > 
> >   These are all easy enough to convert.
> > 
> > > If you insist on using BlockBackend names only when creating the VM,
> > > it's a bit more involved, but 'query-block' can tell you the node name
> > > of a given BlockBackend even if it's automatically generated, and then
> > > you can use that.
> > 
> > This is reasonable advice for someone who got himself into a situation
> > where nodes lack stable node names.
> > 
> > It's not reasonable advice for someone who needs to use -drive to
> > configure onboard devices.  They'd gladly specify node names if they
> > knew why and how.  You already explained why to me.  Can you also tell
> > me how?
> 
> I haven't heard of people exporting on-board device images via NBD, but
> it's easy enough to add a node name:
> 
> -drive if=pflash,file=test.img,node-name=my_flash_img
> 
> Kevin
> 

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


