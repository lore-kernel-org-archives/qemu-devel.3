Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F8D606A336
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ar+/uLZB;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=E/tTsi76
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYpYT-00070O-Hb; Wed, 02 Dec 2026 13:59:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYpYM-0006zk-HO
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:59:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYpYI-0008K1-7Y
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:59:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796237978;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Z+poU+OhE29i9SrhWz/iPS3qfhNmACjZqotdVBQxwP0=;
 b=Ar+/uLZBINa5Y1FFjjomQDsftoay9LfLp1o6zKEJocvnehUXUhUQYK2WK/wOYodu8MaPzE
 RtIXikoRZB1Lhvu24oOnBqJwyFXjgEwgOXJIT7DRoYxZuOvV8ZGQ2fmZknGjoZP/oMKMRi
 KGObcEJM6/3CxfCImxElnqGcAK0ZsjE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561-BCcacTnCORG3xxAmBKBlUA-1; Wed, 2 Dec 2026 18:59:33 +0000
X-MC-Unique: BCcacTnCORG3xxAmBKBlUA-1
X-Mimecast-MFC-AGG-ID: BCcacTnCORG3xxAmBKBlUA_1796237972
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-499ca65ae87so69707f8f.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796237972; x=1796842772; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z+poU+OhE29i9SrhWz/iPS3qfhNmACjZqotdVBQxwP0=;
 b=E/tTsi76JjgobYFXl+G/Ot95qjp4Px9vhR4hx6QERB5Ilg5AV5KINVvSQItjL1GUd1
 ijrSFaJxvjDnRPFXmZKZQLTzu85hnGdEegxtKcWrOD0zCcqKf1sVy8u2c5BsPF7ByLid
 nkytdZ6m3/TU7RWwAkYXxX5WCZqQiaSWGOlNEqEXEHTF/0susC6rPmdNb42jHW1S82ua
 0L/Y5lHw62tTmhdBywx2tcjKlft47qfgDm579k3PRB0RYQZ5uAvHX38gNzwN2mVWSRKM
 kAXIo7D6GlQwJp+jX6PPhzb5ka1tMlcn5J2cfYgWOGe/TdbmXjYpoNbieb3rLRVpRPqM
 7RzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796237972; x=1796842772;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Z+poU+OhE29i9SrhWz/iPS3qfhNmACjZqotdVBQxwP0=;
 b=VH9KOdBR/t7L/UOvTQE4FQo7Ea3bEeGfesuZ0hyn4Z4dXs91RZK4xw7XeHxZtOvWBZ
 W0gVtDbBNP5E8Y/OQMvMo71NVo3Hk2qOk1dL92LxWxTUblpXxA848uUJWu7WsDLtEyyg
 iceb/blVyvr8QEZ4k7RkjFbwDZxJIiVKMbOOSk0tp/0QFQ1jXGK3FeTDpTWybTti9pHh
 PxUGAWUF8Ydl2m6htjSjq2XgT8ER33J1/8H/IVPhB0K6EVfJeFLpjccAez4cU0mZ2PIs
 27rkHe/uzrrgXPzXb/tCKotHwqV0XFKzfu3XxhBW57aONd5PQwNlyODHka1Pnq/pu7aX
 llMA==
X-Forwarded-Encrypted: i=1;
 AL+hErE6PhvgxmB5Ezu5Lwag8KMsTwN3I1gMNRc5eSQLVDFyLsY19g1hT9txHF8LaIAKTWH8mOXkiPufU26S@nongnu.org
X-Gm-Message-State: APuU4Z+efxVq0XUAeOrkWyBfWWK8FiYeHip8nxZpGNu36KCoQQalhMGc
 VlN4L31PEVvwNlRPfe/TI4n0M0qPVHf7w9vRBYuRSh3DYU0ekxsuwGIGs3LkXWay25PHuqwXvCn
 IXpx3o3E1JIlC+Yx6VlmTyyPshl5R559J21LBkLP7dbUa97Lx93ORS+sY
