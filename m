Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5F5606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:54:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFJE-0002jz-DQ; Wed, 09 Dec 2026 05:54:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <f.ebner@proxmox.com>)
 id 1xbFJ6-0002jj-T6
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:53:57 -0500
Received: from proxmox-new.maurer-it.com ([94.136.29.106])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <f.ebner@proxmox.com>)
 id 1xbFJ2-0000W4-Mb
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:53:55 -0500
Received: from proxmox-new.maurer-it.com (localhost.localdomain [127.0.0.1])
 by proxmox-new.maurer-it.com (Proxmox) with ESMTP id 64ADA49423;
 Wed, 09 Dec 2026 11:53:43 +0100 (CET)
Message-ID: <edc653b6-951a-4559-b39b-69b2a74e2474@proxmox.com>
Date: Wed, 9 Dec 2026 11:53:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] vhost-net: fix vhost net start failure handling
To: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Kangjie Xu <kangjie.xu@linux.alibaba.com>,
 Stefano Garzarella <sgarzare@redhat.com>
References: <59df57ad6ea3e374b194007c6030f62f12634457.1796769040.git.mst@redhat.com>
 <c79beb35916c16512b39d5044f0bd912e251e628.1796769040.git.mst@redhat.com>
Content-Language: en-US
From: Fiona Ebner <f.ebner@proxmox.com>
In-Reply-To: <c79beb35916c16512b39d5044f0bd912e251e628.1796769040.git.mst@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 55990f41-d878-4baa-be0a-ee34c49e34d2
X-Bm-Transport-Timestamp: 1796813622148
Received-SPF: pass client-ip=94.136.29.106; envelope-from=f.ebner@proxmox.com;
 helo=proxmox-new.maurer-it.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 08.12.26 um 11:33 PM schrieb Michael S. Tsirkin:
> When starting vhost on one vq fails, we exit on error stopping
> all vqs. This can cause vhost to poke at stale memory
> it was not supposed to access, or fail to start vqs that should
> be started.
> 
> The result can range from vqs not processing as they should to
> vhost poking at stale memory it was not supposed to access.
> 
> Only stop the failed vq.
> 
> Fixes: 10f8a115a8 ("vhost-net: vhost-kernel: introduce vhost_net_virtqueue_restart()")
> Fixes: CVE-2026-137688
> Fixes: https://gitlab.com/qemu-project/qemu/-/issues/4940
> Cc: Kangjie Xu <kangjie.xu@linux.alibaba.com>
> AI-used-for: code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

Reviewed-by: Fiona Ebner <f.ebner@proxmox.com>

> ---
>  hw/net/vhost_net.c | 17 +++++++----------
>  1 file changed, 7 insertions(+), 10 deletions(-)
> 
> diff --git a/hw/net/vhost_net.c b/hw/net/vhost_net.c
> index 6e05c995f1a..b194285def7 100644
> --- a/hw/net/vhost_net.c
> +++ b/hw/net/vhost_net.c
> @@ -671,23 +671,20 @@ int vhost_net_virtqueue_restart(VirtIODevice *vdev, NetClientState *nc,
>          r = vhost_net_set_backend(&net->dev, &file);
>          if (r < 0) {
>              r = -errno;
> -            goto err_start;
> +            goto err_backend;
>          }
>      }
>  
>      return 0;
>  
> +err_backend:
> +    vhost_virtqueue_stop(&net->dev,
> +                         vdev,
> +                         net->dev.vqs + idx,
> +                         net->dev.vq_index + idx,
> +                         false);
>  err_start:
>      error_report("Error when restarting the queue.");
>  
> -    if (net->nc->info->type == NET_CLIENT_DRIVER_TAP) {
> -        file.fd = VHOST_FILE_UNBIND;
> -        file.index = idx;
> -        int ret = vhost_net_set_backend(&net->dev, &file);
> -        assert(ret >= 0);
> -    }
> -
> -    vhost_dev_stop(&net->dev, vdev, false, false);
> -
>      return r;
>  }



