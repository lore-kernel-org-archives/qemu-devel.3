Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADDE606A681
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UANVBmRj;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nQvky7z5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbbn5-0002Mt-8T; Thu, 10 Dec 2026 05:54:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbbn3-0002Ml-FL
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:54:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbbn1-0001KY-I9
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:54:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796900057;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6ziNxCw4vJDCZydm1NwRu3X6qr6YfmhnxQ5vgNulkzQ=;
 b=UANVBmRjGsqWEPL5kHebM4comcBFpCzdZnOPL5CCKl5KkaWa0po/15XVMmsgdgGSwAmw50
 prQrN5EIhiKT3B2wC/yYTWpmDU47h49G52T6QA3W3vpC6MKW5ryomTYVN6kXesOH0ZAQzx
 pEq4/aIngchR0UKjSOpj+55baKJJOTg=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-486-pYUGoezqNhSfLBcS3D6_-w-1; Thu, 10 Dec 2026 10:54:15 +0000
X-MC-Unique: pYUGoezqNhSfLBcS3D6_-w-1
X-Mimecast-MFC-AGG-ID: pYUGoezqNhSfLBcS3D6_-w_1796900054
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b63224f15cso2716285a91.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 02:54:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900054; cv=none;
 d=google.com; s=arc-20260327;
 b=gh0FjWqxRTeZCTH1eZ+R/7YlTb4hrIsLq7X7Si7VOewCeboi/WMyPveDoytjdyoDBj
 DnCy+qfnbnS+hAgJoDSrt9TD8fdZWUtrcC2ooVX7gHE6XxqLK9bfJq6+qnkT0Va1V3+n
 dH6p6dmzuZqxxZmxNcw0VQN+z6XbvQuPB0MpEpMHaXYJMrKbpNdfUAXwJ37c3WPTmB8C
 f0h1FKzsl42U2cSmAhoU+HB0CEOg8vJAVsboYjsLWRuuwKn1I4gFl/4ejN2pwuiyLizm
 9DoUmALa0gE+vokyGSR48k0ltLxKNOCRWGx2WdwhSECmUd+zGNDTrcgfzzAS6EdYZvjJ
 RbPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6ziNxCw4vJDCZydm1NwRu3X6qr6YfmhnxQ5vgNulkzQ=;
 fh=gZ3dlfh+rX2EgnVIvb4j1QTpzavNZEhrELu3UH6AluI=;
 b=b7pt8CJx5ly50SHargWyBWZqdMrsFbu25NL7LIGyD/CKT7eh7IMdRQ860+U8MFGXfv
 V2OP7Z/ji8+hAbVz+tm77H7H8ApDFZFrhZoc+bucFqZcrmDOgSc0R51X/MeJaI1ZCUib
 VEZlLWzsndaqjRzU5Bh3pYr0WJuYMYDIvTcInUrlt5jnTpuiege8vkiUndslbxDj70oa
 x7xMsqKO6VeeLlhA8kf0u/43buVTMtPoxumC58uRbOuT/hYoYa0cRmkMoztFG2hQn7F9
 2EEikBAjY2bWZ0kGDthe5Ot8wtPidsEAXVKRD5OyZ2FEp38vyTog1tO5yMk68lvEY6au
 PvXw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796900054; x=1797504854; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6ziNxCw4vJDCZydm1NwRu3X6qr6YfmhnxQ5vgNulkzQ=;
 b=nQvky7z5Kh7y8fPWn6rQsQauosj3wHXdIfKgfzBdf4G2PK1vNhereHi9KgFYpvyFlA
 E7wC53URniCNN4ye9LCtYE66NghmXYs02M/Ighc8BncVGyOkdJWlYiSTFflraaft6coY
 ZP0pl8myf6moUyRbdRKPVnD3hj/lpZjmgJFoqT5kxJT0NSoyDDZoLgx43WGVONW6vTRc
 2zf6JHBSCts5L1KN11awE2QgT+F1SlT2aHJR+t/FRHouijFO8YYhE+4K4uSsXxSd0Tho
 vqDDkPG3sCGyWFVD9B7mcF/gRBTvPIxSZijk7ifezVOu3bYVbPekC1v9wT8gWQZo8m1w
 zeLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900054; x=1797504854;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6ziNxCw4vJDCZydm1NwRu3X6qr6YfmhnxQ5vgNulkzQ=;
 b=D65x5NEVjyHYTR++fGfWNNXrWbVXQrc1gX+Nabqo/suy9+dhlv1Q5kLkM/9dfvA8Iy
 BZ61pEpYx40wvBRLC6u09jz84YgX48Nj19NNbN2CUN71Kl2ryPqO6++DQswYIsRQbg8g
 ly3iHBlj5VWiIE/mTevrcwYieT77HudSvDMTQqkUXG37tEM9pCDakPcnzRWW3rY/pwDd
 eyYT652Jkhy4O4WlXH6tAaiCJUY9yKiV1iZR74pSGSixA3MpkR6t3QuytETd0xVhcsdp
 kcVp4bCFvHQk+xkjPw9RrxORg6P5VVyT6fR7w0sDsmtMMLQxvdf2PN3cIRizbV51JmUg
 gPFg==
