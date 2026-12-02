Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A34606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=VeYR/vT/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcSy-00016y-2T; Wed, 02 Dec 2026 00:01:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcSF-0000aq-6F
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:33 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcS8-0002qA-4U
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:25 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B250LIo068084
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 2 Dec 2026 14:00:22 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=I89go59oX6i6neHdp+Dov84vYwsZDP46Isei2warBSg=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796187622; v=1;
 b=VeYR/vT/5ajTWzvyAgi/1Jyh943GY2B/yrd92vycKE0PFfhlNIobK4uoCKoYeHxB
 xz5Km23LW5jIqtkr6+cG/xeIjmvDtyJZdUPwV/xwVSyQywrBe2MUxQxdq2w2Mt4l
 AQdrHBt+J8uZuY0SyaR+4l5sEn9XFaj+kXQ/0034ADNmDYCeKCi+JKFvfheP82Gy
 pqKw97TpP+NKqwm5a22Acnks2qbdbnShmg95Xd1plh+S7IQyGDmaDukxyw+Yv41U
 OsihQsdQd2r8zIGUC1+pv9ZhtY+sRDr8g4szl4WGb7Ml2vipHRt1ZlDJ/ytSnLWS
 h7V+gxv70qywGforDX7yYA==
Message-ID: <a9952e8b-6f08-4e51-b21a-5327c27c0325@rsg.ci.i.u-tokyo.ac.jp>
Date: Wed, 2 Dec 2026 14:00:21 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 12/16] hw/display/vhost-user-gpu: fix the 2D scanout
 surface ownership
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
 <20261201-issue-4848-v5-12-b7e477b83881@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261201-issue-4848-v5-12-b7e477b83881@redhat.com>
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
> VHOST_USER_GPU_SCANOUT creates virtio_gpu_scanout::ds, which the next
> VHOST_USER_GPU_UPDATE installs on the console. Nothing tracks who owns
> it afterwards.
> 
> Disabling the scanout (width == 0) installs a placeholder surface
> through qemu_console_set_surface(), which frees the surface it replaces,
> leaving ds dangling. The next VHOST_USER_GPU_UPDATE then composites into
> the freed surface and installs it again. A surface not installed yet is
> leaked instead when another scanout message replaces it.
> 
> Free ds only when the console did not install it, clear it whenever the
> scanout changes, and drop updates that arrive without a scanout surface.
> 
> Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   hw/display/vhost-user-gpu.c | 27 ++++++++++++++++++++++++++-
>   1 file changed, 26 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> index 90f9efd9e83b..a49267c23b2e 100644
> --- a/hw/display/vhost-user-gpu.c
> +++ b/hw/display/vhost-user-gpu.c
> @@ -204,6 +204,19 @@ vhost_user_gpu_scanout_size_valid(uint32_t width, uint32_t height)
>              height <= VHOST_USER_GPU_MAX_DIM;
>   }
>   
> +/*
> + * A surface not installed on the console is owned by the device, the
> + * installed one is freed by qemu_console_set_surface().
> + */
> +static void
> +vhost_user_gpu_clear_scanout_ds(struct virtio_gpu_scanout *s)
> +{
> +    if (s->ds && s->ds != qemu_console_surface(s->con)) {
> +        qemu_free_displaysurface(s->ds);
> +    }
> +    s->ds = NULL;
> +}
> +
>   static void
>   vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>   {
> @@ -274,6 +287,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>           s = &g->parent_obj.scanout[m->scanout_id];
>           con = s->con;
>   
> +        vhost_user_gpu_clear_scanout_ds(s);

Clearing s->ds before vhost_user_gpu_scanout_size_valid() has a side 
effect before validation and leaves the scanout partially updated, which 
can be confusing.

Regards,
Akihiko Odaki

> +
>           if (m->width == 0) {
>               qemu_console_set_surface(con, NULL);
>           } else if (!vhost_user_gpu_scanout_size_valid(m->width, m->height)) {
> @@ -322,7 +337,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>           }
>   
>           g->parent_obj.enable = 1;
> -        con = g->parent_obj.scanout[m->scanout_id].con;
> +        s = &g->parent_obj.scanout[m->scanout_id];
> +        con = s->con;
>           dmabuf = g->dmabuf[m->scanout_id];
>   
>           if (dmabuf) {
> @@ -331,6 +347,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>           }
>   
>           if (fd == -1) {
> +            vhost_user_gpu_clear_scanout_ds(s);
>               qemu_console_gl_scanout_disable(con);
>               g->dmabuf[m->scanout_id] = NULL;
>               break;
> @@ -341,6 +358,8 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>               modifier = m2->modifier;
>           }
>   
> +        vhost_user_gpu_clear_scanout_ds(s);
> +
>           dmabuf = qemu_dmabuf_new(m->width, m->height,
>                                    &offset, &stride, 0, 0,
>                                    m->fd_width, m->fd_height,
> @@ -389,6 +408,12 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>   
>           s = &g->parent_obj.scanout[m->scanout_id];
>           con = s->con;
> +        if (!s->ds) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "vhost-user-gpu: no 2D scanout surface"
> +                          " for scanout %u\n", m->scanout_id);
> +            break;
> +        }
>           pixman_image_t *image =
>               pixman_image_create_bits(PIXMAN_x8r8g8b8,
>                                        m->width,
> 


