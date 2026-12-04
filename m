Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A724606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cgouMpvO;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LfaT5M/3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRYU-00085O-SC; Fri, 04 Dec 2026 06:34:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xZRYT-000856-Tf
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:34:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xZRYR-0002D6-Q9
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:34:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796384057;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zPWHf2zSxwWrv6nGcMPpGT2y+dX23Rw209wfUwJpuao=;
 b=cgouMpvOjiLS+KC2GaqFm1muV3TImqmHg7VqQL6ZDYGFTKZd8DbxOih49Ie1ZV4V2gyO1X
 vGYyfF0Y+Il2eqJWnjsLjhADQShb3CSYeMnECeqdT+UrQ8w5H+/RHC716tpkb7ry6Mq80O
 RW39yBxpP9EIAmPRCQs4U7ycvUw73b4=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-597-rhEMmXrBMb6h7RDwp0dhbA-1; Fri, 4 Dec 2026 11:34:15 +0000
X-MC-Unique: rhEMmXrBMb6h7RDwp0dhbA-1
X-Mimecast-MFC-AGG-ID: rhEMmXrBMb6h7RDwp0dhbA_1796384054
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f05c68629cso8248255ad.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796384054; cv=none;
 d=google.com; s=arc-20260327;
 b=ERJt+uRcYVzV+ISBhyCitCp1HbI61PBdD4HgyqHoMhYRTlZHKcOlahhf8kG6zDZ61O
 KplDuiULHKc65WuTaHG+wEFa/KoxgDoIckN4Gz0FJ+bObjzzBNWmBPDF25G+mR8Y9hSo
 SW7hzEAYbKxokDl50aeRaq3iqfgNqyjXNSZqGYuxzj0Plkmae2QeqLJ5VHuDBweB4VTd
 lnIGnqQvpoSx+8azBeGW3AEXf0mduoARNoMi/qQ+b1vriIbxHRhP9aasYFY8pslLjrQz
 5Dcy1izkyNj8TkhH2At1R0gjmuqUllMKfhWXmuLHZGlVGyKa6weIHQB3OIyw/5nynRHX
 9W1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zPWHf2zSxwWrv6nGcMPpGT2y+dX23Rw209wfUwJpuao=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=K7zcc+sr2F9ZZ9AMLOjorUD8UpStSs2HI8ufWL711cCGBVkUlXY98tdYSCOWHAwHeb
 FamHaWNytWAdr6r4E6LgXPUTI9KkK80lfB+fkeujstYOBcXfRd+DKOvtAgAcv9yqduaj
 AXQW2zjMYn/PUAVb+5KHJwIf8mKwx30ZsxonjhI2peumz4E6cwEGk1QZNzDH1cE7Qn5h
 q+VSvLjwjUAON85vo0xhtI5IWtZpNvw0bkYJnaP+y4wP5BMaWTXL29ChWQfExtJLrxYM
 w8BEcMOdL8gBXJYqjlV+73BmEkmE4W5I+vs0qBD32b0A+oHoyIuv89tTtYpiGZY3Hfje
 O6iw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796384054; x=1796988854; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zPWHf2zSxwWrv6nGcMPpGT2y+dX23Rw209wfUwJpuao=;
 b=LfaT5M/3vStkeL1pPMnPufdLVI27g7ThZkXlOa8a9GgFgXdzzHwmk0y4XldAJhAfbs
 EBrbdQpFm2l4+RbAU6O5LylPYs66zbIQyTk8l8G1uEaG41yxX9J8X3KCmN3bBVSpZmM/
 chyvGSE6BcE+T2rZEud522mQrbp0VaPg7e1+GLnCXnu3OLQJsCqLeUFYjuF28V+WP7h3
 QzxbTj1C9vi6m7VdvxuRNlxDE0jKf0nubbFuHP0xxnj5M4snRGnxGNOY+ZwAozOJRdU/
 arHuKroIzHKS/nZNggBDi5EfFO2x4Nf8QI4V5y/O6T7MJHmhVqM5I5cc7jqVedk58k9D
 +aAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384054; x=1796988854;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zPWHf2zSxwWrv6nGcMPpGT2y+dX23Rw209wfUwJpuao=;
 b=NgFFqCuwnKmIIjMpAFkeMZUr5DsUB1BpIsMyAXrPXRztmAGRF8MGf9QbSqEU+s8VSt
 LzY+fsHoxqL3DTVT0AoKNtBW+J62KXdchFn6jW0TovKPkgmOsW6vxeb4DPRea1uBS4pA
 uZI46uS6E1xqnwNeA1sdGVaVUA5NkLnXMaP+fjKPH7TS58jfHNp79Jl9Vs3QY0NJAC/U
 i7iA45PXC9qOv1N9374XQFG2sI4Lhtm6Hf9vTzx0WvMJGuLDu/iry8qAX9j8ZddZk1rZ
 JTWF2tZNsyuMrYJJJsN1KiRdwDNDNyTcYYtP3SX6unXnHCzyxxTfPu3HtDQKf2LMY9J2
 rCCg==
