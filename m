Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D36C606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HF6eYjnK;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oJeVP2GF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRA-0001N6-Ur; Tue, 15 Dec 2026 08:19:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xdSR9-0001Mn-Fi
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xdSR7-0003zh-Aj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340759;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hijlMtjGFmOSWJU8M419cdBk5B4FQlNTm1TA7eQtmCA=;
 b=HF6eYjnKr899OosEBM4iZIpluTWQuEzAQQzLiUMDrckOqhP7SSMiC4DRrPMJqz9WxAu0kb
 QKX0cW28xOnBpqyyRWm2UdRhdBXuXb2ld4GMFfFU4PUhwwMw/A8rdE+L/IGqA/0ufjFgr4
 cTp3cNWsqI04W2hm3JxxTj6qGG2vBPE=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-520-3QFX2p-zNgWn6pzr9PA69w-1; Tue, 15 Dec 2026 13:19:17 +0000
X-MC-Unique: 3QFX2p-zNgWn6pzr9PA69w-1
X-Mimecast-MFC-AGG-ID: 3QFX2p-zNgWn6pzr9PA69w_1797340757
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f1426c0ee8so11470815ad.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:19:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340757; cv=none;
 d=google.com; s=arc-20260327;
 b=XWDAJhYIGiL4G/qbcoPj60ccEX/2L6sMlgc5YP6TJ5Ee8+GTZv4LaBKEbu/Vkyu1a+
 ANkJ8sT3ZbQNHe1i4v55WsagoSM8o1462WUsdwz/jfbFzzikOsKr/HbclRTkCsCgKEtG
 gg9EjZD2R0k2bb6zFTtEKJdvwcK4673bdiPoDC7e+wTv3KBHmHSMpOq0f1iLp9UVsdBr
 W4LYiv7Ij6FHEAyVwXy01mVgeVOfXDL1Afa7W2cCFQIr34Z0r5z/B0vM9BVizbH6I7DM
 V2es+0JwWSpO4QA1LbSQzwuIOEim86t+Hd+0NlbSLXNNV/GtGSRRgGaCGwvWOLYvJ4ZO
 MgXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hijlMtjGFmOSWJU8M419cdBk5B4FQlNTm1TA7eQtmCA=;
 fh=TaF73bhFovL82cEy9LoeNb5W70AJ9mgaIySJVYZYKEI=;
 b=Ug5M92gJkRVsBXzICma3GVADGHTUTO/CwQB2rU7ZjffvhTtBIklB/Yuf4T65LYBZxI
 lKxTFSGjLvOr9+PAq4d9+ov8xlhXQtyS0EaC1PItS9PqfSEf0W0Kh9YI8XriMhfOp+f6
 n/u3HYTV86f7ShTXhaQiKJgWLQzMMxSODaNoOvCfK6BId8EGbjWsYW0hEgdOtqm6hKav
 14NkBQd1wNUEGWnAiCPCnMHhZ61Nwxi7/kwlBSMeiGLUMUVZiiM7bRjgFzDlkpvCr99/
 9oXljXusIs23IzKmJRlkQaD81nZlBQbKuG7bR+gYahxW+lRnN4jt8mFHa2wy2gFE1ljw
 /mEw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797340757; x=1797945557; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hijlMtjGFmOSWJU8M419cdBk5B4FQlNTm1TA7eQtmCA=;
 b=oJeVP2GFhkUzco+0ehLmDbWRL3D5ZoWxfVZ0XbosaNzhm3RgwrCCM5Tx9WD7gxtM3A
 JQq8saV8+jkz/sgB534ZHgn4+Lh2UuuEfE3uhcMj/O0ThAJpGtRcAnmHT0S2nYvO4sxa
 RxSVaNM9BtKGZM5NVz9SrOYOjhGBEtwKViLeVKqAtIOrt+ahCHLpRpMOiXcYn5GNwQ/V
 lhc5NNLTVX/PWM4pcsPCeOhJa//SCmhgYVMOaxWUE8OFrZYqSgZYzKQuj4tbdxIKUTeF
 5sQWtZMni1x+MQKBR/pdiSjCkztapnuf8saPXij+ErObZgvAwYknPSL9OpYcsudpcwLz
 2RXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340757; x=1797945557;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hijlMtjGFmOSWJU8M419cdBk5B4FQlNTm1TA7eQtmCA=;
 b=M/xHoppLDM5GMySMJwTEjnMXflmNh+qQgJ1uvf02NzZXcYWvTH+uYv02pxNsF5MT2a
 XONtq5r4/6/SszIMKQqM68daV3ErxN9642i8nn95Y2fjtbfARj1t8KCuYly54cPsoOI2
 5vfgngeKh6I1Y/e5ryqSRPt2zVOJNGqWGRU6b1b86yax6fS9SrkgaH9W2C/SjcoaeBKl
 ix1Ms82M1lwenfSqAHIVOvwPN6Hy59JULIxxGWxScxpD/z4ziLgE16HYHcPLSwinWX6a
 Uu8OLtuz81RtNCCR+KGHV0Lo0F5o+q/It8wz5zPhW1opWQGWdmxiSLllyAdi0xbSIjXx
 +rRw==
