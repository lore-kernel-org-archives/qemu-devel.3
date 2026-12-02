Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB6C606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=Tz5pLhjM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYcSM-0000eR-5m; Wed, 02 Dec 2026 00:00:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcS3-0000XY-Ct
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:25 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xYcRy-0002oH-Pe
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 00:00:17 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B25043q067956
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 2 Dec 2026 14:00:08 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=oP0qsaeExrKvo3vzktapqxhZQLXMHBTV4iiaZ85PuLU=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796187608; v=1;
 b=Tz5pLhjMTLQkx3Z6wJllj6tnWgJQSsu6ixQKUijUUXWVAW7xDPeFDO02Y7TdW2Pc
 tgSHPhNLTM00t3HawouM071JHy5ENDQYVXJtIkmZ/AP8rzJYMHNCmt+tsmDiAI8Q
 XxHnR2DzgwWaAf1VxnzJfGwU8zIaIL2eqfz+DLmp6CUXLm+NGGfoJiQkCKtgk1C1
 s9SsdQvGu7lo98vNnaMmr4lvlL9ye3xK8zmzUl7gD15vsj8brcqeX4e84uOxf7+v
 GpZzEtWBTPXIpnywUZ3qqy5huVIhPpCdxTjddztoV3GWx5UbgGu+URsW9OZm5oyr
 PQaLjjx/tentRO/hYrc2yA==
Message-ID: <61c4573c-910b-46bf-ad93-9042cf976a0f@rsg.ci.i.u-tokyo.ac.jp>
Date: Wed, 2 Dec 2026 14:00:08 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: Re: [PATCH v5 07/16] contrib/vhost-user-gpu: cancel the frontend wait
 when the queue stops
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
 <20261201-issue-4848-v5-7-b7e477b83881@redhat.com>
Content-Language: en-US
In-Reply-To: <20261201-issue-4848-v5-7-b7e477b83881@redhat.com>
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/01 21:22, Marc-André Lureau wrote:
> When the device stops, a command waiting for a frontend reply is left
> popped from the ring and never completed. On the next start, wait_in is
> still set, so the control queue stays blocked, and
> set_gpu_protocol_features() trips on assert(g->wait_in == 0). The
> backend also keeps the previous GPU socket, and refuses the one the
> frontend sends on start, so the guest loses its display.
> 
> Complete the pending command and close the GPU socket when the control
> queue stops. libvhost-user calls queue_set_started() before the reply
> to GET_VRING_BASE, so the ring is still owned by the backend and the
> used ring is updated before the frontend reads it. The completion is
> explicit since the queue is already marked as stopped at this point.

Strictly, control queue 0 and the display socket have independent lifetimes.

When control queue 0 is stopped, the cursor queue may still be running 
and still need the display socket.

This also interacts with patch 9: stopping the queue during a failed 
vhost_dev_start() closes the socket, while g->vhost_gpu_fd remains set 
on the QEMU side. Consequently, on retry, QEMU assumes the socket is 
still set and skips sending it again.

Regards,
Akihiko Odaki

> The frontend has already closed its end of the socket, and sends a new
> one on the next start.
> 
> Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
> Reported-by: Dmitry R <rdmitry@taktcycles.com>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   contrib/vhost-user-gpu/vhost-user-gpu.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
> index 77e2cee86617..5e7d58ee7a71 100644
> --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> @@ -1171,6 +1171,7 @@ vg_panic(VuDev *dev, const char *msg)
>   static void
>   vg_queue_set_started(VuDev *dev, int qidx, bool started)
>   {
> +    VuGpu *g = container_of(dev, VuGpu, dev.parent);
>       VuVirtq *vq = vu_get_queue(dev, qidx);
>   
>       g_debug("queue started %d:%d\n", qidx, started);
> @@ -1178,6 +1179,16 @@ vg_queue_set_started(VuDev *dev, int qidx, bool started)
>       switch (qidx) {
>       case 0:
>           vu_set_queue_handler(dev, vq, started ? vg_handle_ctrl : NULL);
> +        if (!started) {
> +            /*
> +             * Called before the GET_VRING_BASE reply: the ring is still
> +             * ours, and the frontend reads the used index once it gets
> +             * the reply. Complete the pending command now. A new socket
> +             * comes on the next start.
> +             */
> +            vg_wait_cancel(g, true);
> +            vg_sock_fd_close(g);
> +        }
>           break;
>       case 1:
>           vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NULL);
> 


