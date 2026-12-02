Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2414606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bIAFn2ue;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GIXD/qDA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgS8-00018e-N9; Wed, 02 Dec 2026 04:16:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYgS6-00018M-OP
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:16:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYgS1-0001u1-ET
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:16:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796202987;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=DM5I+p7cc/C3k6kpEy0r3Fzgbg6Lb3EWmX2G/OZxxSY=;
 b=bIAFn2uelv41IZoMRzZWfyEYYsgmblrp8tlwHoveowOsGo9nKK1taXDM/WHad+0kNUcWbV
 iZRBGrnWFHjwn6jPVK9KBFIInJk3+rAAHg7ZRH4kfukcppoTaHoXVFmwCt92wc5wShKtxC
 g/5Li+X3r11as7a2FHHkrD/7/8GPer0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-L2lSzvyaPWOfMPnrqDW4Jw-1; Wed, 2 Dec 2026 09:16:26 +0000
X-MC-Unique: L2lSzvyaPWOfMPnrqDW4Jw-1
X-Mimecast-MFC-AGG-ID: L2lSzvyaPWOfMPnrqDW4Jw_1796202985
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-48e0af48c18so7852708f8f.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796202985; x=1796807785; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DM5I+p7cc/C3k6kpEy0r3Fzgbg6Lb3EWmX2G/OZxxSY=;
 b=GIXD/qDAKMLbMfnTNdm6FBE0v9I0pnHDtkUBbKtsHtwTXyeEpV+CHPOk/8J/H9PC2Q
 VSsZ4+uWQ3XjWPp2TDpgk44nTH7EWZnpO5MrphcPGnkOTG+D73wVs1ogynvT8J2p6I4j
 WT7mrvDSsQ7DelZmz6nfPnZkSqd/8m5wPKErA814XZgci/0dREvgbjNzNn3iCdnbaH2P
 IkFzwTj9ZK6yo2cGjWlTq1f/hvaMnAtfOaofL4OUk7/dK71U7dJOwp3gZHKDTdplt8kQ
 d32t0OeP2nRD9+s0u2jYyhCYTviWtLIYNk0tCMZ2FikA8D3W9k7nyv/1bPq+7jsuIizu
 BEpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796202985; x=1796807785;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DM5I+p7cc/C3k6kpEy0r3Fzgbg6Lb3EWmX2G/OZxxSY=;
 b=yWmC45jIhZNk8T4R63fmyVmrQoJuIXdTS+LXmXba8BMHcYUF8LQ23PY+B8XGFCO0FL
 Sef7C0vdVsZj4w6FsApCzb6YQrIeL90bD359CcREx3ntnhifDx/enycJXGUt7FI+zXAI
 f2jlcuUoobzWv60+YFk+vBTlxS88ADdQo9rx8DjXJ4pbzxS1aw7VaBbHSNlPfINWoSga
 Q5EqaPSeQz5sPBXUgKm4hcMChOACamOB0CMf9aHSspq2lc0/tpIsLpZoMdLbQb9+Lpdm
 SEt+itKwTZb4JMF/Kke3JfkWgyWKLjStdaNNk2FFMRlhqzszdBj8iRpe+FzI4lWer2Gq
 GK5A==
X-Forwarded-Encrypted: i=1;
 AL+hErFbaMJgR7OY19hkoRxKwIxNH8Nb3+q5At7BuKIuf25TMyDJyv1QIjcDNljbfUbQsnZXRKfwlOQ6vRR2@nongnu.org
X-Gm-Message-State: APuU4Z/ozpYUf1n4vkSS4+EezpI9+j3ZveZEyTYsUUVjK66muuK/8byc
 nkbcJBsWgSCG0f6BJaN+cBSKWgsw4UzDmumNVd44UJDA/X9YEYJXCEGnjJduYM+hLF0KN79FoiM
 /mevNic4QU2wl8QdORdanzEu3Ovcg0w1wJrNcQzes/tB7+ICxl05zXGny
