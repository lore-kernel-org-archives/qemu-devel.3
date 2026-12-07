Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7531606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b90MSz67;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fc7cFG3h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaTGB-0001QZ-TK; Mon, 07 Dec 2026 02:35:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xaTG9-0001QB-LQ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 02:35:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xaTG5-0004wv-OC
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 02:35:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796628936;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5VHd0MJroNUedqKTMcqqBNiPNiDu977UkEsQB4hp7ZE=;
 b=b90MSz67y/dKsAYCh+95NY7CLEVzVmn4uB42vbNFKXDCh8gJHWsQgkbbd+/W9hsiFZMYdW
 sqS6YQWpwTuKU5wr3HE+2uTnoSNr+eT77O0ddQ7LT092m82/CzkP5BIT274Ig5qC6KnP2p
 0pmd+79YGv0HxUVu4CKNFAHem0AkDBg=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-690-gnC5CrlGPquWxSD5DXAE7Q-1; Mon, 7 Dec 2026 07:35:34 +0000
X-MC-Unique: gnC5CrlGPquWxSD5DXAE7Q-1
X-Mimecast-MFC-AGG-ID: gnC5CrlGPquWxSD5DXAE7Q_1796628934
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f20dc236b7so13458785ad.1
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 23:35:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796628934; cv=none;
 d=google.com; s=arc-20260327;
 b=ReeYnb6/ejikpRyhul9R6McOGcvHmKSh5CdOtqbeABZKrf3Nv7ciaG+A6P/6kGPwsv
 /4OwKNmuTx4DYudPMhp95EIC6iV7mn4GZLQwIBW0PhR4NY0Ma5o5XllHTp48L6ELNXnW
 0fz95b9cWhGPNMWbJ/qx39e/YaTfU7X1Qvr05dYvsgeMJPERTt5pMuLc5/5m6BJvWZ9q
 Y1qYmT5POc/izjGeJK40iklbcpqMk1i4qIMRaVMQjrdS/SAFDQ0SxpbG2qqb7kfmgUfl
 maqZ6h0M0eK1uxy8emS0D+faVBVnAbkabOceDfBnUghb+4FdZaBMgZbxzxIApQBU3V5W
 51lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5VHd0MJroNUedqKTMcqqBNiPNiDu977UkEsQB4hp7ZE=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=BC1oVNLg0XqjFwazuKmYXTrBY4DEdzw3dSa8ER2NERWv0WCwsbUzX/snJ1UwXUmAlx
 7jCsZWIPW4UU8vvUHsVasA0hhrN60a29TIzV/ceNTazeR9E/2j4Q7tppbsTlY21kZm5Z
 2QSHz191PS78toK0UckccCQ8hUXemyU0/QR4cJ9MtmavxsCFaPmYyS5uBiuoS4AcBhQT
 h8uI6QvrfQJKGbbjg9PcSdeLivdYlFq1Kqu2DUeXWRc56gYdIgDEfpYW+2QCniflk9c7
 /ug06qgYhIYReJS+UpPLWJXn2nv9tut3a4J6F3Ye8S0Erj7vzPaIHiCOjZpvIeTPQbqy
 lovA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796628934; x=1797233734; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5VHd0MJroNUedqKTMcqqBNiPNiDu977UkEsQB4hp7ZE=;
 b=Fc7cFG3halaale+h77QYGJqLqheZiNw02wWvxfGEj84ShFQRf+Q65x8nKdpYg/sMfB
 Kw/R7mVMfDcsUMCn22UOACoKyBZ8Y6JCsl4caGELowsCT9ob+WqeDjEByfs/mt34N53B
 O1Fm2H/QEOxqvWT0CdsmFTuexEgJS/V5IRpHmqSHDKL383syqfXDDy+gG+seRVrmP5NK
 vGQkB8+6dZrk4B3JO6wRio2GjR8DKMOPoOTwxO6BJXowDORFD4CFVBiOf/rVwWFJILQm
 c40eUqOAU+xBGBYGjYyeCyeg2ZYr+u5r7D5OI0/RmH+FRjFnq9ygVs+KAkiuVHOtBD06
 JvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796628934; x=1797233734;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5VHd0MJroNUedqKTMcqqBNiPNiDu977UkEsQB4hp7ZE=;
 b=leyFvR55ogBT9hPWhNwHZ8D4f1Eyx3i8iVSdTaRhXLoCCGuhnPWxFyHVQCcNbbokRz
 k44TVKMFDrDB01STVVb9xLfofpobVLyPCwhH2xZXECmhBdKHHTYcPl0dT8SNnKG9LN3m
 5fBDDHHtgaYavuS3y+j+QATi84tc8cn3YVlas6dzJZINN200inKQ9O2xDAX9FAcQbSAG
 qCNVO2q09zOa79uJnnE1lK95+Qg0GzYjrJGtyrnDXH98tIMYCdB5JkiMpnLzV/3Jh/JP
 7qg+caIUWffbWpXM0uj5mCxVBHt352PluxDFmuqYu5UcuVwZMQuV8IyvYAo1ISPa5AVL
 UONw==
