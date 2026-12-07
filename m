Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F077606A324
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LFrLne/c;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SqaCXLeW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaTBQ-0007x3-4e; Mon, 07 Dec 2026 02:30:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xaTAW-0007kt-QY
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 02:30:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xaTAT-0003Zj-DW
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 02:29:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796628587;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FILrfw4yhgiZ13v1B8KFHqxJyh60pZz31b81HneB1Kw=;
 b=LFrLne/cF0m7Nc/KrB9bNpHGMZifzZbzyu81YYVOH790oBZon6+kA20o6WuF4a+KQ87cdd
 /ZL5AghBMlbpU5BLLqTMU8TSnrUuhs0Yd4lQWayuimYonpXxJJn1mf9wmp94AacoCqNnW0
 IWkdclZpUH80nC81+wBQZWkMvXfCp/c=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-172-h1Fr2OJCNtWTubjsI7gyuw-1; Mon, 7 Dec 2026 07:29:45 +0000
X-MC-Unique: h1Fr2OJCNtWTubjsI7gyuw-1
X-Mimecast-MFC-AGG-ID: h1Fr2OJCNtWTubjsI7gyuw_1796628584
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b4092b645aso2647685a91.2
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 23:29:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796628584; cv=none;
 d=google.com; s=arc-20260327;
 b=Lufsw8OiHyHGwwOoJj3kNAVm8BrGn5CgnqZHUAdnIpVF3xquGDye5kq1hoX3a6hmt2
 9si/REyKsr64I+zFKHQK+X5tii8ZRNTlKgymZMD9VzTx/xPuQMgx0FDPLe5N0HBIKAbq
 LwLqEFKY9XtVlmDtYDgjwfeuSLAXwpBi1ps0r2j+ecSsEuk81ApPQu2Lt6WbckETZWkr
 gfNKaGlyOCUE8Uezhoaa2V7HcDHHgN8moutZmTdhrce2E3xdeMMS1/ydS2JF+osy25sn
 SKYQktUSgaVRopZMrGd9Fx2OKNjzXLyhiYMx9XtI1gX1NWSoydU11G9NcRHnida+tYGk
 qi3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FILrfw4yhgiZ13v1B8KFHqxJyh60pZz31b81HneB1Kw=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=bYSdF7CkOqqD8ISgYG8GMB57YQHplAQeP4iShnf+TFHoI32A1H2btdUL6tPk8W0UT5
 vdAp8LLC4LuXOtfd5cc4R2Y0h2rJI+i8+LfE0kjwGQLFJ5RXvPwsUzA83FBgeXD6ryjy
 ttczjQskLu4lTtT/5zdowp7xlmPhxvSwveejqfqQHxWeDbPvGNgHcFsdBA4nxoyNT4GN
 hK/fQ+w1JtEPth3XGAb+COE2zLoQN6z26p8ri/m5YjU74CpSv/Ao/rvGASRekqvbYrNt
 B/RPKuAzIWHRBwbEwG8u+3wEc9I6HDc5w+2Qf/zI1uPDb5S+PmyY+lrfaeVlU/gtDQ9r
 +Sfw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796628584; x=1797233384; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FILrfw4yhgiZ13v1B8KFHqxJyh60pZz31b81HneB1Kw=;
 b=SqaCXLeWstVK1LxadrdQBoojQ9LUiajM0zNpksOexITxImLqnVaDAsAgMaGn91E49g
 uAL5EWbJfnIzoznC2yhuU7oF3ULQgOY3Uy7n+EdDdyx33oL4kgUKZCk7S7DK0g0MeTVG
 BBsk/q1owHFCngyyusZubnCRkmyHif1NCYdVgug0sVBHMiwg5bPiyANqrau9+VJ8pP3H
 9hlmWlkZjXvuWA2Q9/c8Kc0mHZet1jV0IcvDB4kdhmhn5hr8UWXrx7sgyA/VJBSVGZoN
 1ub8FEXdIUD7/zKjNr7iqdEclv3qzIIbIuHTlqVdffnQcq7pDr6BACJouSQqwIQi1+If
 iVww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796628584; x=1797233384;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FILrfw4yhgiZ13v1B8KFHqxJyh60pZz31b81HneB1Kw=;
 b=lLjQoMeXUK5+bR319OtfC4OHXzKiqBbCOGElBST4JxCL3X9s2FcVAalbzkNf3obgrt
 +y40IzgkJcWxARzasbSWMX+ZPBh7iULeX6QOotE0oBs/a8Y4QZ/OiXikfRp9Sm/pdVaO
 NR1AGnfGPLwiq2oPGxP38pCpYRRF4QM3hvTpdCjTUsmERIzSbONUn5WLN/gWl9PZDj9P
 lHDCkhP9kljqlssSrJb77EkVFqPjqtv9nK6zncEiI3yoy9/Vw3QC7jmDwIjpCm15cAzy
 Iw/MY7Kfl0w+PxDEh+0iHfFlgi6lkD3xHT++Yk1Y+JCFhSDDDcAPfACie/Jcnh/78QPK
 7KCg==
