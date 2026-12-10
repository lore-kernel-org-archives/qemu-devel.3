Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241D7606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fbpl/aff;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PgSkq2e5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbcRy-0001OP-Ng; Thu, 10 Dec 2026 06:36:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbcRw-0001OH-Lz
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 06:36:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbcRu-0007E8-Bi
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 06:36:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796902592;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9wSqNBK86llEeNXoGutdWAmeJCJsqJWaJBphwB/OnPg=;
 b=fbpl/aff35djg3jxuwOthJPdPAm15TJo/kcSDHIFZKqNMVGW6KBxWIBEHpDK13zIO86b01
 NwJvQHLvIyleyLMSudzk9r3U186oa1XmZjTfhjS0ZwDmIyDt/W/9HG6bJWAOAUlKoMo9vB
 rJGym6RDRAaYVMI8y7S4B315nd4Li5M=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-251-gCK1SRpzOp2IkXD6D4fhcw-1; Thu, 10 Dec 2026 11:36:30 +0000
X-MC-Unique: gCK1SRpzOp2IkXD6D4fhcw-1
X-Mimecast-MFC-AGG-ID: gCK1SRpzOp2IkXD6D4fhcw_1796902589
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cdd97f89731so482759a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 03:36:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796902589; cv=none;
 d=google.com; s=arc-20260327;
 b=UTlSjxLRP6rPily0nmFo63H5Fs063JQTZQdQj2SZrE2jfu1vGM3od88aR97PzNWz6o
 l2TvAb6K5lgDLQc6zPpk9k/K0LvPwpmZwBFoNTvP5WYdGP8bIMVZ3tBW22BLpGSex1rq
 445NV/XRq0zXdwrg4fdzn+eMyrOGAApTNGDZMQdAIwV1Ed4eiCzBfFLMvP/TWF1odkym
 46qGgyCGm1zJQqXSCqppVMgGj1u5V5Ko0Dj14dC9xvPel+bpgPkW3QL6YudtkDFYWUnO
 ufzGbgUx7g/OL6FQ98hKvmSnmiIhJeHyirpkUg3XryLnArA5bkZwUvKmWYt2pFxBpDJQ
 dG8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9wSqNBK86llEeNXoGutdWAmeJCJsqJWaJBphwB/OnPg=;
 fh=kxBOQf79OU60jTnEw9uPJh7lgS2EAGYlIhJuzGdC/io=;
 b=Qi0bBemyAQ2q03CF9jWgkdi9L8D7dlieCeWK6eA+XCowrRDYe67liikVR0io/elpX8
 pdw25+MYshgwnE4j/XxUyjmZERmXQFwAG+Gdhveq+mD5Pe96mxr1KFscVa2lIG56drmL
 spizJ+hN4oyesjv1pC+u5TRKzBeYVQlQr88AF/B+NrhOw9pHoGOvkZBFD9G5BYvW7PZI
 7rXV+YBN7Cl0wELmy9rpMaPt+b3YRDLhry1k3Q8eguYc3bxXYK27rOC9d7gt4UvMXVcx
 tUmHaOkEq/gOQMWpPKNfdejtZtPg3XYYR1SFR3lI2bW4KB5/fFRajmLNkoY6Z0Xq4V0G
 tybw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796902589; x=1797507389; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9wSqNBK86llEeNXoGutdWAmeJCJsqJWaJBphwB/OnPg=;
 b=PgSkq2e5Xty43dsDEPY8rYx+8f126tFwN43qTuJnz1AIx2nZK5Fc3ESaeyejRb5GC6
 rI3bDp8RkbTDpkOg7KG6AtiWIjSFuCVtOS8I5A6jbN66fs6QaU6EGRgDy5RVdBOWBS3a
 7U4nzrinn3q7WFXSRF/xg4/jSeBLX6LzqvIhea9zDFvII22TiMP/LVV/QnmsMDkMJHLm
 nI826TRc6WmERYD0w1WsVSRMt23pDBN+R7oXZZSwq/MqWHnoMuIRCvAADwB3eNtWDWAV
 xBtUmTS0U3YdG4tN4sgbopsWfZYYqNcQrnF5o5l1E1/TNDMTN26X17q2+hiav/ZaVYie
 biMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796902589; x=1797507389;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9wSqNBK86llEeNXoGutdWAmeJCJsqJWaJBphwB/OnPg=;
 b=L5FstOJmCCOfW/2cdbSBdfxPTnQmT9DAmo7dIsK5E3KAJksHxD5CGzubBSzqNnezhv
 iSVKjydGvTrflRL25+99q1nLAjrbpTB46wHRYN3QfvaQp6c/C7q1v1P/N1PTbfKzh8fa
 u+4Ae8qD/i24Q3z5vFarbwZZnjEe38dz71kilxOi3Y4TjUXUT/2t/to9IFC2/8xAYuEq
 6JwGxf8yybhzX3bW3Zddc+F7EtIYCmD7DffbvK2YlGAvgelGml11Dv8vQRJtaSmNuiiD
 pLOFW6AV2Wirnz/kZDk9P3jg2jIEZ73KRM9GVUsXHZ2qH7ld6CrIJViX4FJmL5yiqF0S
 Eshw==
