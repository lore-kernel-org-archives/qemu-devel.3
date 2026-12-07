Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E95A606A322
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MCYz2IID;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AyRo2U8t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaT7i-0007Qa-JO; Mon, 07 Dec 2026 02:26:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xaT7a-0007QL-Pz
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 02:26:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xaT7Y-0000fV-Ec
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 02:26:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796628406;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=STi6GHkg53UJCkAM7nIwD75BNCBo4EPgsFSC4j4jtLE=;
 b=MCYz2IID4HxFB/5oJXj+yC5WhFMgNIhKmSX/MReluADTYsXmANzPLGlAOHysNcWq2B1rpW
 0/2h/2R5pjeXHb/bc7/zVBV1wSx4Z5SxywXxsEqy8nsLxZ21sKzquUC+r35zm32Eh24xcW
 SZhe2HHkIKTivUvB/jfmw2QDKdiocmA=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-393-K-zrSYz2NkWjcsBcZZMEXQ-1; Mon, 7 Dec 2026 07:26:43 +0000
X-MC-Unique: K-zrSYz2NkWjcsBcZZMEXQ-1
X-Mimecast-MFC-AGG-ID: K-zrSYz2NkWjcsBcZZMEXQ_1796628403
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f053f9631cso45611815ad.1
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 23:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796628402; cv=none;
 d=google.com; s=arc-20260327;
 b=oY4a0sbamyFjGE8GyJuJ076sF9q4+jl/dXul5uQZjFR6mFEtGI+tzJrhRGmUzEF7sh
 dOdMRB+pBXPUSO6zXvo6jvYaiEtCDzfrHRw8FaaLS4bJlONbKGEtv5bfG6stv8jJ1jSB
 ZzrIOlJzGnqbsnK4O+1tQoZivxWPS1tOYtfQ0Lq+PFk+c49JQU67kONGHsP1VMje9K9z
 jBCS1KilDuM2qAF6a0LiKu/C7JXkRmON79u26P/nwJF49IYr2XUgk/GbwYGyD+rb4WZo
 6E+oLYvE83OKOBCXFcM/inkEXn7tdywuBw2wrJJuxzbky+TzIaWOyBhv6ieQ87O9tGRN
 GkJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=STi6GHkg53UJCkAM7nIwD75BNCBo4EPgsFSC4j4jtLE=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=PdLlPpQyOzKiiakNuWk3O/qUsJNlKfAR7zjXhz9Yyg6euqhPdVDrlNZpphscXF/B+F
 j2Cl0P9dYZvt3TyWSri9FFh/58yfq1FkCYh5gL5opEFszowVmuYUhwNaGJu91mxvoM7q
 tegQaF/DJjN4eB0WV4TRykW4LWnX/tFoWGsegJBBVlRh4F1ApFeWTyZPavAiiY25atPZ
 qTLUt/ak4sIdK0MtkOM3WluyHoLHr6UkbJNQyOF51u3VGTWC8mnj2MYdLBrzX4WxnJ59
 ovDaznkeEgmvn59vhAQjDTDV3fVQUPreY9lSHA/BvQU2rML9JK/E2r07NgO46zgN2z98
 VJug==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796628402; x=1797233202; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=STi6GHkg53UJCkAM7nIwD75BNCBo4EPgsFSC4j4jtLE=;
 b=AyRo2U8ti1FIjfjtRNZ2Q9Vb7Ch70PYGrWh8El7wuRf6fNQtgd+0xUbfIP9hfL9j27
 EDxgi4jkE5zPePaXaDmatvYXR/xVMK2wpwmHQDqci7lthQZ+FJ9SvoNbmuRHSBOCpFu1
 pdidJZNQXtKgrTVt/aIR283kZc8rROQG91Oxk4hfOqEWHJnOfUhJCZ4i4rQtVq0WoCGv
 C57zRAIgJBesCOu2oIhsONy667GipN/wjg2OXD21BYz7udcEKYuKPG02TDu0zVTjxCv5
 f+pRClUiMSM2mxomLE4OVfdX5cDch36wum6aFYZdlYSiPui0HCTt2+lJzdA3l7pJzczb
 225A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796628402; x=1797233202;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=STi6GHkg53UJCkAM7nIwD75BNCBo4EPgsFSC4j4jtLE=;
 b=Xxw6A0JWCG3vQ7+sn3QlAwqY7h+kk2UjbuEbnLRrYqRbqgcs9eU/wN+2HRWT6IJJII
 9Exlc60KdgRO5/2jR1W2kZjsefIczUNeWQ/JoY58ItaREyNGqQCJU2Ca9O487OUoUrEY
 uLeKj0Ja2D8eOpNor8Ms+DzzY5ikI9nEmXSdgY/uthGPCxVtcesrTTHHTv0jGpw15h9e
 hhb8SqOyc6+KMry+rqWvxX/Nd/4Ar1Ko2HojbcLEb8p9ZdNgHZ8yX3nqJa0MKRb0gMEU
 NawuRKrW0beOUzFczwOeLxpb0BL2fuOyOKOjQLFroWVgLkvlejguyk1bPxghspCbO99d
 RpIQ==
