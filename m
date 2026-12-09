Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D4F60A260F
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hOh4ssDv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UOws0sny
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbH6D-0002s1-89; Wed, 09 Dec 2026 07:48:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbH6B-0002rt-1y
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:48:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xbH69-0007Wb-H3
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:48:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796820519;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=riWcgEBX8Q6JS+joEVDg+Q/qaHG619ntgvNC+NBM6co=;
 b=hOh4ssDvpth2iVIg2eJ4/tNWXU2Ap+fqWYbqYV645Osc6naSyWVbVJOnG/i73osiUGCCen
 MCZQMBTarQmQqlIPbsEWY1Al4WWkTxGtYNuGjIMuDfi++miJpWLooT32rU+Aa6T0IZxFn8
 onZm3OcXI0S/I0LyX+OUqh+FMkjKVdM=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-127-KsiaVKWnPxyJIdv8nKo9aQ-1; Wed, 9 Dec 2026 12:48:37 +0000
X-MC-Unique: KsiaVKWnPxyJIdv8nKo9aQ-1
X-Mimecast-MFC-AGG-ID: KsiaVKWnPxyJIdv8nKo9aQ_1796820516
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b60de2726bso149502a91.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 04:48:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820516; cv=none;
 d=google.com; s=arc-20260327;
 b=kZZ7Yp3G69yDpxwT90UzAWFjeR/nX4nQaeDkqQI6IV4z2liLCdr5voZGsZDcD0JhQJ
 AD8fdLKU7KGCeBDNOmJlOn/if2ALxqt8PhW81xwaHp5Dr39ZaO9+950Cc8r8B0Tc0kxg
 kt5XG4yyKc8O7dzGnCSrrWw1vwVg2FFXOG3owyqBgvJvNUZ3CyajVsvmtAUeMIjbX+0x
 /Ua0kDKf4gakbDob79YUFUVJdAaXoN9GselUpDvLSwh5eGwPYEwZHGTqtv3jgj6LDR4r
 ZR8c9uiSTs/YbVuR9cRPrXQ9mVk15mfMoxSdrn1MPzy5L5WpAn1Ndd+kIVfwsLRnFMvz
 nraw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=riWcgEBX8Q6JS+joEVDg+Q/qaHG619ntgvNC+NBM6co=;
 fh=3Y4bGktH5ggMwpYRtZ21kBqAtp+bB/pZT/K2496c9g4=;
 b=PoGGsNQA3RQ+z8mNwH59h+pAH4hRHIsoBx+LNOiAez8KihpOf+B01opakADNVAiMMY
 jQjWMb2qM5WvjjGCAiIkqii1VPV/5re5WwBUwCbY0cdMnEIYC1gbCEPslGbn99d5S7/P
 vfcmU9iWVU1vNYR/mFB+zuLk6tjze9+xwezF1WFtMhn/VQEr3Ev1w8fSxD6K+frD2+4B
 nYuholO/pVVtKZMsR+X5l9NmBgfajdWpqHXjLK/ra9rICvcF2R/HGx6uGkQ/aYjoI7r9
 CzAKhzGEwd2prE47oZWVD0PdK4qZcE/nAtCO9Dq/vFV7HxIbmBpz8cakZ4wtkSvDWHCv
 e7OA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796820516; x=1797425316; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=riWcgEBX8Q6JS+joEVDg+Q/qaHG619ntgvNC+NBM6co=;
 b=UOws0sny7QZXyt3ENFUUfDjFoLmscyJV1nZQ6ejW6DD1hnYFSmfSXD4WvhG2+bCzth
 G8QM2PSIe5XFX5WrMrEDStDUKhSoMdEm8oDfVpdH0J1Zb1HlzGpHjZuN9VuNqYrlumwW
 +O526G01uKZRFS3XT0yoUEeWKk2MgqkHoBldWNMvzyk39b0Oitsr9dG8YG8kDqiMNXAD
 e0JvzndijxD0b6BSmJqZdXWKq1fARvDQrO2qXHJC81Dxmg/CSBnkoq8wwkOh+WraEX6J
 uKQeYOIKm8QLa/+QQGDegCwt9jr7uEv6CBm4FI7FdCdmLc22hGTwS9TlNbsCTbFsfBhH
 YpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796820516; x=1797425316;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=riWcgEBX8Q6JS+joEVDg+Q/qaHG619ntgvNC+NBM6co=;
 b=qCJ4o/bf9tf5rlzQ3nyQb1PWU5ZidjDKzxD3lJ8IEgH+mMGDX+0iCFn9bDdh7diQta
 P4yaBKVx3hXSS9kW4n2vJFKm+GR4AbF8e5JGPCwuuhFW9V4GMYWrogL8deU5Kv1Fu+O+
 b76cVKtnrvJOCVE+1o7eJ7PySSMs0g0IOQ+W+u+sCPMGitmTr8MMUDLWoNzlL1CXL+2Q
 yHx6BOOD2gUmUFO/UOlf53x53dHlijkWzCzQ9mSn70g8yccB3nrK/0xOwfOYRujgC/pi
 oGQYTClupYHcz6DGfNOIlYHnOIS1X6JQjG+11eLmv5WxRCPVIOHMMmm/H0ASGzA8i5u4
 p0cQ==
