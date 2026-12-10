Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00520606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UYyJMzfj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DqDhC89h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbbzK-00059R-3B; Thu, 10 Dec 2026 06:07:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbbzD-000592-8o
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 06:06:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbbzA-0007wI-WD
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 06:06:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796900810;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=UO2jQR+jhq8dLp1vGi9qUOOrlQU+12Yue3FmuMm1LTs=;
 b=UYyJMzfjPpYr0+6gvOAjjI+e2CZMAu/iiV1G2S1WST5k0XpAeaJnVKR1jG2NFan+FK4GMx
 w+IFtE+V75kJ/dmVbnoGPZaxrPgD9++vKYJyUZSrT3+Jf7H8M78sxLI6aeJE/XWv/3ew2M
 aCgy50RTraGZJnh9WEVZi+CTPnPLriE=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-35-RouKu0qBMrO_Stl3LN_WEw-1; Thu, 10 Dec 2026 11:06:48 +0000
X-MC-Unique: RouKu0qBMrO_Stl3LN_WEw-1
X-Mimecast-MFC-AGG-ID: RouKu0qBMrO_Stl3LN_WEw_1796900807
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4092b645aso1698685a91.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 03:06:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900807; cv=none;
 d=google.com; s=arc-20260327;
 b=BHTBsbJ37BDjgLuIwAHWKzDGbXoHxRqnwgN+kElDWl+pP4w3VYtNdymUIXovgw1BbP
 O+8J+UA0k2f16rrKW65g8K1wFIgxmB0kl8xCS4cImMyXtv3C6qNsTwgGKnAX8tFXIw22
 MHAq/dH30C6LRr+IxU8slwOE4OPIvUUGY426K4LTP9TM02JLACTdP7xLG6cp1RGxHc4J
 RR/PxCps/VmDRYDRG7FbTISGSaAFQPV32Z6Y5l+NOxatCz5VRNx7IRsvYEOd86E0/c9Q
 NxrPa1Li2TDlTHgsCacJw22f0Av/7aGC+sChOlTu2wc2x9tjki0S5V4WyxOAyS9NzdI5
 6yqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UO2jQR+jhq8dLp1vGi9qUOOrlQU+12Yue3FmuMm1LTs=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=q0HM3egt9/QQdTx9w5Bj2G7rsYWTNTgRO2cUg8dMmW96qE86fsT3WhcFM5ndibCCd5
 Ulk1esHsVKz/ILBeP65Szx6yE3IwQizBcl8vZfC1+DSO1eBI3ZlnQLYH6IMWMcg3f0P4
 t+B1oRHk6HOEqvw3nYTuRo6ayHBtayJFVrYeq3HtlvpgHIgwnNooyPaBZG+YRCzcXBnr
 BF/aPBk2zj5P0DMo92eYTVFJhRQxhPsWZaCg11egYoN20wVeo19Wsm7i3RoqhLrt9gNQ
 aFcpWzxfLIZllV0ES+tmaQIcyCmZ9XTg62VDO8N1hsJ1Ba8a28u0cTZRjlwks3U5kqAq
 MIzw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796900807; x=1797505607; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UO2jQR+jhq8dLp1vGi9qUOOrlQU+12Yue3FmuMm1LTs=;
 b=DqDhC89h2pf04fpjrmhy8TRI4hEX18SE3efbIMgEOEDIA1QTnQDLHtAogizc/hsEqk
 cdQnjo0SfpzcJTbbrZ5FQDRviLpAlvSp6r6imeh1twtKx3cB5wgUZwg6sKOH9hGLf5MF
 +JV5+dhYreZ9NJ2Nloz98zszBclnWCyvz5I9h6l/pKZEzsZ/CQwExgmn1jjVNcu/euwX
 87i/HKins7XHz0TrRnqDWcOacn9HspEMhxjDfMsbnmC7GEWWGqrn9ALEX4FfvMCbnTlt
 BezCQfL62eUyrIZuiuMpEWdg09W2oGhImTWbutul9UQb2l+x/GBVnPMt32n8/QUbyX9X
 ypbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796900807; x=1797505607;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UO2jQR+jhq8dLp1vGi9qUOOrlQU+12Yue3FmuMm1LTs=;
 b=E90qAsOAksGOMhJZ96PzqdAHiDem9N0BgIUvgsAw5ccQLwEiKYpsbZzLm+8ne+V796
 QIOmw9+DzVECgc88XKIXzNYZpHeytC4poLRt/k636aC+mtCYP/sBLTQ/r7Z+xDG8n0+9
 xXmBU9LmuEangAHt1h9af1Cw5yAo3+n+BCdWceFFkhcGiwLQTzPWtiMhJiOsiJcjTseH
 4DPPIbEZnyAaWg/dyPoIEGaZ6VpYA+8FNEmJQBTd78/oIq08PlCbtqbEmHn7CkqmKUkK
 QH3EUZYdwdNCwWt442VBhHUwK/9VL2nqjl5qAToykhQlnjT3kVqhVu/jGaEtQk7mf162
 FZaQ==
