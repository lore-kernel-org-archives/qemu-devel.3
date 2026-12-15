Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEF8606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbjmVhll
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUtm-0001TQ-Q6; Tue, 15 Dec 2026 10:57:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xdUtX-0001RP-J7
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:56:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xdUtU-0007j9-Vz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:56:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797350207;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=p25VE2a5ghMa08ueXuxIBLXIBTfeQWCv5kTKJbQFZSw=;
 b=EbjmVhllAfjMusQDLzy8Hx03yLUafaqxqmCFhCJZvafIqd1jULFAC/kK1aDgxLJiCsUvVk
 TZB/UmWPUS9r3vOcVR38A42AMsPq0s/BUM6Q9cT+QcaWe6aMuRDTKA06f0ZDXXioWwY5wQ
 iUavEs/35rFTar8EnE/VJ/1iS1r/7qc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-438-mhhuZFuoPQuPRZ0My8SAhQ-1; Tue,
 15 Dec 2026 15:56:43 +0000
X-MC-Unique: mhhuZFuoPQuPRZ0My8SAhQ-1
X-Mimecast-MFC-AGG-ID: mhhuZFuoPQuPRZ0My8SAhQ_1797350201
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7423B19560B6; Tue, 15 Dec 2026 15:56:41 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A72C3180034C; Tue, 15 Dec 2026 15:56:37 +0000 (UTC)
Date: Tue, 15 Dec 2026 09:56:35 -0600
From: Eric Blake <eblake@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-block@nongnu.org, hreitz@redhat.com, stefanha@redhat.com, 
 mst@redhat.com, cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com, 
 atolani@redhat.com, manos.pitsidianakis@linaro.org, borntraeger@linux.ibm.com, 
 pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: Re: [RFC PATCH 02/10] virtio-blk: Represent truncated serial in qdev
 property
Message-ID: <ayFfFqsxL5TbVlMY@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-3-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214223600.183165-3-kwolf@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:35:52PM +0100, Kevin Wolf wrote:
> If the guest can only see the first 20 characters of the serial, we
> shouldn't pretend to have a longer string in the 'serial' qdev property
> (which is visible through things like QOM or 'info qtree').
> 
> Truncate the serial already in the internal state of the device to make
> sure we don't mix both versions anywhere. Apart from making the property
> value match reality this is also an important preparation for enabling
> true long serials that aren't truncated.
> 
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> ---
> Stefan thought it was risky to include this in 11.2, so I deferred it,
> but now it's back. We really need to keep the truncated version in
> conf->serial for the following patches.
> 
> If we really think that the change in QOM is risky (I don't expect
> anyone looks at it and we never really defined a compatibility promise
> for it), we'd have to add a second conf->untruncated_serial as the real
> property and then copy the version exposed to the guest to conf->serial
> in realize.

I don't have a strong reason to preserve the QOM property, but if
anyone else one, speak up.

> 
>  hw/block/virtio-blk.c | 6 ++++++
>  1 file changed, 6 insertions(+)

Reviewed-by: Eric Blake <eblake@redhat.com>


-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


