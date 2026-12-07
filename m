Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9021606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hhgKmwgS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaao2-0007VP-1s; Mon, 07 Dec 2026 10:39:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xaanz-0007VA-9j
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:39:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xaanw-0001vF-S7
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:39:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796657939;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gxt1cPFvfQCiKhrdx8ZCr4Axq6wMt3NSOJAjh3Ec17s=;
 b=hhgKmwgSJZzyNZ5fQyLUxdkcrJAFMXcNl4vEVt2VYTqYvhTVThAHmkl6YWokxLAVZx7d7q
 YgP/SC+1SqW2yBnCrMfKCQoJj81rsu2TU111PzR1GVtyxZvQcbBUEdPYYrpVG4iVj0d0s5
 F0v6Jpz3Za3JZ2+JKSBZHKy9GURJr6w=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-173-Ig1sw2WGPq2zykLUkj69Nw-1; Mon,
 7 Dec 2026 15:38:56 +0000
X-MC-Unique: Ig1sw2WGPq2zykLUkj69Nw-1
X-Mimecast-MFC-AGG-ID: Ig1sw2WGPq2zykLUkj69Nw_1796657935
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 698D618028A1
 for <qemu-devel@nongnu.org>; Mon,  7 Dec 2026 15:38:55 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.9])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id ED30A1805B32; Mon,  7 Dec 2026 15:38:53 +0000 (UTC)
Date: Mon, 7 Dec 2026 16:38:51 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, Eric Blake <eblake@redhat.com>,
 Hanna Czenczek <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
Message-ID: <axbTC6UnT8zCWAMq@redhat.com>
References: <87ik1ably8.fsf@pond.sub.org> <axLDfTthRZrY2QxG@redhat.com>
 <87a4mhxvzb.fsf@pond.sub.org> <axaWc-pIRf1zar10@redhat.com>
 <87v755wb1h.fsf@pond.sub.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87v755wb1h.fsf@pond.sub.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 07.12.2026 um 13:05 hat Markus Armbruster geschrieben:
> Kevin Wolf <kwolf@redhat.com> writes:
> 
> > Am 07.12.2026 um 10:48 hat Markus Armbruster geschrieben:
> >> Kevin Wolf <kwolf@redhat.com> writes:
> 
> [...]
> 
> >> > If you insist on using BlockBackend names only when creating the VM,
> >> > it's a bit more involved, but 'query-block' can tell you the node name
> >> > of a given BlockBackend even if it's automatically generated, and then
> >> > you can use that.
> >> 
> >> This is reasonable advice for someone who got himself into a situation
> >> where nodes lack stable node names.
> >> 
> >> It's not reasonable advice for someone who needs to use -drive to
> >> configure onboard devices.  They'd gladly specify node names if they
> >> knew why and how.  You already explained why to me.  Can you also tell
> >> me how?
> >
> > I haven't heard of people exporting on-board device images via NBD, but
> > it's easy enough to add a node name:
> >
> > -drive if=pflash,file=test.img,node-name=my_flash_img
> 
> Parameter node-name is not documented in qemu-options.hx.  I didn't know
> it exists.

I believe -drive accepts everything that is in BlockdevOptions [1].
Which is hard to get documented anywhere (especially if it should stay
in sync with QAPI) because of how big it is, but maybe at least the
options in 'base' could be documented explicitly.

Kevin

[1] As long as keyval syntax can express it, anyway


