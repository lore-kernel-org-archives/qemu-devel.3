Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BB3606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VUs2Dats
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYk8c-0006Dw-W4; Wed, 02 Dec 2026 08:12:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xYk8b-0006DD-1k
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:12:45 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xYk8Y-000774-Ov
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:12:44 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-3866a784546so18069281eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:12:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796217161; cv=none;
 d=google.com; s=arc-20260327;
 b=O3jLz2zQjonkFZnNii+4UPMQTpXwD8V15ho6aO8t407NIRKiJeBE2r8x8BEG74BU6I
 j6nUuDPjECScl+h3myBgcgx6yGbzB0mBFJbSzgzgFXkvfdP+8aee6d7OIp4CIsFL5eAp
 104rfFAEC/jP5kTdLhuEY+2537RhGjMj3w3EUVzwHAHBpW2wTeDvZ3X7hz3ibRGF/ZmO
 AFuVi1cb/TSUmUWjQxwpy3pWixg0/WfU1FGpFz9UgDbl66aH5OaACSUCfS5evAqscJyw
 hMmHKqd+c6i3qaSKK/ZVlQlUBWtkt3unxgvzPAMwmx1W1oQn6ZIDNJcq2yhmrRy72tG0
 c1Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xDfq6akR4mFdEPoHBHOvYy1N+k8yP3PknPVcjUc7H5E=;
 fh=Axw69BLJIcXJ5TDGvYeLz7PdBt8bLaVTWMH/48vBhoo=;
 b=JQD5/EoVhYhKzKdOzCFSK8kXUpQPst4BpE1Kv2aCdyGhZwWC5QDtHBBlUpZbhTZtmG
 1tRi8AqvIVwZv4GPi/Xx5xp+9KiFW+g3eoeUcGc15rXgDwfb5b32Pd+exeNVIs3GjAOq
 ilaoPPdwl2lASlPlanEHa5BiDaKsa49AwwBQV3IznTCLRi9VCeYwMx/JEn4IcaRyWIXf
 7wgaP9iye02tCVm89p3zQAQJR05BnF2blmBgakqycqtinU4XWiGynFYCaA0bcJke2RGE
 KO4aTggg1A/6FoAYQzUJCu3a6RN6CreUHomSAFxgIehaZI+Ic8Vx3onYOTUWQaPUVCH6
 fhCQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796217161; x=1796821961; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xDfq6akR4mFdEPoHBHOvYy1N+k8yP3PknPVcjUc7H5E=;
 b=VUs2DatsPZh7HEWFHwrKcleIZucAy4GE3fSTrpBmafTiNuFbKMbNay101qtpLZzG8q
 5x1bbiZ0dH+sscMzQ9CiEADy4oLB88OMGWDcbomyD9ybeUAfvUs/1A6X+bMw8pfVSyWl
 mkStpGMArmOqK4Dy71ADwMl45WPTbqWBmfdmkp/r4slzc8+nNcLGcwLb576o5CK08+UO
 pnZbiEkrf8fNEpxtIbGakmiw4Pe5R9LKLaceGuvC+RxRNZPqjGx6KNJagg6YDZ8b6QQr
 Nz5kx1lbGuOxtl+R7qxAWor7IsQEG5Kf0hb3vNdZmjDca0PbP3zhw4I27DCc1lXvLXIo
 ePcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796217161; x=1796821961;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xDfq6akR4mFdEPoHBHOvYy1N+k8yP3PknPVcjUc7H5E=;
 b=Ky/ZOiVvQDTaXqnhDDUbp7VpYNJROSmhZ7TSNMxR8/+7qWjWmDLSEeP29R6h57y+Bw
 qWY7SGH1jD7MRgMZifuFG+uWlaqzrhPAo7oibjnOh9+M0UhGefrYK/MwxsP7M/mVPAEL
 CCOTI1I30CxwTqlD+NMi6EHRgzszuT3tKKiDgPHG5dk6137Ru3fy5ZsDEQRJBR0y/JiI
 5QV1ZbXWsdRveYcQT7rsS0Fx/BxyB4W+v1DykYJ+J4AaFaAcEkwu7CC6KYF0tnO/OCbw
 fExKQ0io1s7LgoaklXmFJZu5vhRorBx03ys0t/kKJBEpFq1c9FlK4Ri79z6iRfRteSDa
 noYQ==
X-Gm-Message-State: APuU4Z+90JiHI59NhHDDOsCzckdzJu4p5Nty0lLR4jHHLqp6o56Lts85
 +LhCfHUuqrwP0qo0ovpLIiMAmsrf2Agw6jkNtV/KMl4Q7whCHPIPfYmxgQqTdF57OBl3+oGPoXY
 XHnbv7nV7zJspt0U39ujYIfnpmjfXTnY=
