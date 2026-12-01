Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C971C606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZSktF8IQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TSFvSSNj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLqD-0001jD-Je; Tue, 01 Dec 2026 06:16:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYLqA-0001j0-SJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:16:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@redhat.com>)
 id 1xYLq8-0005Nn-Ce
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:16:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796123761;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=mA8YpMc/jdjZJ5I0KkPdYthFRgOExUlS+um+Rm6nk2o=;
 b=ZSktF8IQ6jHEoodr/+10tOwcfTofc9a6t64AZsP3DXEy9pDzvcZzWIQ2xK6XvIwKYgwFNr
 EXFEltrdZ0JcGkrx4cyKkrvrgtWsC5cYgIqRV694KVq9plJKWgwl7Ee6O3veUfoW40H2a+
 Dw2nqBsfPAQyj4ubADVSL5xJlowQIa0=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-yhOLHxRiNfmzTDXD6_kSYw-1; Tue, 1 Dec 2026 11:15:59 +0000
X-MC-Unique: yhOLHxRiNfmzTDXD6_kSYw-1
X-Mimecast-MFC-AGG-ID: yhOLHxRiNfmzTDXD6_kSYw_1796123759
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6b57668479aso5862166a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796123758; x=1796728558; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mA8YpMc/jdjZJ5I0KkPdYthFRgOExUlS+um+Rm6nk2o=;
 b=TSFvSSNjeAdkVBJIwSYbQQp0wu+4MUt0pV5gsj9XLSUYCy7rzyTYJDeuupGzYUH9V5
 f5xYMJ7hSizXAP9Q6eRz04unSstRIpKM739i3mq7WdYQf/X6Ab8KfZC1gMqke4ZcfPKO
 l20DcZChV+NVsRZRVukW72MZZSRJw7u+f0lcXJ/G0yghR83dC3Z0OHE+DR5iF0TSVNrW
 H9Y44rqmGS0ge/Wi0eWjHP8ojepVbLzt7PtzlW8HedhudHUS2DVvx3m2tMclH7iN5wmz
 J2hEvuZ66iyGbgeXAyF9MvgPgdX44G66923QadZXKTaUEpdwCyzZTN3XZRpLBKIzf0GQ
 +zNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796123758; x=1796728558;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mA8YpMc/jdjZJ5I0KkPdYthFRgOExUlS+um+Rm6nk2o=;
 b=IwJFSMMw744Hwkhl7aKfzesZj7IisG+BFxuwS0dPf+RcdDQgtBm2MEEDGgG/M9cgUc
 JGyCSEww4keYVLsYAHOhjAXDV3V0FAuRRlsH3Kcr/Bmm6x+jhtztUYer+OBS1qx1ogW9
 m+RUE3dtifKjjDA0p+14kkudy9d0JFlqECL8F1YJFF8md6D0jpVIS+WFnCTu+VIxyxHM
 DZrJaGPSspD326whgiLM0Ujcz1vDc9stgDnY4c68mcs0sy2pOWivvlcj18C+84ouZxr7
 DtN7UF0ogHcNqNhQ7copWEL6geYx85WOCGMa/6FzDNXSvCv9d+36mBwJy4lZ4r9Np/Ls
 6iYg==
X-Gm-Message-State: APuU4Z+pmkCA8ezmsliktPaJ4nL8Prn3A4G4qe5fO4QGLS+MCKxNR3bM
 o+Bemmkw7SBlVKnMHTo5fDLCv4ir+LvxHxi0JCzCfojtRmD636XXavdW+8/MD7qwiHFVgDI75bX
 N+du+CCgOrm6TEPfpZf8eJM3NOP325RbVdDXWQvby6C3m5pky1RRfiyVm
X-Gm-Gg: AZFdTZcTubPZD1Fs5iP8WSNeORQ/IhnIU95fleeugTl1wna/UEBWUgxTY4SXEcQuLUK
 2Idv6MjfIaoW0rBs3gIrIdgoK2lOtJCjcMuz8nynTyweKktHrhMlU6YZ50edJWVPT0gAhYkcWHE
 55EQeoWHspoaNsXqAvZ+2rYbtJIKVE5rkALJ4zrKysXPvn9jT6gygEVfxW6mHG27RbkGenV/vvl
 g7AkiP/5eEM3+eNO1YGLmj5dMJXidTClE0JYEmK2SRDsQFlDS4lHpddNgUTkPQ0iBZyzb5zEeuk
 bB7EPyaBu/necU52Nh3wtMuNcXh4hGKnudWieGrnIuyJT49tPQIrLdrfWMXKWumW2zaq3+ua0Za
 rRnnwrw4wEqhdmSO8d7kgYIXTnvJhIgzVo1m1WSHdsTpZ4qAuqvTGEQ8XGzystXVV55A1JSdJNQ
 zyqzfE9XLfUF2Z2g==
X-Received: by 2002:aa7:c1d9:0:b0:6b5:8c80:d12d with SMTP id
 4fb4d7f45d1cf-6ba37e87eefmr19998776a12.37.1796123758487; 
 Tue, 01 Dec 2026 03:15:58 -0800 (PST)
