Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBAE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LchA1cqJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXKL-0005p6-5s; Tue, 15 Dec 2026 13:32:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdXKG-0005nH-Op
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 13:32:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xdXKE-0005LY-Dy
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 13:32:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797359551;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wkqb4GzuaDo9TrMSLRPWXQp2sTx9d9GpStSisnlZU/M=;
 b=LchA1cqJ9AOAjQGeJTGM9q2W/F6YpIOuwLD37fQTkQaU/ZF9BknbgfOen/FSS36wJPmQlP
 XwqScSEzNcENyBjDJfCmUWh+P2IRWOvKDkA/YWYXYZYCUfcRn5YHQeYEDCAzV7bkJW7RTh
 jt9qkRIwqUQ8rtX4k3cXQz2fD/0EtVk=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-328-SwKpSHGZOC2qo-ITbFFvuw-1; Tue,
 15 Dec 2026 18:32:26 +0000
X-MC-Unique: SwKpSHGZOC2qo-ITbFFvuw-1
X-Mimecast-MFC-AGG-ID: SwKpSHGZOC2qo-ITbFFvuw_1797359545
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EF7431956047; Tue, 15 Dec 2026 18:32:24 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.12])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EF1523000F09; Tue, 15 Dec 2026 18:32:20 +0000 (UTC)
Date: Tue, 15 Dec 2026 19:32:18 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Eric Blake <eblake@redhat.com>
Cc: qemu-block@nongnu.org, hreitz@redhat.com, stefanha@redhat.com,
 mst@redhat.com, cohuck@redhat.com, rjones@redhat.com,
 afishman@redhat.com, atolani@redhat.com,
 manos.pitsidianakis@linaro.org, borntraeger@linux.ibm.com,
 pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: Re: [RFC PATCH 05/10] virtio-blk: Add long-serial property
Message-ID: <ayGHsnnUyqWVn77A@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-6-kwolf@redhat.com>
 <ayFyZmwMXI4nnfMO@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayFyZmwMXI4nnfMO@redhat.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.2026 um 18:12 hat Eric Blake geschrieben:
> On Mon, Dec 14, 2026 at 11:35:55PM +0100, Kevin Wolf wrote:
> > This option enables serials that are longer than the traditional
> > 20 byte limit. The option is disabled by default to avoid breaking
> > existing guests that were installed with a truncated serial number.
> > 
> > If the guest doesn't support VIRTIO_BLK_F_EXT_GET_ID and the serial is
> > longer than 20 bytes, GET_ID requests return an error and a cleared data
> > buffer now. It is better not to return any serial than a truncated one.
> > 
> > Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> > ---
> >  docs/about/deprecated.rst      |  4 +++-
> >  include/hw/virtio/virtio-blk.h |  1 +
> >  hw/block/virtio-blk.c          | 44 +++++++++++++++++++++++++++-------
> >  3 files changed, 39 insertions(+), 10 deletions(-)
> > 
> 
> > +    if (conf->serial) {
> > +        if (!s->long_serial && strlen(conf->serial) > VIRTIO_BLK_ID_BYTES) {
> > +            char *truncated;
> >  
> > -        warn_report("serial is longer than %d characters and will be truncated "
> > -                    "for the guest. This configuration is deprecated.",
> > -                    VIRTIO_BLK_ID_BYTES);
> > +            warn_report("serial is longer than %d characters and will be "
> > +                        "truncated for the guest. This configuration is "
> > +                        "deprecated.", VIRTIO_BLK_ID_BYTES);
> > +            if (strlen(conf->serial) <= UINT8_MAX) {
> > +                error_printf("Hint: Consider enabling long-serial=on if the "
> > +                             "length of serial is intentional\n");
> 
> Making sure I am getting the spec proposal correct (I compared to
> https://lore.kernel.org/virtio-comment/20261213092226-mutt-send-email-mst@kernel.org/T/#t
> for the v1 spec, but don't expect v2 to change that part): when the
> serial string is 255 bytes (not including a trailing NUL), it is still
> compliant (and not the user is capped to 254 non-NUL bytes because the
> trailing NUL must be part of an advertised size).

Yes, the only thing that limits the serial length is that serial_len is
u8, and that one is defined not to include a trailing NUL. So full 255
ASCII characters is allowed and the driver would have to request at
least 256 bytes.

Come to think of it, there is no reason why we should force the driver
to read the terminating NUL byte if it doesn't have a use for it, but
just stores the length separately. I think I'll modify this for the next
version so that a 255 byte request is valid for reading a serial of
255 ASCII characters.

Kevin