X-Gm-Message-State: AB4q+uEM/PYbr5DtCHXDFMl1hcEWFhZQNaox4lmfdvtBCpX/YemYw4WT
 wZXS7Mbn6ypkz7z8ruZZEhfzhzkcVVOPUR9crr/LaFRavbxObRaSgZxhgbpvEgBIdB4ldqom5UF
 5kcKFAB4d6V1DiGsJf26/poygiDXOnJKANwi/OqaGa95W4yLDPYPvbh0vjyujhdTWK/uRYFD8Ty
 mBH96PFSPOaUIFTNviqnITwl5d6IrH5wk=
X-Gm-Gg: AZFdTZfFzyttBApll/GaRR6rOarmwJVHHRzvjAHZf8Bs7UIBJRKIKC2yYBaxz0Z9Hii
 NI7UL3ehzvUTs3u7fcsVSH1ia8ZsA8IJhm41gQZ+6ZTMrLpzC7C+CScAAwgMrCiVf2oVFcJWEF4
 Z9wx4EVlCrszYTsat3XTTKHKGhIfYAF5tp6vMAkpZVHNHrmOVuTDV/GjoiaQugNrVmBOkwEjhTr
 On8sJekByLOFSwvdJIIiO1CnxeuH4T8CEvyCDSieEQczkjLO5K0L7txqzT6PiGMvZmABWsF4TmG
 wg==
X-Received: by 2002:a17:90b:6ce:b0:3ac:a6a5:5757 with SMTP id
 98e67ed59e1d1-3b89ce6606dmr1501656a91.11.1796902589089; 
 Thu, 10 Dec 2026 03:36:29 -0800 (PST)
X-Received: by 2002:a17:90b:6ce:b0:3ac:a6a5:5757 with SMTP id
 98e67ed59e1d1-3b89ce6606dmr1501637a91.11.1796902588443; Thu, 10 Dec 2026
 03:36:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
 <20261208-issue-4848-v7-7-9b49b13a721b@redhat.com>
 <fd0b3bb7-e08b-4237-a3eb-c139ad857868@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <fd0b3bb7-e08b-4237-a3eb-c139ad857868@rsg.ci.i.u-tokyo.ac.jp>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 15:36:14 +0400
X-Gm-Features: Aa3M54qi_a8vTE5XELcrlTze-E-Ut3hq3km8FTTlNM4jDSharFUTn2BAQrIW464
Message-ID: <CAMxuvaydFTqSy1j+i=FexQ2jGBB+nDvwGr5ftBoNxUJjzL7pZg@mail.gmail.com>
Subject: Re: [PATCH v7 07/17] contrib/vhost-user-gpu: recover the control
 queue after a stop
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Thu, Dec 10, 2026 at 12:51=E2=80=AFPM Akihiko Odaki
<odaki@rsg.ci.i.u-tokyo.ac.jp> wrote:
>
> On 2026/12/08 23:26, Marc-Andr=C3=A9 Lureau wrote:
> > When the device stops, a command waiting for a frontend reply is left
> > popped from the ring and never completed. On the next start, the wait i=
s
> > still registered, so the control queue stays blocked and
> > set_gpu_protocol_features() trips on assert(g->wait_in =3D=3D 0). The b=
ackend
> > also keeps the previous GPU socket and refuses the one the frontend sen=
ds
> > on start, so the guest loses its display.
> >
> > Complete the pending command when the control queue stops. libvhost-use=
r
> > calls queue_set_started() before the reply to GET_VRING_BASE, so the ri=
ng
> > is still owned by the backend and the used ring is updated before the
> > frontend reads it. The completion is explicit since the queue is alread=
y
> > marked as stopped at this point.
> >
> > The frontend may keep its end of the socket across a queue-only restart=
,
> > and the reply can still arrive later. Keep watching the socket and
> > discard that reply, which would otherwise be taken for the reply to the
> > next command. Remember the expected request and size, and register all
> > waits through vg_wait_start().
>
> This also discards the reply for GET_PROTOCOL_FEATURES and breaks
> feature negotiation triggered after SET_SOCKET in vg_process_msg(). If
> the frontend reuses the socket instead of sending SET_SOCKET again,
> feature negotiation stays incomplete.

Right, I wonder if we should really allow reuse. Given that
docs/interop/vhost-user-gpu.rst is underspecified, let's cope with
this.