X-Gm-Gg: AZFdTZf+DH9LhPHt9E+OhloO3PYuxGWB4BSEgmnlJyTGyORV1REZqze1No7PWf2zOgv
 lzqMZehvsT1vFqlJKqdZGGzVrONNHRPAZIR7USA79vuX2XNb37VPmT+y2UlUZcO/FmQv0h2dpPr
 R2+rA4eUyDdSsBfLxSp7Wy91CGGwS0465vGrxtCiXpX4IDIL67a5cjnbmNEwSWBGoAVnVX7jp+N
 qtw3Xq7YX5fOszB9Cjz55aJZeUr2EVwnebumYkB6SpNuB3jJBb0pvIIdjgOxMJIZ+hcBXEnQILF
 NDm9RjLZ60F3w4jUoJVEfs2sMWDCfvWzSr0DsQpQs7s7egYdWkvvyi4lyBffLnvkrgO/Dyd1AMo
 cOxjwKiEJc6EZGoGrS4enxKdBe61nbDRdTboL
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id
 5a478bee46e88-386b1004ac7mr34730375eec.11.1796217160538; Wed, 02 Dec 2026
 05:12:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202091842.1469600-1-daoen.zeng@gmail.com>
 <20261202091842.1469600-2-daoen.zeng@gmail.com>
In-Reply-To: <20261202091842.1469600-2-daoen.zeng@gmail.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 2 Dec 2026 17:12:28 +0400
X-Gm-Features: Aa3M54qCRYtk6JSqqYDG3nrvHc5fFr6Rr2LbLPyOYSelXns8ceF3jlkrzut0ciY
Message-ID: <CAJ+F1CJYJ=EHPee=w1MRqY2Ma=8xNp09Cw8Y1vfquUPz0cP=4g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] audio: flush audio backends on exit
To: Daoen Zeng <daoen.zeng@gmail.com>
Cc: qemu-devel@nongnu.org, kraxel@redhat.com, farosas@suse.de, 
 lvivier@redhat.com, pbonzini@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x132a.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.249,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Wed, Dec 2, 2026 at 1:20=E2=80=AFPM Daoen Zeng <daoen.zeng@gmail.com> wr=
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
> Add an optional AudioBackendClass::flush() method and
> audio_be_flush() to dispatch it.  In audio_cleanup(), walk the direct
> children of /audiodevs and flush each backend before calling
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
> ---
>  audio/audio-be.c     |  9 ++++++++
>  audio/audio.c        | 16 +++++++++++++-
>  audio/wavaudio.c     | 51 ++++++++++++++++++++++++++++++++++++++------
>  include/qemu/audio.h |  2 ++
>  4 files changed, 70 insertions(+), 8 deletions(-)
>
> diff --git a/audio/audio-be.c b/audio/audio-be.c
> index ee065fa496..f0315e5c8e 100644
> --- a/audio/audio-be.c
> +++ b/audio/audio-be.c
> @@ -261,6 +261,15 @@ AudioBackend *audio_be_new(Audiodev *dev, Error **er=
rp)
>      return be;
>  }
>
> +void audio_be_flush(AudioBackend *be)
> +{
> +    AudioBackendClass *klass =3D AUDIO_BACKEND_GET_CLASS(be);
> +
> +    if (klass->flush) {
> +        klass->flush(be);
> +    }
> +}
> +
>  static const TypeInfo audio_types[] =3D {
>      {
>          .name =3D TYPE_AUDIO_BACKEND,
> diff --git a/audio/audio.c b/audio/audio.c
> index 6f10ee470e..32e73360e9 100644
> --- a/audio/audio.c
> +++ b/audio/audio.c
> @@ -55,11 +55,25 @@ static Object *get_audiodevs_root(void)
>      return object_get_container("audiodevs");
>  }
>
> +static int audio_flush_backend(Object *child, void *opaque)
> +{
> +    AudioBackend *be =3D (AudioBackend *)object_dynamic_cast(child,
> +                                                          TYPE_AUDIO_BAC=
KEND);
> +
> +    if (be) {
> +        audio_be_flush(be);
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
> +    object_child_foreach(root, audio_flush_backend, NULL);
> +    object_unparent(root);
>  }
>
>  void audio_create_default_audiodevs(void)
> diff --git a/audio/wavaudio.c b/audio/wavaudio.c
> index d247dd3ffe..697244ca52 100644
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
> +static void wav_flush(AudioBackend *be)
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
> +    be->flush =3D wav_flush;
>      k->max_voices_out =3D 1;
>      k->max_voices_in =3D 0;
>      k->voice_size_out =3D sizeof(WAVVoiceOut);
> diff --git a/include/qemu/audio.h b/include/qemu/audio.h
> index cff8a334f3..4e7e4e9fd8 100644
> --- a/include/qemu/audio.h
> +++ b/include/qemu/audio.h
> @@ -71,6 +71,7 @@ typedef struct AudioBackendClass {
>      ObjectClass parent_class;
>
>      bool (*realize)(AudioBackend *be, Audiodev *dev, Error **errp);
> +    void (*flush)(AudioBackend *be);

"flush" is a bit overloaded - I think I would rather call it
"cleanup", since it is only meant to be called from the clean up path.
I'd also document that it is called before object_unparent() and must
not close voice/streams. I'd add a FIXME not that this is a workaround
because devices are not unrealized properly yet.

otherwise, lgtm

>      const char *(*get_id)(AudioBackend *be);
>      SWVoiceOut *(*open_out)(AudioBackend *be,
>                              SWVoiceOut *sw,
> @@ -112,6 +113,7 @@ typedef struct AudioBackendClass {
>  bool audio_be_check(AudioBackend **be, Error **errp);
>
>  AudioBackend *audio_be_new(Audiodev *dev, Error **errp);
> +void audio_be_flush(AudioBackend *be);
>
>  SWVoiceOut *audio_be_open_out(
>      AudioBackend *be,
> --
> 2.47.3
>
>

