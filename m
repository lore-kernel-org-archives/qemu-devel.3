Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58684606A681
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=SjqQ2ifo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaXTp-0003Jj-99; Mon, 07 Dec 2026 07:06:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xaXTl-0003G8-5X
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:06:01 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xaXTi-000390-0M
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:06:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796645133; bh=KhYF3oTtI7LNuanDp55uOlkzk4KOsV1+MtlQuQVtsvQ=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=SjqQ2ifouDuyaROUl3llmLA5sGnbXojTxtUbctNQy+6MCQbo4Ce201GTB8eit1LBn
 CI0CkO+DXRkkAtlEJbDKgeQsO0283cC+3PJEsi8kbQh5T2E8dZge/Q7WmeynYmhXDz
 KtzMmwBIRE3vrj4fBO2BIDXmQZShQH4u4ue6xMpQ=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 5F26720F70
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:05:33 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 741A921E6A04; Mon, 07 Dec 2026 13:05:46 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-devel@nongnu.org,  Eric Blake <eblake@redhat.com>,  Hanna Czenczek
 <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
In-Reply-To: <axaWc-pIRf1zar10@redhat.com> (Kevin Wolf's message of "Mon, 7
 Dec 2026 12:20:19 +0100")
References: <87ik1ably8.fsf@pond.sub.org> <axLDfTthRZrY2QxG@redhat.com>
 <87a4mhxvzb.fsf@pond.sub.org> <axaWc-pIRf1zar10@redhat.com>
Date: Mon, 07 Dec 2026 13:05:46 +0100
Message-ID: <87v755wb1h.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

> Am 07.12.2026 um 10:48 hat Markus Armbruster geschrieben:
>> Kevin Wolf <kwolf@redhat.com> writes:

[...]

>> > If you insist on using BlockBackend names only when creating the VM,
>> > it's a bit more involved, but 'query-block' can tell you the node name
>> > of a given BlockBackend even if it's automatically generated, and then
>> > you can use that.
>> 
>> This is reasonable advice for someone who got himself into a situation
>> where nodes lack stable node names.
>> 
>> It's not reasonable advice for someone who needs to use -drive to
>> configure onboard devices.  They'd gladly specify node names if they
>> knew why and how.  You already explained why to me.  Can you also tell
>> me how?
>
> I haven't heard of people exporting on-board device images via NBD, but
> it's easy enough to add a node name:
>
> -drive if=pflash,file=test.img,node-name=my_flash_img

Parameter node-name is not documented in qemu-options.hx.  I didn't know
it exists.