>
> >
> > Accept the socket sent on start, and resume the control queue.
> >
> > Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
> > Reported-by: Dmitry R <rdmitry@taktcycles.com>
> > Signed-off-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>
> > ---
> >   contrib/vhost-user-gpu/vhost-user-gpu.c | 99 ++++++++++++++++++++++++=
++-------
> >   contrib/vhost-user-gpu/virgl.c          |  2 +-
> >   contrib/vhost-user-gpu/vugpu.h          |  5 +-
> >   3 files changed, 85 insertions(+), 21 deletions(-)
> >
> > diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-us=
er-gpu/vhost-user-gpu.c
> > index 7772510ea973..e8a2ebbc4e26 100644
> > --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> > +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> > @@ -150,6 +150,62 @@ vg_wait_cancel(VuGpu *g, bool complete)
> >       g_clear_pointer(&g->pending_cmd, free);
> >   }
> >
> > +/*
> > + * The control queue stopped while a reply is still expected. Complete
> > + * the pending command, but keep watching the socket to consume the
> > + * reply: on a queue-only restart the frontend keeps the same socket a=
nd
> > + * the stale reply would otherwise be taken for the next command reply=
.
> > + */
> > +static gboolean
> > +discard_reply_cb(gint fd, GIOCondition condition, gpointer user_data)
> > +{
> > +    VuGpu *g =3D user_data;
> > +    g_autofree gpointer payload =3D g_malloc(MAX(g->wait_size, 1));
> > +
> > +    if (!vg_recv_msg(g, g->wait_req, g->wait_size, payload)) {
> > +        return G_SOURCE_REMOVE;
>
> A failed discard can stall the restarted queue. If the queue restarts
> and receives a kick while the old reply is outstanding, vg_handle_ctrl()
> returns immediately. If reading that reply then fails, this returns
> without calling vg_ctrl_resume(). Already-queued commands can wait for
> another kick. Please resume the queue on the receive-error path too, as
> the ordinary reply callbacks do.
>

ok


> Regards,
> Akihiko Odaki
>
> > +    }
> > +
> > +    vg_wait_cancel(g, false);
> > +    vg_ctrl_resume(g);
> > +
> > +    return G_SOURCE_REMOVE;
> > +}
> > +
> > +static void
> > +vg_wait_abandon(VuGpu *g, bool complete)
> > +{
> > +    if (g->pending_cmd && complete) {
> > +        vg_ctrl_response_nodata(g, g->pending_cmd, VIRTIO_GPU_RESP_ERR=
_UNSPEC);
> > +    }
> > +    g_clear_pointer(&g->pending_cmd, free);
> > +
> > +    if (!g->wait_in) {
> > +        return;
> > +    }
> > +
> > +    g_clear_handle_id(&g->wait_in, g_source_remove);
> > +    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > +                               discard_reply_cb, g);
> > +}
> > +
> > +static bool
> > +vg_wait_start(VuGpu *g, uint32_t req, uint32_t size,
> > +              GUnixFDSourceFunc callback)
> > +{
> > +    assert(g->wait_in =3D=3D 0);
> > +
> > +    if (g->sock_fd < 0) {
> > +        return false;
> > +    }
> > +
> > +    g->wait_req =3D req;
> > +    g->wait_size =3D size;
> > +    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > +                               callback, g);
> > +    return true;
> > +}
> > +
> >   /*
> >    * Close the socket on failure. The ring may be unmapped or owned by =
the
> >    * frontend while the control queue is stopped, only complete the pen=
ding
> > @@ -185,17 +241,9 @@ source_wait_cb(gint fd, GIOCondition condition, gp=
ointer user_data)
> >   }
> >
> >   bool
> > -vg_wait_ok(VuGpu *g)
> > +vg_wait_update_ok(VuGpu *g)
> >   {
> > -    assert(g->wait_in =3D=3D 0);
> > -
> > -    if (g->sock_fd < 0) {
> > -        return false;
> > -    }
> > -
> > -    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               source_wait_cb, g);
> > -    return true;
> > +    return vg_wait_start(g, VHOST_USER_GPU_DMABUF_UPDATE, 0, source_wa=
it_cb);
> >   }
> >
> >   static ssize_t
> > @@ -388,8 +436,9 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_ct=
rl_command *cmd)
> >           return;
> >       }
> >       vg->pending_cmd =3D cmd;
> > -    vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               get_display_info_cb, vg);
> > +    vg_wait_start(vg, VHOST_USER_GPU_GET_DISPLAY_INFO,
> > +                  sizeof(struct virtio_gpu_resp_display_info),
> > +                  get_display_info_cb);
> >       cmd->state =3D VG_CMD_STATE_PENDING;
> >   }
> >
> > @@ -438,8 +487,8 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_comma=
nd *cmd)
> >           return;
> >       }
> >       vg->pending_cmd =3D cmd;
> > -    vg->wait_in =3D g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               get_edid_cb, vg);
> > +    vg_wait_start(vg, VHOST_USER_GPU_GET_EDID,
> > +                  sizeof(struct virtio_gpu_resp_edid), get_edid_cb);
> >       cmd->state =3D VG_CMD_STATE_PENDING;
> >   }
> >
> > @@ -911,7 +960,7 @@ vg_resource_flush(VuGpu *g,
> >                       .height =3D height,
> >                   }
> >               };
> > -            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
> > +            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_update_ok(g)) {
> >                   pixman_region_fini(&region);
> >                   pixman_region_fini(&finalregion);
> >                   cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> > @@ -1174,6 +1223,7 @@ vg_panic(VuDev *dev, const char *msg)
> >   static void
> >   vg_queue_set_started(VuDev *dev, int qidx, bool started)
> >   {
> > +    VuGpu *g =3D container_of(dev, VuGpu, dev.parent);
> >       VuVirtq *vq =3D vu_get_queue(dev, qidx);
> >
> >       g_debug("queue started %d:%d\n", qidx, started);
> > @@ -1181,6 +1231,16 @@ vg_queue_set_started(VuDev *dev, int qidx, bool =
started)
> >       switch (qidx) {
> >       case 0:
> >           vu_set_queue_handler(dev, vq, started ? vg_handle_ctrl : NULL=
);
> > +        if (!started) {
> > +            /*
> > +             * Called before the GET_VRING_BASE reply: the ring is
> > +             * still ours, and the frontend reads the used index once
> > +             * it gets the reply. Complete the pending command now,
> > +             * but keep watching for its reply if the frontend keeps
> > +             * the socket across a queue-only restart.
> > +             */
> > +            vg_wait_abandon(g, true);
> > +        }
> >           break;
> >       case 1:
> >           vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NU=
LL);
> > @@ -1240,9 +1300,8 @@ set_gpu_protocol_features(VuGpu *g)
> >       if (!vg_send_msg(g, &msg, -1)) {
> >           return;
> >       }
> > -    assert(g->wait_in =3D=3D 0);
> > -    g->wait_in =3D g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> > -                               protocol_features_cb, g);
> > +    vg_wait_start(g, VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
> > +                  sizeof(uint64_t), protocol_features_cb);
> >   }
> >
> >   static int
> > @@ -1253,9 +1312,11 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, in=
t *do_reply)
> >       switch (msg->request) {
> >       case VHOST_USER_GPU_SET_SOCKET: {
> >           g_return_val_if_fail(msg->fd_num =3D=3D 1, 1);
> > -        g_return_val_if_fail(g->sock_fd =3D=3D -1, 1);
> > +        /* the frontend sends a new socket on each device start */
> > +        vg_sock_fd_close(g);
> >           g->sock_fd =3D msg->fds[0];
> >           set_gpu_protocol_features(g);
> > +        vg_ctrl_resume(g);
> >           return 1;
> >       }
> >       default:
> > diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/vi=
rgl.c
> > index 919a43cb72f7..a9a07773a30c 100644
> > --- a/contrib/vhost-user-gpu/virgl.c
> > +++ b/contrib/vhost-user-gpu/virgl.c
> > @@ -486,7 +486,7 @@ virgl_cmd_resource_flush(VuGpu *g,
> >               .payload.update.width =3D rf.r.width,
> >               .payload.update.height =3D rf.r.height
> >           };
> > -        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
> > +        if (!vg_send_msg(g, &msg, -1) || !vg_wait_update_ok(g)) {
> >               cmd->error =3D VIRTIO_GPU_RESP_ERR_UNSPEC;
> >               return;
> >           }
> > diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vu=
gpu.h
> > index bfca1e0484ca..e8aae1d12aff 100644
> > --- a/contrib/vhost-user-gpu/vugpu.h
> > +++ b/contrib/vhost-user-gpu/vugpu.h
> > @@ -137,6 +137,9 @@ typedef struct VuGpu {
> >       int drm_rnode_fd;
> >       GSource *renderer_source;
> >       guint wait_in;
> > +    /* reply expected on wait_in */
> > +    uint32_t wait_req;
> > +    uint32_t wait_size;
> >
> >       bool virgl;
> >       bool virgl_inited;
> > @@ -205,7 +208,7 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iov=
ec *iov, uint32_t count);
> >   void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command=
 *cmd);
> >   void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
> >
> > -bool    vg_wait_ok(VuGpu *g);
> > +bool    vg_wait_update_ok(VuGpu *g);
> >
> >   bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> >
> >
>

