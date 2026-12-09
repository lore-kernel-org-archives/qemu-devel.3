Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589C9606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:31:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbEww-00084m-LE; Wed, 09 Dec 2026 05:31:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <f.ebner@proxmox.com>)
 id 1xbEws-00084a-Te
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:30:59 -0500
Received: from proxmox-new.maurer-it.com ([94.136.29.106])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <f.ebner@proxmox.com>)
 id 1xbEwq-00061B-Lc
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:30:58 -0500
Received: from proxmox-new.maurer-it.com (localhost.localdomain [127.0.0.1])
 by proxmox-new.maurer-it.com (Proxmox) with ESMTP id 7C05049605;
 Wed, 09 Dec 2026 11:30:46 +0100 (CET)
Message-ID: <4f117eaf-0cd1-4d9e-88c7-35dc079eecfe@proxmox.com>
Date: Wed, 9 Dec 2026 11:30:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] vhost: only consider address 0 special for legacy
To: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Kangjie Xu <kangjie.xu@linux.alibaba.com>,
 Stefano Garzarella <sgarzare@redhat.com>
References: <cover.1796767683.git.mst@redhat.com>
 <59df57ad6ea3e374b194007c6030f62f12634457.1796769040.git.mst@redhat.com>
Content-Language: en-US
From: Fiona Ebner <f.ebner@proxmox.com>
In-Reply-To: <59df57ad6ea3e374b194007c6030f62f12634457.1796769040.git.mst@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Bm-Milter-Handled: 55990f41-d878-4baa-be0a-ee34c49e34d2
X-Bm-Transport-Timestamp: 1796812245626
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

Hi Michael,

Am 09.12.26 um 12:20 AM schrieb Michael S. Tsirkin:
> vhost considers address 0 special - never starting/stopping a vq
> if GPA of descriptor table is 0. It is actually only special
> for legacy: with modern guests GPA 0 could be valid, vq enabled
> determines whether vq should be started.
> 
> The result can range from vqs not processing as they should to
> vhost poking at stale memory it was not supposed to access.
> 
> Only handle 0 specially for legacy.
> 
> Fixes: f19bcdfedd ("virtio-pci: implement queue_enabled method")
> Fixes: CVE-2026-137688
> Fixes: https://gitlab.com/qemu-project/qemu/-/issues/4940
> Cc: Jason Wang <jasowangio@gmail.com>
> AI-used-for: code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  hw/virtio/vhost.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/virtio/vhost.c b/hw/virtio/vhost.c
> index 189ac541178..758c6b4beb1 100644
> --- a/hw/virtio/vhost.c
> +++ b/hw/virtio/vhost.c
> @@ -563,7 +563,8 @@ static int vhost_vrings_map(struct vhost_dev *dev,
>      vq->used_phys = virtio_queue_get_used_addr(vdev, idx);
>      vq->used_user = NULL;
>  
> -    if (vq->desc_phys == 0) {
> +    if (vq->desc_phys == 0 &&
> +        !virtio_vdev_has_feature(vdev, VIRTIO_F_VERSION_1)) {
>          /* Queue might not be ready for start */
>          return 0;
>      }

vhost_dev_start() calls vhost_virtqueue_start() for all queues. So this
change would cause queues that were never initialized to be started too.
Isn't that problematic or am I missing something? Should the check be
for whether the queue is actually enabled?

> @@ -1561,7 +1562,8 @@ static int do_vhost_virtqueue_stop(struct vhost_dev *dev,
>  
>      trace_vhost_virtqueue_stop_in(dev, vdev->name, idx);
>  
> -    if (virtio_queue_get_desc_addr(vdev, idx) == 0) {
> +    if (virtio_queue_get_desc_addr(vdev, idx) == 0 &&
> +        !virtio_vdev_has_feature(vdev, VIRTIO_F_VERSION_1)) {
>          /* Don't stop the virtqueue which might have not been started */
>          return 0;
>      }

There are a few more places that check if the address is zero, without
checking for legacy devices:

1. vhost_user_blk_handle_output() in hw/block/vhost-user-blk.c
2. vhost_verify_ring_mappings() in hw/virtio/vhost.c
3. + 4. vhost_dev_set_log() in hw/virtio/vhost.c
5. vhost_user_scsi_handle_output() in hw/scsi/vhost-user-scsi.c

Do any of these need to be adapted too?

Best Regards,
Fiona


