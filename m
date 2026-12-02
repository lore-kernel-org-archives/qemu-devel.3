Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05211606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IWQQvlQb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dUdR/o6T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkgx-00031c-Lb; Wed, 02 Dec 2026 08:48:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYkgu-00031G-U5
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:48:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYkgs-0005ji-J3
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:48:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796219288;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=reZtHi1aMOQzgLNRtE3ElXWxCEVo7KVhQlTscL094Bw=;
 b=IWQQvlQbh3kZApbZu0cih3oZiejmGWeD3iEkgday1p0Y8ClJnE2PLue6+8SwlCi6ib1j4C
 SEcKo5NiuJebMm19XVl/c6dcb3CZ8IfyRmoI4SyKKlBYgMZQnP0xfkLf9ETQiXdPizQC7/
 Bm38gEfLvfwVnzZUlCsotwV3tIvufBU=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-ZNT8huLkN2iKYO1dDW14KQ-1; Wed, 2 Dec 2026 13:48:06 +0000
X-MC-Unique: ZNT8huLkN2iKYO1dDW14KQ-1
X-Mimecast-MFC-AGG-ID: ZNT8huLkN2iKYO1dDW14KQ_1796219285
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f04580de55so77465515ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:48:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219285; cv=none;
 d=google.com; s=arc-20260327;
 b=QyigmtrD29t0B69CNILAR+B9CZLtiahFfRKxtcpkaZvMrb2GPRcJcbvRbZkCj7VcDK
 ePdeeCd7fdEbKxPqvVqgijnFCOtQsZaIsFdAaA7Gl8AtIOI9hny3pfVoz4FEyQNvr76x
 bcOHA0nWNxOS4/X8USkCkOmeS5n7Ghx7ZJ7jgIiQXbJO1F0duBU27hpYkvh2D/M2GCbk
 bDmHUOVM+Gd2+BIt6lKx+FZQEAFuebjFHqIPvjWX83kCbREkFPYyTnb7UXjs2YRMIbIz
 c6wmeS/cj3nWybVEf6jEsbJlUTJJjUUUlbqylcNPYqYCbTqAXbqMNIa5P4FG0jdyojQ4
 O54Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=reZtHi1aMOQzgLNRtE3ElXWxCEVo7KVhQlTscL094Bw=;
 fh=Axw69BLJIcXJ5TDGvYeLz7PdBt8bLaVTWMH/48vBhoo=;
 b=Xfeyi8XHQf4HW7FsOqFOQO6vfOxhMviCm1HpWqspLSc0tqltalVvavoFvsYO4wj/TZ
 JyeDW7HUgdyZyI/pBy662w62S1r6MpQ+Bk+1bdaiP9QeVIzU162scIm503NgV3DuQeD+
 g+fhCghfqJevb1IzxExjWsZOot3lfZMIksPIOu5Iq89KNtAtYlDcohr4qtoPM6vm5gKp
 JOmMosFAZ67JYLO2B06mZXJeeYd7aZbr7EnLeROxE+2vCQEqPv4wKk6ATIv7RlLN80E7
 1IYFYc8bzXVh8Ud+CcRtSLUUwGP0oZ6LjhXNfk3o5vfLNs3pZflfShEg6Aclf63XsLAn
 c6Sw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796219285; x=1796824085; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=reZtHi1aMOQzgLNRtE3ElXWxCEVo7KVhQlTscL094Bw=;
 b=dUdR/o6TUe9B27+f2Jde6BipwvWuM3Rk6b6tl1wlEHxxZhHkUJ82yUfBrNKQCcc0zA
 MEi7pBO/Y0lIm1aVHv/CkGZMdw3EIwbr1y9fjzmYHEJetYx370t71MqDf2/Wn91n3v+v
 TLviwzvhHopwbsGB+7d6GpbgbyVXSpTQkRnWogUmGc4Lsh92tp6hGY4PJU1cyRF442wL
 Ez4bNe8VZXLBTETiOr7y6jbOB+ES11RxjkuE7zpY52TubB6gcDtIyipql70pK56VDJKz
 yzzUPDsKDERjS+NemuW90aMwy5tpeokHeWmf66h+xjSlHpBFpDBiw8YJXh25VJErFERI
 PrFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219285; x=1796824085;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=reZtHi1aMOQzgLNRtE3ElXWxCEVo7KVhQlTscL094Bw=;
 b=TQ8+WsWzNYixw8spweHZyAHz4SuJ5ZVooLeCSXFRuOJ+DvFJsZGhCoV3CppTGJ4kBv
 BNmjPjWl8PyOK6WGHv0Do8GcMnqnT18c9nKk0HnU+cuZzZwVD7PAi2OIMAQ4y5Ce+p1y
 RaFC1GbuLUvOP44sBnEhbAkPvtX9+cEZ19y8uUbOK4ZBKDebDijHOkug4XRsZ1z76Oil
 VgzeRDt8u3plUcucRgODnFf79qecyHv5qm2va0Z/tk8IudQlBqtApUVkRa8be6iX0kiL
 NVXs0X5Y1NAdn3/6YTDnF2Fe6LsXLi5jJojWMv8L7jJRx4RljwCFmkfr8OAo9X6w5+X2
 LMtw==