X-Gm-Message-State: AB4q+uGJTRCHNIjS+ArcjMMmABZLfzH8apk2UKxVGlYCJJFZxv68VnD0
 2kisMWEfKrwBWWsYLNzEUMzbSp+WPLqBfALo5DNB6+EgR7VzMJsrdS7fwahiiuTqn1YECh6uLFw
 Ta1QiBK1wbo/cG1JdldbL/HTmEWgxhAA+Pvb+LAp7O1uLjVnws2o53DMG6HvcbPIIeZ/GxNc+Rf
 r58Qq3s05HmyidK2LBtGcPpEhCUw/VpPE=
X-Gm-Gg: AZFdTZeGt5VW8FDwBHMEtIyvKTJIDQ9Ecv2db92HNdjO/a5UxAF32mUnF8wA5Q1WoF8
 WXOINla1d6Cl7yc0/YfxZ3H2kyd2zrN/dyaxVog8SLmqrruRptD6NWl7W1bYSrxXKBl7PthXcCX
 2nZtbwZjs55KR2sfw6kWmke7/rt8+rlDPUIFuYdpQHGUR4O1xQArU2E6kZs+RWl79yieWKjJ9kG
 yoRHgwaiEpvVnCDOxxBxpKePfcOQGAdYoemz2lR459L2B9wAb8/sdW9GYJfbiA+sdDtZaSvv2bI
 rg==
X-Received: by 2002:a17:90b:2e0f:b0:3b3:c45e:c715 with SMTP id
 98e67ed59e1d1-3b5e06dd538mr8827897a91.50.1796628583959; 
 Sun, 06 Dec 2026 23:29:43 -0800 (PST)
X-Received: by 2002:a17:90b:2e0f:b0:3b3:c45e:c715 with SMTP id
 98e67ed59e1d1-3b5e06dd538mr8827879a91.50.1796628583515; Sun, 06 Dec 2026
 23:29:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-11-c08563fa3dba@redhat.com>
 <afca956f-b3e8-4fd7-9451-9012290da577@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <afca956f-b3e8-4fd7-9451-9012290da577@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Mon, 7 Dec 2026 11:29:31 +0400
X-Gm-Features: Aa3M54obsJti-U2o5vISqOCpJZMWUJv-xsbaKB6sWxgpIWrbJEYZqvo7cIg1TO8
Message-ID: <CAMxuvayPRpGHMciUsS+=BeXVMTCvHY74-xsX1r=RzS1aDCKROA@mail.gmail.com>
Subject: Re: [PATCH v6 11/17] contrib/vhost-user-gpu: validate scanout bounds
 and format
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

