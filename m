Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E9F606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fcu+Q7PI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NCJc1ESm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkEh-0000b3-HC; Wed, 02 Dec 2026 08:19:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYkEI-0000Xn-3L
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:18:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYkEF-00034o-Vs
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:18:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796217514;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CTZ6kvIJahU8WD6UfBgEteCKA9GYuQpkJy0e+vNUiiI=;
 b=fcu+Q7PIyNICKgnNXo/aifqhNd3ZsvVRfB8nXl3WnVuttCjQcUwqWQxBp2cUGPuns0K26m
 Ayc1rqkI8sU/t7i3V5er139Bn6D80Txz0WEFFj66YpTK9pVvGp2YNcke4yj1YcgOPyVrDU
 c2VmNNCoGIcK8B++wpv765ylj5PbI60=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-99-6rhofGW1PUmFAPYAA7BNkA-1; Wed, 2 Dec 2026 13:18:31 +0000
X-MC-Unique: 6rhofGW1PUmFAPYAA7BNkA-1
X-Mimecast-MFC-AGG-ID: 6rhofGW1PUmFAPYAA7BNkA_1796217510
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f05c68629cso96017655ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:18:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796217510; cv=none;
 d=google.com; s=arc-20260327;
 b=jEProyTNL9CllNhWTts+IGek1PNLGUGtSHul/9EUjrPCNj2+8IyuCo6rM6K+JqmhJo
 T4yhdtJ7PK4BmVyps45D4SWlzVfa6HbgIgmYccPvXpS/kMv1vsxPMIJ0mGGmkKeBBNFB
 c3YCpeWmCaW7HxioprcVakqCyBwKvbU3cjrBMibiHe24TImsbyrEUPiTqwcpfQnHLESk
 mUGsRSLzhdE+bc2qJMiWjCggxey/8BG2nw9FWGIHS9OgNY/P6jYaIvXLt6+hSV1a4wFb
 v9fXwhP7anmkEmt7VM+RVRlesVH3D6+qch+I+A8fPtz4Db/oWRa1CQWH6CVg6lJ9RIt/
 yqQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CTZ6kvIJahU8WD6UfBgEteCKA9GYuQpkJy0e+vNUiiI=;
 fh=H84kpSa1M5JZ+DPyfEbEV8wojZw8tZh/BccaFjDAs1A=;
 b=gRo1ckqAOOrfEjJgU3NdqLihFNNJ8a+YRYZrzo70x1+OP9vSd6690hWydA8OoSpZ8a
 Qi4/Qdcw8T7R76lMsUFALGSCRonkgMJjfxyPrbxs11huiohCo5LST7SUrRzq8AWwpXWa
 FcIoFibZ2WdPJmI1G2zvC5w4U9eEpiLfbDO5qgxBpQUW8gGJODoAltSTk/ol8wmkoFVD
 Ez0Yd9MVssVSbVlqv/2D/yOLCqdaQn+HgRljWT+WYflLqCOtPSXm8JWNML7D5ckQ+f8F
 0ay5XVk6+HQk0u1qOj/p1PCVCI1tiiKu5B+2nFur2WEWLX4T98Y+o1OYMoWRj77vKfJL
 v+7w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796217510; x=1796822310; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CTZ6kvIJahU8WD6UfBgEteCKA9GYuQpkJy0e+vNUiiI=;
 b=NCJc1ESmF7amKQzwDhgaqTGEQDISbFloxTNkyNRKuWjOlwwiPb/9ulBdi+XTflwdfB
 sgko8PONHHaWiEKWHe9UfJM/CEQRWyWeehNMfS8HgXyEmSNzGWaqwyr/QXAzm0uPtm2e
 BW9R4pa7GPv+h/P3FcN74PGBTdTPEmS4aF/e6j1E40EL0ZuOVOCRYbGFaGEySm4FDYfV
 2XOrye6DSHiG3RbRzNqcYxkLbmnGkQUqxi45c12To289ZxH90vCzvleVEz0KWRcr2IX0
 MgUpBGA2BdoiCmYAdu0oQr/pruYrBAXxo7q3B8lviKmVs7LgjU7recCfsgEeT/1fPTrL
 g4XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796217510; x=1796822310;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CTZ6kvIJahU8WD6UfBgEteCKA9GYuQpkJy0e+vNUiiI=;
 b=pCPLMNGBVfj10bUZLWOgN68od9v/g1dwQFHMbLVejl+0kLPodQegyMXXqtmM6K2cyI
 uTAulZ87Vs1TZmnP2eCZEfxTs+rH/dekk1m+72Od/m3Bw6D9Em2LbidAg2di3JxVT/UD
 HcIEzMnsAvUtiqrju2DMkSFcYoHuZwpa36G7dMltpqKIVuX4iUt8/PyrAfxgQWDiiff+
 Yi/rlegxC7yZHUjEGnPeZvVCmlfM7YgBZvwgc2NaVuq69UbO23bNHcHE1ergMETz9eut
 eshKuouAkJjNkLvqJNfxQzU/t8d7yB7ibaQ14Lm59aYK82pnwCeIKu7pU9Nm3ZCObK5H
 /S2g==
