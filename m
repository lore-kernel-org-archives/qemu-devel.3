Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F10606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=TJUZLxYh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbZtk-00065h-HY; Thu, 10 Dec 2026 03:53:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbZti-00065S-LF
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:53:06 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xbZtg-0005Xt-HB
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:53:06 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BA8qs39096935
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Thu, 10 Dec 2026 17:52:54 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=ni7lK6kNCBM6LBJ1tL6gRspzA1OySIAc+KauXlXtqtM=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796892774; v=1;
 b=TJUZLxYhzuJTJeKjtNFGBlSpxzUVipgLc9n41O7/0z7mr+dVOJVIA9mwRNiYnjtB
 4Fm0y0bTV0Sg9o2asekGntOwXdAdAO0gZD+251MzyRcTMjYeCFVKDJ6nMlz+Sanq
 JsPb28vxKsRSBarEFxeeDlmvkUIxaBkP/IZwsW7uAwoASU7wNSj75Pt3wKhZI7dY
 25P8ZjhkQz6MHzZro/Hqe1wRNwKs7hx2sIMOQ1FSdUc2TEnYPrhePnGVlnYm2UPj
 7eJhzwMPo/3w8zog+SrqOL4EUMQv9E3S6QTOisBf6wST9aHANMMsPhGXPgxApZqr
 PDq81RM7hpDQp+JWMY7Ybg==
Message-ID: <4637573b-9e38-4e14-9d2e-4562926d3f0f@rsg.ci.i.u-tokyo.ac.jp>
Date: Thu, 10 Dec 2026 17:52:53 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 10/17] hw/display/vhost-user-gpu: check the scanout size
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
References: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
 <20261208-issue-4848-v7-10-9b49b13a721b@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261208-issue-4848-v7-10-9b49b13a721b@redhat.com>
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

On 2026/12/08 23:26, Marc-André Lureau wrote:
> Apply the same 16x16 minimum of virtio_gpu_check_scanout_bounds(), and
> bound the size to 16384, which keeps a surface within reasonable memory
> limits. For a dmabuf scanout, also check that the rectangle fits in the
> buffer, and that the stride fits in an int for the GL and dbus consumers.
> 
> The buffer content stays opaque: with a compression modifier the stride
> may be smaller than width * bpp, and for an unknown fourcc it cannot be
> derived, so checking it would reject valid buffers or be skipped.
> 
> Put the checks in a shared header, so the vhost-user backend can apply
> the same bounds.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   MAINTAINERS                            |  1 +
>   hw/display/vhost-user-gpu.c            | 20 +++++++++++++++++++
>   include/hw/virtio/virtio-gpu-scanout.h | 35 ++++++++++++++++++++++++++++++++++
>   3 files changed, 56 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc438988..90a9350b69bc 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3002,6 +3002,7 @@ S: Odd Fixes
>   F: hw/display/virtio-gpu*
>   F: hw/display/virtio-vga.*
>   F: include/hw/virtio/virtio-gpu.h
> +F: include/hw/virtio/virtio-gpu-scanout.h
>   F: docs/system/devices/virtio/virtio-gpu.rst
>   F: tests/functional/aarch64/test_virt_gpu.py
>   F: tests/functional/x86_64/test_virtio_gpu.py
> diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> index 40523e161a0b..6abcfe897cbf 100644
> --- a/hw/display/vhost-user-gpu.c
> +++ b/hw/display/vhost-user-gpu.c
> @@ -12,9 +12,11 @@
>   
>   #include "qemu/osdep.h"
>   #include "qemu/error-report.h"
> +#include "qemu/log.h"
>   #include "qemu/sockets.h"
>   #include "hw/core/qdev-properties.h"
>   #include "hw/virtio/virtio-gpu.h"
> +#include "hw/virtio/virtio-gpu-scanout.h"
>   #include "chardev/char-fe.h"
>   #include "qapi/error.h"
>   #include "migration/blocker.h"
> @@ -264,6 +266,10 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>   
>           if (m->width == 0) {
>               qemu_console_set_surface(con, NULL);
> +        } else if (!virtio_gpu_scanout_size_valid(m->width, m->height)) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "vhost-user-gpu: invalid scanout %u size: %ux%u\n",
> +                          m->scanout_id, m->width, m->height);
>           } else {
>               s->ds = qemu_create_displaysurface(m->width, m->height);
>               /* replace surface on next update */
> @@ -288,6 +294,20 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>               break;
>           }
>   
> +        if (fd != -1 &&
> +            (!virtio_gpu_scanout_bounds_valid(m->x, m->y,
> +                                              m->width, m->height,
> +                                              m->fd_width, m->fd_height) ||
> +             m->fd_stride > INT_MAX)) {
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
> diff --git a/include/hw/virtio/virtio-gpu-scanout.h b/include/hw/virtio/virtio-gpu-scanout.h
> new file mode 100644
> index 000000000000..b2c9c768d532
> --- /dev/null
> +++ b/include/hw/virtio/virtio-gpu-scanout.h
> @@ -0,0 +1,35 @@
> +/*
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * Copyright Red Hat, Inc. 2026
> + */
> +
> +#ifndef HW_VIRTIO_GPU_SCANOUT_H
> +#define HW_VIRTIO_GPU_SCANOUT_H
> +
> +/* bound the surface allocated for a scanout */
> +#define VIRTIO_GPU_SCANOUT_MIN_DIM 16
> +#define VIRTIO_GPU_SCANOUT_MAX_DIM 16384
> +
> +static inline bool
> +virtio_gpu_scanout_size_valid(uint32_t width, uint32_t height)
> +{
> +    return width >= VIRTIO_GPU_SCANOUT_MIN_DIM &&
> +           height >= VIRTIO_GPU_SCANOUT_MIN_DIM &&
> +           width <= VIRTIO_GPU_SCANOUT_MAX_DIM &&
> +           height <= VIRTIO_GPU_SCANOUT_MAX_DIM;
> +}
> +
> +static inline bool
> +virtio_gpu_scanout_bounds_valid(uint32_t x, uint32_t y,
> +                                uint32_t width, uint32_t height,
> +                                uint32_t buffer_width,
> +                                uint32_t buffer_height)
> +{
> +    return virtio_gpu_scanout_size_valid(width, height) &&
> +           virtio_gpu_scanout_size_valid(buffer_width, buffer_height) &&

I think it's better to avoid imposing bounds on the buffer dimensions 
here. We need bounds on the surface dimensions because surface 
allocation is assumed to be infallible, whereas buffer allocation can 
fail. If we need to impose any bounds on the buffer dimensions, we 
should do so at allocation time, which precedes scanout.

Regards,
Akihiko Odaki

> +           (uint64_t)x + width <= buffer_width &&
> +           (uint64_t)y + height <= buffer_height;
> +}
> +
> +#endif
> 