X-Gm-Message-State: AB4q+uHBKxQ4xyPLurr5iyteCR3rO4OZv9I2fCYpDqB7ApzigG/BT1mA
 VGIPrkXKVJXNtZiUGnRB2P176H+ew6pcGhS7eKdg4YIz8HYrhYl6AxtVi6DRUUeQgN2+V+lCQ6B
 ilGlpAP6RlJlvUraVw2wJhXBmRfdoPLTcaLMLX+5yaBs04zeoNrOdw0Sws/a8j6bdC5MHhN36V1
 Z3MN5N2O0TPuE2qspGgKNdl0GW7pvprVw=
X-Gm-Gg: AZFdTZfMlRyW0tyU8wXwpyATO7Z+LqQ724lUMsFnEN/uoAiPsa2PC7T0k47H39FIL2m
 04Ws7MjVkFEWslTZQ7U/CKqp0gjZswfTu0TLsr7r1cxLbAk7yemmH9zHo2/hst0v3QzooBnbNCL
 mjSaHTIywNVCh8/B4nrSwcIluvZhhT4btSL9DF3ddIXlK3HVjJZjieS88lB5nXFXBaj12L+cMry
 wfalI1hdoWjeJ51ntEmGqS+GA4fwYVSHjH/Qr0eFTqdko4keo6/yQqML2aC8WF68hIu7fN5/5VX
 Kg==
X-Received: by 2002:a17:90a:c2cc:b0:3ab:2737:3392 with SMTP id
 98e67ed59e1d1-3b86f366e4emr6337671a91.53.1796900807354; 
 Thu, 10 Dec 2026 03:06:47 -0800 (PST)
X-Received: by 2002:a17:90a:c2cc:b0:3ab:2737:3392 with SMTP id
 98e67ed59e1d1-3b86f366e4emr6337602a91.53.1796900806566; Thu, 10 Dec 2026
 03:06:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
 <20261208-issue-4848-v7-17-9b49b13a721b@redhat.com>
 <c491eb4d-05c4-47cb-903f-cb032edf875f@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <c491eb4d-05c4-47cb-903f-cb032edf875f@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 15:06:34 +0400
X-Gm-Features: Aa3M54qloKqBAtC7nXwWwrYZUGlaPLFhHX0QA4e2ZOwjsiaHe7qQH9sC0SsjHUo
Message-ID: <CAMxuvaw_BeCU9852kfpSt+YSiMY6t+-xrL1BUrqCAdM1_G9aXQ@mail.gmail.com>
Subject: Re: [PATCH v7 17/17] contrib/vhost-user-gpu: use the stride of the
 exported dmabuf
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