X-Gm-Message-State: AB4q+uFp70Napj4rdxqNGDJsQvTIZlhJ/bXmNqJviDpE9eqqTSbFhc2S
 U5n6SpTuvaXXgjsvb7dMAptv8Ryn3uddEXMi6PahQnJhQSh3HWbWn5eIt/0PQRnb4yFQ2TEJT35
 hRLk+x8z91fM7JBY8oHWPyK2usm8uSv9J/nh5iFqOzlx5zxO+7UXtx28EzBHnYLx5UfpEjvW4kx
 Z27Xxhxu7apL0StzC/3mxfzdFqWNT0xnE=
X-Gm-Gg: AZFdTZdXREqzfK1JK3vRALjAq/KAmcj07zdnKHnNOMK5qU5UJXM21r3EUNn7SSE9P8V
 eFvSLkDvinklCMcKV897AVO7H9nKEsjnpa1hvzPHe3+7Liwf+h2IJ24fp8nhGon6P7K12vBC+7n
 j8zKeujNQtsuIJ0O+cyEagZ6ajoaRHb/LHqvRzg3YOB45Y2HH5HZq+pp749do8KUnLZqqVPgMsb
 IDonkJqFOs1KFJWdrFDtycG3GxrNcyFBUH+Eih7XnYLSf+14wAMzgTq55uqzjVnBADx38CAMjwv
 /Q==
X-Received: by 2002:a17:902:cf04:b0:2f0:4ff6:3bbd with SMTP id
 d9443c01a7336-2f1ba164c44mr91533225ad.23.1796628402447; 
 Sun, 06 Dec 2026 23:26:42 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2f0:4ff6:3bbd with SMTP id
 d9443c01a7336-2f1ba164c44mr91533025ad.23.1796628401953; Sun, 06 Dec 2026
 23:26:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-10-c08563fa3dba@redhat.com>
 <7ad9e956-7528-4d01-b1ee-8d4f405baad0@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <7ad9e956-7528-4d01-b1ee-8d4f405baad0@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Mon, 7 Dec 2026 11:26:30 +0400
X-Gm-Features: Aa3M54oX5Vmu9M86N8c9ZFrpRT5kwr2FJmoY7k_GxKXTCOGSL6fS5GAal4MnNvA
Message-ID: <CAMxuvaynrLKOm5YGqPPvs1db9EeUr484fWVijxJ70i2nX6tpBA@mail.gmail.com>
Subject: Re: [PATCH v6 10/17] hw/display/vhost-user-gpu: check the scanout size
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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

