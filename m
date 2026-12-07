Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA73F606A33E
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=tE/zaEPU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaVKV-0002Eu-59; Mon, 07 Dec 2026 04:48:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xaVKT-0002Em-N0
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 04:48:18 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xaVKR-0004xD-AY
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 04:48:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796636876; bh=nDe+5SbewF1GyyKcojHdgDeVcv1AB7+SLycwoApyDPo=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=tE/zaEPUm/9BsZ2q2utXwu5HQ7aR/cKRNN/eJCvn0YIAX8102ilwPqfRQKDDPlIAz
 c7iFZSwwuSoJAs4T49j8aj+KxUHGiq8Su0lPAytB3zeHoxbchrWLkzaKiH4v1iJPFm
 grZGJlec06tJdHoDi1p7XwmqdEV0dKQToqxoJtg8=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 2BD6320E8E
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:47:55 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 0171A21E6A04; Mon, 07 Dec 2026 10:48:08 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-devel@nongnu.org,  Eric Blake <eblake@redhat.com>,  Hanna Czenczek
 <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
In-Reply-To: <axLDfTthRZrY2QxG@redhat.com> (Kevin Wolf's message of "Fri, 4
 Dec 2026 14:43:25 +0100")
References: <87ik1ably8.fsf@pond.sub.org> <axLDfTthRZrY2QxG@redhat.com>
Date: Mon, 07 Dec 2026 10:48:08 +0100
Message-ID: <87a4mhxvzb.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kevin Wolf <kwolf@redhat.com> writes:

> Am 03.12.2026 um 13:14 hat Markus Armbruster geschrieben:
>> When replacing an nbd-server-add command by a block_export_type_nbd
>> command
>> [...]
>> * "node name of @device" is the spicy one:
>>=20
>>   - If @device is a node name, I need to pass that.  Not a problem.
>>=20
>>   - If @device is a device name, I need to figure out its node name, and
>>     pass that.
>>=20
>>     =C2=B7 If the thing was created with a user-specified node name, I n=
eed
>>       to find the command that created it in the test / the doc example.
>>       Not a problem.
>>=20
>>     =C2=B7 Else, the node name is something QEMU made up on the spot, su=
ch as
>>       "#block158".  Problem: I can't predict that name.
>>=20
>>       Is block-export-add missing a way to specify a device name?
>>=20
>>       Or is exporting something without a node-name deprecated without
>>       replacement?
>
> Just setting a node-name is the easiest way, I don't think there is ever
> a reason not to do this. (It would also be a nice opportunity to stop
> using -drive, except maybe in test cases explicitly testing -drive, but
> that makes the change a bit bigger.)

There are quite a few tests that still use -drive.  I'm happy to
modernize the ones I touch anyway to replace nbd-server-add.

Tests using nbd-server-add without a node name:

* tests/qemu-iotests/140 "Test case for ejecting a BlockBackend with an
  NBD server attached to it"

  Uses -drive.  Need to replace by -blockdev, I guess.

* tests/qemu-iotests/194 "Non-shared storage migration test using NBD
  server and drive-mirror"

  Uses VM.add_drive() from iotests.py.  Need to replace by
  VM.add_blockdev(), I guess.

* tests/qemu-iotests/147 "Test case for NBD's blockdev-add interface"
* tests/qemu-iotests/205 "Tests for qmp command block-export-del"

  Are these redundant with 307 "Test the block export QAPI interfaces"?
  If yes, we don't convert them.

Tests using nbd-server-add with a node name:

* tests/qemu-iotests/041
* tests/qemu-iotests/182
* tests/qemu-iotests/208
* tests/qemu-iotests/223
* tests/qemu-iotests/240
* tests/qemu-iotests/281
* tests/qemu-iotests/299
* tests/qemu-iotests/tests/image-fleecing
* tests/qemu-iotests/tests/nbd-in-qcow2-chain
* tests/qemu-iotests/tests/vvfat

  These are all easy enough to convert.

> If you insist on using BlockBackend names only when creating the VM,
> it's a bit more involved, but 'query-block' can tell you the node name
> of a given BlockBackend even if it's automatically generated, and then
> you can use that.

This is reasonable advice for someone who got himself into a situation
where nodes lack stable node names.

It's not reasonable advice for someone who needs to use -drive to
configure onboard devices.  They'd gladly specify node names if they
knew why and how.  You already explained why to me.  Can you also tell
me how?

