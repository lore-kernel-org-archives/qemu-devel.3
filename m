Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27658606A33D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=b9n1hFb3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQe8-0005FC-W3; Fri, 04 Dec 2026 05:36:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQe6-0005EY-C5
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:36:06 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xZQe4-0000V9-3X
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:36:06 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B4Aa0vd045125
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 4 Dec 2026 19:36:00 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=nr4eqVyDJ+ykNTf4rtkoMjsIJeh1nDSOFaPT/ueBNtc=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796380560; v=1;
 b=b9n1hFb3rJswniHw9F2Gz9Px+ANKeSOXQuVyge8xV1szAkJvH2L6B9G82BOCRurs
 kSgg0OGrYVXuYDyC3tXuuBVhwymR8cSnqlveAbyMOxR3lfBZP7UOOK8w9XkcC5Ci
 +dClVAUxO0EovfJyDMoJP0qFxHpMQaF0yahEXvtfdwbyU1TLj1JKWKbJV2MsDXrl
 NMW80/EsXhuoFd/OhCPIc3HaFucW1W6BdEAAjJT/rfKLqO0Dl2/ZnioGPlmTVoid
 JaLAixYKifeEO6APyYPxNfpfMY2BpAY3cmfJU1PP3AFI0ZHT1E2kLuneb36rE/Qo
 /veRt3LGnbeSQuVhsuSLzA==
Message-ID: <055b72a8-e024-435e-a155-d78c8c26a6b3@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 4 Dec 2026 19:35:59 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/17] contrib/vhost-user-gpu: cancel the frontend wait
 when the queue stops
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
 <20261202-issue-4848-v6-7-c08563fa3dba@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261202-issue-4848-v6-7-c08563fa3dba@redhat.com>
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/02 21:49, Marc-André Lureau wrote:
> When the device stops, a command waiting for a frontend reply is left
> popped from the ring and never completed. On the next start, wait_in is
> still set, so the control queue stays blocked, and
> set_gpu_protocol_features() trips on assert(g->wait_in == 0). The
> backend also keeps the previous GPU socket, and refuses the one the
> frontend sends on start, so the guest loses its display.
> 
> Complete the pending command when the control queue stops. libvhost-user
> calls queue_set_started() before the reply to GET_VRING_BASE, so the
> ring is still owned by the backend and the used ring is updated before
> the frontend reads it. The completion is explicit since the queue is
> already marked as stopped at this point. The frontend has already closed
> its end of the socket, and sends a new one on the next start.
> 
> Fixes: d52c454aadcd ("contrib: add vhost-user-gpu")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4849
> Reported-by: Dmitry R <rdmitry@taktcycles.com>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   contrib/vhost-user-gpu/vhost-user-gpu.c | 15 ++++++++++++++-
>   1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
> index 77e2cee86617..a6f5471d8aa2 100644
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
> +             * Called before the GET_VRING_BASE reply: the ring is
> +             * still ours, and the frontend reads the used index once
> +             * it gets the reply. Complete the pending command now.
> +             * The stale display socket is closed when the frontend
> +             * sends a new one.
> +             */
> +            vg_wait_cancel(g, true);

Completing the pending descriptor on queue stop is correct, but removing 
its receive callback while keeping the socket leaves an outstanding 
reply on the stream. On a queue-only restart, a later request can 
consume the old reply if its opcode and size match, or close the socket 
if they differ. We need to keep enough state to consume the outstanding 
reply if that socket survives.

Regards,
Akihiko Odaki

> +        }
>           break;
>       case 1:
>           vu_set_queue_handler(dev, vq, started ? vg_handle_cursor : NULL);
> @@ -1250,9 +1261,11 @@ vg_process_msg(VuDev *dev, VhostUserMsg *msg, int *do_reply)
>       switch (msg->request) {
>       case VHOST_USER_GPU_SET_SOCKET: {
>           g_return_val_if_fail(msg->fd_num == 1, 1);
> -        g_return_val_if_fail(g->sock_fd == -1, 1);
> +        /* the frontend sends a new socket on each device start */
> +        vg_sock_fd_close(g);
>           g->sock_fd = msg->fds[0];
>           set_gpu_protocol_features(g);
> +        vg_ctrl_resume(g);
>           return 1;
>       }
>       default:
> 


