Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511D4606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YaldXlcm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUuw-0001vb-BD; Tue, 15 Dec 2026 10:58:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cohuck@redhat.com>) id 1xdUuU-0001sf-18
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:57:53 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cohuck@redhat.com>) id 1xdUuQ-0007L9-Ff
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:57:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797350263;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=BOBIr6cisbiEWWHoYinhbwScgmvjT3HE8jMXpQ8qnNA=;
 b=YaldXlcmIqTvZ8KlUXJbEO0nWZJbR5oesxoPYfY8Jo3strm+3svhLkPW2YhP36CIVmqZ2s
 ZGD/zBAVmm1iup2EW6IiJn9wMYp/yNv3wZK6wUK7am31pltG9gyPFC+btuWt0tsdMmQ8Ze
 CG/pJSMjqsLZZHRvHt+1SNEThYUiGD0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-317-NELmq4HVMoarJkdzImDz4g-1; Tue,
 15 Dec 2026 15:57:39 +0000
X-MC-Unique: NELmq4HVMoarJkdzImDz4g-1
X-Mimecast-MFC-AGG-ID: NELmq4HVMoarJkdzImDz4g_1797350258
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D677118004F9; Tue, 15 Dec 2026 15:57:37 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 74F1830010E9; Tue, 15 Dec 2026 15:57:36 +0000 (UTC)
From: Cornelia Huck <cohuck@redhat.com>
To: Eric Blake <eblake@redhat.com>, Kevin Wolf <kwolf@redhat.com>
Cc: qemu-block@nongnu.org, hreitz@redhat.com, stefanha@redhat.com,
 mst@redhat.com, rjones@redhat.com, afishman@redhat.com,
 atolani@redhat.com, manos.pitsidianakis@linaro.org,
 borntraeger@linux.ibm.com, pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: Re: [RFC PATCH 01/10] [DO NOT MERGE]
 include/standard-headers/linux/virtio_blk.h updates
In-Reply-To: <ayFeMoG07OOew5IT@redhat.com>
Organization: "Red Hat GmbH, Sitz: Werner-von-Siemens-Ring 12, D-85630
 Grasbrunn, Handelsregister: Amtsgericht =?utf-8?Q?M=C3=BCnchen=2C?= HRB
 153243,
 =?utf-8?Q?Gesch=C3=A4ftsf=C3=BChrer=3A?= Ryan Barnhart, Charles Cachera,
 Avril Crosse O'Flaherty"
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-2-kwolf@redhat.com> <ayFeMoG07OOew5IT@redhat.com>
User-Agent: Notmuch/0.40 (https://notmuchmail.org)
Date: Tue, 15 Dec 2026 16:57:33 +0100
Message-ID: <87jylazgcy.fsf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=cohuck@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15 2026, Eric Blake <eblake@redhat.com> wrote:

> On Mon, Dec 14, 2026 at 11:35:51PM +0100, Kevin Wolf wrote:
>> Temporary hack to make the code build while corresponding kernel patches
>> haven't been merged yet. Eventually updated kernel headers will be
>> synced so that this commit won't be needed.
>> 
>> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
>> ---
>>  include/standard-headers/linux/virtio_blk.h | 10 ++++++++--
>>  1 file changed, 8 insertions(+), 2 deletions(-)
>> 
>> diff --git a/include/standard-headers/linux/virtio_blk.h b/include/standard-headers/linux/virtio_blk.h
>> index d7be3cf5e42..a7700868c28 100644
>> --- a/include/standard-headers/linux/virtio_blk.h
>> +++ b/include/standard-headers/linux/virtio_blk.h
>> @@ -42,6 +42,7 @@
>>  #define VIRTIO_BLK_F_WRITE_ZEROES	14	/* WRITE ZEROES is supported */
>>  #define VIRTIO_BLK_F_SECURE_ERASE	16 /* Secure Erase is supported */
>>  #define VIRTIO_BLK_F_ZONED		17	/* Zoned block device */
>> +#define VIRTIO_BLK_F_EXT_GET_ID	20 /* Long serials, additional IDs */
>
> This is a temporary patch, but is there a reason 18 and 19 are
> skipped?
>
> My guess - the spec has reserved other flags that we don't (yet) care
> about in QEMU, and since you are just hacking for a build but this
> series doesn't use those flags, the gap is expected, but won't be
> present when we can actually sync with new-enough kernel headers after
> the spec change is approved.

Such a gap might still be present in the actual Linux headers if the
intermediate features have not been merged; not actually a problem, as
the source of truth is the virtio spec and the only thing we need to
make sure is that everyone follows the spec.