X-Gm-Message-State: AB4q+uEBcQ6IsNinOZWcDq3JIqlEuzZqSfe0aDdRaHICHEqmDdtmIQxz
 iTwgZ0MHHq0moCuzwK5XjjP83LZPoRJXUqWHSyQisCshiWNeTOfX+bWR9i6ss5idJPrBp8/Uf+5
 7OrMLcCY83r1db10YMm1Nowpbv1twOpG4mUz2690veQW2EiTYtl6e0nwtJ3MrAA0IZj64TKiF2s
 taMvM5y7XgPtTHGnvAqUWIoZFCZW1Z0DE=
X-Gm-Gg: AZFdTZcrc3Psb77BkGVUyuOn2EPlEw+YBlARZw7Nr/TNhwCnY7NvjOu0QQ7WwFVk01g
 RqTZ+1HDLTMErTYSnwJf7H5HfANTogqMrKtSTBwYsw0HaUth7NfMP7PUhv9bMnhp2i0U2CqXCPd
 8jm8fsk8x5SjLH2oIy6m5125mC+gYXyNzilYZMqndL5XasZ2AVURMe9mlnK7SXAjvO6LYfPEg6w
 seweEyJmn7fqAE1IzIdXzHILvgwdjduuRiOq/NcHVNW1LoI3X5MiHKajNeMZmazagxilDAC1K6m
 ig==
X-Received: by 2002:a17:90a:d88c:b0:3b5:7d1d:8847 with SMTP id
 98e67ed59e1d1-3b86f5512femr5636243a91.52.1796900054120; 
 Thu, 10 Dec 2026 02:54:14 -0800 (PST)
X-Received: by 2002:a17:90a:d88c:b0:3b5:7d1d:8847 with SMTP id
 98e67ed59e1d1-3b86f5512femr5636219a91.52.1796900053613; Thu, 10 Dec 2026
 02:54:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
 <20261208-issue-4848-v7-10-9b49b13a721b@redhat.com>
 <4637573b-9e38-4e14-9d2e-4562926d3f0f@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <4637573b-9e38-4e14-9d2e-4562926d3f0f@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 14:54:02 +0400
