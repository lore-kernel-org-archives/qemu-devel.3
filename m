Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8F2606A336
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpM4folm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYekj-0007Rw-Rt; Wed, 02 Dec 2026 02:27:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYekh-0007Rf-TY
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 02:27:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYekf-0005Af-UX
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 02:27:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796196461;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pxcVIaWtdqwGyHjcTyfD+fPLgD8PazoQlks+F4Z5X7A=;
 b=HpM4folmfEFlYnXF2sFPdZK92jHWbc2xqtNuQLx0j//sYV2cpsFLvz0oDwRxUhDy6TYi6i
 9c3+7tw2nORBzxuwceuWtmMOs1mG26VDYCmcOoSjUS359XTi6ca/ZfrsBWNloGF5bHrxVA
 HiNa+8ulFwhf03JTLjF9FGusAJTZvtY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-20-u3bZwEQHNZasKzkmLfoVCg-1; Wed,
 2 Dec 2026 07:27:38 +0000
X-MC-Unique: u3bZwEQHNZasKzkmLfoVCg-1
X-Mimecast-MFC-AGG-ID: u3bZwEQHNZasKzkmLfoVCg_1796196457
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F13CA182E6B4
 for <qemu-devel@nongnu.org>; Wed,  2 Dec 2026 07:27:36 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3458118046FC; Wed,  2 Dec 2026 07:27:35 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH for 11.2] io: fix EOF check in websocket decoding code
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
In-Reply-To: <20261201184542.3212486-1-berrange@redhat.com>
References: <20261201184542.3212486-1-berrange@redhat.com>
Date: Wed, 02 Dec 2026 11:27:31 +0400
Message-Id: <179619645151.53666.12729110498664882915.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3916;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=H98A75wha6035Y0wMdMnx1xSqnQArNm5l72qyiyur1g=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrD8hlEcS2BvpdzXS/3KGkmjqclFKL0hvAI0rnM
 W67V3oXlGCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw/IZQAKCRDa6OEJdZac
 5bNXD/0T7CF2TrVEFYeG5Z9O0YNA9ef62Cw5OmT8To1EQU6tj1krC0msbqvz5v784WzCRN89/rM
 CCG516Rx+TGdRkpJusMfScf1ReQIydpK7qqololDWgGEJ9rZVtBm90+wZZq7UpGNupulgRr2upQ
 yKT0D3MjGYr+pQ4szZvAkcXDU7RGg/eJdyv0djEsmtlMpVzg0xhLOFDG40kTORQOn9D2nKtlJzl
 mvcZt7lfwX6Ear/dBhIVB4MiMOVgSF+OVEGRAcGVdPIds5yOhIKVh5tqTWxUqtg0Omp0uDzWFLj
 J4R9mkUa0unpp2JV8aGmVR9RBUZY7i2Drxp3dNm2Wm6m9o7usZfndRSm0E24KbwWi4pGq1osw5/
 wlDOyx2ICJcFSQcnows9MvRVKoxf1CeUipfVARHbmEx7GMO4P4MzusXhjCCfMnGzyr6hmPkmhyy
 uH6IoVyyJkNTGlKj5UZbbVs2FBLFQh7aZQyme/Z41YFWlfKGKbGM7H+n6h/K5+EwQis6TgnflBI
 3/sBxtoGdNMtzVstEN7QvbztB1Dx9cGh7+CEG7JkgtiLdWqSXnEkYnhbhKfdihhc9VQ20fp3GaT
 HY2kSuKUFcVJnP6Ws4hExqRV8EFWgV2z3QsQ+VjDhPi9p9ZfgZxG3CCy5mQ/3cvpOomIfoSseVx
 l8Ws7TkEI4lcntw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
> Message-ID: <20261201184542.3212486-1-berrange@redhat.com>
> ---
>  io/channel-websock.c | 42 +++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 37 insertions(+), 5 deletions(-)
>
> diff --git a/io/channel-websock.c b/io/channel-websock.c
> index 646cd45be2a7..eb999c2f4f0b 100644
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
> + * be decoded by a previous call.
> + */
>  static ssize_t qio_channel_websock_read_wire(QIOChannelWebsock *ioc,
>                                               Error **errp)
>  {
> +    ssize_t avail;
>      ssize_t ret;
> +    bool eof = false;
>  
>      if (ioc->encinput.offset < 4096 &&
>          ioc->rawinput.offset < QIO_CHANNEL_WEBSOCK_MAX_BUFFER) {
> @@ -980,29 +995,46 @@ static ssize_t qio_channel_websock_read_wire(QIOChannelWebsock *ioc,
>                                 ioc->encinput.offset,
>                                 want,
>                                 errp);
> -        if (ret < 0) {
> +        if (ret == -1) {
>              return ret;
>          }
> -        if (ret == 0 && ioc->encinput.offset == 0) {
> -            ioc->io_eof = TRUE;
> -            return 0;
> +        if (ret == 0) {
> +            eof = true;
> +        }
> +        if (ret != QIO_CHANNEL_ERR_BLOCK) {
> +            ioc->encinput.offset += ret;
>          }
> -        ioc->encinput.offset += ret;
>      }
>  
> +    avail = ioc->rawinput.offset;
>      while (ioc->encinput.offset != 0) {
>          if (ioc->payload_remain == 0) {
>              ret = qio_channel_websock_decode_header(ioc, errp);
> +            if (ret == QIO_CHANNEL_ERR_BLOCK) {
> +                break;
> +            }
>              if (ret < 0) {
>                  return ret;
>              }
>          }
>  
>          ret = qio_channel_websock_decode_payload(ioc, errp);
> +        if (ret == QIO_CHANNEL_ERR_BLOCK) {
> +            break;
> +        }
>          if (ret < 0) {
>              return ret;
>          }
>      }
> +
> +    /*
> +     * If the underlying stream saw EOF, and we didn't
> +     * make progress decoding, then flag EOF
> +     */
> +    if (eof && (ioc->rawinput.offset == avail)) {
> +        ioc->io_eof = TRUE;

} else if (!eof && (ioc->rawinput.offset == avail)) {
  return QIO_CHANNEL_ERR_BLOCK;
}

if nothing was read/decoded above, we should keep returning ERR_BLOCK

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


