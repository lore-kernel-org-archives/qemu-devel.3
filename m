Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F32606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=eZI21usX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbZrd-0005V3-QR; Thu, 10 Dec 2026 03:50:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbZrY-0005Us-Q3
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:50:53 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbZrV-0007yp-6k
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:50:52 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BA8ofx6095252
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Thu, 10 Dec 2026 17:50:41 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=RbrqY5Pn45VBqS4KS3FXKKZbnkHqG2H5Eo92UngyXp8=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796892641; v=1;
 b=eZI21usX+h9BNRSEC89EYsYs8oyOiOfdZyQORXMQ1U/v4n3+RdF4py/uygSiWLiL
 CZz7Cnm5NY2D92my7aiyLpUxo5w5tE4nOQXKHsVXrNj49wr233hRE8gizd9rEtCf
 Mab28Di3mY845eNSbOz6J/A413KOdKMMacXbXU5P52EztFe3mQaYzoHHNaRbDZoR
 4m9XqixljgI1mOn9R3D9fY3OcuNlwogZVG3kyn47zo5srjDf4XsCuzlg/8QlngF9
 hodXAQ+8sjFZiWy7RiYOQDfuLQAnUamV4JIpUZFos05y5ehhO9MU6s+twVXNXIRP
 7R4jifw5uYCW9YRBB+FkFA==
Message-ID: <fd0b3bb7-e08b-4237-a3eb-c139ad857868@rsg.ci.i.u-tokyo.ac.jp>
Date: Thu, 10 Dec 2026 17:50:40 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: Re: [PATCH v7 07/17] contrib/vhost-user-gpu: recover the control
 queue after a stop
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
 <20261208-issue-4848-v7-7-9b49b13a721b@redhat.com>
Content-Language: en-US
In-Reply-To: <20261208-issue-4848-v7-7-9b49b13a721b@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=49.212.243.89;
 envelope-from=odaki@rsg.ci.i.u-tokyo.ac.jp; helo=www3579.sakura.ne.jp
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/08 23:26, Marc-André Lureau wrote:
> When the device stops, a command waiting for a frontend reply is left
> popped from the ring and never completed. On the next start, the wait is
> still registered, so the control queue stays blocked and
> set_gpu_protocol_features() trips on assert(g->wait_in == 0). The backend
> also keeps the previous GPU socket and refuses the one the frontend sends
> on start, so the guest loses its display.
> 
> Complete the pending command when the control queue stops. libvhost-user
> calls queue_set_started() before the reply to GET_VRING_BASE, so the ring
> is still owned by the backend and the used ring is updated before the
> frontend reads it. The completion is explicit since the queue is already
> marked as stopped at this point.
> 
> The frontend may keep its end of the socket across a queue-only restart,
> and the reply can still arrive later. Keep watching the socket and
> discard that reply, which would otherwise be taken for the reply to the
> next command. Remember the expected request and size, and register all
> waits through vg_wait_start().

This also discards the reply for GET_PROTOCOL_FEATURES and breaks 
feature negotiation triggered after SET_SOCKET in vg_process_msg(). If 
the frontend reuses the socket instead of sending SET_SOCKET again, 
feature negotiation stays incomplete.

