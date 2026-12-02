Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B1A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VRzS4jsz;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KGL0Y9Jb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYf2Q-0001Rp-8h; Wed, 02 Dec 2026 02:46:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYf2O-0001Rf-7L
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 02:46:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYf2L-00014C-7c
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 02:45:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796197554;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hjOzJprEQ54wTFa01Pl2tpF7plvD8mSR1/dQup1HrDw=;
 b=VRzS4jszEMmTiYoGyN5FqjgWXGqRSDXm3xEqfkBybH9dZDtOiOP3CbIMRwr4GWY5R0vchX
 R3j/BlXKPoYuWrcJz25vuAHkwEeiKVHCTGP5xggtoy1UWsjs4nTPPx25sXhwkUKzPz6OMp
 zguyB57bzti83XNV7Mr92Jl5vPya7HI=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-396-Z9JoBttzPKejvj5uvfMnQw-1; Wed, 2 Dec 2026 07:45:52 +0000
X-MC-Unique: Z9JoBttzPKejvj5uvfMnQw-1
X-Mimecast-MFC-AGG-ID: Z9JoBttzPKejvj5uvfMnQw_1796197551
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f17b9759d2so5110525ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 23:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197551; cv=none;
 d=google.com; s=arc-20260327;
 b=Jm3tW/ewMLjJTtTiE8mb/+8faZdthaHvq8D0XNsF7/G3Q46ZyPvl0s5+GYDGXYoH+X
 TxiH96VXwJ0hl0pMZxpwxBtDx5Jr5+PdGJV9ixobHTyTW5vOSjmL/4hZ99+wu8E1cC6D
 NmEXYqmNjgMVP3YcVWiYs8a7e/gqfAVewJGt3h7sSWzW4z6tNo+sJqhq63xY9fQ7zVuu
 xIt2ChgeWTWVEffc74g77mRlI7EpSxApfMOqy4WHq72JKdTAMGiNl9hN1vu/39W8Zfix
 swHzpoLPAQiuG3PnKOr/3HgHXeTlxs5rtDa9PwlKuKxnmbIpatZOa5UvrFAkyRaIUkPR
 ZVIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hjOzJprEQ54wTFa01Pl2tpF7plvD8mSR1/dQup1HrDw=;
 fh=Axw69BLJIcXJ5TDGvYeLz7PdBt8bLaVTWMH/48vBhoo=;
 b=S9B2CIJzlnd8g2r/Idnkp1eAfro62MTn+X8PVSSF3f+IHn9MQ5vbsdlneNmtt11/a5
 BU1lezs8QI7XCsUIlTufT8RvFCkMSchBFckCWynxun0J8UsYG6AQj0/x0DWVn2eLFyog
 6UgBQwzyyoqV4VTg8BGE0Om29X+yo4eFZl8wfTaSMGV+o6t3HQjT7JYwQUHtjLPx2UdY
 uXUjTgfPBCvLeLD27vY8TJ+uq6P+PqeRww+flZ61EtDXsk+VlOKr0Fik6fAKVhLU9yKn
 KfIDIOqTV9r7/OIosCbdFPVVBw1ZjCUR3SX4+xYvF609uFozK8mjJdeQCdFv3xiDKwKX
 ZYUA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796197551; x=1796802351; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hjOzJprEQ54wTFa01Pl2tpF7plvD8mSR1/dQup1HrDw=;
 b=KGL0Y9JbV01W8sEjZeN0Jtqxw23RZCR6FGlcdpZVPP1FhfevwxgP1PaokoYpDtgk2m
 5zLJFiejDqkB6JJoRd9LuALnz5P3alAdzuKIO+G3Fdk336tX4uWTGUiuUtsYoop8m2nc
 +wdx3vzZzg91dPReIHFxdh+Apo33r3W2SC2zfTwQbKgn1f7DCZ4rxMxIipx+jzglHrwt
 vfeV92QjrcYCvjEMzqxAfg1kvzzVJPo0fV5ZfQzEvPn67jf9DlPR1c0e6IIuQaqx9BTv
 MUnpiDElRfVcCp0NgX1uhLJ8iXDYfhBCiOFSWWrVhPBpkZIW33aX6IDeBpwS4Dax+CJ9
 oRng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796197551; x=1796802351;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hjOzJprEQ54wTFa01Pl2tpF7plvD8mSR1/dQup1HrDw=;
 b=IIlfGSRp5VkXx3dNoWcV6VEExcDbHg98d5M14/HT8eOVoFTSAG2DAgNa4ScXN4GkQ6
 OKBKLbeLF//TbU6py9PTxoehukEkAFmhWc0e7icIYrxARy3Kf7WuS3F6Vbc8FLb4i9qO
 E+YisadxJxz+lpEEOZmz2Icmpangg6FitSFjaqMqVG8I4PBuRCxYlruekpto1T5LJTAK
 YSbiQiSIKg9T/SJJFppOGR9/joAtylycqDyKYX6FXPJC9KumwAjMy8DGLQWqTv/DlIg3
 u5XaFQrsw6YRenM/R65HjoePUJcKcAFHwgjUkGuwVWlKDq1ZwLRbsN8QiS1k8I6NHezf
 olGQ==
