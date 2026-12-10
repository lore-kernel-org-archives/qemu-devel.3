Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2BF606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b6O5YwVO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IWAGpDmq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbbsk-0003kb-SD; Thu, 10 Dec 2026 06:00:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbbsQ-0003fk-MS
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:59:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbbsP-000509-2B
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 05:59:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796900392;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Oo+9kN86FY+kQ8G/DIGjNhhcPVdkFMIT8df2R1W0Ibc=;
 b=b6O5YwVOXZZ/h9MSrlcFj1g5CGVUfusGew1ACjdXYNdHyKCQK7pQH18LrrQYkfoxmaGlxC
 TnrLmrgGviJ5EFzCWnRfbuAEMvCHORA91eMbSn+PTk9KQW4xglvneW1ez27eC5OE3E67lT
 5cScq/m9SZLmJ67XJdBNqwRyvb6r/04=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-439-iXCQU46MOqiprZYKo6IvGw-1; Thu, 10 Dec 2026 10:59:50 +0000
X-MC-Unique: iXCQU46MOqiprZYKo6IvGw-1
X-Mimecast-MFC-AGG-ID: iXCQU46MOqiprZYKo6IvGw_1796900389
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b59530b9beso471357a91.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 02:59:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900389; cv=none;
 d=google.com; s=arc-20260327;
 b=kKo3BGElZB8rSzude7Hgxf5LyzUyYuNFfwVCsEiA0Ebgdufu8CFssd6w7SUgV0feyK
 EiW+vb/RROAvtVlm+Xes1cgSVYX/Yvk+39DPD312X3OXhhrDwx7J5iZ46XQAtxvtd8hb
 UgcblGxEj4B3TnGsk8kL84ZEf/CH7wLLBmUM2QSAY6Y2jfjwptO53fZlnvt33pfyHnmh
 I2IuDY2BLOIgd4bM6rjdwO66r7i50yYdB4UgLxf/BPid+956zW/8P7nHzO2n/C73AslW
 lWkgRyTB2FoIg4cMV5DbSCUgD3tm/MW6KVNBAXqq1oRqa3ssCb4jXJE6riW3+Nry+Idb
 /Ruw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Oo+9kN86FY+kQ8G/DIGjNhhcPVdkFMIT8df2R1W0Ibc=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=hiPRbqCoAjxQCJn+LisbR1GKBNvpr4u/QsJ9cIOb49rM9d6mV5mh7fZy26w2/CrVAM
 +1ZYgDhEiZGn3U5nZHeeqtFADarJwfn6cS4z84Rrh642YhDIiDFc0frhkkYKdvYam7Kz
 FPyma7pUwZQuFanoDKLXOEKk6kL02lN4DUhBPbztwVoqp3AS3ARgrfb5IDG9anVM3tHL
 ukfnwePT6UzgOHxJAJWT92xcU1zjKst7X988JjuWszI9Ts0CAdWrszdiL7Bk1P4563zB
 ThnDyvTEd3swukn/pxEF6LmiMGQyqMWfp/3y3Oal47Jj1fwZPAnxcaFJLmw7UM/h/JFx
 g10Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796900389; x=1797505189; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Oo+9kN86FY+kQ8G/DIGjNhhcPVdkFMIT8df2R1W0Ibc=;
 b=IWAGpDmqlsXMBuxcYIpmaWRudBqwz5fLTpwbRd1USAXPQ3fLhVBHHgqNn75RLfCfjR
 7z6p8uJ2LpaFZ3fPBUanVOka0P+uxqrzt5tz5on5pk4Z5EVjTDIys2DHLOGzNwMRc4J3
 WBl/yTbfFWw2x2d7wG0RUKYHj1gj1edqwCXUx0/8NoXfERfJb/4hWk5XbKYCmM5feNSz
 +q3GiVEyqUGwhlsR0Mu1RKrwbOVgF+cdJU45ztt2iDPb6skOQIHFYaIMCf+O1Wr+Xvb5
 mtaqoZinyGcDcrMLgVxrlRc9I87thv0QWWuq5UY72YCSAfpvTdGNx8oLeEQzHvemb9AB
 mlFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900389; x=1797505189;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Oo+9kN86FY+kQ8G/DIGjNhhcPVdkFMIT8df2R1W0Ibc=;
 b=X4oiANZJ4iSADoGWdu5S14m5JWNpy840UjN7YANIDsOr8HW1Z5CjQstXdr9/VHKk4C
 gJzcQLXBUIjwp3irkIIgAL764DsvTSibo+ZT3y3pfSd6Pls+dX+BwtvfxDNVM8WF2G1D
 9JVURWFKbI+oWBmksQAEVp28Hej0blRrJVCgyAU3fJMlLmzH0rarzML+8bgyZmE0MJMX
 jCgRGbUKH2B7Q//zT7vdE1cdZyjLNDwPHBrKa7b+xqnLH6DOoLIbvtB2cg/0mMYLog8k
 +c6e1jt/oaCiT8WCTg/KfHuSMsBnCET6O3c1uGxdcK1Luqmr9bG/gm0rCV3FCKud9Xc4
 z8IA==
X-Gm-Message-State: AB4q+uHdctFsQ2b1UWIuh82/l1two9uuTWt+3p2xLgucjYbf9kPXHO86
 qjuru53LLXreyGMmQK70OQb63clVirA6c8jM0bTAesgIU2Q/juLI5QKcsEP5iHsXDul0+AkKUlm
 wc0NIEjIRaBsAmnoyssq7E1cQNAQkI/e5eMi0QTf9E4QeMpmqo4s+LFlaIpoJH1T+EmWPRFWzrE
 66qCaFkgR3g/xcW27SVAm5MV0BT256jLE=