X-Gm-Message-State: APuU4Z8S5p0IyqB3ZVXGoYgy0fJDKNuKefZqF8WJ/R/CNe3FMWiBChlR
 1tg2Hrcb51zoOos4K2vTJ+GE2MU4GTcuzJaZYbdGFajYTEXuU0ao8uvcnsAiVpq0T+93Bl9aVUT
 v84fO2OEsfrVvlE64aaSbdfJ744AauWCHpFhqwoWYaWFuG1erXCk4G7yRdyBQIDEijESIqmbKrb
 OI3jxONyZwWgEmwfxIwGs1zBrOxd5+/u4=
X-Gm-Gg: AZFdTZdMiOnysDmsF/b1cI2y8mD8ZCP4go04fXGLdv0B+UfT/NlSGcGQv9L7SN8FHft
 9F41Fv9GfQRldqWj6qt6e+/uyCBWPP1ApChNRqbyTCkaPWDQSeFiN2PJxnjtjuv+Q+NZkmEDX9S
 WR/HLKhgF5m/fjhavrGIb9WoTZ5qeFxInLwAUdlt6cgYt//aoCnyvQ7f7L7nHG2FIIOOJ/aiUES
 7eUlfcXARi0WhYGWDy9HqXJCFAUlvq2/8gWEvL0haTYWfRPS3eZI4nMmO4Eg9AUgHedzLRiWrR3
 sg==
X-Received: by 2002:a17:903:4b04:b0:2e8:4040:792b with SMTP id
 d9443c01a7336-2f03f18dcbbmr410457135ad.22.1796217510314; 
 Wed, 02 Dec 2026 05:18:30 -0800 (PST)
X-Received: by 2002:a17:903:4b04:b0:2e8:4040:792b with SMTP id
 d9443c01a7336-2f03f18dcbbmr410456755ad.22.1796217509794; Wed, 02 Dec 2026
 05:18:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202124029.3452169-1-berrange@redhat.com>
In-Reply-To: <20261202124029.3452169-1-berrange@redhat.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 2 Dec 2026 17:18:15 +0400
X-Gm-Features: Aa3M54qG9SkyZ52VS1M-DtQcEX_gz3vk6kU-B6GpnnDeVSISxwlIV9vq5O-9tVc
Message-ID: <CAMxuvayPG4pnHcOr8GpFK9oGeSzdW5eWH8SoYUzTugJ2Cc6Dpw@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2] io: fix EOF check in websocket decoding code
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Eric Blake <eblake@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:40=E2=80=AFPM Daniel P. Berrang=C3=A9 <berrange@re=
dhat.com> wrote:
>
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
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  io/channel-websock.c | 50 +++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 45 insertions(+), 5 deletions(-)
>
> diff --git a/io/channel-websock.c b/io/channel-websock.c
> index 646cd45be2a..5f672c5899c 100644
> --- a/io/channel-websock.c
> +++ b/io/channel-websock.c
> @@ -965,10 +965,28 @@ static void qio_channel_websock_finalize(Object *ob=
j)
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
> + * more data, or incomplete frames that could not
> + * be decoded by a previous call.
> + *
> + * Returns: 1 if bytes were read, 0 on eof, -1 on error,
> + *   QIO_CHANNEL_ERR_BLOCK on blocking
> + */
>  static ssize_t qio_channel_websock_read_wire(QIOChannelWebsock *ioc,
>                                               Error **errp)
>  {
> +    ssize_t avail;
>      ssize_t ret;
> +    bool eof =3D false;
>
>      if (ioc->encinput.offset < 4096 &&
>          ioc->rawinput.offset < QIO_CHANNEL_WEBSOCK_MAX_BUFFER) {
> @@ -980,29 +998,51 @@ static ssize_t qio_channel_websock_read_wire(QIOCha=
nnelWebsock *ioc,
>                                 ioc->encinput.offset,
>                                 want,
>                                 errp);
> -        if (ret < 0) {
> +        if (ret =3D=3D -1) {
>              return ret;
>          }
> -        if (ret =3D=3D 0 && ioc->encinput.offset =3D=3D 0) {
> -            ioc->io_eof =3D TRUE;
> -            return 0;
> +        if (ret =3D=3D 0) {
> +            eof =3D true;
> +        }
> +        if (ret !=3D QIO_CHANNEL_ERR_BLOCK) {
> +            ioc->encinput.offset +=3D ret;
>          }
> -        ioc->encinput.offset +=3D ret;
>      }
>
> +    avail =3D ioc->rawinput.offset;
>      while (ioc->encinput.offset !=3D 0) {
>          if (ioc->payload_remain =3D=3D 0) {
>              ret =3D qio_channel_websock_decode_header(ioc, errp);
> +            if (ret =3D=3D QIO_CHANNEL_ERR_BLOCK) {
> +                break;
> +            }
>              if (ret < 0) {
>                  return ret;
>              }
>          }
>
>          ret =3D qio_channel_websock_decode_payload(ioc, errp);
> +        if (ret =3D=3D QIO_CHANNEL_ERR_BLOCK) {
> +            break;
> +        }
>          if (ret < 0) {
>              return ret;
>          }
>      }
> +
> +    /*
> +     * If we didn't make progress, then we either have
> +     * to report EOF, or indicate the read would block
> +     */
> +    if (ioc->rawinput.offset =3D=3D avail) {
> +        if (eof) {
> +            ioc->io_eof =3D TRUE;
> +            return 0;
> +        } else {
> +            return QIO_CHANNEL_ERR_BLOCK;
> +        }
> +    }
> +
>      return 1;
>  }
>
> --
> 2.56.1
>