On Fri, Dec 4, 2026 at 2:37=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/02 21:49, Marc-Andr=C3=A9 Lureau wrote:
> > Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
> > bound the size to 16384, which keeps a surface within reasonable memory
> > limits. For a dmabuf scanout, also check that the rectangle fits in the
> > buffer and that the stride covers a row (width * bpp).
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   hw/display/vhost-user-gpu.c | 37 ++++++++++++++++++++++++++++++++++++=
+
> >   1 file changed, 37 insertions(+)
> >
> > diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> > index 40523e161a0b..b9296503ae2f 100644
> > --- a/hw/display/vhost-user-gpu.c
> > +++ b/hw/display/vhost-user-gpu.c
> > @@ -12,6 +12,7 @@
> >
> >   #include "qemu/osdep.h"
> >   #include "qemu/error-report.h"
> > +#include "qemu/log.h"
> >   #include "qemu/sockets.h"
> >   #include "hw/core/qdev-properties.h"
> >   #include "hw/virtio/virtio-gpu.h"
> > @@ -114,6 +115,9 @@ static VhostUserGpuMsg m __attribute__ ((unused));
> >
> >   #define VHOST_USER_GPU_MSG_FLAG_REPLY 0x4
> >
> > +/* bound the console surface allocated for a scanout */
> > +#define VHOST_USER_GPU_MAX_DIM 16384
> > +
> >   #define VHOST_USER_GPU_PROTOCOL_F_EDID 0
> >   #define VHOST_USER_GPU_PROTOCOL_F_DMABUF2 1
> >
> > @@ -192,6 +196,14 @@ vhost_user_gpu_unblock(VhostUserGPU *g)
> >       vhost_user_gpu_send_msg(g, &msg);
> >   }
> >
> > +static bool
> > +vhost_user_gpu_scanout_size_valid(uint32_t width, uint32_t height)
> > +{
> > +    return width >=3D 16 && height >=3D 16 &&
> > +           width <=3D VHOST_USER_GPU_MAX_DIM &&
> > +           height <=3D VHOST_USER_GPU_MAX_DIM;
> > +}
> > +
> >   static void
> >   vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
> >   {
> > @@ -264,6 +276,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, Vho=
stUserGpuMsg *msg)
> >
> >           if (m->width =3D=3D 0) {
> >               qemu_console_set_surface(con, NULL);
> > +        } else if (!vhost_user_gpu_scanout_size_valid(m->width, m->hei=
ght)) {
> > +            qemu_log_mask(LOG_GUEST_ERROR,
> > +                          "vhost-user-gpu: invalid scanout %u size: %u=
x%u\n",
> > +                          m->scanout_id, m->width, m->height);
> >           } else {
> >               s->ds =3D qemu_create_displaysurface(m->width, m->height)=
;
> >               /* replace surface on next update */
> > @@ -278,6 +294,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, Vho=
stUserGpuMsg *msg)
> >           uint32_t offset =3D 0;
> >           uint32_t stride =3D m->fd_stride;
> >           uint64_t modifier =3D DRM_FORMAT_MOD_INVALID;
> > +        pixman_format_code_t pformat =3D
> > +            qemu_drm_format_to_pixman(m->fd_drm_fourcc);
> > +        uint32_t bpp =3D pformat ?
> > +            DIV_ROUND_UP(PIXMAN_FORMAT_BPP(pformat), 8) : 0;
> >           QemuDmaBuf *dmabuf;
> >
> >           if (m->scanout_id >=3D g->parent_obj.conf.max_outputs) {
> > @@ -288,6 +308,23 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, Vho=
stUserGpuMsg *msg)
> >               break;
> >           }
> >
> > +        if (fd !=3D -1 &&
> > +            (!vhost_user_gpu_scanout_size_valid(m->width, m->height) |=
|
> > +             m->fd_width > VHOST_USER_GPU_MAX_DIM ||
> > +             m->fd_height > VHOST_USER_GPU_MAX_DIM ||
> > +             (bpp && (uint64_t)m->fd_stride < (uint64_t)m->fd_width * =
bpp) ||
>
> This check has inconsistent behavior for unknown modifiers and fourccs.
>
> On one hand, a modifier may indicate that the image is compressed, but
> this check ignores it and can reject a valid image, leading to
> fail-closed behavior.
>
> On the other hand, for an unknown fourcc, this check is skipped, leading
> to fail-open behavior.
>
> Perhaps we can simply treat the DMA-BUF as opaque and drop this check.

Ack, I'll drop it

>
> Regards,
> Akihiko Odaki
>
> > +             m->fd_stride > INT_MAX ||
> > +             (uint64_t)m->x + m->width > m->fd_width ||
> > +             (uint64_t)m->y + m->height > m->fd_height)) {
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
> >
>