X-Gm-Gg: AZFdTZfBdEoxLgXivQizItXjQMPSwoxHjatgh4170S5KdmcUCaJ7ilGwCGaklX/gXGm
 5Dr2iXg0c2bz2J/CfNYizxsIigXzbij6hPS6qI+lyyVwQvoJVe1RfrLUAZ2BudIQ8MDgkHmojQ0
 7owPyRQd8vD6TAk85RxtdwVgeue8gr0oNpXBpC9enXPUoxsySGAWf3JXVPuWgw2vLl505030tFJ
 zJ69IBUPJA4WapPchTEUBpedRJp+NZaIfUC7TauVHxeYwssKvxYp1MvbaC6K8g090VTIxxBKSU2
 Ug==
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id
 98e67ed59e1d1-3b86f35a6afmr5149477a91.42.1796900389324; 
 Thu, 10 Dec 2026 02:59:49 -0800 (PST)
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id
 98e67ed59e1d1-3b86f35a6afmr5149460a91.42.1796900388801; Thu, 10 Dec 2026
 02:59:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
 <20261208-issue-4848-v7-11-9b49b13a721b@redhat.com>
 <ab4201c2-f2b7-436f-8d91-f4ce7d6b6418@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <ab4201c2-f2b7-436f-8d91-f4ce7d6b6418@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 14:59:36 +0400
X-Gm-Features: Aa3M54pYJUUlWF67QAZmlZSGm7L0B1zG4m1pH7cMS1l1wmRqLcfRoYZ9-WwMT8o
Message-ID: <CAMxuvaxM+EdeGjiU1Hu=4n=ctBOQUPa+OVe-c=WNX9w=E4bMCQ@mail.gmail.com>
Subject: Re: [PATCH v7 11/17] contrib/vhost-user-gpu: validate the scanout
 bounds
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Thu, Dec 10, 2026 at 12:53=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/08 23:26, Marc-Andr=C3=A9 Lureau wrote:
> > The frontend validates the dmabuf scanout bounds and stride, but it can
> > only log an invalid message. Validate the scanout in the backend too, s=
o
> > the guest command fails with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER
> > instead of silently losing the scanout.
> >
> > Use the same helper as the frontend, so both apply the 16x16 minimum an=
d
> > the 16384 maximum, including to the backing buffer. The software
> > renderer gets the check as well.
> >
> > The dmabuf stays opaque: don't check the format, and don't derive the
> > stride from it.
> >
> > Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   contrib/vhost-user-gpu/vhost-user-gpu.c | 10 ++++------
> >   contrib/vhost-user-gpu/virgl.c          | 19 +++++++++++++++++++
> >   2 files changed, 23 insertions(+), 6 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-us=
er-gpu/vhost-user-gpu.c
> > index e8a2ebbc4e26..9aac093be254 100644
> > --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> > +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> > @@ -22,6 +22,7 @@
> >   #include "vugpu.h"
> >   #include "hw/virtio/virtio-gpu-bswap.h"
> >   #include "hw/virtio/virtio-gpu-pixman.h"
> > +#include "hw/virtio/virtio-gpu-scanout.h"
> >   #include "virgl.h"
> >   #include "vugbm.h"
> >
> > @@ -826,12 +827,9 @@ vg_set_scanout(VuGpu *g,
> >           return;
> >       }
> >
> > -    if (ss.r.x > res->width ||
> > -        ss.r.y > res->height ||
> > -        ss.r.width > res->width ||
> > -        ss.r.height > res->height ||
> > -        ss.r.x + ss.r.width > res->width ||
> > -        ss.r.y + ss.r.height > res->height) {
> > +    if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
> > +                                         ss.r.width, ss.r.height,
> > +                                         res->width, res->height)) {
> >           g_critical("%s: illegal scanout %d bounds for"
> >                      " resource %d, (%d,%d)+%d,%d vs %d %d",
> >                      __func__, ss.scanout_id, ss.resource_id, ss.r.x, s=
s.r.y,
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index a9a07773a30c..7119995d0470 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -15,6 +15,7 @@
> >   #include "qemu/osdep.h"
> >   #include <virglrenderer.h>
> >   #include "virgl.h"
> > +#include "hw/virtio/virtio-gpu-scanout.h"
> >
> >   #include <epoxy/gl.h>
> >
> > @@ -407,6 +408,24 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               return;
> >           }
> >
> > +        if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
> > +                                             ss.r.width, ss.r.height,
> > +                                             info.width, info.height))=
 {
> > +            g_critical("%s: illegal scanout %d bounds for resource %d,=
"
> > +                       " rect (%d,%d)+%d,%d vs %d %d\n",
> > +                       __func__, ss.scanout_id, ss.resource_id,
> > +                       ss.r.x, ss.r.y, ss.r.width, ss.r.height,
> > +                       info.width, info.height);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> > +            return;
> > +        }
> > +        if (info.stride <=3D 0) {
> > +            g_critical("%s: illegal stride %d for resource %d\n",
> > +                       __func__, info.stride, ss.resource_id);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> > +            return;
> > +        }
> > +
>
> Virgl bypasses the new bounds check when either visible dimension is
> zero. With a nonzero resource ID, it sends a disable message, then
> records that nonzero ID as bound. The dispatch condition predates this
> patch, but it defeats its guest-error handling.

Fixed

>
> Regards,
> Akihiko Odaki
>
> >           int fd =3D -1;
> >           if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) =
{
> >               g_critical("%s: failed to get fd for texture\n", __func__=
);
> >
>