X-Gm-Message-State: APuU4Z/KfQ3t+4/h/Tri0eRxUd7QgMUHcKCy42W9qadJ0Lsm5NinIvm/
 osNRH3tWRwACg2/CUo3oF07rbo+ppspozfEy5wTfdT0aPQJF/CUHbs6sXaL4j9pL05j8AVBv9tL
 R0x1K4ivxW9GoDK9rOwh5eke9ETpBlLKeytAMzvLzH6B0fWpWW0az5hy+6ToFJYlT2I7nwZ0NYT
 S7MbaZlI3twWJDxwdls/CXPNDaOkBRVMk=
X-Gm-Gg: AZFdTZdH3lo4M6Xr2xrSRLmWCtmXVMzdx7rNstcHb3itUN3vkju8fOeBx+5OBqKYd1Y
 Ndt8ga6BRpi8JTQXR30UvNk6ArUm00BNCLpDCb/GMsZg0wwf08q0UH8aumSnj3UQK0yWqJzkiIl
 OI/asj//YwiKqOCY5FXSb7P/QlcqzlPp3FoYzV7mNV/oKkmpiJS8SYcuQoid1Sm7Waj4qFJRhv0
 vLWdKwcU2NcX3IuisqyjKKUS9u+zeNQSaghPQNyG/y0Qf8VrGWMZillrMAFa+/ji3HXstRCiMV5
 AQ==
X-Received: by 2002:a17:903:3244:b0:2eb:4a05:4b4b with SMTP id
 d9443c01a7336-2f03f26c1f0mr434101545ad.49.1796197550970; 
 Tue, 01 Dec 2026 23:45:50 -0800 (PST)
X-Received: by 2002:a17:903:3244:b0:2eb:4a05:4b4b with SMTP id
 d9443c01a7336-2f03f26c1f0mr434101285ad.49.1796197550502; Tue, 01 Dec 2026
 23:45:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201152348.1108407-1-daoen.zeng@gmail.com>
 <20261201152348.1108407-2-daoen.zeng@gmail.com>
In-Reply-To: <20261201152348.1108407-2-daoen.zeng@gmail.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 2 Dec 2026 11:45:37 +0400
X-Gm-Features: Aa3M54ooXDoEE6pWTJ4aO2dsGscW_HDIWCl6PkIAsGusihzTzYs7hTKobM0LxyE
Message-ID: <CAMxuvazbMc7UFsCN2A_8nM_5AWO9dCEtbBDUszUAiz4Ve=WhYg@mail.gmail.com>
Subject: Re: [PATCH 1/3] audio: introduce audio_be_cleanup() before QOM
 finalize
To: Daoen Zeng <daoen.zeng@gmail.com>
Cc: qemu-devel@nongnu.org, kraxel@redhat.com, farosas@suse.de, 
 lvivier@redhat.com, pbonzini@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlureau@redhat.com;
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

Hi Daoen

On Tue, Dec 1, 2026 at 7:24=E2=80=AFPM Daoen Zeng <daoen.zeng@gmail.com> wr=
ote:
>
> QOM invokes instance_finalize from subclass to parent. Calling
> subclass methods such as fini_out() and fini_in() inside
> AudioMixengBackend's finalize callback accesses already-finalized
> subclass state.
>
> Introduce AudioBackendClass::cleanup() and audio_be_cleanup(), and
> call it on all audio backends in audio_cleanup() before
> object_unparent(). This tears down hardware voices and capture
> streams while subclass state is still valid, allowing capture
> backends such as wavcapture to flush their headers on exit.
>