X-Gm-Message-State: AB4q+uFKNFuheQC1wwXQA2aJhW5qsmVrj7M9Bpm5D+/veBR4AxgbXT07
 J2XjAHmwpM+P9BNLDDJLZ1P94U6lJN9I28LNA6DH1ju/REY/XRScPTPDg72jClqGnYGfbYn3A2i
 +htGxt6bOFf6trkRXnC0Jv8ig+BFg4TA7Y4mYH3FZVNsxKKZ6nxTcUzABih0PQbyokyu1E58K+m
 77NHzSdHM5jqSxpQz7SgX+r8HTIcmY6fg=
X-Gm-Gg: AZFdTZfVFXQPByc9bU2NhU2Q01nwvjnN0b7dfPe2g+1IG2aFqAwrhm5FT0Y2UIDPqVf
 zL4pMVnp6alzzlGEY+VhC2cNS+5k6mjbggEW30VhFKXAQEtidiymuI284WZz9gvF+39flweRzFG
 q+6rTVCZOXaptHYo5eBXc34dj6ufy6BNRxhQSxCfxN05K/6OEjDkMP5gr531kS5USBwqK/saxUx
 ibsItJZ5l7Bc3mKTb1TT6yEpqQIkylcLARG84iTF5N2ZLcJrQlz+/rVoZZMfAvay2YMP3cTZZkf
 3w==
X-Received: by 2002:a17:903:181:b0:2e9:77c0:c7ab with SMTP id
 d9443c01a7336-2f4a92b6265mr86211125ad.29.1797340756612; 
 Tue, 15 Dec 2026 05:19:16 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2e9:77c0:c7ab with SMTP id
 d9443c01a7336-2f4a92b6265mr86210765ad.29.1797340756040; Tue, 15 Dec 2026
 05:19:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
 <20261215131141.45430-2-mohamed.mediouni@linaro.org>
In-Reply-To: <20261215131141.45430-2-mohamed.mediouni@linaro.org>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 15 Dec 2026 17:19:03 +0400
X-Gm-Features: Aa3M54qAEDTpwGfiHZ-OsE2H6g-5-szLFXqCV1AJlmWsTQRaPlikB-5tneltUHs
Message-ID: <CAMxuvayfRLeQkbuTSb5aqwRzXoMNszobuB-yXsU5X5Zk=OsG_g@mail.gmail.com>
Subject: Re: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Tue, Dec 15, 2026 at 5:11=E2=80=AFPM Mohamed Mediouni
<mohamed.mediouni@linaro.org> wrote:
>
> In the specific case of an EAGAIN, 0 bytes are written but
> that's a transient expected state instead of a failure.
>
> So in that case, return 0 as the count of bytes written.

Shouldn't we follow write() and return -1 instead? But since write()
returns 0 is also a case of no-error / no-progress, I guess returning
0 is fine.

>
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  chardev/char.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/chardev/char.c b/chardev/char.c
> index 972550ba1f..57609690c7 100644
> --- a/chardev/char.c
> +++ b/chardev/char.c
> @@ -142,6 +142,21 @@ static void qemu_chr_write_log(Chardev *s, const uin=
t8_t *buf, size_t len)
>      }
>  }
>
> +/*
> + * qemu_chr_write_buffer
> + *
> + * @s: char device
> + * @buf: Buffer to be read
> + * @len: length of @buf
> + * @offset: Offset
> + * @write_all: Retry until the write is complete.
> + *
> + * This function returns a negative number in case
> + * of an error, or the number of bytes written otherwise.
> + *
> + * EAGAIN isn't considered as an error, but as a write
> + * of 0 bytes.
> + */
>  static int qemu_chr_write_buffer(Chardev *s,
>                                   const uint8_t *buf, int len,
>                                   int *offset, bool write_all)
> @@ -164,6 +179,9 @@ static int qemu_chr_write_buffer(Chardev *s,
>          }
>
>          if (res <=3D 0) {
> +            if (errno =3D=3D EAGAIN) {
> +                res =3D 0;
> +            }
>              break;
>          }
>
> --
> 2.54.0 (Apple Git-157)
>
>

