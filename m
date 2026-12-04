Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2C5606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=BzwYTdv/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPuz-0000tw-Al; Fri, 04 Dec 2026 04:49:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZPuw-0000tO-7K
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:49:26 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xZPuu-0003rG-Az
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:49:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796377748; bh=N6wAPD1Gt9k+PGCoTe6qC1DKGTTMJQcl44jYay00lxE=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=BzwYTdv/bXmPTTphEKJO8X8JQt+2Uhf3ROn6a15B1fOGwVO+U/oaQ78XXKl0rEnkT
 PHamyjg80c5mt8y3P2Py4jEuWDo7HbVF3zaQONprp5p1ceWGzEcbl5uATAQWIqNdnu
 36Q2x67PG8BA6Rt5suU5nWxotvzG4k/EFLRkNTuA=
Received: from blackfin.pond.sub.org
 (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 9A8EA211FD
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 10:49:08 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 95FA321E6A04; Fri, 04 Dec 2026 10:49:20 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Eric Blake <eblake@redhat.com>
Cc: qemu-devel@nongnu.org,  Kevin Wolf <kwolf@redhat.com>,  Hanna Czenczek
 <hreitz@redhat.com>
Subject: Re: How to replace deprecated nbd-server-add by block-export-add
In-Reply-To: <87ik198k92.fsf@pond.sub.org> (Markus Armbruster's message of
 "Fri, 04 Dec 2026 10:31:37 +0100")
References: <87ik1ably8.fsf@pond.sub.org> <axGc9JNQ27ey9Ddq@redhat.com>
 <87ik198k92.fsf@pond.sub.org>
Date: Fri, 04 Dec 2026 10:49:20 +0100
Message-ID: <874ict8jfj.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

Markus Armbruster <armbru@pond.sub.org> writes:

[...]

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

This is of course also problematic, because the name spaces aren't
separate.  If you have a block backend named "fred" *and* a node named
"fred", you get the block backend's node, not the node.  Even though the
parameter is called @node-name.  Trap for the unwary.

> * Accept only node name.  Example: blockdev-del, blockdev-set-active,
>   block-set-write-threshold, blockdev-insert-medium, block-export-add.
>
> * Accept only device name.  Can't find examples offhand.
>
> Having three kinds is unfortunate.  But it is what it is.

[...]

