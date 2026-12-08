Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E035D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eSf3z7xd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb0qS-0005H6-Ov; Tue, 08 Dec 2026 14:27:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xb0qQ-0005Aq-Fv
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:27:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xb0qO-00087H-Se
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:27:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796758040;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=N1ME9YCp+OCFJzRrBkfhywW/Ag0L7KqsMHn9B8HZWN4=;
 b=eSf3z7xd71HPcyYzNTGjFlFX/6v7u4Nw6vyjJxX4//JYW/2dzAKu00Xzt1zWRFw2kv5qee
 Yb/IPsqWLOQ9bvAmBNCJDWOKb/IhpOVT8LCvvQdJxbn9ojm4IoCcLz1k9UXgSbd3hcb3AG
 cITlG9zKSUyDCJUs109M5t3kAKMHej0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-93-4rLR4AORMy6RRNLGP521vA-1; Tue,
 8 Dec 2026 19:27:16 +0000
X-MC-Unique: 4rLR4AORMy6RRNLGP521vA-1
X-Mimecast-MFC-AGG-ID: 4rLR4AORMy6RRNLGP521vA_1796758034
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 862EC18C9F00; Tue,  8 Dec 2026 19:27:14 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7AA8D195608B; Tue,  8 Dec 2026 19:27:13 +0000 (UTC)
Date: Tue, 8 Dec 2026 14:27:12 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: qemu-devel@nongnu.org, Damien Le Moal <dlemoal@kernel.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Eric Blake <eblake@redhat.com>,
 qemu-block@nongnu.org, Sam Li <faithilikerun@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>,
 Jeuk Kim <jeuk20.kim@samsung.com>, Daejun Park <daejun7.park@samsung.com>
Subject: Re: [PATCH v19 04/11] block: define errnos for zone protocol errors
Message-ID: <20261208192712.GB302895@shajnocz.csb>
References: <20261127171108.3256778-1-cassel@kernel.org>
 <20261127171108.3256778-5-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127171108.3256778-5-cassel@kernel.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=stefanha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:11:01PM +0100, Niklas Cassel wrote:
> A block driver that emulates zones (e.g. qcow2 with the zoned format
> feature) rejects requests that violate the zone protocol, and the device
> model has to report each of these to the guest with the matching zone
> error (ZAC/ZBC sense data, virtio-blk zone status codes, ...). It can
> only do so if each condition comes with an errno of its own, rather than
> a generic one such as EIO.
> 
> Define one for each condition:
> 
>   BLK_ZE_UNALIGNED_WRITE  ESPIPE        write not at the write pointer
>   BLK_ZE_BOUNDARY         ERANGE        write past the zone capacity
>   BLK_ZE_OPEN_RESOURCE    ETOOMANYREFS  open zone limit reached
>   BLK_ZE_ACTIVE_RESOURCE  EOVERFLOW     active zone limit reached
>   BLK_ZE_FULL             EXFULL        write to a full zone
> 
> ETOOMANYREFS and EOVERFLOW are what Linux returns for
> BLK_STS_ZONE_OPEN_RESOURCE and BLK_STS_ZONE_ACTIVE_RESOURCE, so a host
> zoned device used through file-posix already reports the same values.
> For the boundary case, ERANGE is used rather than EFBIG, which the host
> file system can legitimately return for an image file.
> 
> A write that is not at the write pointer gets ESPIPE, which file and
> block device I/O never return, rather than EINVAL, which a zoned driver
> also uses for invalid requests such as an invalid zone state
> transition. So a device model can map each of these errnos to its zone
> error without having to know which request failed.
> 
> A full zone has no write pointer, and ZAC, ZBC, NVMe ZNS and virtio-blk
> all report a write to a full zone differently from a write that is not
> at the write pointer, so it gets its own errno, EXFULL.
> 
> ETOOMANYREFS is not POSIX and EXFULL is Linux-specific, so provide
> fallbacks for hosts that lack them.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>  include/block/block-common.h | 17 +++++++++++++++++
>  include/qemu/osdep.h         |  6 ++++++
>  2 files changed, 23 insertions(+)

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>