X-Received: by 2002:aa7:c1d9:0:b0:6b5:8c80:d12d with SMTP id
 4fb4d7f45d1cf-6ba37e87eefmr19998742a12.37.1796123757939; 
 Tue, 01 Dec 2026 03:15:57 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it.
 [82.192.139.190]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm71029679f8f.3.2026.12.01.03.15.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:15:57 -0800 (PST)
Date: Tue, 1 Dec 2026 12:15:52 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Changyuan Lyu <changyuanl@google.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 vhost-user@lists.linux.dev
Subject: Re: [PATCH] libvhost-user: honor the offset of VHOST_USER_GET_CONFIG
Message-ID: <aw6rCnYaXneeFjaX@sgarzare-redhat>
References: <20261121003556.2270798-1-changyuanl@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121003556.2270798-1-changyuanl@google.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=sgarzare@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

On Fri, Nov 20, 2026 at 04:35:56PM -0800, Changyuan Lyu wrote:
> In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
> carries an offset into the config space of the virtio device, an access
> size in bytes, and a byte array of that size with the contents of the
> config space (see "Virtio device config space" in
> docs/interop/vhost-user.rst). So a front-end may read any part of the
> config space.
> 
> vu_get_config() hands the payload buffer and the size of the request to
> the get_config() callback of the device, and ignores the offset. The
> callback takes no offset and fills in the config space from its start,
> so the reply always carries the first bytes of the config space,
> whatever offset the front-end asked for.
> 
> QEMU does not notice, because it always reads the whole config space
> from offset 0. A front-end that forwards each config space access of
> the guest driver gets wrong data for every access at a non-zero offset.
> For example, with a vhost-user-blk export of qemu-storage-daemon, a
> Linux guest gets the low bytes of the capacity in place of num_queues
> and fails to probe the device:
> 
>   virtio_blk virtio0: MQ advertised but zero queues reported
>   virtio_blk virtio0: probe with driver virtio_blk failed with error -22
> 
> Ask the callback for the config space up to the end of the requested
> range, and move the range to the start of the reply. This keeps the
> callback as it is, so no device has to change. Reply with an error, a
> zero-length payload as the specification says, if the range does not
> fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
> length beyond the end of their config space.
> 
> Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config space messages")
> Signed-off-by: Changyuan Lyu <changyuanl@google.com>
> ---
>  subprojects/libvhost-user/libvhost-user.c | 17 ++++++++++++++---
>  subprojects/libvhost-user/libvhost-user.h |  2 +-
>  2 files changed, 15 insertions(+), 4 deletions(-)
> 
> diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
> index 52817cc733..a55899919c 100644
> --- a/subprojects/libvhost-user/libvhost-user.c
> +++ b/subprojects/libvhost-user/libvhost-user.c
> @@ -1902,16 +1902,27 @@ vu_set_backend_req_fd(VuDev *dev, VhostUserMsg *vmsg)
>  static bool
>  vu_get_config(VuDev *dev, VhostUserMsg *vmsg)
>  {
> +    uint32_t offset = vmsg->payload.config.offset;
> +    uint32_t size = vmsg->payload.config.size;
> +    uint8_t *region = vmsg->payload.config.region;
>      int ret = -1;
>  
> -    if (dev->iface->get_config) {
> -        ret = dev->iface->get_config(dev, vmsg->payload.config.region,
> -                                     vmsg->payload.config.size);
> +    /*
> +     * The get_config() callback takes no offset and fills in the config
> +     * space from its start. So get everything up to the end of the
> +     * requested range, and move the range to the start of the reply.
> +     */
> +    if (dev->iface->get_config &&
> +        offset <= VHOST_USER_MAX_CONFIG_SIZE &&
> +        size <= VHOST_USER_MAX_CONFIG_SIZE - offset) {

I don't like to mix the check of the callback with the check of the 
offset, please add a preliminary check with a goto, or an early return.

> +        ret = dev->iface->get_config(dev, region, offset + size);
>      }
>  
>      if (ret) {
>          /* resize to zero to indicate an error to frontend */
>          vmsg->size = 0;

IMO is more readable to add an early return here (or a goto if you want 
to uniform the error path with the offset check)

Thanks,
Stefano

> +    } else if (offset > 0) {
> +        memmove(region, region + offset, size);
>      }
>  
>      return true;
> diff --git a/subprojects/libvhost-user/libvhost-user.h b/subprojects/libvhost-user/libvhost-user.h
> index a534d70771..163adad719 100644
> --- a/subprojects/libvhost-user/libvhost-user.h
> +++ b/subprojects/libvhost-user/libvhost-user.h
> @@ -290,7 +290,7 @@ typedef struct VuDevIface {
>       * on unmanaged exit/crash.
>       */
>      vu_queue_is_processed_in_order_cb queue_is_processed_in_order;
> -    /* get the config space of the device */
> +    /* get the first len bytes of the config space of the device */
>      vu_get_config_cb get_config;
>      /* set the config space of the device */
>      vu_set_config_cb set_config;
> -- 
> 2.56.1.750.gf70dc682cf-goog
> 
> 

