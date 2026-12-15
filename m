Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA91606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bSNOCgeH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVfX-0001zq-Fw; Tue, 15 Dec 2026 11:46:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xdVfG-0001yl-5S
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:46:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xdVfE-00025Y-En
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:46:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797353165;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=vIHhc0xvyg/sIarxmRazgT4DYiaLyohXmfqzHc4ohfc=;
 b=bSNOCgeHBU1R2wZyR/+E+fcDLF/BpDsWIzhiJ42vqxwieNNZ+NXEQsLnRl4ohBt45U7886
 1XBcfOUQ/HKn97kiUPBSMjm22SI+x3MYOaPskA3fVBKTb0gGlXSSwndxqgZ/a7WvDZAQIN
 LAJQOKcPMy0ZPkyZ4yWHM5x/q/Ov7dg=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-183-5zQmp1Q0ORWhraz9VZDFBw-1; Tue,
 15 Dec 2026 16:46:03 +0000
X-MC-Unique: 5zQmp1Q0ORWhraz9VZDFBw-1
X-Mimecast-MFC-AGG-ID: 5zQmp1Q0ORWhraz9VZDFBw_1797353162
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0E8B618002D7; Tue, 15 Dec 2026 16:46:02 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2A3A73001D9D; Tue, 15 Dec 2026 16:45:56 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:45:54 -0600
From: Eric Blake <eblake@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-block@nongnu.org, hreitz@redhat.com, stefanha@redhat.com, 
 mst@redhat.com, cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com, 
 atolani@redhat.com, manos.pitsidianakis@linaro.org, borntraeger@linux.ibm.com, 
 pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: Re: [RFC PATCH 04/10] virtio-blk: Add minimal
 VIRTIO_BLK_F_EXT_GET_ID support
Message-ID: <ayFsHKGQ99y0NUYu@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-5-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214223600.183165-5-kwolf@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:35:54PM +0100, Kevin Wolf wrote:
> This implements the interface changes required by the feature flag
> VIRTIO_BLK_F_EXT_GET_ID. It doesn't allow the user to use longer serials
> or additional types of identifiers yet.
> 
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> ---
>  hw/block/virtio-blk-common.c |  2 ++
>  hw/block/virtio-blk.c        | 56 +++++++++++++++++++++++++++++-------
>  hw/core/machine.c            |  4 +++
>  hw/virtio/virtio-qmp.c       |  2 ++
>  4 files changed, 54 insertions(+), 10 deletions(-)
> 

> +++ b/hw/core/machine.c
> @@ -41,11 +41,15 @@
>  #include "qemu/audio.h"
>  #include "hw/arm/smmuv3.h"
>  
> +/* FIXME ext-get-id will miss 11.2 and should be in a future hw_compat__11_2 */

Obviously this goes away when you rebase without RFC, but if the rest
of the patch survives unchanged, it looks like the v1 spec (and I
doubt the v2 spec will break it), so you can add:

Reviewed-by: Eric Blake <eblake@redhat.com>

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