On Thu, Dec 10, 2026 at 12:54=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/08 23:26, Marc-Andr=C3=A9 Lureau wrote:
> > virgl_renderer_get_fd_for_texture2() returns the stride and offset that
> > eglExportDMABUFImageMESA() gave the exported dmabuf. Use that stride.
> > Reject a scanout with a non-zero offset, as the scanout message has no
> > field to carry it.
> >
> > This fixes dmabuf import/shared with Intel driver when the resolution
> > stride is not 256-byte aligned.
> >
> > Reject multi-planar textures for now. Left for later (after 11.2
> > release): add new message / field for offset and multi-planes.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   contrib/vhost-user-gpu/virgl.c | 69 +++++++++++++++++++++++++++++++++=
+++------
> >   1 file changed, 59 insertions(+), 10 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index 7119995d0470..d99ea14c2d7b 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -19,6 +19,23 @@
> >
> >   #include <epoxy/gl.h>
> >
> > +/*
> > + * VIRGL_CHECK_VERSION available since libvirglrenderer 1.0.1 and was =
fixed
> > + * in 1.1.0. Undefine bugged version of the macro and provide our own.
> > + */
> > +#if defined(VIRGL_CHECK_VERSION) && \
> > +    VIRGL_VERSION_MAJOR =3D=3D 1 && VIRGL_VERSION_MINOR < 1
> > +#undef VIRGL_CHECK_VERSION
> > +#endif
> > +
> > +#ifndef VIRGL_CHECK_VERSION
> > +#define VIRGL_CHECK_VERSION(major, minor, micro) \
> > +    (VIRGL_VERSION_MAJOR > (major) || \
> > +     (VIRGL_VERSION_MAJOR =3D=3D (major) && VIRGL_VERSION_MINOR > (min=
or)) || \
> > +     (VIRGL_VERSION_MAJOR =3D=3D (major) && VIRGL_VERSION_MINOR =3D=3D=
 (minor) && \
> > +      VIRGL_VERSION_MICRO >=3D (micro)))
> > +#endif
> > +
> >   void
> >   vg_virgl_update_cursor_data(VuGpu *g, uint32_t resource_id,
> >                               gpointer data)
> > @@ -350,7 +367,8 @@ virgl_resource_detach_backing(VuGpu *g,
> >   static int
> >   virgl_get_resource_info_modifiers(uint32_t resource_id,
> >                                     struct virgl_renderer_resource_info=
 *info,
> > -                                  uint64_t *modifiers)
> > +                                  uint64_t *modifiers,
> > +                                  int *planes)
> >   {
> >       int ret;
> >   #ifdef VIRGL_RENDERER_RESOURCE_INFO_EXT_VERSION
> > @@ -362,6 +380,7 @@ virgl_get_resource_info_modifiers(uint32_t resource=
_id,
> >
> >       *info =3D info_ext.base;
> >       *modifiers =3D info_ext.modifiers;
> > +    *planes =3D info_ext.planes;
>
> With the extended API, virglrenderer=E2=80=99s GBM fallback can succeed w=
ith
> info.has_dmabuf_export =3D=3D false and leave planes uninitialized. QEMU
> reads it unconditionally. Please check info.has_dmabuf_export before
> reading it.
>

good point, fixed

> Regards,
> Akihiko Odaki
>
> >   #else
> >       ret =3D virgl_renderer_resource_get_info(resource_id, info);
> >       if (ret) {
> > @@ -373,6 +392,7 @@ virgl_get_resource_info_modifiers(uint32_t resource=
_id,
> >        * getting the modifiers was not possible.
> >        */
> >       *modifiers =3D 0;
> > +    *planes =3D 1;
> >   #endif
> >
> >       return 0;
> > @@ -399,8 +419,9 @@ virgl_cmd_set_scanout(VuGpu *g,
> >
> >       if (ss.resource_id && ss.r.width && ss.r.height) {
> >           uint64_t modifiers =3D 0;
> > +        int planes =3D 1;
> >           ret =3D virgl_get_resource_info_modifiers(ss.resource_id, &in=
fo,
> > -                                                &modifiers);
> > +                                                &modifiers, &planes);
> >           if (ret) {
> >               g_critical("%s: illegal resource specified %d\n",
> >                          __func__, ss.resource_id);
> > @@ -408,6 +429,12 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               return;
> >           }
> >
> > +        if (planes > 1) {
> > +            g_critical("%s: multi-planar resource %d is not supported\=
n",
> > +                       __func__, ss.resource_id);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> > +            return;
> > +        }
> >           if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
> >                                                ss.r.width, ss.r.height,
> >                                                info.width, info.height)=
) {
> > @@ -419,20 +446,42 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> >               return;
> >           }
> > -        if (info.stride <=3D 0) {
> > +
> > +        int fd =3D -1;
> > +        int stride =3D info.stride;
> > +        int offset =3D 0;
> > +        bool exported =3D false;
> > +
> > +#if VIRGL_CHECK_VERSION(0, 7, 0)
> > +        exported =3D virgl_renderer_get_fd_for_texture2(info.tex_id, &=
fd,
> > +                                                      &stride, &offset=
) =3D=3D 0;
> > +#endif
> > +        if (!exported) {
> > +            stride =3D info.stride;
> > +            offset =3D 0;
> > +            if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < =
0) {
> > +                g_critical("%s: failed to get fd for texture\n", __fun=
c__);
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID=
;
> > +                return;
> > +            }
> > +        }
> > +        assert(fd >=3D 0);
> > +
> > +        if (stride <=3D 0) {
> >               g_critical("%s: illegal stride %d for resource %d\n",
> > -                       __func__, info.stride, ss.resource_id);
> > +                       __func__, stride, ss.resource_id);
> > +            close(fd);
> >               cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> >               return;
> >           }
> >
> > -        int fd =3D -1;
> > -        if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
> > -            g_critical("%s: failed to get fd for texture\n", __func__)=
;
> > -            cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
> > +        if (offset) {
> > +            /* the scanout message has no field to carry the buffer of=
fset */
> > +            g_critical("%s: unsupported dmabuf offset %d\n", __func__,=
 offset);
> > +            close(fd);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> >               return;
> >           }
> > -        assert(fd >=3D 0);
> >           VhostUserGpuMsg msg =3D {
> >               .payload.dmabuf_scanout.scanout_id =3D ss.scanout_id,
> >               .payload.dmabuf_scanout.x =3D  ss.r.x,
> > @@ -441,7 +490,7 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               .payload.dmabuf_scanout.height =3D ss.r.height,
> >               .payload.dmabuf_scanout.fd_width =3D info.width,
> >               .payload.dmabuf_scanout.fd_height =3D info.height,
> > -            .payload.dmabuf_scanout.fd_stride =3D info.stride,
> > +            .payload.dmabuf_scanout.fd_stride =3D stride,
> >               .payload.dmabuf_scanout.fd_flags =3D info.flags,
> >               .payload.dmabuf_scanout.fd_drm_fourcc =3D info.drm_fourcc
> >           };
> >
>