X-Gm-Message-State: AB4q+uFJG2KaKsiH4nKfdBaifu1JorvVaHETrbHT+MA/eyn5W+QsXQGm
 9omOXFNFrqvXf0OL+F/A4hOdPFNYjZitB2ZWQWAWM2rh93LLip9pjpzmJ3lU2VKdgFqjP6kwhFS
 9GbFWXc3fcB783MCBv3zwTN2sTaqzGP1Kw58pjvK0NRjFwyV9ou+h2okamu9xn2AxPYu2a60c1E
 1TW+ds+EQVbqImvBVaU9EDfc9epqTc6+k=
X-Gm-Gg: AZFdTZfMwTtgla8Z9d1q9fX+eEDcNSNP9iMozsudkQfT30T287UzooLqfQYPZBrF9uS
 4ER5Hf7Jy2mhj/azWMBqoNieSVB+FVYPxCugKbc+DfhmcIzKWYTu9lpAfEq8/BUxAiNogOcwLtI
 9gJAR8hM++QcHcujsPfHitnvyAQjidc4Hp9lO6xwBb+c9mUov2AyEOHqPnJdN0ix5gkrSEUSriS
 ipcLgJD+ZlE0MyZVABur5pbbP7uOrvxrUMR61Bqmug5cnYaGN5JaJaeFjA2FmXQPm2KUyTvWmYQ
 vQ==
X-Received: by 2002:a17:903:1105:b0:2f1:767:6f76 with SMTP id
 d9443c01a7336-2f1ba173453mr14581395ad.28.1796384053842; 
 Fri, 04 Dec 2026 03:34:13 -0800 (PST)
X-Received: by 2002:a17:903:1105:b0:2f1:767:6f76 with SMTP id
 d9443c01a7336-2f1ba173453mr14581205ad.28.1796384053310; Fri, 04 Dec 2026
 03:34:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-5-c08563fa3dba@redhat.com>
 <9b73a3e6-81fa-463b-8ff9-b73ede966d3c@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <9b73a3e6-81fa-463b-8ff9-b73ede966d3c@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Fri, 4 Dec 2026 15:34:00 +0400
