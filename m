Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16712606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jASTIsW3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWHG-0001wb-PL; Tue, 01 Dec 2026 17:24:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYWH9-0001ss-Gh
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:24:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYWH7-0001PN-Ou
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:24:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796163877;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JwqrB914FOvhM0U3m6biOlkbs47PIalDanXngl/jaNo=;
 b=jASTIsW3stoBHig5L5harjT3pg8Km3Pq1iZr4s6MjbSVCF6O9FKnYnc9eO62dr34DaXS+a
 9y1/9AQtSBvObdTRFvGKVluUqBGCAevL8X6D3xTAkQSpDLpbw9Nxfy8PZHIgz4BZ48T4CZ
 87TXK6LBrJtL2K14AH4pWA7A/mzJ2qo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-508-qgUM6fEtO3ihdy5reW38cg-1; Tue,
 1 Dec 2026 22:24:24 +0000
X-MC-Unique: qgUM6fEtO3ihdy5reW38cg-1
X-Mimecast-MFC-AGG-ID: qgUM6fEtO3ihdy5reW38cg_1796163863
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7CF9F196DFC0
 for <qemu-devel@nongnu.org>; Tue,  1 Dec 2026 22:24:23 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F04022F3; Tue,  1 Dec 2026 22:24:21 +0000 (UTC)
Date: Tue, 1 Dec 2026 16:24:16 -0600
From: Eric Blake <eblake@redhat.com>
To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH for 11.2] io: fix EOF check in websocket decoding code
Message-ID: <aw9IiJy4tGr8bH72@redhat.com>
References: <20261201184542.3212486-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201184542.3212486-1-berrange@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:45:42PM +0000, Daniel P. Berrangé wrote:
> qio_channel_websock_read_wire() will only mark the channel as
> having hit EOF if the underlying channel reports EOF, and there
> is no encoded data pending.
> 
> This is incorrect behaviour because 'encinput' may contain
> cached data from a previous read off the wire, which is none the
> less too short to allow a new websocket frame to be decoded
> into 'rawinput'.
> 
> In this situation, if there is a watch on G_IO_IN, the code will
> busy-wait repeatedly getting EOF from the underlying channel but
> not reporting EOF upwards due to undecoded 'encinput'
> 
> To correctly handle this, when seeing EOF from the underlying
> stream, only bubble it upwards if we failed to decode any
> additional frames.
> 
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5030
> Fixes: CVE-2026-141286
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  io/channel-websock.c | 42 +++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 37 insertions(+), 5 deletions(-)
> 
> diff --git a/io/channel-websock.c b/io/channel-websock.c
> index 646cd45be2a..eb999c2f4f0 100644
> --- a/io/channel-websock.c
> +++ b/io/channel-websock.c
> @@ -965,10 +965,25 @@ static void qio_channel_websock_finalize(Object *obj)
>  }
>  
>  
> +/*
> + * Called when either:
> + *   - rawinput is empty and an read operation wants
> + *     to decode more data
> + *   - something has a watch on G_IO_IN and wants
> + *     to know if decoded data is available
> + *
> + * At start of the call encinput may contain data
> + * previously read off the wire during the handshake
> + * that can be immediately decoded without reading
> + * more data, or incomplete  frames that could not

The doubled space is odd. That can be fixed up without needing a v2.

Reviewed-by: Eric Blake <eblake@redhat.com>

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