X-Gm-Message-State: APuU4Z/ptlLvCXLIdYYZWEe/qq27YchOr2JVCCNlP+RrtDDtjm0qTCyk
 owYCVz94d1md+MOvINCApHjF10VXT2+zMa6PAZ3iVaCSVFAgsuscw3eB56ifi57Dj/1QqjdgmXQ
 eG5RWq8ZqEAlyrLdGuCnkDbfUGqFiPh4Tsp1zUgqIG/mezO3vWGQCUntfanbQsrcL0/DdaPzKNj
 A1sV7CFqu5AWVabxQCX1A8Pn4cvMp9Bv4=
X-Gm-Gg: AZFdTZcEBON4iN+D9Pzeqz0qLANOSDiV+54TNc7dmKG8jJpYIlmA6s9rMyS08gydEj4
 3/UBgQMNxOkvi7W/NEZnhZD0Rk2mJ5WHKoTmkqfEoIAOdy9g/p8I7KbAVnpEPIcdrKL+oLA+HOv
 PpICMHw+H1BGvhvGZvNlN4IYM0uwPTDoI7604TS2D8/Zfiyys1jvawGsaz4L6DXMIiueniOw3dz
 MTQgrQieh4s39VSmr5wQ2qa8AMjvCg2lyYl3WK4XLgd0key4tfF7wOGZLZ10ZM1tQyCx95eTriM
 eA==
X-Received: by 2002:a17:902:db08:b0:2e9:5ed2:c394 with SMTP id
 d9443c01a7336-2f03f1ba92amr447487345ad.44.1796219285122; 
 Wed, 02 Dec 2026 05:48:05 -0800 (PST)
X-Received: by 2002:a17:902:db08:b0:2e9:5ed2:c394 with SMTP id
 d9443c01a7336-2f03f1ba92amr447487105ad.44.1796219284538; Wed, 02 Dec 2026
 05:48:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202134446.2060496-1-daoen.zeng@gmail.com>
 <20261202134446.2060496-2-daoen.zeng@gmail.com>
In-Reply-To: <20261202134446.2060496-2-daoen.zeng@gmail.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 2 Dec 2026 17:47:52 +0400
X-Gm-Features: Aa3M54q5O_K2_u5SzHqg6zf95Zah1Pq-3O0K1PhsiLH5mv-KTPPAsxqU-eDJ2wk
Message-ID: <CAMxuvaw0EUo3sc3_RJpPF2yNt-s3xd49cXAezPKf+Yy4G+-Aag@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] audio: clean up audio backends on exit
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

