Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0506606A684
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=wObE7LqD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcSO-0000i2-JP; Wed, 02 Dec 2026 00:00:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcS7-0000YV-CX
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:30 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcS2-0002ow-Mm
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:21 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B25043s067956
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 2 Dec 2026 14:00:15 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=EVZao6H1njq7PuDKjb7F93xwSiXWQ+I3JKNpK9xwKCE=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796187615; v=1;
 b=wObE7LqDZPmIidceDobixxBjeMI8ZDPH+2xlXIW734AQfUjwBep8Ph6xmAPMZ5dG
 1vU1l06EU34SxDM9eQY7LmLBoRm1AyWz/WX5Tw8bnprVgVbNfY7LonSRpQx0/COJ
 nNZBidyWjwoN19fEcOYBqh6hUGzz+8C0mx4GV0JPd802fP5qiWWrd5F4B2Rh8Nh0
 H2vc2OcWhwliKAZlEH/snKiRHQarQ4l59+ZUXshxAi+fDRosqCwOkOg3e+S8V6S5
 UUnb1t9LzG97gKSfqnDiqhDlVyZRgZl4l81sPeuGTMOzdWMTWenajO618YUbxkQk
 dDqwWD3r97HW62uNa1848Q==
Message-ID: <f774d370-7fd5-4bab-b2d1-e04871fa3b00@rsg.ci.i.u-tokyo.ac.jp>
Date: Wed, 2 Dec 2026 14:00:15 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 11/16] hw/display/vhost-user-gpu: check the scanout size
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
 <20261201-issue-4848-v5-11-b7e477b83881@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261201-issue-4848-v5-11-b7e477b83881@redhat.com>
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
> Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
> bound the size to 16384, which keeps a surface within reasonable memory
> limits. For a dmabuf scanout, also check that the rectangle fits in the
> buffer and that the stride spans the buffer width and fits in an int.
> 
> Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   hw/display/vhost-user-gpu.c | 33 +++++++++++++++++++++++++++++++++
>   1 file changed, 33 insertions(+)
> 
> diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> index 40523e161a0b..90f9efd9e83b 100644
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
> @@ -288,6 +304,23 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>               break;
>           }
>   
> +        if (fd != -1 &&
> +            (!vhost_user_gpu_scanout_size_valid(m->width, m->height) ||
> +             m->fd_width > VHOST_USER_GPU_MAX_DIM ||
> +             m->fd_height > VHOST_USER_GPU_MAX_DIM ||
> +             m->fd_stride < m->fd_width ||

Stride is in bytes and width is in pixels.

> +             m->fd_stride > INT_MAX ||
> +             (uint64_t)m->x + m->width > m->fd_width ||
> +             (uint64_t)m->y + m->height > m->fd_height)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "vhost-user-gpu: invalid dmabuf scanout %u:"
> +                          " %ux%u+%u+%u, stride %u for %ux%u buffer\n",
> +                          m->scanout_id, m->width, m->height, m->x, m->y,
> +                          m->fd_stride, m->fd_width, m->fd_height);
> +            close(fd);

The corresponding check may also be placed in the backend since it can 
report the error to the guest whereas the frontend cannot.

Regards,
Akihiko Odaki

> +            break;
> +        }
> +
>           g->parent_obj.enable = 1;
>           con = g->parent_obj.scanout[m->scanout_id].con;
>           dmabuf = g->dmabuf[m->scanout_id];
> 


