Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7A4606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=Cgadcdcr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQiQ-0006jG-S0; Fri, 04 Dec 2026 05:40:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQiP-0006j7-JO
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:40:33 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQiN-0008Ux-6N
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:40:33 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B4AeSEs047781
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 4 Dec 2026 19:40:28 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=66lnfuH7tChbf+j9+vaeERTYT0+djDUcozLnQEj+f00=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796380828; v=1;
 b=CgadcdcrM8NDJwL7pHVG4gqbEm7uFkyWDnc6jWSOJkPGCAu7KlD7eYnwRv37iwvJ
 6RwYbok5VqeywmCDPJWyS/AslUdAoZScN/BQMeD+ETVbZCp1ZxHqpLpyZMgTQjZv
 hmoMixPhrN8EwEo2vuZyKlUBz68s0fvQP4yb5RJzwEhQ7x7av8Kz7YCK7r9jlinA
 /fNLN11AXcNnCmj0no6TxIeVenA3VXgnCM9amSYjUWDKnJt3pUeG+j24di9U0rKr
 TDnEBJVoptAfJYyE3erIt+w4RVSEbrNT+jKBCWNNrmcQUcpF7gHVBRnVgjsrw/rw
 KhsRHPCBOOb4GrF2GvtxTg==
Message-ID: <ddd67c31-96c9-4cb0-8fd9-db9ad0db07c5@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 4 Dec 2026 19:40:28 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 17/17] contrib/vhost-user-gpu: use the stride of the
 exported dmabuf
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-17-c08563fa3dba@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261202-issue-4848-v6-17-c08563fa3dba@redhat.com>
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
> virgl_renderer_get_fd_for_texture2() returns the stride and offset that
> eglExportDMABUFImageMESA() gave the exported dmabuf. Use that stride.
> Reject a scanout with a non-zero offset, as the scanout message has no
> field to carry it.
> 
> This fixes dmabuf import/shared with Intel driver when the resolution
> stride is not 256-byte aligned.
> 
> Reject multi-planar textures for now. Left for later (after 11.2
> release): add new message / field for offset and multi-planes.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   contrib/vhost-user-gpu/virgl.c | 69 +++++++++++++++++++++++++++++++++++-------
>   1 file changed, 58 insertions(+), 11 deletions(-)
> 
> diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
> index f621a0ec0ef1..0aaff3ff70a5 100644
> --- a/contrib/vhost-user-gpu/virgl.c
> +++ b/contrib/vhost-user-gpu/virgl.c
> @@ -18,6 +18,23 @@
>   
>   #include <epoxy/gl.h>
>   
> +/*
> + * VIRGL_CHECK_VERSION available since libvirglrenderer 1.0.1 and was fixed
> + * in 1.1.0. Undefine bugged version of the macro and provide our own.
> + */
> +#if defined(VIRGL_CHECK_VERSION) && \
> +    VIRGL_VERSION_MAJOR == 1 && VIRGL_VERSION_MINOR < 1
> +#undef VIRGL_CHECK_VERSION
> +#endif
> +
> +#ifndef VIRGL_CHECK_VERSION
> +#define VIRGL_CHECK_VERSION(major, minor, micro) \
> +    (VIRGL_VERSION_MAJOR > (major) || \
> +     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR > (minor)) || \
> +     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR == (minor) && \
> +      VIRGL_VERSION_MICRO >= (micro)))
> +#endif
> +
>   void
>   vg_virgl_update_cursor_data(VuGpu *g, uint32_t resource_id,
>                               gpointer data)
> @@ -349,7 +366,8 @@ virgl_resource_detach_backing(VuGpu *g,
>   static int
>   virgl_get_resource_info_modifiers(uint32_t resource_id,
>                                     struct virgl_renderer_resource_info *info,
> -                                  uint64_t *modifiers)
> +                                  uint64_t *modifiers,
> +                                  int *planes)
>   {
>       int ret;
>   #ifdef VIRGL_RENDERER_RESOURCE_INFO_EXT_VERSION
> @@ -361,6 +379,7 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
>   
>       *info = info_ext.base;
>       *modifiers = info_ext.modifiers;
> +    *planes = info_ext.planes;
>   #else
>       ret = virgl_renderer_resource_get_info(resource_id, info);
>       if (ret) {
> @@ -372,6 +391,7 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
>        * getting the modifiers was not possible.
>        */
>       *modifiers = 0;
> +    *planes = 1;
>   #endif
>   
>       return 0;
> @@ -420,8 +440,9 @@ virgl_cmd_set_scanout(VuGpu *g,
>   
>       if (ss.resource_id && ss.r.width && ss.r.height) {
>           uint64_t modifiers = 0;
> +        int planes = 1;
>           ret = virgl_get_resource_info_modifiers(ss.resource_id, &info,
> -                                                &modifiers);
> +                                                &modifiers, &planes);
>           if (ret) {
>               g_critical("%s: illegal resource specified %d\n",
>                          __func__, ss.resource_id);
> @@ -429,6 +450,12 @@ virgl_cmd_set_scanout(VuGpu *g,
>               return;
>           }
>   
> +        if (planes > 1) {
> +            g_critical("%s: multi-planar resource %d is not supported\n",
> +                       __func__, ss.resource_id);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> +            return;
> +        }
>           if (!virgl_scanout_bounds_valid(&ss, &info)) {
>               g_critical("%s: illegal scanout %d bounds for resource %d,"
>                          " rect (%d,%d)+%d,%d vs %d %d\n",
> @@ -444,21 +471,41 @@ virgl_cmd_set_scanout(VuGpu *g,
>               cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
>               return;
>           }
> -        if (info.stride <= 0 ||
> -            (uint64_t)info.stride < (uint64_t)info.width * 4) {
> +
> +        int fd = -1;
> +        int stride = info.stride;
> +        int offset = 0;
> +        bool exported = false;
> +
> +#if VIRGL_CHECK_VERSION(0, 7, 0)
> +        exported = virgl_renderer_get_fd_for_texture2(info.tex_id, &fd,
> +                                                      &stride, &offset) == 0;
> +#endif
> +        if (!exported) {
> +            stride = info.stride;
> +            offset = 0;
> +            if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
> +                g_critical("%s: failed to get fd for texture\n", __func__);
> +                cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
> +                return;
> +            }
> +        }
> +        assert(fd >= 0);
> +
> +        if (stride <= 0 || (uint64_t)stride < (uint64_t)info.width * 4) {
>               g_critical("%s: illegal stride %d for %u wide scanout\n",
> -                       __func__, info.stride, info.width);
> +                       __func__, stride, info.width);
>               cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
>               return;

This leaks the newly exported fd.

Regards,
Akihiko Odaki

>           }
>   
> -        int fd = -1;
> -        if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
> -            g_critical("%s: failed to get fd for texture\n", __func__);
> -            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
> +        if (offset) {
> +            /* the scanout message has no field to carry the buffer offset */
> +            g_critical("%s: unsupported dmabuf offset %d\n", __func__, offset);
> +            close(fd);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
>               return;
>           }
> -        assert(fd >= 0);
>   
>           VhostUserGpuMsg msg = {
>               .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
> @@ -468,7 +515,7 @@ virgl_cmd_set_scanout(VuGpu *g,
>               .payload.dmabuf_scanout.height = ss.r.height,
>               .payload.dmabuf_scanout.fd_width = info.width,
>               .payload.dmabuf_scanout.fd_height = info.height,
> -            .payload.dmabuf_scanout.fd_stride = info.stride,
> +            .payload.dmabuf_scanout.fd_stride = stride,
>               .payload.dmabuf_scanout.fd_flags = info.flags,
>               .payload.dmabuf_scanout.fd_drm_fourcc = info.drm_fourcc
>           };
> 