> 
> Accept the socket sent on start, and resume the control queue.
> 
> Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
> Reported-by: Dmitry R <rdmitry@taktcycles.com>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   contrib/vhost-user-gpu/vhost-user-gpu.c | 99 ++++++++++++++++++++++++++-------
>   contrib/vhost-user-gpu/virgl.c          |  2 +-
>   contrib/vhost-user-gpu/vugpu.h          |  5 +-
>   3 files changed, 85 insertions(+), 21 deletions(-)
> 
> diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
> index 7772510ea973..e8a2ebbc4e26 100644
> --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> @@ -150,6 +150,62 @@ vg_wait_cancel(VuGpu *g, bool complete)
>       g_clear_pointer(&g->pending_cmd, free);
>   }
>   
> +/*
> + * The control queue stopped while a reply is still expected. Complete
> + * the pending command, but keep watching the socket to consume the
> + * reply: on a queue-only restart the frontend keeps the same socket and
> + * the stale reply would otherwise be taken for the next command reply.
> + */
> +static gboolean
> +discard_reply_cb(gint fd, GIOCondition condition, gpointer user_data)
> +{
> +    VuGpu *g = user_data;
> +    g_autofree gpointer payload = g_malloc(MAX(g->wait_size, 1));
> +
> +    if (!vg_recv_msg(g, g->wait_req, g->wait_size, payload)) {
> +        return G_SOURCE_REMOVE;

A failed discard can stall the restarted queue. If the queue restarts 
and receives a kick while the old reply is outstanding, vg_handle_ctrl() 
returns immediately. If reading that reply then fails, this returns 
without calling vg_ctrl_resume(). Already-queued commands can wait for 
another kick. Please resume the queue on the receive-error path too, as 
the ordinary reply callbacks do.

Regards,
Akihiko Odaki

> +    }
> +
> +    vg_wait_cancel(g, false);
> +    vg_ctrl_resume(g);
> +
> +    return G_SOURCE_REMOVE;
> +}
> +
> +static void
> +vg_wait_abandon(VuGpu *g, bool complete)
> +{
> +    if (g->pending_cmd && complete) {
> +        vg_ctrl_response_nodata(g, g->pending_cmd, VIRTIO_GPU_RESP_ERR_UNSPEC);
> +    }
> +    g_clear_pointer(&g->pending_cmd, free);
> +
> +    if (!g->wait_in) {
> +        return;
> +    }
> +
> +    g_clear_handle_id(&g->wait_in, g_source_remove);
> +    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> +                               discard_reply_cb, g);
> +}
> +
> +static bool
> +vg_wait_start(VuGpu *g, uint32_t req, uint32_t size,
> +              GUnixFDSourceFunc callback)
> +{
> +    assert(g->wait_in == 0);
> +
> +    if (g->sock_fd < 0) {
> +        return false;
> +    }
> +
> +    g->wait_req = req;
> +    g->wait_size = size;
> +    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> +                               callback, g);
> +    return true;
> +}
> +
>   /*
>    * Close the socket on failure. The ring may be unmapped or owned by the
>    * frontend while the control queue is stopped, only complete the pending
> @@ -185,17 +241,9 @@ source_wait_cb(gint fd, GIOCondition condition, gpointer user_data)
>   }
>   
>   bool
> -vg_wait_ok(VuGpu *g)
> +vg_wait_update_ok(VuGpu *g)
>   {
> -    assert(g->wait_in == 0);
> -
> -    if (g->sock_fd < 0) {
> -        return false;
> -    }
> -
> -    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> -                               source_wait_cb, g);
> -    return true;
> +    return vg_wait_start(g, VHOST_USER_GPU_DMABUF_UPDATE, 0, source_wait_cb);
>   }
>   
>   static ssize_t
> @@ -388,8 +436,9 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
>           return;
>       }
>       vg->pending_cmd = cmd;
> -    vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> -                               get_display_info_cb, vg);
> +    vg_wait_start(vg, VHOST_USER_GPU_GET_DISPLAY_INFO,
> +                  sizeof(struct virtio_gpu_resp_display_info),
> +                  get_display_info_cb);
>       cmd->state = VG_CMD_STATE_PENDING;
>   }
>   
> @@ -438,8 +487,8 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
>           return;
>       }
>       vg->pending_cmd = cmd;
> -    vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
> -                               get_edid_cb, vg);
> +    vg_wait_start(vg, VHOST_USER_GPU_GET_EDID,
> +                  sizeof(struct virtio_gpu_resp_edid), get_edid_cb);
>       cmd->state = VG_CMD_STATE_PENDING;
>   }
>   
> @@ -911,7 +960,7 @@ vg_resource_flush(VuGpu *g,
>                       .height = height,
>                   }
>               };
> -            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
> +            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_update_ok(g)) {
>                   pixman_region_fini(&region);
>                   pixman_region_fini(&finalregion);
>                   cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> @@ -1174,6 +1223,7 @@ vg_panic(VuDev *dev, const char *msg)
>   static void
>   vg_queue_set_started(VuDev *dev, int qidx, bool started)
>   {
> +    VuGpu *g = container_of(dev, VuGpu, dev.parent);
>       VuVirtq *vq = vu_get_queue(dev, qidx);
>   
>       g_debug("queue started %d:%d\n", qidx, started);
> @@ -1181,6 +1231,16 @@ vg_queue_set_started(VuDev *dev, int qidx, bool started)
>       switch (qidx) {
>       case 0:
>           vu_set_queue_handler(dev, vq, started ? vg_handle_ctrl : NULL);
> +        if (!started) {
> +            /*
> +             * Called before the GET_VRING_BASE reply: the ring is
> +             * still ours, and the frontend reads the used index once
> +             * it gets the reply. Complete the pending command now,
> +             * but keep watching for its reply if the frontend keeps
> +             * the socket across a queue-only restart.
> +             */
> +            vg_wait_abandon(g, true);
> +        }
>           break;
>       case 1:
>           vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NULL);
> @@ -1240,9 +1300,8 @@ set_gpu_protocol_features(VuGpu *g)
>       if (!vg_send_msg(g, &msg, -1)) {
>           return;
>       }
> -    assert(g->wait_in == 0);
> -    g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
> -                               protocol_features_cb, g);
> +    vg_wait_start(g, VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
> +                  sizeof(uint64_t), protocol_features_cb);
>   }
>   
>   static int
> @@ -1253,9 +1312,11 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, int *do_reply)
>       switch (msg->request) {
>       case VHOST_USER_GPU_SET_SOCKET: {
>           g_return_val_if_fail(msg->fd_num == 1, 1);
> -        g_return_val_if_fail(g->sock_fd == -1, 1);
> +        /* the frontend sends a new socket on each device start */
> +        vg_sock_fd_close(g);
>           g->sock_fd = msg->fds[0];
>           set_gpu_protocol_features(g);
> +        vg_ctrl_resume(g);
>           return 1;
>       }
>       default:
> diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
> index 919a43cb72f7..a9a07773a30c 100644
> --- a/contrib/vhost-user-gpu/virgl.c
> +++ b/contrib/vhost-user-gpu/virgl.c
> @@ -486,7 +486,7 @@ virgl_cmd_resource_flush(VuGpu *g,
>               .payload.update.width = rf.r.width,
>               .payload.update.height = rf.r.height
>           };
> -        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
> +        if (!vg_send_msg(g, &msg, -1) || !vg_wait_update_ok(g)) {
>               cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
>               return;
>           }
> diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vugpu.h
> index bfca1e0484ca..e8aae1d12aff 100644
> --- a/contrib/vhost-user-gpu/vugpu.h
> +++ b/contrib/vhost-user-gpu/vugpu.h
> @@ -137,6 +137,9 @@ typedef struct VuGpu {
>       int drm_rnode_fd;
>       GSource *renderer_source;
>       guint wait_in;
> +    /* reply expected on wait_in */
> +    uint32_t wait_req;
> +    uint32_t wait_size;
>   
>       bool virgl;
>       bool virgl_inited;
> @@ -205,7 +208,7 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iovec *iov, uint32_t count);
>   void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
>   void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
>   
> -bool    vg_wait_ok(VuGpu *g);
> +bool    vg_wait_update_ok(VuGpu *g);
>   
>   bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
>   
> 