X-Gm-Features: Aa3M54qG85f8Pjt5J8UP5M4cwGta1j8VrU4OTdQtNCTbrhfAZhlwbpDXvxBThtk
Message-ID: <CAMxuvayMjXw4d5+DTnhvugWEh6GcoQ=beLqO2CvpiAAVVYMi_g@mail.gmail.com>
Subject: Re: [PATCH v6 05/17] contrib/vhost-user-gpu: report frontend send
 failures to the guest
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 2:35=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/02 21:49, Marc-Andr=C3=A9 Lureau wrote:
> > vg_send_msg() closes the GPU socket when a write fails, but returns
> > nothing, so commands that depend on the frontend complete with
> > VIRTIO_GPU_RESP_OK_NODATA even though nothing reached it.
> >
> > Worse, GET_DISPLAY_INFO, GET_EDID, RESOURCE_FLUSH and the protocol
> > feature negotiation then register a reply source on the closed socket.
> > The reply never comes, so wait_in stays set and the control queue is
> > blocked for good.
> >
> > Return whether the message was sent, complete the command with
> > VIRTIO_GPU_RESP_ERR_UNSPEC when it was not, and do not wait for a reply
> > in that case. Resource unref and scanout disable are done on the backen=
d
> > side regardless, so they still complete successfully.
> >
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   contrib/vhost-user-gpu/vhost-user-gpu.c | 50 ++++++++++++++++++++++++=
++-------
> >   contrib/vhost-user-gpu/virgl.c          | 12 ++++++--
> >   contrib/vhost-user-gpu/vugpu.h          |  4 +--
> >   3 files changed, 51 insertions(+), 15 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-us=
er-gpu/vhost-user-gpu.c
> > index bdaa21721b42..e1778b8e1eb3 100644
> > --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> > +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> > @@ -142,12 +142,18 @@ source_wait_cb(gint fd, GIOCondition condition, g=
pointer user_data)
> >       return G_SOURCE_REMOVE;
> >   }
> >
> > -void
> > +bool
> >   vg_wait_ok(VuGpu *g)
> >   {
> >       assert(g->wait_in =3D=3D 0);
> > +
> > +    if (g->sock_fd < 0) {
> > +        return false;
> > +    }
> > +
> >       g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  source_wait_cb, g);
> > +    return true;
> >   }
> >
> >   static ssize_t
> > @@ -210,13 +216,16 @@ vg_sock_fd_write(int sock, const void *buf, ssize=
_t buflen, int fd)
> >       return total;
> >   }
> >
> > -void
> > +bool
> >   vg_send_msg(VuGpu *vg, const VhostUserGpuMsg *msg, int fd)
> >   {
> >       if (vg_sock_fd_write(vg->sock_fd, msg,
> >                            VHOST_USER_GPU_HDR_SIZE + msg->size, fd) < 0=
) {
> >           vg_sock_fd_close(vg);
> > +        return false;
> >       }
> > +
> > +    return true;
> >   }
> >
> >   bool
> > @@ -330,7 +339,10 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_c=
trl_command *cmd)
> >
> >       assert(vg->wait_in =3D=3D 0);
> >
> > -    vg_send_msg(vg, &msg, -1);
> > +    if (!vg_send_msg(vg, &msg, -1)) {
> > +        cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +        return;
> > +    }
> >       vg->pending_cmd =3D cmd;
> >       vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  get_display_info_cb, vg);
> > @@ -379,7 +391,10 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_comm=
and *cmd)
> >
> >       assert(vg->wait_in =3D=3D 0);
> >
> > -    vg_send_msg(vg, &msg, -1);
> > +    if (!vg_send_msg(vg, &msg, -1)) {
> > +        cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +        return;
> > +    }
> >       vg->pending_cmd =3D cmd;
> >       vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  get_edid_cb, vg);
> > @@ -762,7 +777,9 @@ vg_set_scanout(VuGpu *g,
> >           };
> >
> >           if (vugbm_buffer_get_dmabuf_fd(buffer, &fd)) {
> > -            vg_send_msg(g, &msg, fd);
> > +            if (!vg_send_msg(g, &msg, fd)) {
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            }
>
> The resource and rectangle are changed before returning an error here.

ack, will fix

>
> Regards,
> Akihiko Odaki
>
> >               close(fd);
> >           }
> >       } else {
> > @@ -775,7 +792,9 @@ vg_set_scanout(VuGpu *g,
> >                   .height =3D scanout->height
> >               }
> >           };
> > -        vg_send_msg(g, &msg, -1);
> > +        if (!vg_send_msg(g, &msg, -1)) {
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +        }
> >       }
> >   }
> >
> > @@ -847,8 +866,12 @@ vg_resource_flush(VuGpu *g,
> >                       .height =3D height,
> >                   }
> >               };
> > -            vg_send_msg(g, &vmsg, -1);
> > -            vg_wait_ok(g);
> > +            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
> > +                pixman_region_fini(&region);
> > +                pixman_region_fini(&finalregion);
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +                break;
> > +            }
> >           } else {
> >               size_t bpp =3D
> >                   PIXMAN_FORMAT_BPP(pixman_image_get_format(res->image)=
) / 8;
> > @@ -885,11 +908,16 @@ vg_resource_flush(VuGpu *g,
> >                                      0, 0, 0, 0,
> >                                      width, height);
> >               pixman_image_unref(img);
> > -            vg_send_msg(g, msg, -1);
> > +            if (!vg_send_msg(g, msg, -1)) {
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            }
> >               g_free(msg);
> >           }
> >           pixman_region_fini(&region);
> >           pixman_region_fini(&finalregion);
> > +        if (cmd->error) {
> > +            break;
> > +        }
> >       }
> >       pixman_region_fini(&flush_region);
> >   }
> > @@ -1159,7 +1187,9 @@ set_gpu_protocol_features(VuGpu *g)
> >           .request =3D VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
> >       };
> >
> > -    vg_send_msg(g, &msg, -1);
> > +    if (!vg_send_msg(g, &msg, -1)) {
> > +        return;
> > +    }
> >       assert(g->wait_in =3D=3D 0);
> >       g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> >                                  protocol_features_cb, g);
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index 3242bf13586d..45ba60c489a6 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -120,6 +120,7 @@ virgl_cmd_resource_unref(VuGpu *g,
> >                   .size =3D sizeof(VhostUserGpuDMABUFScanout),
> >                   .payload.dmabuf_scanout.scanout_id =3D i,
> >               };
> > +            /* ignore potential error */
> >               vg_send_msg(g, &msg, -1);
> >               g->scanout[i].resource_id =3D 0;
> >           }
> > @@ -439,7 +440,9 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               msg.size =3D sizeof(VhostUserGpuDMABUFScanout);
> >           }
> >
> > -        vg_send_msg(g, &msg, fd);
> > +        if (!vg_send_msg(g, &msg, fd)) {
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +        }
> >           close(fd);
> >       } else {
> >           VhostUserGpuMsg msg =3D {
> > @@ -448,6 +451,7 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               .payload.dmabuf_scanout.scanout_id =3D ss.scanout_id,
> >           };
> >           g_debug("disable scanout");
> > +        /* ignore potential error */
> >           vg_send_msg(g, &msg, -1);
> >       }
> >       g->scanout[ss.scanout_id].resource_id =3D ss.resource_id;
> > @@ -480,8 +484,10 @@ virgl_cmd_resource_flush(VuGpu *g,
> >               .payload.update.width =3D rf.r.width,
> >               .payload.update.height =3D rf.r.height
> >           };
> > -        vg_send_msg(g, &msg, -1);
> > -        vg_wait_ok(g);
> > +        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            return;
> > +        }
> >       }
> >   }
> >
> > diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vu=
gpu.h
> > index 1c2b0ed4fbe8..bfca1e0484ca 100644
> > --- a/contrib/vhost-user-gpu/vugpu.h
> > +++ b/contrib/vhost-user-gpu/vugpu.h
> > @@ -205,9 +205,9 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iov=
ec *iov, uint32_t count);
> >   void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command=
 *cmd);
> >   void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
> >
> > -void    vg_wait_ok(VuGpu *g);
> > +bool    vg_wait_ok(VuGpu *g);
> >
> > -void    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> > +bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> >
> >   bool    vg_recv_msg(VuGpu *g, uint32_t expect_req, uint32_t expect_si=
ze,
> >                       gpointer payload);
> >
>