X-Gm-Gg: AZFdTZcugGOV0vs1VfUojCVYVNZuYFwf8P5wbvJl4W3fCxsn/1YrtXv6dxXP7WrHGES
 NHLGzmSQyt71YENYwggZic7mXTnuItUhVMcE1RdgPvdHZvYGXwVWA62s8PGmxhfKRXyymTvir9X
 InaX2Ht2iHgKJPYEdJgKC25lwGB9SBrnsggxcK2cFkuMkgRa+mckZrp+MOAm1r6l4RedEadWpqG
 vTGqPY72hvGpO/dn8sxCA7bnW2/otJutr/6buLJAb5EPM7PUpXsQ7xBB7y0fxz/tbcIfWR2ve6r
 nddv1Xhk3oj1Tuil/RVBmaJ6mfF+4d1122IuxxUklIqlQh/qhPxwA4zlV3c6Yc/s/0dQEWhLlmP
 kFDbJ8h9YALckWsKdUxokJA5Ebx1tQtQT8KVqYtVYH9j2/cPKNafTHBLNUWeeMByp0/SggUqMpg
 8gLWbI/44SSpj1Ig==
X-Received: by 2002:a05:6000:250e:b0:48e:d7c:4bc3 with SMTP id
 ffacd0b85a97d-4aa5805e1e3mr93660707f8f.21.1796237971784; 
 Wed, 02 Dec 2026 10:59:31 -0800 (PST)
X-Received: by 2002:a05:6000:250e:b0:48e:d7c:4bc3 with SMTP id
 ffacd0b85a97d-4aa5805e1e3mr93660666f8f.21.1796237971336; 
 Wed, 02 Dec 2026 10:59:31 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it.
 [82.192.139.190]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm78965670f8f.10.2026.12.02.10.59.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:59:29 -0800 (PST)
Date: Wed, 2 Dec 2026 19:59:23 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Changyuan Lyu <changyuanl@google.com>, mst@redhat.com, 
 qemu-devel@nongnu.org, vhost-user@lists.linux.dev
Subject: Re: [PATCH v2] libvhost-user: honor the offset of
 VHOST_USER_GET_CONFIG
Message-ID: <axBqOXRPBvSgbwge@sgarzare-redhat>
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
 <20261201151024.544854-1-changyuanl@google.com>
 <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
 <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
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

On Wed, Dec 02, 2026 at 07:33:41PM +0100, Philippe Mathieu-Daudé wrote:
>On 2/12/26 10:16, Stefano Garzarella wrote:
>>On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
>>>In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
>>>carries an offset into the config space of the virtio device, an access
>>>size in bytes, and a byte array of that size with the contents of the
>>>config space (see "Virtio device config space" in
>>>docs/interop/vhost-user.rst). So a front-end may read any part of the
>>>config space.
>>>
>>>vu_get_config() hands the payload buffer and the size of the request to
>>>the get_config() callback of the device, and ignores the offset. The
>>>callback takes no offset and fills in the config space from its start,
>>>so the reply always carries the first bytes of the config space,
>>>whatever offset the front-end asked for.
>>>
>>>QEMU does not notice, because it always reads the whole config space
>>>from offset 0. A front-end that forwards each config space access of
>>>the guest driver gets wrong data for every access at a non-zero offset.
>>>For example, with a vhost-user-blk export of qemu-storage-daemon, a
>>>Linux guest gets the low bytes of the capacity in place of num_queues
>>>and fails to probe the device:
>>>
>>> virtio_blk virtio0: MQ advertised but zero queues reported
>>> virtio_blk virtio0: probe with driver virtio_blk failed with error -22
>>>
>>>Ask the callback for the config space up to the end of the requested
>>>range, and move the range to the start of the reply. This keeps the
>>>callback as it is, so no device has to change. Reply with an error, a
>>>zero-length payload as the specification says, if the range does not
>>>fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
>>>length beyond the end of their config space.
>>>
>>>Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config 
>>>space messages")
>>>Signed-off-by: Changyuan Lyu <changyuanl@google.com>
>>>---
>>>Changes in v2:
>>>- Separate the get_config callback check from the offset/size 
>>>bounds check
>>> and unify the error path with goto err (Stefano).
>>>---
>>>subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
>>>subprojects/libvhost-user/libvhost-user.h |  2 +-
>>>2 files changed, 28 insertions(+), 7 deletions(-)
>>
>>Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
>
>Is this a fix we want in the next 11.2 release?
>

IIUC it's broken since we started to support those messages (2018), so 
more than 8 years LOL. I guess it's not super urgent.

Thanks,
Stefano

