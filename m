Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF1D606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iR0xCBjx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaWls-0002ba-QG; Mon, 07 Dec 2026 06:20:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xaWlj-0002ao-4K
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:20:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xaWlh-0005Hf-9j
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:20:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796642429;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1xMujk55nyxdYntjKuHYHbvAZ+Z8PIOyOzr5gM+kmuA=;
 b=iR0xCBjxV9iT6FClkdpfa6RXJG588lg1Zu5p4y2M+pPniAkpFeyjp1okBFFdMhnjiCWRQY
 XhRqSgzLZUAQMEW2foPq9h3Gq+X8i//QDLiiy/ifGnOntZg+fUDDxY6W7OygehBKPMHOM+
 Y23AbbXPwGDS5iQF3mrw0H9TYmuCUH0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-150-DcQQkwpJMs-n4NsrasEDOg-1; Mon,
 7 Dec 2026 11:20:24 +0000
X-MC-Unique: DcQQkwpJMs-n4NsrasEDOg-1
X-Mimecast-MFC-AGG-ID: DcQQkwpJMs-n4NsrasEDOg_1796642423
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 649F8195FCE6
 for <qemu-devel@nongnu.org>; Mon,  7 Dec 2026 11:20:23 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.9])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C261D1803AFD; Mon,  7 Dec 2026 11:20:21 +0000 (UTC)
Date: Mon, 7 Dec 2026 12:20:19 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, Eric Blake <eblake@redhat.com>,
 Hanna Czenczek <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
Message-ID: <axaWc-pIRf1zar10@redhat.com>
References: <87ik1ably8.fsf@pond.sub.org> <axLDfTthRZrY2QxG@redhat.com>
 <87a4mhxvzb.fsf@pond.sub.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87a4mhxvzb.fsf@pond.sub.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 07.12.2026 um 10:48 hat Markus Armbruster geschrieben:
> Kevin Wolf <kwolf@redhat.com> writes:
> 
> > Am 03.12.2026 um 13:14 hat Markus Armbruster geschrieben:
> >> When replacing an nbd-server-add command by a block_export_type_nbd
> >> command
> >> [...]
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
> >> 
> >>       Or is exporting something without a node-name deprecated without
> >>       replacement?
> >
> > Just setting a node-name is the easiest way, I don't think there is ever
> > a reason not to do this. (It would also be a nice opportunity to stop
> > using -drive, except maybe in test cases explicitly testing -drive, but
> > that makes the change a bit bigger.)
> 
> There are quite a few tests that still use -drive.  I'm happy to
> modernize the ones I touch anyway to replace nbd-server-add.
> 
> Tests using nbd-server-add without a node name:
> 
> * tests/qemu-iotests/140 "Test case for ejecting a BlockBackend with an
>   NBD server attached to it"
> 
>   Uses -drive.  Need to replace by -blockdev, I guess.

Sounds like it's testing this part of nbd_server_add():

    /*
     * nbd-server-add removes the export when the named BlockBackend used for
     * @device goes away.
     */
    on_eject_blk = blk_by_name(arg->device);
    if (on_eject_blk) {
        nbd_export_set_on_eject_blk(export, on_eject_blk);
    }

This is functionality that really has no replacement, so the test case
probably doesn't make sense without nbd-server-add any more.

> * tests/qemu-iotests/194 "Non-shared storage migration test using NBD
>   server and drive-mirror"
> 
>   Uses VM.add_drive() from iotests.py.  Need to replace by
>   VM.add_blockdev(), I guess.

Either that, or just add a node name:

    dest_vm.add_drive(dest_img_path, opts='node-name=drive0-root')

And then refer to that node name in block-export-add.

> * tests/qemu-iotests/147 "Test case for NBD's blockdev-add interface"
> * tests/qemu-iotests/205 "Tests for qmp command block-export-del"
> 
>   Are these redundant with 307 "Test the block export QAPI interfaces"?
>   If yes, we don't convert them.

Unclear to me at first sight. The comment in 147 sounds more like it's
focussed on the NBD block driver (the client side), but it seems to do a
lot of server-side things, too. Is it about all the different ways you
could connect to an NBD server?

Maybe some things could be merged, unclear to me at the first sight.
Eric?

> Tests using nbd-server-add with a node name:
> 
> * tests/qemu-iotests/041
> * tests/qemu-iotests/182
> * tests/qemu-iotests/208
> * tests/qemu-iotests/223
> * tests/qemu-iotests/240
> * tests/qemu-iotests/281
> * tests/qemu-iotests/299
> * tests/qemu-iotests/tests/image-fleecing
> * tests/qemu-iotests/tests/nbd-in-qcow2-chain
> * tests/qemu-iotests/tests/vvfat
> 
>   These are all easy enough to convert.
> 
> > If you insist on using BlockBackend names only when creating the VM,
> > it's a bit more involved, but 'query-block' can tell you the node name
> > of a given BlockBackend even if it's automatically generated, and then
> > you can use that.
> 
> This is reasonable advice for someone who got himself into a situation
> where nodes lack stable node names.
> 
> It's not reasonable advice for someone who needs to use -drive to
> configure onboard devices.  They'd gladly specify node names if they
> knew why and how.  You already explained why to me.  Can you also tell
> me how?

I haven't heard of people exporting on-board device images via NBD, but
it's easy enough to add a node name:

-drive if=pflash,file=test.img,node-name=my_flash_img

Kevin


