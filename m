Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB14606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LIfYgLvU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdW4w-0004ud-F7; Tue, 15 Dec 2026 12:12:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rjones@redhat.com>) id 1xdW4v-0004uB-KC
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:12:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rjones@redhat.com>) id 1xdW4t-0004FV-3w
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:12:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797354757;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8YzKJNIgmGNu/NsFMjci+UuhFjOKB7cRQ9jnT1huIg4=;
 b=LIfYgLvUMAy9fvc0SFgjNaid8e9tPWA41g25oIvJnO11uNdmjDkm8yoNbfQGXxzZ93qz+K
 1TTlPNyZCIOCyRxbMfyqRA8N6uJGOf4ycBKq0j3DlkoCQg8GKvSUdlKz6lIHgwkjAj+v0d
 E3cmmXVmU3jLfsfNjE2VDghY4zjo4r0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-644-xgpRUtKmNUGN794nvZilAA-1; Tue,
 15 Dec 2026 17:11:15 +0000
X-MC-Unique: xgpRUtKmNUGN794nvZilAA-1
X-Mimecast-MFC-AGG-ID: xgpRUtKmNUGN794nvZilAA_1797354674
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 32BF21956096; Tue, 15 Dec 2026 17:11:14 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4A39D588; Tue, 15 Dec 2026 17:11:13 +0000 (UTC)
Date: Tue, 15 Dec 2026 17:11:12 +0000
From: "Richard W.M. Jones" <rjones@redhat.com>
To: Eric Blake <eblake@redhat.com>
Cc: Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org, hreitz@redhat.com,
 stefanha@redhat.com, mst@redhat.com, cohuck@redhat.com,
 afishman@redhat.com, atolani@redhat.com,
 manos.pitsidianakis@linaro.org, borntraeger@linux.ibm.com,
 pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: Re: [RFC PATCH 01/10] [DO NOT MERGE]
 include/standard-headers/linux/virtio_blk.h updates
Message-ID: <20261215171112.GY1433@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-2-kwolf@redhat.com>
 <ayFeMoG07OOew5IT@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayFeMoG07OOew5IT@redhat.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rjones@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:38:22AM -0600, Eric Blake wrote:
> On Mon, Dec 14, 2026 at 11:35:51PM +0100, Kevin Wolf wrote:
> > Temporary hack to make the code build while corresponding kernel patches
> > haven't been merged yet. Eventually updated kernel headers will be
> > synced so that this commit won't be needed.
> > 
> > Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> > ---
> >  include/standard-headers/linux/virtio_blk.h | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> > 
> > diff --git a/include/standard-headers/linux/virtio_blk.h b/include/standard-headers/linux/virtio_blk.h
> > index d7be3cf5e42..a7700868c28 100644
> > --- a/include/standard-headers/linux/virtio_blk.h
> > +++ b/include/standard-headers/linux/virtio_blk.h
> > @@ -42,6 +42,7 @@
> >  #define VIRTIO_BLK_F_WRITE_ZEROES	14	/* WRITE ZEROES is supported */
> >  #define VIRTIO_BLK_F_SECURE_ERASE	16 /* Secure Erase is supported */
> >  #define VIRTIO_BLK_F_ZONED		17	/* Zoned block device */
> > +#define VIRTIO_BLK_F_EXT_GET_ID	20 /* Long serials, additional IDs */
> 
> This is a temporary patch, but is there a reason 18 and 19 are
> skipped?
> 
> My guess - the spec has reserved other flags that we don't (yet) care
> about in QEMU, and since you are just hacking for a build but this
> series doesn't use those flags, the gap is expected, but won't be
> present when we can actually sync with new-enough kernel headers after
> the spec change is approved.

The virtio spec reserves 18 (VIRTIO_BLK_F_REQ_FLAGS) &
19 (VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA).

Rich.

-- 
Richard Jones, Virtualization Group, Red Hat http://people.redhat.com/~rjones
Read my programming and virtualization blog: http://rwmj.wordpress.com
virt-top is 'top' for virtual machines.  Tiny program with many
powerful monitoring features, net stats, disk stats, logging, etc.
http://people.redhat.com/~rjones/virt-top


