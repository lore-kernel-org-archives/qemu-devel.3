Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2C5606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eZg1kLDi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLVp-0003EM-UF; Tue, 01 Dec 2026 05:55:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xYLVb-00031s-PR
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:54:53 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xYLVY-0004jc-Sa
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:54:51 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38699cf08dfso16000110eec.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 02:54:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122486; cv=none;
 d=google.com; s=arc-20260327;
 b=aSnbLlXktn+B2hwqB5wrnmXpvNaZLyLgswHv0rSb+aE0EKzrUC2QE+yezp0DdckYBZ
 nVKMxJFE6/HucPZz2ndfqHR7WwokiPL2UqI8ebxtE4fGtm9iDKfQuwKHRjfBSA+Eevxu
 CEHnPN+b1Rk1y/Fea5PbLqqHTx/vDObnwaayyYIko6N63J1XT4SKR5HyhFWgOrgOMpMv
 5crwcm4Mhb/PKQIipH2ilORQMd6Nhi+p+tP4UOSR/N99hZgcp6IO4BLE9R6D/gqGmfQ/
 SZG2no1fAQvy2Fq2ihuKPm5G0gNbl2AkbGkoXP1M8ZqYaYzyOacAm7P85mjwMpJ1SZ0v
 SNDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ZROec0pOxVTJaL4eREwjZCnKLOnQaS20zKfOVbCFNt0=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=GXhWE39xf70rKV+U22wjcpY1kkmwqxAO4am+elbBZJnGG/6VXkSUl0nVKQQ1RoNMzG
 MxD9fFgY5D5qmRmnizNc7+NIj2l9kb0ZEChnE3kl4PWm5oSK0nMELygSkPq7s0ajzMZB
 nSn7jwkzbWaN9xPJmFgl2TRr0XdLwRR64JBwWF6yLBlGWdtbkfZ17SZo6Hzyjd9SeiK2
 9kv1C1URRI8l79/j02sAVjNKnt/lc/k/KSNVPqXbwYtP+WazmNdVPqeQB6ZydYQHPLnn
 PQIKi03XKOc2hH3pU0em0z1uN3sR6grbtWvN6gSB207LpLESZ1s4xsPGld/TNc5oo5WY
 9bhA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796122486; x=1796727286; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZROec0pOxVTJaL4eREwjZCnKLOnQaS20zKfOVbCFNt0=;
 b=eZg1kLDi0p/PnO+S0eG9/SHUaaMEa85gD7ZTxo28Y30rWsadx5U8RGGFuQo4u70yzc
 R7hGBgKKAnsjdCa13XXjH92gFygCLpX9hbuCrEEjUhZj/JPFIIl4TQGPceaRkv0fMPXV
 lo3ZEOPxSZNjSQtwMKN1qk5sXsr9erQjDzkeHcbIi69yBtdobxOia5hYY1vC2v0WNpXa
 nznOyoPs5g496Gw3aKyw3U3CiFLg6K/psR9tX+mB0DAYjlobw/DzN+EjgS28ChUbxrJ2
 s5l8Rxys4QpiOZJglJ95x7OtwboWAvQu9yXBq0CyIBnqk9mzUhGYEQH3YBPzJ/48j1nc
 O99w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122486; x=1796727286;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZROec0pOxVTJaL4eREwjZCnKLOnQaS20zKfOVbCFNt0=;
 b=kqeAakAEE+FxZE/3ojxBvpc2BFDcYyRzjmMoOpccuIDWkbZNSAneS4OL1p7iIvz8iT
 CabswGlW8xd+0zBFuj3bNg/Z8eoG47Pqiv/ykHjC2ZbXuwqWhVRJqwwtFn3/lCJqf6jq
 mmu7SvxeTEU4bKZYVVoX64zawQ38Ccupc19YBQuRd0Q0EKlu/x0h66mEdiLhHnH8yAwp
 Oz97Y5IuHkXipoG+Cdrc/MJl1NY1Z33wENTi2ic6muakwSWB8nfSsn9hy35g/w1fFrRw
 zoBKhkLkSxMTeU2Oe5Wdl3X8nhGpCHV3V9757Y3w/bkc9qCwj/9XMbM9E33UCzN5/OjQ
 ytvg==
