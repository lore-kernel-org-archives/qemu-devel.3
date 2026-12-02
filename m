Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26AFF606A33A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=GPlvMC4F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcSz-0001Cd-WB; Wed, 02 Dec 2026 00:01:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcS3-0000Xg-Dm
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:25 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcRw-0002no-Sb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:17 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B25043p067956
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 2 Dec 2026 14:00:04 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=EIaA9W467MmL62Gffvis0I4Ex2VeSIA0Z4THk3HAOV4=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796187604; v=1;
 b=GPlvMC4FlcQFz/hqq/azgId8kMam4++JmQl1KQJktBjfwn0DAACgoEP21Ljjp2nC
 V6D5PHnQPbI/6GxNK8XedlMSa1vkUZaBlbyWoknTxgANFknu2r4LrTbACCrSgaBq
 0LU4YavzIfZk9v/L9D6puNgW3Hb057fpKp+6S/tkjxS6o6YAsyzB5AmPphZGd+tR
 krDZylrli5cmyCTgaZRH3EoXbk4NCBLQ3OqIx7QrpU06prjaLFc+zdPa3QgBSJSo
 5IVQTIkeBMfom4bwFI64bKCAw08TSBXrYvVkjerOF7IFtQ7qE8dL7V4ocuAksXgZ
 qEkh0El7p+N9B4BSDE31jg==
Message-ID: <a1a9e167-e898-479c-af20-9026047d950b@rsg.ci.i.u-tokyo.ac.jp>
Date: Wed, 2 Dec 2026 14:00:04 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: Re: [PATCH v5 05/16] contrib/vhost-user-gpu: report frontend send
 failures to the guest
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
 <20261201-issue-4848-v5-5-b7e477b83881@redhat.com>
Content-Language: en-US
In-Reply-To: <20261201-issue-4848-v5-5-b7e477b83881@redhat.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/01 21:22, Marc-André Lureau wrote:
> vg_send_msg() closes the GPU socket when a write fails, but returns
> nothing, so commands that depend on the frontend complete with
> VIRTIO_GPU_RESP_OK_NODATA even though nothing reached it.
> 
> Worse, GET_DISPLAY_INFO, GET_EDID, RESOURCE_FLUSH and the protocol
> feature negotiation then register a reply source on the closed socket.
> The reply never comes, so wait_in stays set and the control queue is
> blocked for good.
> 
> Return whether the message was sent, complete the command with
> VIRTIO_GPU_RESP_ERR_UNSPEC when it was not, and do not wait for a reply
> in that case. Resource unref and scanout disable are done on the backend
> side regardless, so they still complete successfully.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   contrib/vhost-user-gpu/vhost-user-gpu.c | 50 ++++++++++++++++++++++++++-------
>   contrib/vhost-user-gpu/virgl.c          | 18 ++++++++----
>   contrib/vhost-user-gpu/vugpu.h          |  4 +--
>   3 files changed, 55 insertions(+), 17 deletions(-)
> 
> diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
> index bdaa21721b42..e1778b8e1eb3 100644
> --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> @@ -142,12 +142,18 @@ source_wait_cb(gint fd, GIOCondition condition, gpointer user_data)
>       return G_SOURCE_REMOVE;
>   }
>   
> -void
> +bool
>   vg_wait_ok(VuGpu *g)
>   {
>       assert(g->wait_in == 0);
> +
> +    if (g->sock_fd < 0) {
> +        return false;
> +    }
> +
>       g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
>                                  source_wait_cb, g);
> +    return true;
>   }
>   
>   static ssize_t
> @@ -210,13 +216,16 @@ vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
>       return total;
>   }
>   
> -void
> +bool
>   vg_send_msg(VuGpu *vg, const VhostUserGpuMsg *msg, int fd)
>   {
>       if (vg_sock_fd_write(vg->sock_fd, msg,
>                            VHOST_USER_GPU_HDR_SIZE + msg->size, fd) < 0) {
>           vg_sock_fd_close(vg);
> +        return false;
>       }
> +
> +    return true;
>   }
>   
>   bool
> @@ -330,7 +339,10 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
>   
>       assert(vg->wait_in == 0);
>   
> -    vg_send_msg(vg, &msg, -1);
> +    if (!vg_send_msg(vg, &msg, -1)) {
> +        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +        return;
> +    }
>       vg->pending_cmd = cmd;
>       vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
>                                  get_display_info_cb, vg);
> @@ -379,7 +391,10 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
>   
>       assert(vg->wait_in == 0);
>   
> -    vg_send_msg(vg, &msg, -1);
> +    if (!vg_send_msg(vg, &msg, -1)) {
> +        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +        return;
> +    }
>       vg->pending_cmd = cmd;
>       vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
>                                  get_edid_cb, vg);
> @@ -762,7 +777,9 @@ vg_set_scanout(VuGpu *g,
>           };
>   
>           if (vugbm_buffer_get_dmabuf_fd(buffer, &fd)) {
> -            vg_send_msg(g, &msg, fd);
> +            if (!vg_send_msg(g, &msg, fd)) {
> +                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            }
>               close(fd);
>           }
>       } else {
> @@ -775,7 +792,9 @@ vg_set_scanout(VuGpu *g,
>                   .height = scanout->height
>               }
>           };
> -        vg_send_msg(g, &msg, -1);
> +        if (!vg_send_msg(g, &msg, -1)) {
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +        }
>       }
>   }
>   
> @@ -847,8 +866,12 @@ vg_resource_flush(VuGpu *g,
>                       .height = height,
>                   }
>               };
> -            vg_send_msg(g, &vmsg, -1);
> -            vg_wait_ok(g);
> +            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
> +                pixman_region_fini(&region);
> +                pixman_region_fini(&finalregion);
> +                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +                break;
> +            }
>           } else {
>               size_t bpp =
>                   PIXMAN_FORMAT_BPP(pixman_image_get_format(res->image)) / 8;
> @@ -885,11 +908,16 @@ vg_resource_flush(VuGpu *g,
>                                      0, 0, 0, 0,
>                                      width, height);
>               pixman_image_unref(img);
> -            vg_send_msg(g, msg, -1);
> +            if (!vg_send_msg(g, msg, -1)) {
> +                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            }
>               g_free(msg);
>           }
>           pixman_region_fini(&region);
>           pixman_region_fini(&finalregion);
> +        if (cmd->error) {
> +            break;
> +        }
>       }
>       pixman_region_fini(&flush_region);
>   }
> @@ -1159,7 +1187,9 @@ set_gpu_protocol_features(VuGpu *g)
>           .request = VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
>       };
>   
> -    vg_send_msg(g, &msg, -1);
> +    if (!vg_send_msg(g, &msg, -1)) {
> +        return;
> +    }
>       assert(g->wait_in == 0);
>       g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
>                                  protocol_features_cb, g);
> diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
> index 3242bf13586d..c33b3dbeb8b7 100644
> --- a/contrib/vhost-user-gpu/virgl.c
> +++ b/contrib/vhost-user-gpu/virgl.c
> @@ -120,7 +120,9 @@ virgl_cmd_resource_unref(VuGpu *g,
>                   .size = sizeof(VhostUserGpuDMABUFScanout),
>                   .payload.dmabuf_scanout.scanout_id = i,
>               };
> -            vg_send_msg(g, &msg, -1);
> +            if (!vg_send_msg(g, &msg, -1)) {
> +                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            }