X-Gm-Features: Aa3M54pyrwIgbK0ofw5Xmun7-gq0ko6izvl68_wulnDm2iiDQ0dgstht165pzr0
Message-ID: <CAMxuvay5+Lcr794WRi_gZQg9Q50Nbt29ekUX_ycYhYzQ-6Shuw@mail.gmail.com>
Subject: Re: [PATCH v7 10/17] hw/display/vhost-user-gpu: check the scanout size
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:53=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/08 23:26, Marc-Andr=C3=A9 Lureau wrote:
> > Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
> > bound the size to 16384, which keeps a surface within reasonable memory
> > limits. For a dmabuf scanout, also check that the rectangle fits in the
> > buffer, and that the stride fits in an int for the GL and dbus consumer=
s.
> >
> > The buffer content stays opaque: with a compression modifier the stride
> > may be smaller than width * bpp, and for an unknown fourcc it cannot be
> > derived, so checking it would reject valid buffers or be skipped.
> >
> > Put the checks in a shared header, so the vhost-user backend can apply
> > the same bounds.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   MAINTAINERS                            |  1 +
> >   hw/display/vhost-user-gpu.c            | 20 +++++++++++++++++++
> >   include/hw/virtio/virtio-gpu-scanout.h | 35 +++++++++++++++++++++++++=
+++++++++
> >   3 files changed, 56 insertions(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index ad9dfc438988..90a9350b69bc 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -3002,6 +3002,7 @@ S: Odd Fixes
> >   F: hw/display/virtio-gpu*
> >   F: hw/display/virtio-vga.*
> >   F: include/hw/virtio/virtio-gpu.h
> > +F: include/hw/virtio/virtio-gpu-scanout.h
> >   F: docs/system/devices/virtio/virtio-gpu.rst
> >   F: tests/functional/aarch64/test_virt_gpu.py
> >   F: tests/functional/x86_64/test_virtio_gpu.py
> > diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> > index 40523e161a0b..6abcfe897cbf 100644
> > --- a/hw/display/vhost-user-gpu.c
> > +++ b/hw/display/vhost-user-gpu.c
> > @@ -12,9 +12,11 @@
> >
> >   #include "qemu/osdep.h"
> >   #include "qemu/error-report.h"
> > +#include "qemu/log.h"
> >   #include "qemu/sockets.h"
> >   #include "hw/core/qdev-properties.h"
> >   #include "hw/virtio/virtio-gpu.h"
> > +#include "hw/virtio/virtio-gpu-scanout.h"
> >   #include "chardev/char-fe.h"
> >   #include "qapi/error.h"
> >   #include "migration/blocker.h"
> > @@ -264,6 +266,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, Vho=
stUserGpuMsg *msg)
> >
> >           if (m->width =3D=3D 0) {
> >               qemu_console_set_surface(con, NULL);
> > +        } else if (!virtio_gpu_scanout_size_valid(m->width, m->height)=
) {
> > +            qemu_log_mask(LOG_GUEST_ERROR,
> > +                          "vhost-user-gpu: invalid scanout %u size: %u=
x%u\n",
> > +                          m->scanout_id, m->width, m->height);
> >           } else {
> >               s->ds =3D qemu_create_displaysurface(m->width, m->height)=
;
> >               /* replace surface on next update */
> > @@ -288,6 +294,20 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, Vho=
stUserGpuMsg *msg)
> >               break;
> >           }
> >
> > +        if (fd !=3D -1 &&
> > +            (!virtio_gpu_scanout_bounds_valid(m->x, m->y,
> > +                                              m->width, m->height,
> > +                                              m->fd_width, m->fd_heigh=
t) ||
> > +             m->fd_stride > INT_MAX)) {
> > +            qemu_log_mask(LOG_GUEST_ERROR,
> > +                          "vhost-user-gpu: invalid dmabuf scanout %u:"
> > +                          " %ux%u+%u+%u, stride %u for %ux%u buffer\n"=
,
> > +                          m->scanout_id, m->width, m->height, m->x, m-=
>y,
> > +                          m->fd_stride, m->fd_width, m->fd_height);
> > +            close(fd);
> > +            break;
> > +        }
> > +
> >           g->parent_obj.enable =3D 1;
> >           con =3D g->parent_obj.scanout[m->scanout_id].con;
> >           dmabuf =3D g->dmabuf[m->scanout_id];
> > diff --git a/include/hw/virtio/virtio-gpu-scanout.h b/include/hw/virtio=
/virtio-gpu-scanout.h
> > new file mode 100644
> > index 000000000000..b2c9c768d532
> > --- /dev/null
> > +++ b/include/hw/virtio/virtio-gpu-scanout.h
> > @@ -0,0 +1,35 @@
> > +/*
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + *
> > + * Copyright Red Hat, Inc. 2026
> > + */
> > +
> > +#ifndef HW_VIRTIO_GPU_SCANOUT_H
> > +#define HW_VIRTIO_GPU_SCANOUT_H
> > +
> > +/* bound the surface allocated for a scanout */
> > +#define VIRTIO_GPU_SCANOUT_MIN_DIM 16
> > +#define VIRTIO_GPU_SCANOUT_MAX_DIM 16384
> > +
> > +static inline bool
> > +virtio_gpu_scanout_size_valid(uint32_t width, uint32_t height)
> > +{
> > +    return width >=3D VIRTIO_GPU_SCANOUT_MIN_DIM &&
> > +           height >=3D VIRTIO_GPU_SCANOUT_MIN_DIM &&
> > +           width <=3D VIRTIO_GPU_SCANOUT_MAX_DIM &&
> > +           height <=3D VIRTIO_GPU_SCANOUT_MAX_DIM;
> > +}
> > +
> > +static inline bool
> > +virtio_gpu_scanout_bounds_valid(uint32_t x, uint32_t y,
> > +                                uint32_t width, uint32_t height,
> > +                                uint32_t buffer_width,
> > +                                uint32_t buffer_height)
> > +{
> > +    return virtio_gpu_scanout_size_valid(width, height) &&
> > +           virtio_gpu_scanout_size_valid(buffer_width, buffer_height) =
&&
>
> I think it's better to avoid imposing bounds on the buffer dimensions
> here. We need bounds on the surface dimensions because surface
> allocation is assumed to be infallible, whereas buffer allocation can
> fail. If we need to impose any bounds on the buffer dimensions, we
> should do so at allocation time, which precedes scanout.

ack

>
> Regards,
> Akihiko Odaki
>
> > +           (uint64_t)x + width <=3D buffer_width &&
> > +           (uint64_t)y + height <=3D buffer_height;
> > +}
> > +
> > +#endif
> >
>