X-Gm-Message-State: AB4q+uExDBsiz6lR61w4ySqnXOtyYp7KMT7siff21786gfKRnnMqP8ei
 coUj87Qu1MbbJ0k7LBmmjo6JJTLehf5nblUyPgAnGSeJgIjcf7WVzEMN7YAQBqjdTejtrAvLMES
 yGrnOKqE3SqxjYs/Uy9JxHl/iHuZee36GEdZxTNmjUTraOHKdQ7Onuj88a5eFJeqMKKOO4RJLmF
 KScHiKm7UJiMKFK6653/NLAaCvnICHklY=
X-Gm-Gg: AZFdTZcy/QpLLuWdxMaSy0hcUjRYUG0/1LqAisUVu1+Qx1ola0ZlQWsUxIxfTRLPjko
 sOt78v8VIPZEIRPaFS7JJjuZ9G8toFwrlyYhka5osoH1Z0m0kMZNDWd5l6/1+wA+jNinhUYVmIU
 NP9VEbVF4WH43oosjjk2DBicx1Vrw3x8aUspcY+vZOtp/wfCT/TfQ9Rm3DkvRaBq66hVz8aZxwm
 UMCgYpIt7EdP6cuTuRtZY9ywRz0eYVmIaiBBinvWtPRj78Swr2pAU3mfGS90hQLnGtcGDEyM8O7
 TQ==
X-Received: by 2002:a17:90a:dfcf:b0:3b4:bef:9bc7 with SMTP id
 98e67ed59e1d1-3b86f0fcdd4mr3062303a91.7.1796820515733; 
 Wed, 09 Dec 2026 04:48:35 -0800 (PST)
X-Received: by 2002:a17:90a:dfcf:b0:3b4:bef:9bc7 with SMTP id
 98e67ed59e1d1-3b86f0fcdd4mr3062281a91.7.1796820515236; Wed, 09 Dec 2026
 04:48:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261102123959.11361-1-lucas.kornicki@nutanix.com>
In-Reply-To: <20261102123959.11361-1-lucas.kornicki@nutanix.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 9 Dec 2026 16:48:23 +0400
X-Gm-Features: Aa3M54oWs_42CJKzM7jYd9lUbWQo3sezt0mOfZlyll-gdZxS-RMOLKmI-TpnGvg
Message-ID: <CAMxuvaz-oCdDCXx5L9Efp5Jv+i3BTTNK6Gog7h_h7iD39QT3Ng@mail.gmail.com>
Subject: Re: [PATCH] ui/clipboard: replace guest_peer_count with list walk
To: Lukasz Kornicki <lucas.kornicki@nutanix.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 2, 2026 at 4:40=E2=80=AFPM Lukasz Kornicki
<lucas.kornicki@nutanix.com> wrote:
>
> It's unnecessary to keep guest_peer_count since that can be recomputed
> reasonably quickly by walking the notifier list.
>
> Signed-off-by: Lukasz Kornicki <lucas.kornicki@nutanix.com>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  ui/clipboard.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)
>
> diff --git a/ui/clipboard.c b/ui/clipboard.c
> index f750b494eb..3f6c259124 100644
> --- a/ui/clipboard.c
> +++ b/ui/clipboard.c
> @@ -12,8 +12,6 @@ static VMChangeStateEntry *cb_change_state_entry =3D NU=
LL;
>
>  static bool cb_reset_serial_on_resume =3D false;
>
> -static int guest_peer_count;
> -
>  static const VMStateDescription vmstate_cbcontent =3D {
>      .name =3D "clipboard/content",
>      .version_id =3D 0,
> @@ -82,10 +80,6 @@ void qemu_clipboard_peer_register(QemuClipboardPeer *p=
eer)
>          cb_change_state_entry =3D qemu_add_vm_change_state_handler(qemu_=
clipboard_change_state, NULL);
>      }
>
> -    if (peer->guest) {
> -        guest_peer_count++;
> -    }
> -
>      notifier_list_add(&clipboard_notifiers, &peer->notifier);
>      qemu_clipboard_notify_peer_update(peer, true);
>  }
> @@ -98,12 +92,6 @@ void qemu_clipboard_peer_unregister(QemuClipboardPeer =
*peer)
>          qemu_clipboard_peer_release(peer, i);
>      }
>      notifier_remove(&peer->notifier);
> -
> -    if (peer->guest) {
> -        assert(guest_peer_count > 0);
> -        guest_peer_count--;
> -    }
> -
>      qemu_clipboard_notify_peer_update(peer, false);
>
>      if (QLIST_EMPTY(&clipboard_notifiers.notifiers)) {
> @@ -114,7 +102,17 @@ void qemu_clipboard_peer_unregister(QemuClipboardPee=
r *peer)
>
>  bool qemu_clipboard_guest_peer_present(void)
>  {
> -    return guest_peer_count > 0;
> +    Notifier *n;
> +
> +    QLIST_FOREACH(n, &clipboard_notifiers.notifiers, node) {
> +        QemuClipboardPeer *peer =3D container_of(n, QemuClipboardPeer, n=
otifier);
> +
> +        if (peer->guest) {
> +            return true;
> +        }
> +    }
> +
> +    return false;
>  }
>
>  bool qemu_clipboard_peer_owns(QemuClipboardPeer *peer,
> --
> 2.43.0
>