X-Gm-Message-State: APuU4Z8um2VB4FMYZmx5UHrqx4FqinwtwKoDWryWd8OhS+J9Nh4On1vN
 uT+8xcjX87akujK5+rXhH0AKalY6cO+WdFZys8bbhTUrdFYPmlfzw0NEeWYh5l86gRzL7vJNKxr
 JWp4hAy7KaFl6gNj3mBMk89X2hqzkQb4=
X-Gm-Gg: AZFdTZfqBJvvHAO6DYhWKhrXvrIV4T/pFIiimekshC3NdobEZYC8ybZZO8bENrUXwXl
 QEbACzxXuqk95PJgoQOxYZlWsheXYspo76HDqdBSbVKBesB0wQJTtAWIa2d85MWl4bfd9v6JdrR
 ti/rmIQBSmPG1zzCrm1zV3BPQfv36YP1ohOvb7yiKcZoT6cucqi7QMhiSMQ6PQEche1seRSJ/Br
 aDn3svr2NEubMr+OEdCiQIGMa6/vp5Z35f5QnZKRq4r2aYE2MvwhpwOHPek06jNDSVSjvWTamLM
 Jc8xsIK6Canlm667TnyzP3SEWJW+G5SXwssVcX7qE7gsvn9o9to+e5AKBhjLLzs2Oa/qiyXc8Jp
 W8IhbkFVCi0ISjJbcfXf6KIXGam8LeEXjo+8Bqds2VZUwP7k2wSNzwwei3Jgiz9PXjbX5pg==
X-Received: by 2002:a05:7300:f403:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-386fbc1a083mr9155563eec.33.1796122486288; Tue, 01 Dec 2026
 02:54:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-issue-4848-v4-0-24993c4766fc@redhat.com>
 <20261124-issue-4848-v4-2-24993c4766fc@redhat.com>
 <9ddc4128-7f73-47e9-9418-53a95330a3a3@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <9ddc4128-7f73-47e9-9418-53a95330a3a3@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 1 Dec 2026 14:54:32 +0400
X-Gm-Features: Aa3M54ojfcKWs7Nk3PM4kSiPHovMEermVGvstRhA16MhuH58PH9vq4A2kyopO1o
Message-ID: <CAJ+F1C+ttqPVQsRqBCYxzDWkYE0fS-va009aGXK6aFupDZuuvQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] contrib/vhost-user-gpu: reset the frontend socket
 on stop and start
