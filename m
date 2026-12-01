Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3FC606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T/OSEQqf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOfq-0000ng-30; Tue, 01 Dec 2026 09:17:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYOfn-0000mZ-Gc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:17:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYOfl-0002bE-2y
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796134650;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gM3JSByybihce/Jf24qf+UT6o+22RR8+XWUUA2VGbbo=;
 b=T/OSEQqfyjDY/YsHFVFA/N/qBeXrtVI1bWJOiZLGppEG2lTeQeaaeqkrrPk4Pa+Obq1EHL
 vq9+xqRxn3di0unYVbzguPItu61uKkmizBn9cNOJTuoXaeI/nWftUUeFrvM7kR2jyhbuHv
 X5Lh061E+vXQXcsQmQMbiNGAKNTwttg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-391-G4-ComvtN2GYGUtxeO7yeA-1; Tue,
 1 Dec 2026 14:17:26 +0000
X-MC-Unique: G4-ComvtN2GYGUtxeO7yeA-1
X-Mimecast-MFC-AGG-ID: G4-ComvtN2GYGUtxeO7yeA_1796134645
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6DA501967C40; Tue,  1 Dec 2026 14:17:25 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8BB5A18011F0; Tue,  1 Dec 2026 14:17:20 +0000 (UTC)
Date: Tue, 1 Dec 2026 08:17:16 -0600
From: Eric Blake <eblake@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-block@nongnu.org, hreitz@redhat.com, borntraeger@linux.ibm.com, 
 pbonzini@redhat.com, qemu-s390x@nongnu.org, qemu-devel@nongnu.org, 
 qemu-stable@nongnu.org
Subject: Re: [PATCH for-11.2] block: Restore fast path for non-serialising
 requests
Message-ID: <aw7Wbz4N-t-MpQwH@redhat.com>
References: <20261130103501.38910-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130103501.38910-1-kwolf@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:35:01AM +0100, Kevin Wolf wrote:
> Commit 0bd5a1b3d60c added a bdrv_wait_serialising_requests_locked() call
> without the fast path for bs->serialising_in_flight == 0, which was
> present in the bdrv_wait_serialising_requests() it replaced (removed in
> cf4f672c11d6). This causes performance regressions when there are no
> serialising requests in flight: Instead of just comparing the counter,
> this now has to iterate through the whole list of tracked requests.
> 
> Add the fast path back in bdrv_wait_serialising_requests_locked().
> 
> Now that all users of bs->serialising_in_flight hold the mutex, more
> changes could be made (e.g. it doesn't have to be atomic any more, or it
> could be changed to keep a separate list of serialising requests), but
> given how late we're in the release cycle, this is left for another day.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 0bd5a1b3d60c ('block: Fix corruption from broken RMW atomicity')
> Reported-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> ---
> Paolo had suggested moving the check to bdrv_find_conflicting_request(),
> and while I think this should be semantically equivalent, I decided to
> keep the exact shape of the patch that Christian actually tested to be
> on the safe side.

Reasonable for risk management.

> 
> For 12.0, I think having a list of serialising requests instead of a
> counter would be the better solution anyway.
> 
>  block/io.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/block/io.c b/block/io.c
> index e4568d4d244..5e2734e540a 100644
> --- a/block/io.c
> +++ b/block/io.c
> @@ -703,6 +703,10 @@ bdrv_wait_serialising_requests_locked(BdrvTrackedRequest *self)
>  {
>      BdrvTrackedRequest *req;
>  
> +    if (!qatomic_read(&self->bs->serialising_in_flight)) {
> +        return;
> +    }
> +
>      while ((req = bdrv_find_conflicting_request(self))) {
>          /*
>           * If this request is the active owner of the data blocks it accesses,

Reviewed-by: Eric Blake <eblake@redhat.com>

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