X-Gm-Message-State: AB4q+uH3Olq9EPxlRCt+NlM3I9JThwy+IEolqNoCwD+g6fE1kQ8v0hKe
 0+//FUTI+lrZ6AvxfD27kY53pAxpaWVsuz6sLUhhHYlm4SH1yZTN39TX5u+z+TqEpZbkhfYmlYS
 wxADRtPk7gjtXVTBO86p7gyvcBpaAtr204asIfoPYkpYX4SqX19REbt56wJc+gK2bb+Q12tzWDP
 H8Iiuw0m4Qi1YJsWNHNTqPgT43fWHL9IM=
X-Gm-Gg: AZFdTZeQYt8fAmGcrvWy9dcYEaequ3geDYVockW9aHehQ3JlgYHNFQJ6vJksyFRxyKN
 z6YD36ux+zTEkEsU1JrOwiC/np7RFJnlX9hnAcqSHAsboK4uX0HnyOrWOSbpbEmWbQlrDz9DdVx
 Bb56vdGMUV/tbK204cfXnVDmH8WxkGbQyKZehS/iZep0BrtYAjxv4nkl/4NgYtS8SnuA3H+eR9N
 paQd5FUp+LF09Iv67mU9UKVigetF3Kn//yvpx2+5zHAs+9iMtYxatKntEbcHYu26QC1tqq6BcB2
 SA==
X-Received: by 2002:a17:903:1a0e:b0:2f0:a586:81d9 with SMTP id
 d9443c01a7336-2f1ba223d7dmr97456055ad.50.1796628933534; 
 Sun, 06 Dec 2026 23:35:33 -0800 (PST)
X-Received: by 2002:a17:903:1a0e:b0:2f0:a586:81d9 with SMTP id
 d9443c01a7336-2f1ba223d7dmr97455875ad.50.1796628932953; Sun, 06 Dec 2026
 23:35:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-17-c08563fa3dba@redhat.com>
 <ddd67c31-96c9-4cb0-8fd9-db9ad0db07c5@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <ddd67c31-96c9-4cb0-8fd9-db9ad0db07c5@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Mon, 7 Dec 2026 11:35:21 +0400
X-Gm-Features: Aa3M54r3E67O7071h3Bf53w7TaVA5XV4lvICdL0CxaPbgLIaVmDn_7L3q1adYfE
Message-ID: <CAMxuvawSFG18Tqy8qvc9pan-rb_YAjd91_u8mcvxiSnYk-RaCg@mail.gmail.com>
Subject: Re: [PATCH v6 17/17] contrib/vhost-user-gpu: use the stride of the
 exported dmabuf
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

On Fri, Dec 4, 2026 at 2:40=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/02 21:49, Marc-Andr=C3=A9 Lureau wrote:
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
++-------
> >   1 file changed, 58 insertions(+), 11 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index f621a0ec0ef1..0aaff3ff70a5 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -18,6 +18,23 @@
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
> > @@ -349,7 +366,8 @@ virgl_resource_detach_backing(VuGpu *g,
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
> > @@ -361,6 +379,7 @@ virgl_get_resource_info_modifiers(uint32_t resource=
_id,
> >
> >       *info =3D info_ext.base;
> >       *modifiers =3D info_ext.modifiers;
> > +    *planes =3D info_ext.planes;
> >   #else
> >       ret =3D virgl_renderer_resource_get_info(resource_id, info);
> >       if (ret) {
> > @@ -372,6 +391,7 @@ virgl_get_resource_info_modifiers(uint32_t resource=
_id,
> >        * getting the modifiers was not possible.
> >        */
> >       *modifiers =3D 0;
> > +    *planes =3D 1;
> >   #endif
> >
> >       return 0;
> > @@ -420,8 +440,9 @@ virgl_cmd_set_scanout(VuGpu *g,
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
> > @@ -429,6 +450,12 @@ virgl_cmd_set_scanout(VuGpu *g,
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
> >           if (!virgl_scanout_bounds_valid(&ss, &info)) {
> >               g_critical("%s: illegal scanout %d bounds for resource %d=
,"
> >                          " rect (%d,%d)+%d,%d vs %d %d\n",
> > @@ -444,21 +471,41 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> >               return;
> >           }
> > -        if (info.stride <=3D 0 ||
> > -            (uint64_t)info.stride < (uint64_t)info.width * 4) {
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
> > +        if (stride <=3D 0 || (uint64_t)stride < (uint64_t)info.width *=
 4) {
> >               g_critical("%s: illegal stride %d for %u wide scanout\n",
> > -                       __func__, info.stride, info.width);
> > +                       __func__, stride, info.width);
> >               cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> >               return;
>
> This leaks the newly exported fd.

fixed, thanks

>
> Regards,
> Akihiko Odaki
>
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
> >
> >           VhostUserGpuMsg msg =3D {
> >               .payload.dmabuf_scanout.scanout_id =3D ss.scanout_id,
> > @@ -468,7 +515,7 @@ virgl_cmd_set_scanout(VuGpu *g,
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