This can report failure after completing the guest operation. If sending 
the display message fails, resource unref sets ERR_UNSPEC and still 
destroys the resource, and scanout disable likewise reports failure and 
clears the binding. This contradicts the patch message, which states 
that resource unref and scanout disable still complete successfully, and 
differs from the 2D path.

Regards,
Akihiko Odaki

>               g->scanout[i].resource_id = 0;
>           }
>       }
> @@ -439,7 +441,9 @@ virgl_cmd_set_scanout(VuGpu *g,
>               msg.size = sizeof(VhostUserGpuDMABUFScanout);
>           }
>   
> -        vg_send_msg(g, &msg, fd);
> +        if (!vg_send_msg(g, &msg, fd)) {
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +        }
>           close(fd);
>       } else {
>           VhostUserGpuMsg msg = {
> @@ -448,7 +452,9 @@ virgl_cmd_set_scanout(VuGpu *g,
>               .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
>           };
>           g_debug("disable scanout");
> -        vg_send_msg(g, &msg, -1);
> +        if (!vg_send_msg(g, &msg, -1)) {
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +        }
>       }
>       g->scanout[ss.scanout_id].resource_id = ss.resource_id;
>   }
> @@ -480,8 +486,10 @@ virgl_cmd_resource_flush(VuGpu *g,
>               .payload.update.width = rf.r.width,
>               .payload.update.height = rf.r.height
>           };
> -        vg_send_msg(g, &msg, -1);
> -        vg_wait_ok(g);
> +        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            return;
> +        }
>       }
>   }
>   
> diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vugpu.h
> index 1c2b0ed4fbe8..bfca1e0484ca 100644
> --- a/contrib/vhost-user-gpu/vugpu.h
> +++ b/contrib/vhost-user-gpu/vugpu.h
> @@ -205,9 +205,9 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iovec *iov, uint32_t count);
>   void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
>   void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
>   
> -void    vg_wait_ok(VuGpu *g);
> +bool    vg_wait_ok(VuGpu *g);
>   
> -void    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> +bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
>   
>   bool    vg_recv_msg(VuGpu *g, uint32_t expect_req, uint32_t expect_size,
>                       gpointer payload);
> 