X-Gm-Gg: AZFdTZe/ET3u+B3vfV4HfWrFPCwx2l44N8gFyqva6NolH+IycYOHWFZLu3Cv/uYsS8u
 YB9p0Qwp6xr6q5pLO4RIV2JnriupMmv+iT1aip0km7g2Y3c8xCF87NNyy6IlueJMjjhxzmPicaB
 PhkNYor/ZrzPZgstBdMpes8/hj0/fjlMQzUS6laCzGcnxWtDQw8lyOndZz75X3/Up5vZuS0GAo2
 8ePDOiq2z9eG0V5hwfHbYgy/YCQEzzv2Kxt8VGc70FccfVzubNdjf7AUffNUOVSeycrXfVPOJR5
 1mQQL3MKCdR2cYx+x8VcrQyE6JQ54larlgt/XIc3xWdOk2Gl3RjQDpN3JLl/OVJv8SU/DpPp22I
 d6Kv03bqBJ/kT5dnC/7QuNjJ+teCiijlBLMDOCC/pVUAixbfGNsxE7oAXR2mvu7pb7cQFYICktA
 Z9m3OmPf9FqR4+uw==
X-Received: by 2002:a05:6000:4284:b0:4c9:3c6e:1a0e with SMTP id
 ffacd0b85a97d-4c93c6e3755mr10152562f8f.50.1796202984840; 
 Wed, 02 Dec 2026 01:16:24 -0800 (PST)
X-Received: by 2002:a05:6000:4284:b0:4c9:3c6e:1a0e with SMTP id
 ffacd0b85a97d-4c93c6e3755mr10152501f8f.50.1796202984163; 
 Wed, 02 Dec 2026 01:16:24 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it.
 [82.192.139.190]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f281sm72963029f8f.22.2026.12.02.01.16.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:16:22 -0800 (PST)
Date: Wed, 2 Dec 2026 10:16:19 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Changyuan Lyu <changyuanl@google.com>
Cc: mst@redhat.com, qemu-devel@nongnu.org, vhost-user@lists.linux.dev
Subject: Re: [PATCH v2] libvhost-user: honor the offset of
 VHOST_USER_GET_CONFIG
Message-ID: <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
 <20261201151024.544854-1-changyuanl@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261201151024.544854-1-changyuanl@google.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=sgarzare@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
>In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
>carries an offset into the config space of the virtio device, an access
>size in bytes, and a byte array of that size with the contents of the
>config space (see "Virtio device config space" in
>docs/interop/vhost-user.rst). So a front-end may read any part of the
>config space.
>
>vu_get_config() hands the payload buffer and the size of the request to
>the get_config() callback of the device, and ignores the offset. The
>callback takes no offset and fills in the config space from its start,
>so the reply always carries the first bytes of the config space,
>whatever offset the front-end asked for.
>
>QEMU does not notice, because it always reads the whole config space
>from offset 0. A front-end that forwards each config space access of
>the guest driver gets wrong data for every access at a non-zero offset.
>For example, with a vhost-user-blk export of qemu-storage-daemon, a
>Linux guest gets the low bytes of the capacity in place of num_queues
>and fails to probe the device:
>
>  virtio_blk virtio0: MQ advertised but zero queues reported
>  virtio_blk virtio0: probe with driver virtio_blk failed with error -22
>
>Ask the callback for the config space up to the end of the requested
>range, and move the range to the start of the reply. This keeps the
>callback as it is, so no device has to change. Reply with an error, a
>zero-length payload as the specification says, if the range does not
>fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
>length beyond the end of their config space.
>
>Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config space messages")
>Signed-off-by: Changyuan Lyu <changyuanl@google.com>
>---
>Changes in v2:
>- Separate the get_config callback check from the offset/size bounds check
>  and unify the error path with goto err (Stefano).
>---
> subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
> subprojects/libvhost-user/libvhost-user.h |  2 +-
> 2 files changed, 28 insertions(+), 7 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>


