Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC69606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fb6uch/L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffRN-0004YB-K3; Mon, 21 Dec 2026 10:36:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xffR1-0004SE-96
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:36:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xffQz-0005W5-H9
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:36:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797867379;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WsXx4YyaE3GTCB9NfTmNJP/vGcRneNUdTJKMg6qYpf4=;
 b=fb6uch/Lj0aKSLwXyuAVjTMlbGLplI2IJKsH/wFHXoBYs63SQDtolpwfyGNkEHvNKoyoAa
 5MkggCMxTQNlAzEoHAFd49+lX3AN0O5LE2V3kn4O+N2EqmN8t028E51zQEn0LBjUr25xB+
 RX67BG6T63C/y4K+Md1RHPdXu2K3asc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-593-XuJJg7C9OLSClzfM7yGyxg-1; Mon,
 21 Dec 2026 15:36:17 +0000
X-MC-Unique: XuJJg7C9OLSClzfM7yGyxg-1
X-Mimecast-MFC-AGG-ID: XuJJg7C9OLSClzfM7yGyxg_1797867376
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B32071800548
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:36:16 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 709AC421; Mon, 21 Dec 2026 15:36:14 +0000 (UTC)
Date: Mon, 21 Dec 2026 09:36:12 -0600
From: Eric Blake <eblake@redhat.com>
To: =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 14/23] ui/vdagent: avoid memcpy from NULL on empty
 clipboard
Message-ID: <aylGjjnIdt9VtZul@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
 <20261219-vdagent-v1-14-16c0418cff2d@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219-vdagent-v1-14-16c0418cff2d@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 05:17:49PM +0400, Marc-André Lureau wrote:
> vdagent_send_empty_clipboard_data() passes a zeroed QemuClipboardInfo
> to vdagent_send_clipboard_data(), so types[type].data is NULL. The
> unconditional memcpy(data, NULL, 0) is undefined behaviour even though
> no bytes are copied.
> 
> Only copy when there is data.

The next C standard will say that this is well-defined behavior
without neding to add the if() guard yourself. For example:

https://daily.dev/posts/making-memcpy-null-null-0-well-defined-hd3c24zfn

> 
> Fixes: 3d3f0bc3f7d5 ("ui/vdagent: send empty clipboard when unhandled")
> AI-used-for: code
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>  ui/vdagent.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

That said, I'm not opposed to this patch if it shuts up a tool's false
positive, as it is small enough.

Reviewed-by: Eric Blake <eblake@redhat.com>

> 
> diff --git a/ui/vdagent.c b/ui/vdagent.c
> index 42a8ea477c34..0bfb0f151e2f 100644
> --- a/ui/vdagent.c
> +++ b/ui/vdagent.c
> @@ -424,7 +424,9 @@ static void vdagent_send_clipboard_data(VDAgentChardev *vd,
>      data++;
>      msg->size += sizeof(uint32_t);
>  
> -    memcpy(data, info->types[type].data, size);
> +    if (size) {
> +        memcpy(data, info->types[type].data, size);
> +    }
>      msg->size += size;
>  
>      msg->type = VD_AGENT_CLIPBOARD;
> 
> -- 
> 2.56.1.663.g77904e546de3
> 
> 
> 

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


