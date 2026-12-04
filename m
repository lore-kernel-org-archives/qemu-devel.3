Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95D1606A6A4
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J4DTKGNr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTZi-00033v-VW; Fri, 04 Dec 2026 08:43:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xZTZb-00031z-AF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:43:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xZTZY-00058w-TR
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:43:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796391816;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+6AI69PG7VjuivUBlbM4Y8DD4kmRrEP4JyW6kHOdQTk=;
 b=J4DTKGNrMl+bRwuJD83JZc6LECswozSVL0m470LkpBJIbTsrwY/j0YZfmyagA1DF3Q7tiZ
 b1aOFTbP0CnpU9YxkTtT5qHVdHtog38jK7XiY2Fj2n4K182ze8jsUQ1Xyc6hJ77h+m9hwv
 Ovjo+kdfrdgHqIBcG6OQkKtqEGpAXT4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-83-yzgLAu21MYWrOewQmHPoFQ-1; Fri,
 4 Dec 2026 13:43:30 +0000
X-MC-Unique: yzgLAu21MYWrOewQmHPoFQ-1
X-Mimecast-MFC-AGG-ID: yzgLAu21MYWrOewQmHPoFQ_1796391809
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3C49B190561D
 for <qemu-devel@nongnu.org>; Fri,  4 Dec 2026 13:43:29 +0000 (UTC)
Received: from redhat.com (unknown [10.44.48.9])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B2509180A30C; Fri,  4 Dec 2026 13:43:27 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:43:25 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, Eric Blake <eblake@redhat.com>,
 Hanna Czenczek <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
Message-ID: <axLDfTthRZrY2QxG@redhat.com>
References: <87ik1ably8.fsf@pond.sub.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87ik1ably8.fsf@pond.sub.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

Am 03.12.2026 um 13:14 hat Markus Armbruster geschrieben:
> When replacing an nbd-server-add command by a block_export_type_nbd
> command
> [...]
> * "node name of @device" is the spicy one:
> 
>   - If @device is a node name, I need to pass that.  Not a problem.
> 
>   - If @device is a device name, I need to figure out its node name, and
>     pass that.
> 
>     · If the thing was created with a user-specified node name, I need
>       to find the command that created it in the test / the doc example.
>       Not a problem.
> 
>     · Else, the node name is something QEMU made up on the spot, such as
>       "#block158".  Problem: I can't predict that name.
> 
>       Is block-export-add missing a way to specify a device name?
> 
>       Or is exporting something without a node-name deprecated without
>       replacement?

Just setting a node-name is the easiest way, I don't think there is ever
a reason not to do this. (It would also be a nice opportunity to stop
using -drive, except maybe in test cases explicitly testing -drive, but
that makes the change a bit bigger.)

If you insist on using BlockBackend names only when creating the VM,
it's a bit more involved, but 'query-block' can tell you the node name
of a given BlockBackend even if it's automatically generated, and then
you can use that.

Kevin