On Fri, Dec 4, 2026 at 2:39=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/02 21:49, Marc-Andr=C3=A9 Lureau wrote:
> > The frontend validates the dmabuf scanout bounds and stride, but it can
> > only log an invalid message. Validate the scanout in the backend too, s=
o
> > the guest command fails with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER
> > instead of silently losing the scanout.
> >
> > Linux scanouts are only 4*8-bits formats, let's limit support to those.
>
> This is inconsistent with the frontend, which fails open for unknown
> formats. Perhaps we can treat DMA-BUFs as opaque and ignore the format
> instead, as I suggested for patch 10.
>
> There are a few other inconsistencies as well:
>
> - The software renderer accepts an 8x16 rectangle inside a 64x64
>    resource and reports success, even though the frontend drops it.
> - Virgl checks the 16-pixel minimum, but omits the frontend's 16384
>    maximum (including on the backing image).
>
> Sharing the validation logic (similar to virtio_gpu_get_pixman_format())
> would be a straightforward way to keep everything consistent.

Agreed. I'll add a new header for sharing scanout checks and constants.

>
> Regards,
> Akihiko Odaki
>
> >
> > Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   contrib/vhost-user-gpu/virgl.c | 46 +++++++++++++++++++++++++++++++++=
+++++++++
> >   1 file changed, 46 insertions(+)
> >
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index 45ba60c489a6..f621a0ec0ef1 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -377,6 +377,28 @@ virgl_get_resource_info_modifiers(uint32_t resourc=
e_id,
> >       return 0;
> >   }
> >
> > +static bool
> > +virgl_scanout_bounds_valid(const struct virtio_gpu_set_scanout *ss,
> > +                           const struct virgl_renderer_resource_info *=
info)
> > +{
> > +    return ss->r.width >=3D 16 && ss->r.height >=3D 16 &&
> > +           (uint64_t)ss->r.x + ss->r.width <=3D info->width &&
> > +           (uint64_t)ss->r.y + ss->r.height <=3D info->height;
> > +}
> > +
> > +static bool
> > +drm_format_is_4bpp(int drm_fourcc)
> > +{
> > +    switch (drm_fourcc) {
> > +    case GBM_FORMAT_ARGB8888:
> > +    case GBM_FORMAT_ABGR8888:
> > +    case GBM_FORMAT_XRGB8888:
> > +    case GBM_FORMAT_XBGR8888:
> > +        return true;
> > +    }
> > +    return false;
> > +}
> > +
> >   static void
> >   virgl_cmd_set_scanout(VuGpu *g,
> >                         struct virtio_gpu_ctrl_command *cmd)
> > @@ -407,6 +429,29 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               return;
> >           }
> >
> > +        if (!virgl_scanout_bounds_valid(&ss, &info)) {
> > +            g_critical("%s: illegal scanout %d bounds for resource %d,=
"
> > +                       " rect (%d,%d)+%d,%d vs %d %d\n",
> > +                       __func__, ss.scanout_id, ss.resource_id,
> > +                       ss.r.x, ss.r.y, ss.r.width, ss.r.height,
> > +                       info.width, info.height);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> > +            return;
> > +        }
> > +        if (!drm_format_is_4bpp(info.drm_fourcc)) {
> > +            g_critical("%s: unsupported DRM format %.4s",
> > +                       __func__, (const char *)&info.drm_fourcc);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> > +            return;
> > +        }
> > +        if (info.stride <=3D 0 ||
> > +            (uint64_t)info.stride < (uint64_t)info.width * 4) {
> > +            g_critical("%s: illegal stride %d for %u wide scanout\n",
> > +                       __func__, info.stride, info.width);
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> > +            return;
> > +        }
> > +
> >           int fd =3D -1;
> >           if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) =
{
> >               g_critical("%s: failed to get fd for texture\n", __func__=
);
> > @@ -414,6 +459,7 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               return;
> >           }
> >           assert(fd >=3D 0);
> > +
> >           VhostUserGpuMsg msg =3D {
> >               .payload.dmabuf_scanout.scanout_id =3D ss.scanout_id,
> >               .payload.dmabuf_scanout.x =3D  ss.r.x,
> >
>

