Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA898606A337
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AFQ6tr6Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabzd-00020u-Co; Mon, 07 Dec 2026 11:55:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xabzZ-00020J-K9
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:55:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xabzY-0007lC-5q
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:55:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796662507;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=c407iWM5JELbOhbthHSzRxn4kLOw6TVTWsMKNl0GJQk=;
 b=AFQ6tr6QZH133/f99sevtR8VfVZKZnKPy3WPaJM70XnRtQZlFV+97XvsNVIcJHaf+Wh6NL
 YVSqAeAbsGpUs+JfLGdtYqOF0uEEjW9/MVGCNjGOVTzEulG2lJiIgvxCu8z07seTI7+9fI
 VFXSIbyJHHeVa3BtBzKN606nlTkWKsc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-692-ESPgTMo-OYK4t2mp1OIzhQ-1; Mon,
 7 Dec 2026 16:55:02 +0000
X-MC-Unique: ESPgTMo-OYK4t2mp1OIzhQ-1
X-Mimecast-MFC-AGG-ID: ESPgTMo-OYK4t2mp1OIzhQ_1796662501
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6A18419773E6; Mon,  7 Dec 2026 16:55:01 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9FE0118011EB; Mon,  7 Dec 2026 16:54:55 +0000 (UTC)
Date: Mon, 7 Dec 2026 10:54:53 -0600
From: Eric Blake <eblake@redhat.com>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com, 
 hreitz@redhat.com, stefanha@redhat.com, fam@euphon.net, qemu-stable@nongnu.org
Subject: Re: [PATCH for-11.2? 0/3] block: fix FUA flush ordering with write_gen
Message-ID: <axbJ7nX3QA6Q4wz7@redhat.com>
References: <20261205092514.404-1-akshatrawat095@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205092514.404-1-akshatrawat095@gmail.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 09:25:11AM +0000, Akshat Rawat wrote:
> Hi,
> 
> This series fixes an ordering issue where emulated BDRV_REQ_FUA flushes
> can be skipped by bdrv_co_flush() when bs->flushed_gen already matches
> bs->write_gen, including file-posix under aio=threads (GitLab #5056).

How long has this been broken? We are really late in the 11.2 release
cycle; is fixing this something important enough to hold up the
release, or is this series better used as an early 12.0 patch plus
later backporting to 11.2.1 stable?  Adding qemu-stable in cc.

> 
> Moving generic FUA flush emulation into bdrv_aligned_pwritev() after
> bdrv_co_write_req_finish() ensures bs->write_gen is incremented before
> bdrv_co_flush() runs. Updating file-posix not to advertise BDRV_REQ_FUA
> for aio=threads lets the block layer emulate it uniformly (once across
> max_transfer splits), while raw_co_prw()'s thread-pool fallback calls
> raw_co_flush_to_disk() directly if entered with BDRV_REQ_FUA set.
> 
> Tested locally with unit tests (including /block-backend/emulate_fua_flush),
> qtest-x86_64, and qcow2/raw iotests (including file-fua with aio=threads
> under writeback and cache=none). aio=native and aio=io_uring paths were
> not executed locally as libaio and liburing dev headers are not
> installed in this build environment.
> 
> Thanks,
> Akshat
> 
> Akshat Rawat (3):
>   block/io: emulate FUA after bdrv_co_write_req_finish()
>   block/file-posix: let block layer emulate FUA under aio=threads
>   tests: add regression coverage for emulated FUA flushes
> 
>  block/file-posix.c                    |  18 ++-
>  block/io.c                            | 111 ++++++++-------
>  tests/qemu-iotests/tests/file-fua     |  76 +++++++++++
>  tests/qemu-iotests/tests/file-fua.out |  15 ++
>  tests/unit/test-block-backend.c       | 188 +++++++++++++++++++++++++-
>  5 files changed, 349 insertions(+), 59 deletions(-)
>  create mode 100755 tests/qemu-iotests/tests/file-fua
>  create mode 100644 tests/qemu-iotests/tests/file-fua.out
> 
> -- 
> 2.53.0
> 
> 
> 

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


