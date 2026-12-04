Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA78606A333
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=AsrbiQqy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQfo-0005pZ-OZ; Fri, 04 Dec 2026 05:37:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQfi-0005p0-4O
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:37:48 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQff-0001QP-28
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:37:45 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B4AbetJ046164
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 4 Dec 2026 19:37:40 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=KSPzO9eIdrFgeh3/q5jQu8ZHOxyrqC3C3gKSC/MKY+M=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796380660; v=1;
 b=AsrbiQqy/8YomAHL2YvAr8T97xmQHQOz3Oarsf5/mm+JBnMak5NaTGxCjn5fGw4C
 FkkWNeAyesiyCxFnHHBhx/OyAxmGwnUk0jQpZlnLYIZc+E6NNdei6D6ZvFEa9UZI
 gAnL4BPzmqrUU7Sn3YizdKEkeQls7TvnK0r8nddTeeU2Rv0sVkvmQlR00OidutCm
 S1M0XPcc+mWMIIwgcS4OdveShI4Hno7rmWGbbizsHrHshv9v/SfwJUzvMQKp0vQK
 JCjNGYJecwL5zVNoo2CIStnen8zjfDF7G4zwsSxMW854ZxhgZVxcvUoW1f9D38b6
 KhRGUA/cuhz16XYcZLpkVw==
Message-ID: <7ad9e956-7528-4d01-b1ee-8d4f405baad0@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 4 Dec 2026 19:37:40 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 10/17] hw/display/vhost-user-gpu: check the scanout size
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-10-c08563fa3dba@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261202-issue-4848-v6-10-c08563fa3dba@redhat.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/02 21:49, Marc-André Lureau wrote:
> Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
> bound the size to 16384, which keeps a surface within reasonable memory
> limits. For a dmabuf scanout, also check that the rectangle fits in the
> buffer and that the stride covers a row (width * bpp).
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   hw/display/vhost-user-gpu.c | 37 +++++++++++++++++++++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> index 40523e161a0b..b9296503ae2f 100644
> --- a/hw/display/vhost-user-gpu.c
> +++ b/hw/display/vhost-user-gpu.c
> @@ -12,6 +12,7 @@
>   
>   #include "qemu/osdep.h"
>   #include "qemu/error-report.h"
> +#include "qemu/log.h"
>   #include "qemu/sockets.h"
>   #include "hw/core/qdev-properties.h"
>   #include "hw/virtio/virtio-gpu.h"
> @@ -114,6 +115,9 @@ static VhostUserGpuMsg m __attribute__ ((unused));
>   
>   #define VHOST_USER_GPU_MSG_FLAG_REPLY 0x4
>   
> +/* bound the console surface allocated for a scanout */
> +#define VHOST_USER_GPU_MAX_DIM 16384
> +
>   #define VHOST_USER_GPU_PROTOCOL_F_EDID 0
>   #define VHOST_USER_GPU_PROTOCOL_F_DMABUF2 1
>   
> @@ -192,6 +196,14 @@ vhost_user_gpu_unblock(VhostUserGPU *g)
>       vhost_user_gpu_send_msg(g, &msg);
>   }
>   
> +static bool
> +vhost_user_gpu_scanout_size_valid(uint32_t width, uint32_t height)
> +{
> +    return width >= 16 && height >= 16 &&
> +           width <= VHOST_USER_GPU_MAX_DIM &&
> +           height <= VHOST_USER_GPU_MAX_DIM;
> +}
> +
>   static void
>   vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>   {
> @@ -264,6 +276,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>   
>           if (m->width == 0) {
>               qemu_console_set_surface(con, NULL);
> +        } else if (!vhost_user_gpu_scanout_size_valid(m->width, m->height)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
> +                          m->scanout_id, m->width, m->height);
>           } else {
>               s->ds = qemu_create_displaysurface(m->width, m->height);
>               /* replace surface on next update */
> @@ -278,6 +294,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>           uint32_t offset = 0;
>           uint32_t stride = m->fd_stride;
>           uint64_t modifier = DRM_FORMAT_MOD_INVALID;
> +        pixman_format_code_t pformat =
> +            qemu_drm_format_to_pixman(m->fd_drm_fourcc);
> +        uint32_t bpp = pformat ?
> +            DIV_ROUND_UP(PIXMAN_FORMAT_BPP(pformat), 8) : 0;
>           QemuDmaBuf *dmabuf;
>   
>           if (m->scanout_id >= g->parent_obj.conf.max_outputs) {
> @@ -288,6 +308,23 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>               break;
>           }
>   
> +        if (fd != -1 &&
> +            (!vhost_user_gpu_scanout_size_valid(m->width, m->height) ||
> +             m->fd_width > VHOST_USER_GPU_MAX_DIM ||
> +             m->fd_height > VHOST_USER_GPU_MAX_DIM ||
> +             (bpp && (uint64_t)m->fd_stride < (uint64_t)m->fd_width * bpp) ||

This check has inconsistent behavior for unknown modifiers and fourccs.

On one hand, a modifier may indicate that the image is compressed, but 
this check ignores it and can reject a valid image, leading to 
fail-closed behavior.

On the other hand, for an unknown fourcc, this check is skipped, leading 
to fail-open behavior.

Perhaps we can simply treat the DMA-BUF as opaque and drop this check.

Regards,
Akihiko Odaki

> +             m->fd_stride > INT_MAX ||
> +             (uint64_t)m->x + m->width > m->fd_width ||
> +             (uint64_t)m->y + m->height > m->fd_height)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "vhost-user-gpu: invalid dmabuf scanout %u:"
> +                          " %ux%u+%u+%u, stride %u for %ux%u buffer\n",
> +                          m->scanout_id, m->width, m->height, m->x, m->y,
> +                          m->fd_stride, m->fd_width, m->fd_height);
> +            close(fd);
> +            break;
> +        }
> +
>           g->parent_obj.enable = 1;
>           con = g->parent_obj.scanout[m->scanout_id].con;
>           dmabuf = g->dmabuf[m->scanout_id];
> 


