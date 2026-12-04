Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EFB606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=HRZ3iCgj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQhF-0006DC-OU; Fri, 04 Dec 2026 05:39:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQhE-0006Cu-1b
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:39:20 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQhB-0002Wb-Vo
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:39:19 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B4AdFuC047165
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 4 Dec 2026 19:39:16 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=cFQCV4r6IQu8TCpjrjAjvhsk61ZKoMEDc+ySdJ9c30g=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796380756; v=1;
 b=HRZ3iCgjy3+n55mcjAz40rNQC0f3FJZqFnHr73SUPfcy+Oj1oZ2EF7R/ZlIdzPGy
 nVHCClNwLGVuFGu3epnbxmS/PL0Y02hTuIyMeHhq2I/lBL/Y1xilQZy50wcJKj71
 o9hqWRCzizpCgwhxO++XFysoBqHAKlZ2ak3gkFT+ysRTykozZHyVdroQCRlOYhUs
 hquBt7Whi5+9JEwROZU3wbWbZkOi4THBOfP39IAeF9DmxA5Z8dLoCcHo/VAxFmA6
 /w+xwfewn9edA1+4LS7VfEJfJmDZsZOF5eSyBtXfVV4JwIZp+A7hMDdxhSG8D6xR
 VjN+EQF6M1g0DswWAgnfAA==
Message-ID: <afca956f-b3e8-4fd7-9451-9012290da577@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 4 Dec 2026 19:39:15 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 11/17] contrib/vhost-user-gpu: validate scanout bounds
 and format
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-11-c08563fa3dba@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261202-issue-4848-v6-11-c08563fa3dba@redhat.com>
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
> The frontend validates the dmabuf scanout bounds and stride, but it can
> only log an invalid message. Validate the scanout in the backend too, so
> the guest command fails with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER
> instead of silently losing the scanout.
> 
> Linux scanouts are only 4*8-bits formats, let's limit support to those.

This is inconsistent with the frontend, which fails open for unknown 
formats. Perhaps we can treat DMA-BUFs as opaque and ignore the format 
instead, as I suggested for patch 10.

There are a few other inconsistencies as well:

- The software renderer accepts an 8x16 rectangle inside a 64x64
   resource and reports success, even though the frontend drops it.
- Virgl checks the 16-pixel minimum, but omits the frontend's 16384
   maximum (including on the backing image).

Sharing the validation logic (similar to virtio_gpu_get_pixman_format()) 
would be a straightforward way to keep everything consistent.

Regards,
Akihiko Odaki

> 
> Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   contrib/vhost-user-gpu/virgl.c | 46 ++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 46 insertions(+)
> 
> diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
> index 45ba60c489a6..f621a0ec0ef1 100644
> --- a/contrib/vhost-user-gpu/virgl.c
> +++ b/contrib/vhost-user-gpu/virgl.c
> @@ -377,6 +377,28 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
>       return 0;
>   }
>   
> +static bool
> +virgl_scanout_bounds_valid(const struct virtio_gpu_set_scanout *ss,
> +                           const struct virgl_renderer_resource_info *info)
> +{
> +    return ss->r.width >= 16 && ss->r.height >= 16 &&
> +           (uint64_t)ss->r.x + ss->r.width <= info->width &&
> +           (uint64_t)ss->r.y + ss->r.height <= info->height;
> +}
> +
> +static bool
> +drm_format_is_4bpp(int drm_fourcc)
> +{
> +    switch (drm_fourcc) {
> +    case GBM_FORMAT_ARGB8888:
> +    case GBM_FORMAT_ABGR8888:
> +    case GBM_FORMAT_XRGB8888:
> +    case GBM_FORMAT_XBGR8888:
> +        return true;
> +    }
> +    return false;
> +}
> +
>   static void
>   virgl_cmd_set_scanout(VuGpu *g,
>                         struct virtio_gpu_ctrl_command *cmd)
> @@ -407,6 +429,29 @@ virgl_cmd_set_scanout(VuGpu *g,
>               return;
>           }
>   
> +        if (!virgl_scanout_bounds_valid(&ss, &info)) {
> +            g_critical("%s: illegal scanout %d bounds for resource %d,"
> +                       " rect (%d,%d)+%d,%d vs %d %d\n",
> +                       __func__, ss.scanout_id, ss.resource_id,
> +                       ss.r.x, ss.r.y, ss.r.width, ss.r.height,
> +                       info.width, info.height);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> +            return;
> +        }
> +        if (!drm_format_is_4bpp(info.drm_fourcc)) {
> +            g_critical("%s: unsupported DRM format %.4s",
> +                       __func__, (const char *)&info.drm_fourcc);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> +            return;
> +        }
> +        if (info.stride <= 0 ||
> +            (uint64_t)info.stride < (uint64_t)info.width * 4) {
> +            g_critical("%s: illegal stride %d for %u wide scanout\n",
> +                       __func__, info.stride, info.width);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> +            return;
> +        }
> +
>           int fd = -1;
>           if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
>               g_critical("%s: failed to get fd for texture\n", __func__);
> @@ -414,6 +459,7 @@ virgl_cmd_set_scanout(VuGpu *g,
>               return;
>           }
>           assert(fd >= 0);
> +
>           VhostUserGpuMsg msg = {
>               .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
>               .payload.dmabuf_scanout.x =  ss.r.x,
> 