On Wed, Dec 2, 2026 at 5:45=E2=80=AFPM Daoen Zeng <daoen.zeng@gmail.com> wr=
ote:
>
> A device can keep a reference to its audio backend (e.g. through its
> audiodev property), and an open voice keeps a reference to the backend
> too.  For that reason audio_cleanup() cannot rely on object_unparent()
> to run the backend's instance_finalize() before the process exits: the
> backend may outlive the audio subsystem and never finalize.  This is
> what leaves a WAV output file with an unfinalized header on a normal
> QEMU exit.
>
> Add an optional AudioBackendClass::cleanup() method and
> audio_be_cleanup() to dispatch it.  In audio_cleanup(), walk the direct
> children of /audiodevs and clean up each backend before calling
> object_unparent(), so backends can finalize buffered data while their
> subclass state is still valid.
>
> Implement the method for the WAV backend: wav_flush_out() rewrites the
> RIFF and data chunk sizes from the bytes written so far, then restores
> the file position so later writes keep appending.  wav_fini_out()
> reuses it before closing the file.  The flush only updates the file
> header; it does not close the stream or tear down voices.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5047
> Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  audio/audio-be.c     |  9 ++++++++
>  audio/audio.c        | 17 ++++++++++++++-
>  audio/wavaudio.c     | 51 ++++++++++++++++++++++++++++++++++++++------
>  include/qemu/audio.h |  3 +++
>  4 files changed, 72 insertions(+), 8 deletions(-)
>
> diff --git a/audio/audio-be.c b/audio/audio-be.c
> index ee065fa496..3f43f5c094 100644
> --- a/audio/audio-be.c
> +++ b/audio/audio-be.c
> @@ -261,6 +261,15 @@ AudioBackend *audio_be_new(Audiodev *dev, Error **er=
rp)
>      return be;
>  }
>
> +void audio_be_cleanup(AudioBackend *be)
> +{
> +    AudioBackendClass *klass =3D AUDIO_BACKEND_GET_CLASS(be);
> +
> +    if (klass->cleanup) {
> +        klass->cleanup(be);
> +    }
> +}
> +
>  static const TypeInfo audio_types[] =3D {
>      {
>          .name =3D TYPE_AUDIO_BACKEND,
> diff --git a/audio/audio.c b/audio/audio.c
> index 6f10ee470e..56f9e1c513 100644
> --- a/audio/audio.c
> +++ b/audio/audio.c
> @@ -55,11 +55,26 @@ static Object *get_audiodevs_root(void)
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
> +    Object *root =3D get_audiodevs_root();
> +
>      default_audio_be =3D NULL;
>
> -    object_unparent(get_audiodevs_root());
> +    /* FIXME: Workaround for devices not being unrealized properly on ex=
it. */
> +    object_child_foreach(root, audio_cleanup_backend, NULL);
> +    object_unparent(root);
>  }
>
>  void audio_create_default_audiodevs(void)
> diff --git a/audio/wavaudio.c b/audio/wavaudio.c
> index d247dd3ffe..0dd3801c1b 100644
> --- a/audio/wavaudio.c
> +++ b/audio/wavaudio.c
> @@ -136,39 +136,64 @@ static int wav_init_out(HWVoiceOut *hw, struct auds=
ettings *as)
>      return 0;
>  }
>
> -static void wav_fini_out (HWVoiceOut *hw)
> +static void wav_flush_out(HWVoiceOut *hw)
>  {
>      WAVVoiceOut *wav =3D (WAVVoiceOut *) hw;
>      uint8_t rlen[4];
>      uint8_t dlen[4];
>      uint32_t datalen =3D wav->total_samples * hw->info.bytes_per_frame;
>      uint32_t rifflen =3D datalen + 36;
> +    fpos_t pos;
>
>      if (!wav->f) {
>          return;
>      }
>
> +    if (fgetpos(wav->f, &pos)) {
> +        error_report("wav: fgetpos failed: %s", strerror(errno));
> +        return;
> +    }
> +
>      le_store (rlen, rifflen, 4);
>      le_store (dlen, datalen, 4);
>
>      if (fseek (wav->f, 4, SEEK_SET)) {
>          error_report("wav: fseek to rlen failed: %s", strerror(errno));
> -        goto doclose;
> +        goto restore;
>      }
>      if (fwrite (rlen, 4, 1, wav->f) !=3D 1) {
>          error_report("wav: failed to write rlen: %s", strerror(errno));
> -        goto doclose;
> +        goto restore;
>      }
> -    if (fseek (wav->f, 32, SEEK_CUR)) {
> +    if (fseek(wav->f, 40, SEEK_SET)) {
>          error_report("wav: fseek to dlen failed: %s", strerror(errno));
> -        goto doclose;
> +        goto restore;
>      }
>      if (fwrite (dlen, 4, 1, wav->f) !=3D 1) {
>          error_report("wav: failed to write dlen: %s", strerror(errno));
> -        goto doclose;
> +        goto restore;
> +    }
> +    if (fflush(wav->f)) {
> +        error_report("wav: failed to flush header: %s", strerror(errno))=
;
> +    }
> +
> + restore:
> +    if (fsetpos(wav->f, &pos)) {
> +        error_report("wav: failed to restore file position: %s",
> +                     strerror(errno));
> +    }
> +}
> +
> +static void wav_fini_out(HWVoiceOut *hw)
> +{
> +    WAVVoiceOut *wav =3D (WAVVoiceOut *) hw;
> +
> +    if (!wav->f) {
> +        return;
>      }
>
> - doclose:
> +    wav_flush_out(hw);
> +
>      if (fclose (wav->f))  {
>          error_report("wav: fclose failed: %s", strerror(errno));
>      }
> @@ -184,10 +209,22 @@ static void wav_enable_out(HWVoiceOut *hw, bool ena=
ble)
>      }
>  }
>
> +static void wav_cleanup(AudioBackend *be)
> +{
> +    AudioMixengBackend *s =3D AUDIO_MIXENG_BACKEND(be);
> +    HWVoiceOut *hw;
> +
> +    QLIST_FOREACH(hw, &s->hw_head_out, entries) {
> +        wav_flush_out(hw);
> +    }
> +}
> +
>  static void audio_wav_class_init(ObjectClass *klass, const void *data)
>  {
> +    AudioBackendClass *be =3D AUDIO_BACKEND_CLASS(klass);
>      AudioMixengBackendClass *k =3D AUDIO_MIXENG_BACKEND_CLASS(klass);
>
> +    be->cleanup =3D wav_cleanup;
>      k->max_voices_out =3D 1;
>      k->max_voices_in =3D 0;
>      k->voice_size_out =3D sizeof(WAVVoiceOut);
> diff --git a/include/qemu/audio.h b/include/qemu/audio.h
> index cff8a334f3..15670c1c40 100644
> --- a/include/qemu/audio.h
> +++ b/include/qemu/audio.h
> @@ -71,6 +71,8 @@ typedef struct AudioBackendClass {
>      ObjectClass parent_class;
>
>      bool (*realize)(AudioBackend *be, Audiodev *dev, Error **errp);
> +    /* Called before object_unparent() and must not close voices or stre=
ams. */
> +    void (*cleanup)(AudioBackend *be);
>      const char *(*get_id)(AudioBackend *be);
>      SWVoiceOut *(*open_out)(AudioBackend *be,
>                              SWVoiceOut *sw,
> @@ -112,6 +114,7 @@ typedef struct AudioBackendClass {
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