To: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Cc: qemu-devel@nongnu.org, Dmitry R <rdmitry@taktcycles.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x1334.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.249,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Fri, Nov 27, 2026 at 10:23=E2=80=AFAM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/11/24 21:47, Marc-Andr=C3=A9 Lureau wrote:
> > vhost_user_gpu_set_status() closes its end of the GPU socket when the
> > device stops and sends a new one with SET_SOCKET on the next start. The
> > backend keeps the old socket until a read or write fails and refuses th=
e
> > new one with g_return_val_if_fail(g->sock_fd =3D=3D -1), so it keeps wr=
iting
> > into the dead socket and the guest loses its display.
> >
> > A command waiting for a frontend reply also leaves wait_in set, which
> > blocks the control queue and trips the assertion in
> > set_gpu_protocol_features() on the next start. A zero-length read from
> > the closed socket is not detected as an error either, so the reply
> > source keeps firing on EOF.
> >
> > Replace the previous socket when the frontend sends a new one, cancel
> > any outstanding wait when the control queue stops, and treat a short
> > read as an error. Complete a command left waiting for a reply with an
> > error instead of dropping it, and do not register a wait when the
> > socket is already gone.
>
> Because the socket is a stream socket rather than a datagram socket,
> partial reads and writes should be accumulated until all bytes are
> transferred instead of being treated as errors.
>
> >
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
> > Reported-by: Dmitry R <rdmitry@taktcycles.com>
> > Tested-by: Dmitry R <rdmitry@taktcycles.com>
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   contrib/vhost-user-gpu/vhost-user-gpu.c | 148 +++++++++++++++++++++++=
+++------
> >   contrib/vhost-user-gpu/virgl.c          |  18 ++--
> >   contrib/vhost-user-gpu/vugpu.h          |   4 +-
> >   3 files changed, 138 insertions(+), 32 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-us=
er-gpu/vhost-user-gpu.c
> > index 5240b171d538..1318ead89662 100644
> > --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> > +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> > @@ -93,35 +93,77 @@ vg_cmd_to_string(int cmd)
> >       }
> >   }
> >
> > -static int
> > +static ssize_t
> >   vg_sock_fd_read(int sock, void *buf, ssize_t buflen)
> >   {
> > -    int ret;
> > +    ssize_t ret;
> >
> >       do {
> >           ret =3D read(sock, buf, buflen);
> >       } while (ret < 0 && (errno =3D=3D EINTR || errno =3D=3D EAGAIN));
> >
> > -    g_warn_if_fail(ret =3D=3D buflen);
> > +    if (ret < 0) {
> > +        g_debug("%s: read: %s", G_STRFUNC, g_strerror(errno));
> > +        return -1;
> > +    }
> > +    if (ret =3D=3D 0) {
> > +        g_debug("%s: frontend closed the connection", G_STRFUNC);
> > +        return -1;
> > +    }
> > +    if (ret !=3D buflen) {
> > +        g_debug("%s: short read: %zd of %zd bytes",
> > +                G_STRFUNC, ret, buflen);
> > +        return -1;
> > +    }
> > +
> >       return ret;
> >   }
> >
> > +static void
> > +vg_wait_drop(VuGpu *g)
> > +{
> > +    g_clear_handle_id(&g->wait_in, g_source_remove);
> > +    g_clear_pointer(&g->pending_cmd, free);
> > +}
> > +
> > +static void
> > +vg_wait_cancel(VuGpu *g)
> > +{
> > +    if (g->pending_cmd) {
> > +        /* the reply won't come, don't leave the guest waiting for it =
*/
> > +        vg_ctrl_response_nodata(g, g->pending_cmd, VIRTIO_GPU_RESP_ERR=
_UNSPEC);
> > +    }
> > +    vg_wait_drop(g);
> > +}
> > +
> > +/* stop waiting for a frontend reply and close the socket */
> >   static void
> >   vg_sock_fd_close(VuGpu *g)
> >   {
> > +    vg_wait_cancel(g);
> > +
> >       if (g->sock_fd >=3D 0) {
> >           close(g->sock_fd);
> >           g->sock_fd =3D -1;
> >       }
> >   }
> >
> > +/* resume the control queue */
> > +static void
> > +vg_ctrl_resume(VuGpu *g)
> > +{
> > +    vg_handle_ctrl(&g->dev.parent, 0);
> > +}
> > +
> >   static gboolean
> >   source_wait_cb(gint fd, GIOCondition condition, gpointer user_data)
> >   {
> >       VuGpu *g =3D user_data;
> >
> >       if (!vg_recv_msg(g, VHOST_USER_GPU_DMABUF_UPDATE, 0, NULL)) {
> > -        return G_SOURCE_CONTINUE;
> > +        /* vg_recv_msg() closed the socket */
> > +        vg_ctrl_resume(g);
> > +        return G_SOURCE_REMOVE;
> >       }
> >
> >       /* resume */
> > @@ -131,12 +173,18 @@ source_wait_cb(gint fd, GIOCondition condition, g=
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
> >   static int
> > @@ -169,21 +217,34 @@ vg_sock_fd_write(int sock, const void *buf, ssize=
_t buflen, int fd)
> >           *((int *)CMSG_DATA(cmsg)) =3D fd;
> >       }
> >
> > +    /* the frontend may have gone away, don't raise SIGPIPE */
> >       do {
> > -        ret =3D sendmsg(sock, &msg, 0);
> > +        ret =3D sendmsg(sock, &msg, MSG_NOSIGNAL);
> >       } while (ret =3D=3D -1 && (errno =3D=3D EINTR || errno =3D=3D EAG=
AIN));
> >
> > -    g_warn_if_fail(ret =3D=3D buflen);
> > +    if (ret < 0) {
> > +        g_debug("%s: sendmsg: %s", G_STRFUNC, g_strerror(errno));
> > +        return -1;
> > +    }
> > +    if (ret !=3D buflen) {
> > +        g_debug("%s: short write: %zd of %zd bytes",
> > +                G_STRFUNC, ret, buflen);
> > +        return -1;
> > +    }
> > +
> >       return ret;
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
> > @@ -198,9 +259,14 @@ vg_recv_msg(VuGpu *g, uint32_t expect_req, uint32_=
t expect_size,
> >           goto err;
> >       }
> >
> > -    g_return_val_if_fail(req =3D=3D expect_req, false);
> > -    g_return_val_if_fail(flags & VHOST_USER_GPU_MSG_FLAG_REPLY, false)=
;
> > -    g_return_val_if_fail(size =3D=3D expect_size, false);
> > +    if (!(req =3D=3D expect_req &&
> > +          flags & VHOST_USER_GPU_MSG_FLAG_REPLY &&
> > +          size =3D=3D expect_size)) {
> > +        g_debug("%s: bad reply req=3D0x%x flags=3D0x%x size=3D%u "
> > +                "(want req=3D0x%x size=3D%u)", G_STRFUNC, req, flags, =
size,
> > +                expect_req, expect_size);
> > +        goto err;
> > +    }
>
> QEMU replaces the socket on a full device restart. An asynchronous
> VHOST_USER_GPU_DMABUF_UPDATE reply may arrive later on the new socket
> and trigger this new check.
>
> Previously, vhost-user-gpu could recover in this case: reading the
> unexpected DMABUF_UPDATE header consumed the entire zero-payload
> acknowledgment, and G_SOURCE_CONTINUE kept the callback waiting for the
> reply. With this check, the same opcode mismatch closes the socket.

I'll fix qemu to not send a DMABUF_UPDATE reply on the new socket

> >
> >       if (size && vg_sock_fd_read(g->sock_fd, payload, size) !=3D size)=
 {
> >           goto err;
> > @@ -274,7 +340,9 @@ get_display_info_cb(gint fd, GIOCondition condition=
, gpointer user_data)
> >       assert(cmd && cmd->cmd_hdr.type =3D=3D VIRTIO_GPU_CMD_GET_DISPLAY=
_INFO);
> >       if (!vg_recv_msg(vg, VHOST_USER_GPU_GET_DISPLAY_INFO,
> >                        sizeof(dpy_info), &dpy_info)) {
> > -        return G_SOURCE_CONTINUE;
> > +        /* vg_recv_msg() closed the socket */
> > +        vg_ctrl_resume(vg);
> > +        return G_SOURCE_REMOVE;
> >       }
> >
> >       vg->pending_cmd =3D NULL;
> > @@ -282,7 +350,7 @@ get_display_info_cb(gint fd, GIOCondition condition=
, gpointer user_data)
> >       free(cmd);
> >
> >       vg->wait_in =3D 0;
> > -    vg_handle_ctrl(&vg->dev.parent, 0);
> > +    vg_ctrl_resume(vg);
> >
> >       return G_SOURCE_REMOVE;
> >   }
> > @@ -297,7 +365,10 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_c=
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
> > @@ -315,7 +386,9 @@ get_edid_cb(gint fd, GIOCondition condition, gpoint=
er user_data)
> >       assert(cmd && cmd->cmd_hdr.type =3D=3D VIRTIO_GPU_CMD_GET_EDID);
> >       if (!vg_recv_msg(vg, VHOST_USER_GPU_GET_EDID,
> >                        sizeof(resp_edid), &resp_edid)) {
> > -        return G_SOURCE_CONTINUE;
> > +        /* vg_recv_msg() closed the socket */
> > +        vg_ctrl_resume(vg);
> > +        return G_SOURCE_REMOVE;
> >       }
> >
> >       vg->pending_cmd =3D NULL;
> > @@ -323,7 +396,7 @@ get_edid_cb(gint fd, GIOCondition condition, gpoint=
er user_data)
> >       free(cmd);
> >
> >       vg->wait_in =3D 0;
> > -    vg_handle_ctrl(&vg->dev.parent, 0);
> > +    vg_ctrl_resume(vg);
> >
> >       return G_SOURCE_REMOVE;
> >   }
> > @@ -346,7 +419,10 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_comm=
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
> > @@ -729,7 +805,9 @@ vg_set_scanout(VuGpu *g,
> >           };
> >
> >           if (vugbm_buffer_get_dmabuf_fd(buffer, &fd)) {
> > -            vg_send_msg(g, &msg, fd);
> > +            if (!vg_send_msg(g, &msg, fd)) {
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            }
> >               close(fd);
> >           }
> >       } else {
> > @@ -742,7 +820,9 @@ vg_set_scanout(VuGpu *g,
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
> > @@ -814,8 +894,12 @@ vg_resource_flush(VuGpu *g,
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
> > @@ -852,7 +936,9 @@ vg_resource_flush(VuGpu *g,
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
> > @@ -1064,12 +1150,16 @@ vg_panic(VuDev *dev, const char *msg)
> >   static void
> >   vg_queue_set_started(VuDev *dev, int qidx, bool started)
> >   {
> > +    VuGpu *g =3D container_of(dev, VuGpu, dev.parent);
> >       VuVirtq *vq =3D vu_get_queue(dev, qidx);
> >
> >       g_debug("queue started %d:%d\n", qidx, started);
> >
> >       switch (qidx) {
> >       case 0:
> > +        if (!started) {
> > +            vg_wait_cancel(g);
>
> vg_wait_cancel() assumes no reply will arrive for a pending command via
> the GPU protocol socket, whereas a reply can still be expected when the
> vring stops.

fixed to reply with an error, and also explicitly close the gpu socket
here rather than waiting later.


>
> Regards,
> Akihiko Odaki
>
> > +        }
> >           vu_set_queue_handler(dev, vq, started ? vg_handle_ctrl : NULL=
);
> >           break;
> >       case 1:
> > @@ -1093,7 +1183,9 @@ protocol_features_cb(gint fd, GIOCondition condit=
ion, gpointer user_data)
> >
> >       if (!vg_recv_msg(g, msg.request,
> >                        sizeof(protocol_features), &protocol_features)) =
{
> > -        return G_SOURCE_CONTINUE;
> > +        /* vg_recv_msg() closed the socket and removed this source */
> > +        vg_ctrl_resume(g);
> > +        return G_SOURCE_REMOVE;
> >       }
> >
> >       protocol_features &=3D (protocol_edid | protocol_dmabuf2);
> > @@ -1126,7 +1218,9 @@ set_gpu_protocol_features(VuGpu *g)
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
> > @@ -1140,7 +1234,8 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, int=
 *do_reply)
> >       switch (msg->request) {
> >       case VHOST_USER_GPU_SET_SOCKET: {
> >           g_return_val_if_fail(msg->fd_num =3D=3D 1, 1);
> > -        g_return_val_if_fail(g->sock_fd =3D=3D -1, 1);
> > +        /* the frontend replaces the socket on device start */
> > +        vg_sock_fd_close(g);
> >           g->sock_fd =3D msg->fds[0];
> >           set_gpu_protocol_features(g);
> >           return 1;
> > @@ -1230,6 +1325,9 @@ vg_destroy(VuGpu *g)
> >   {
> >       struct virtio_gpu_simple_resource *res, *tmp;
> >
> > +    /* the guest is gone, don't try to complete a pending command */
> > +    vg_wait_drop(g);
> > +
> >       vug_deinit(&g->dev);
> >
> >       vg_sock_fd_close(g);
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index 3242bf13586d..c33b3dbeb8b7 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -120,7 +120,9 @@ virgl_cmd_resource_unref(VuGpu *g,
> >                   .size =3D sizeof(VhostUserGpuDMABUFScanout),
> >                   .payload.dmabuf_scanout.scanout_id =3D i,
> >               };
> > -            vg_send_msg(g, &msg, -1);
> > +            if (!vg_send_msg(g, &msg, -1)) {
> > +                cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +            }
> >               g->scanout[i].resource_id =3D 0;
> >           }
> >       }
> > @@ -439,7 +441,9 @@ virgl_cmd_set_scanout(VuGpu *g,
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
> > @@ -448,7 +452,9 @@ virgl_cmd_set_scanout(VuGpu *g,
> >               .payload.dmabuf_scanout.scanout_id =3D ss.scanout_id,
> >           };
> >           g_debug("disable scanout");
> > -        vg_send_msg(g, &msg, -1);
> > +        if (!vg_send_msg(g, &msg, -1)) {
> > +            cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > +        }
> >       }
> >       g->scanout[ss.scanout_id].resource_id =3D ss.resource_id;
> >   }
> > @@ -480,8 +486,10 @@ virgl_cmd_resource_flush(VuGpu *g,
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
>