Thanks for the patch. Rather than tearing down voices/streams which
can still be owned and accessed after cleanup, I think it should
simply flush them. This avoids potential UAF and makes the patch
simpler.

> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5047
> Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
> ---
>  audio/audio-be.c        |  16 ++++++
>  audio/audio-mixeng-be.c | 105 +++++++++++++++++++++++++---------------
>  audio/audio.c           |  19 +++++++-
>  audio/audio_template.h  |  21 ++++++++
>  include/qemu/audio.h    |   2 +
>  5 files changed, 122 insertions(+), 41 deletions(-)
>
> diff --git a/audio/audio-be.c b/audio/audio-be.c
> index ee065fa496..635802063d 100644
> --- a/audio/audio-be.c
> +++ b/audio/audio-be.c
> @@ -261,6 +261,22 @@ AudioBackend *audio_be_new(Audiodev *dev, Error **er=
rp)
>      return be;
>  }
>
> +void audio_be_cleanup(AudioBackend *be)
> +{
> +    AudioBackendClass *klass;
> +
> +    if (!be) {
> +        return;
> +    }
> +
> +    klass =3D AUDIO_BACKEND_GET_CLASS(be);
> +    if (klass->cleanup) {
> +        object_ref(OBJECT(be));
> +        klass->cleanup(be);
> +        object_unref(OBJECT(be));
> +    }
> +}
> +
>  static const TypeInfo audio_types[] =3D {
>      {
>          .name =3D TYPE_AUDIO_BACKEND,
> diff --git a/audio/audio-mixeng-be.c b/audio/audio-mixeng-be.c
> index 815d4fad2f..dd1e3659de 100644
> --- a/audio/audio-mixeng-be.c
> +++ b/audio/audio-mixeng-be.c
> @@ -1425,12 +1425,14 @@ static void audio_mixeng_backend_set_volume_out(A=
udioBackend *be, SWVoiceOut *sw
>                                                  Volume *vol);
>  static void audio_mixeng_backend_set_volume_in(AudioBackend *be, SWVoice=
In *sw,
>                                                 Volume *vol);
> +static void audio_mixeng_backend_cleanup(AudioBackend *abe);
>
>  static void audio_mixeng_backend_class_init(ObjectClass *klass, const vo=
id *data)
>  {
>      AudioBackendClass *be =3D AUDIO_BACKEND_CLASS(klass);
>
>      be->realize =3D audio_mixeng_backend_realize;
> +    be->cleanup =3D audio_mixeng_backend_cleanup;
>      be->get_id =3D audio_mixeng_backend_get_id;
>      be->open_in =3D audio_mixeng_backend_open_in;
>      be->open_out =3D audio_mixeng_backend_open_out;
> @@ -1465,58 +1467,76 @@ static void audio_mixeng_backend_init(Object *obj=
)
>      vmstate_register_any(NULL, &vmstate_audio, s);
>  }
>
> -static void audio_mixeng_backend_finalize(Object *obj)
> +static void audio_mixeng_backend_free_resources(AudioMixengBackend *s)
>  {
> -    AudioMixengBackend *s =3D AUDIO_MIXENG_BACKEND(obj);
> -    AudioMixengBackendClass *k =3D AUDIO_MIXENG_BACKEND_GET_CLASS(s);
> -    HWVoiceOut *hwo, *hwon;
> -    HWVoiceIn *hwi, *hwin;
> +    CaptureVoiceOut *cap;
>
> -    QLIST_FOREACH_SAFE(hwo, &s->hw_head_out, entries, hwon) {
> -        SWVoiceCap *sc;
> +    if (s->vmse) {
> +        qemu_del_vm_change_state_handler(s->vmse);
> +        s->vmse =3D NULL;
> +    }
>
> -        if (hwo->enabled && k->enable_out) {
> -            k->enable_out(hwo, false);
> -        }
> -        k->fini_out(hwo);
> +    if (s->ts) {
> +        timer_free(s->ts);
> +        s->ts =3D NULL;
> +    }
> +    s->timer_running =3D false;
>
> -        for (sc =3D hwo->cap_head.lh_first; sc; sc =3D sc->entries.le_ne=
xt) {
> -            CaptureVoiceOut *cap =3D sc->cap;
> -            struct capture_callback *cb;
> +    g_clear_pointer(&s->run_timer, g_timer_destroy);
>
> -            for (cb =3D cap->cb_head.lh_first; cb; cb =3D cb->entries.le=
_next) {
> -                cb->ops.destroy (cb->opaque);
> -            }
> -        }
> -        QLIST_REMOVE(hwo, entries);
> +    while ((cap =3D QLIST_FIRST(&s->cap_head))) {
> +        struct capture_callback *cb =3D QLIST_FIRST(&cap->cb_head);
> +
> +        audio_mixeng_backend_del_capture(AUDIO_BACKEND(s), cap, cb->opaq=
ue);
>      }
>
> -    QLIST_FOREACH_SAFE(hwi, &s->hw_head_in, entries, hwin) {
> -        if (hwi->enabled && k->enable_in) {
> -            k->enable_in(hwi, false);
> +    vmstate_unregister(NULL, &vmstate_audio, s);
> +}
> +
> +static void audio_mixeng_backend_cleanup(AudioBackend *abe)
> +{
> +    AudioMixengBackend *s =3D AUDIO_MIXENG_BACKEND(abe);
> +    AudioMixengBackendClass *k =3D AUDIO_MIXENG_BACKEND_GET_CLASS(s);
> +    HWVoiceOut *hwo;
> +    HWVoiceIn *hwi;
> +
> +    QLIST_FOREACH(hwo, &s->hw_head_out, entries) {
> +        if (hwo->enabled) {
> +            hwo->enabled =3D false;
> +            hwo->pending_disable =3D false;
> +            if (k->enable_out) {
> +                k->enable_out(hwo, false);
> +            }
>          }
> -        k->fini_in(hwi);
> -        QLIST_REMOVE(hwi, entries);
>      }
>
> -    if (s->dev) {
> -        qapi_free_Audiodev(s->dev);
> -        s->dev =3D NULL;
> +    QLIST_FOREACH(hwi, &s->hw_head_in, entries) {
> +        if (hwi->enabled) {
> +            hwi->enabled =3D false;
> +            if (k->enable_in) {
> +                k->enable_in(hwi, false);
> +            }
> +        }
>      }
>
> -    if (s->ts) {
> -        timer_free(s->ts);
> -        s->ts =3D NULL;
> -    }
> +    audio_mixeng_backend_free_resources(s);
> +    audio_mixeng_backend_cleanup_out(s);
> +    audio_mixeng_backend_cleanup_in(s);
> +}
>
> -    g_clear_pointer(&s->run_timer, g_timer_destroy);
> +static void audio_mixeng_backend_finalize(Object *obj)
> +{
> +    AudioMixengBackend *s =3D AUDIO_MIXENG_BACKEND(obj);
>
> -    if (s->vmse) {
> -        qemu_del_vm_change_state_handler(s->vmse);
> -        s->vmse =3D NULL;
> -    }
> +    /*
> +     * Subclass finalize already ran before parent finalize; hardware vo=
ices
> +     * must already be closed via audio_be_cleanup() before unparenting.
> +     */
> +    g_assert(QLIST_EMPTY(&s->hw_head_out));
> +    g_assert(QLIST_EMPTY(&s->hw_head_in));
>
> -    vmstate_unregister(NULL, &vmstate_audio, s);
> +    audio_mixeng_backend_free_resources(s);
> +    g_clear_pointer(&s->dev, qapi_free_Audiodev);
>  }
>
>  static bool vmstate_audio_needed(void *opaque)
> @@ -1553,6 +1573,11 @@ static CaptureVoiceOut *audio_mixeng_backend_add_c=
apture(
>          abort();
>      }
>
> +    /* Reject capture registration after backend cleanup has torn down s=
->ts. */
> +    if (!s->ts) {
> +        return NULL;
> +    }
> +
>      if (!audio_get_pdo_out(s->dev)->mixing_engine) {
>          error_report("audio: Can't capture with mixeng disabled");
>          return NULL;
> @@ -1620,9 +1645,9 @@ static void audio_mixeng_backend_del_capture(
>
>      for (cb =3D cap->cb_head.lh_first; cb; cb =3D cb->entries.le_next) {
>          if (cb->opaque =3D=3D cb_opaque) {
> -            cb->ops.destroy (cb_opaque);
> -            QLIST_REMOVE (cb, entries);
> -            g_free (cb);
> +            QLIST_REMOVE(cb, entries);
> +            cb->ops.destroy(cb_opaque);
> +            g_free(cb);
>
>              if (!cap->cb_head.lh_first) {
>                  SWVoiceOut *sw =3D cap->hw.sw_head.lh_first, *sw1;
> diff --git a/audio/audio.c b/audio/audio.c
> index 6f10ee470e..11ddeaa53d 100644
> --- a/audio/audio.c
> +++ b/audio/audio.c
> @@ -55,11 +55,28 @@ static Object *get_audiodevs_root(void)
>      return object_get_container("audiodevs");
>  }
>
> +static int audio_cleanup_backend(Object *child, void *opaque)
> +{
> +    AudioBackend *be =3D (AudioBackend *)object_dynamic_cast(child,
> +                                                          TYPE_AUDIO_BAC=
KEND);
> +
> +    if (be) {
> +        audio_be_cleanup(be);
> +    }
> +    return 0;
> +}
> +
>  void audio_cleanup(void)
>  {
> +    Object *root;
> +
>      default_audio_be =3D NULL;
>
> -    object_unparent(get_audiodevs_root());
> +    root =3D object_resolve_path_component(object_get_root(), "audiodevs=
");
> +    if (root) {
> +        object_child_foreach(root, audio_cleanup_backend, NULL);
> +        object_unparent(root);
> +    }
>  }
>
>  void audio_create_default_audiodevs(void)
> diff --git a/audio/audio_template.h b/audio/audio_template.h
> index 398a727373..eca5702fa2 100644
> --- a/audio/audio_template.h
> +++ b/audio/audio_template.h
> @@ -498,6 +498,10 @@ static SW *glue(audio_mixeng_backend_open_, TYPE) (
>      AudiodevPerDirectionOptions *pdo;
>
>      k =3D AUDIO_MIXENG_BACKEND_GET_CLASS(s);
> +    /* Reject opening voices after backend cleanup has torn down s->ts. =
*/
> +    if (!s->ts) {
> +        return NULL;
> +    }
>      pdo =3D glue(audio_get_pdo_, TYPE)(s->dev);
>
>  #ifdef DAC
> @@ -567,6 +571,23 @@ static bool glue(audio_mixeng_backend_is_active_, TY=
PE)(AudioBackend *be, SW *sw
>      return sw ? sw->active : 0;
>  }
>
> +static void glue(audio_mixeng_backend_cleanup_, TYPE)(AudioMixengBackend=
 *s)
> +{
> +    HW *hw, *hwn;
> +
> +    QLIST_FOREACH_SAFE(hw, &s->glue(hw_head_, TYPE), entries, hwn) {
> +        if (QLIST_EMPTY(&hw->sw_head)) {
> +            glue(audio_pcm_hw_gc_, TYPE)(&hw);
> +        } else {
> +            SW *sw, *swn;
> +
> +            QLIST_FOREACH_SAFE(sw, &hw->sw_head, entries, swn) {
> +                glue(audio_close_, TYPE)(sw);
> +            }
> +        }
> +    }
> +}
> +
>  #undef TYPE
>  #undef HW
>  #undef SW
> diff --git a/include/qemu/audio.h b/include/qemu/audio.h
> index cff8a334f3..c7fae59305 100644
> --- a/include/qemu/audio.h
> +++ b/include/qemu/audio.h
> @@ -71,6 +71,7 @@ typedef struct AudioBackendClass {
>      ObjectClass parent_class;
>
>      bool (*realize)(AudioBackend *be, Audiodev *dev, Error **errp);
> +    void (*cleanup)(AudioBackend *be);
>      const char *(*get_id)(AudioBackend *be);
>      SWVoiceOut *(*open_out)(AudioBackend *be,
>                              SWVoiceOut *sw,
> @@ -112,6 +113,7 @@ typedef struct AudioBackendClass {
>  bool audio_be_check(AudioBackend **be, Error **errp);
>
>  AudioBackend *audio_be_new(Audiodev *dev, Error **errp);
> +void audio_be_cleanup(AudioBackend *be);
>
>  SWVoiceOut *audio_be_open_out(
>      AudioBackend *be,
> --
> 2.47.3
>
>

