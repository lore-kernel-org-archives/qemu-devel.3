Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69369606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GqoCv7//;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IURU2kW6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkhy-0003Qe-GA; Wed, 02 Dec 2026 08:49:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYkho-0003OG-NE
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:49:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xYkhm-0007p2-JO
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:49:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796219344;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=EBOAjgkQeiccMGElp7bkcBkXXo8BpI03zYcybmlwI0Q=;
 b=GqoCv7//WwVVddBWxl/PTCuSW37Sp6ZQjImiSAOVjrLg1EgCK7IzAMUH99nc4Ajqxk/8lL
 1fT2U+nUDZxZYXr01UVC4K0z6zx3NQL9zO10Z1nbsIv5pakfSZG58Y8I0kDl6PWqJ3Exyl
 4ecN+G3gq/LOp8ZMYgbvhoq2ys/W+NY=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-550-s-wQw5rQPSeWM6hxemo2bg-1; Wed, 2 Dec 2026 13:49:02 +0000
X-MC-Unique: s-wQw5rQPSeWM6hxemo2bg-1
X-Mimecast-MFC-AGG-ID: s-wQw5rQPSeWM6hxemo2bg_1796219342
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-cdea3a64d1bso7175527a12.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:49:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219342; cv=none;
 d=google.com; s=arc-20260327;
 b=TgcafmhFk154k2Hn0IIZDwtaEesT8wXnqCjAxsNixvGdRWy7W2LThlo8lHaFvoxFqd
 VFN6GakdCCJfA87PuNC+ajyTsUDJpdkJFXNq9thvdML2V4XG3u9ix9jRIHhlU1UnsZVt
 z8D0A9z60yyGkvj6rlrLC9hiP8pko8VeNxcTjlQpzHK9k9HImXDZGjLFTgpwbURLES2z
 0o0rwXAdlw9BxUVumjkg56MEwbH4kZLgRYj+oBVSA3SueP1T7mbJDVjqevI2ZUI5KQJh
 O72QwML8PxKwdPhTueJMfcpR/JZLY5QYZP9ROJyQM4mgSUGqwH1hKXeiu6KqD1y6el+d
 d2hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=EBOAjgkQeiccMGElp7bkcBkXXo8BpI03zYcybmlwI0Q=;
 fh=Axw69BLJIcXJ5TDGvYeLz7PdBt8bLaVTWMH/48vBhoo=;
 b=DY4Ys/3havIRwT3Id9OR/LSE5DpXid1UWcFC2Q/i9mK+nwyWqvbQY+4aCWz+kx19ID
 cl0sr0L9zo5bNu99dMAcsL0zOULUTQJ1u6QluXNUXAALNE5JUI4KN0xeRrznCMu61BlF
 Pb83byvQCP1IxQ4fecZ3ebzBUayvHC3ZKpKQ/eo/n/m1CcWOxL34zmLjxRHlYaQFd18g
 6VVOJ9Nz348DR1rrkRpWV/SQecHnca/OVvSIh5fniRqgtWOIIWo/XFImqiR7026iLJHM
 aKlK9M5qEWzMHkjlnr3Tb+wxt9AMpcaJocj0IyglYXbpOhot29GSI5wyFNKVIfC6EBY4
 KOvg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796219342; x=1796824142; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EBOAjgkQeiccMGElp7bkcBkXXo8BpI03zYcybmlwI0Q=;
 b=IURU2kW61geB1wv3r6TcT2NW+g+DexzMjfYAAOqTx06vVZSb+/Xw0hDjTSmLpOAKgx
 CoRg8XmiJv/4g+DYEw8KgPbDMg+cv6wATF8SCHLdwldULYfPk+3/QrwugEb/xmSRQECX
 E/8g3t7OKFPb6PSlyR9rXnRKZYgTw4jUTUbFpO1lVx/on0HOt6U0nI+VhKR6T3p48VYn
 vMb1V9h+zuYe2R6KYDJ+3AUSeN5x0UYhIPT7GhsHrEvN1Q4hsXW+sISqFwjMealykRnQ
 kr+1kjCU5JF0lz5yRUuATC3KWYQlEpFtHT1kGDH2PsBOKt3dnc8XLZyZ2IzY/YOxP4Lq
 j4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219342; x=1796824142;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EBOAjgkQeiccMGElp7bkcBkXXo8BpI03zYcybmlwI0Q=;
 b=BL1okOyr3TonXZpCTZgMwHbzVEO6plks5S+ttWsa9OuhfvHBJamMBYIbb8pH9gftuI
 LqXqyHh2cH2FxqQUCaPfjdRfGDYJOghk5UpJl/Ogg+O3ESQBUc9HC+H1q+bQy3JJpsrk
 Bl6rHpiRlE/QcA8gW0X6xBCoPkEYH62aUPKvBXRzIUgPjkiG2hYXs/lkFxX3eGOipcWd
 otzyPXGGycya+hlBY0tHj/SIIdy6KNZFMO//FpdPVQsEWOqlVIsY78ggHqRTAbw75rOM
 A2ZVtoVbowGTm5/+vHQuZv2MuU+Uor7AGZ0LrRZxNSZGJtoQQ+GZ8wG7U53CJMCtKIm4
 +ydg==
X-Gm-Message-State: APuU4Z8qTeiILl/YY4BZfDjeewucu6n5pUYF8PTz5jdFbLdsoLcofwT3
 k1kM2tOTPLUgSULTsZogOIQePeN7BNVJ6E+CNpXQYWwo3/TupD8+aQFXBxL6pf+gCdm6KvHnTac
 nzBQLLfQR+KcDmiLuvxW8rbobE+DB0LGPMtTLSUy513OubjGC5S+sCAAvrF6rPjP6xGohGo+Mxi
 v2kElFb3WqZUFYir6gDVMhrehRMG3toKM=
X-Gm-Gg: AZFdTZdoMkFkEhjILzo2FS5bBbdooYcfjab4F5ga/pLBcLU1UxfXb1PYkDcQ+jsfM9E
 9jBDbaVgo0hPZ1m8vyTsYeTAZENvbSkzoR+F+6HgmzRJlmXYcS8MiZTNQSG7rj0bcgGHxTVpWCw
 29r5BkAu4fHWKxDoWzu5pk1TSYoVeTrGtkko4XllqvyPcok/ptzaQlZnemeEbDnUtwRdfY60eeu
 ZSEXoytcpIw9bvZylnj/TQ02xC3AX1eLaxfXx3vvBYIW7mqaOPtMyGIoZrZBshdP5I2XrDWv/aJ
 Ug==
X-Received: by 2002:a17:903:1a68:b0:2e9:4175:3077 with SMTP id
 d9443c01a7336-2f03f0fdaddmr416303025ad.15.1796219341751; 
 Wed, 02 Dec 2026 05:49:01 -0800 (PST)
X-Received: by 2002:a17:903:1a68:b0:2e9:4175:3077 with SMTP id
 d9443c01a7336-2f03f0fdaddmr416302785ad.15.1796219341241; Wed, 02 Dec 2026
 05:49:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202134446.2060496-1-daoen.zeng@gmail.com>
 <20261202134446.2060496-3-daoen.zeng@gmail.com>
In-Reply-To: <20261202134446.2060496-3-daoen.zeng@gmail.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 2 Dec 2026 17:48:50 +0400
X-Gm-Features: Aa3M54p9Zm2AGWXv5hcPTUNT5es-BPCJOKUFAGRXQh1xCUQO7w9-5LXbFQhV3Ec
Message-ID: <CAMxuvawU+yATkGvUsLmA7fXQhp-h_Xt3qZRorcUMKB7-VML+2A@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] tests/qtest: add test for audio cleanup on exit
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:45=E2=80=AFPM Daoen Zeng <daoen.zeng@gmail.com> wr=
ote:
>
> Add a qtest verifying that quitting QEMU with an active WAV audiodev
> and an AC97 device flushes a valid WAV header on exit: the file must
> be exactly 44 bytes, with a RIFF chunk size of 36 and an empty data
> chunk.  Without the exit-time flush the RIFF size is still 0.
>
> Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>

Acked-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  MAINTAINERS                      |  1 +
>  tests/qtest/audio-cleanup-test.c | 50 ++++++++++++++++++++++++++++++++
>  tests/qtest/meson.build          |  1 +
>  3 files changed, 52 insertions(+)
>  create mode 100644 tests/qtest/audio-cleanup-test.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc4389..52193a1591 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3247,6 +3247,7 @@ X: audio/spiceaudio.c
>  F: include/qemu/audio*.h
>  F: qapi/audio.json
>  F: tests/audio/
> +F: tests/qtest/audio-cleanup-test.c
>
>  ALSA Audio backend
>  M: Gerd Hoffmann <kraxel@redhat.com>
> diff --git a/tests/qtest/audio-cleanup-test.c b/tests/qtest/audio-cleanup=
-test.c
> new file mode 100644
> index 0000000000..201a5d79d1
> --- /dev/null
> +++ b/tests/qtest/audio-cleanup-test.c
> @@ -0,0 +1,50 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +#include "qemu/osdep.h"
> +#include "qemu/bswap.h"
> +#include "libqtest.h"
> +
> +static void test_wav_cleanup_on_quit(void)
> +{
> +    g_autofree char *path =3D g_build_filename(g_get_tmp_dir(),
> +                                             "qtest-audio-cleanup-XXXXXX=
",
> +                                             NULL);
> +    g_autofree char *data =3D NULL;
> +    gsize size =3D 0;
> +    QTestState *qts;
> +    int fd;
> +
> +    fd =3D g_mkstemp(path);
> +    g_assert_cmpint(fd, >=3D, 0);
> +    close(fd);
> +
> +    qts =3D qtest_initf("-M pc -nodefaults -S "
> +                      "-audiodev wav,id=3Dwav0,path=3D%s "
> +                      "-device AC97,audiodev=3Dwav0",
> +                      path);
> +    qtest_qmp_assert_success(qts, "{'execute':'quit'}");
> +    qtest_wait_qemu(qts);
> +    qtest_quit(qts);
> +
> +    g_assert_true(g_file_get_contents(path, &data, &size, NULL));
> +    g_assert_cmpuint(size, =3D=3D, 44);
> +    g_assert_cmpmem(data, 4, "RIFF", 4);
> +    g_assert_cmpuint(ldl_le_p(data + 4), =3D=3D, 36);
> +    g_assert_cmpmem(data + 8, 4, "WAVE", 4);
> +    g_assert_cmpmem(data + 12, 4, "fmt ", 4);
> +    g_assert_cmpmem(data + 36, 4, "data", 4);
> +    g_assert_cmpuint(ldl_le_p(data + 40), =3D=3D, 0);
> +
> +    g_assert_cmpint(g_unlink(path), =3D=3D, 0);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +    g_test_init(&argc, &argv, NULL);
> +
> +    if (qtest_has_machine("pc") && qtest_has_device("AC97")) {
> +        qtest_add_func("/audio-cleanup/wav-quit", test_wav_cleanup_on_qu=
it);
> +    }
> +
> +    return g_test_run();
> +}
> diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
> index 6e2938d913..95316bcf4e 100644
> --- a/tests/qtest/meson.build
> +++ b/tests/qtest/meson.build
> @@ -103,6 +103,7 @@ qtests_i386 =3D \
>    (config_all_devices.has_key('CONFIG_VIRTIO_BALLOON') ? ['virtio-balloo=
n-test'] : []) + \
>    (config_all_devices.has_key('CONFIG_Q35') ? ['q35-test'] : []) +      =
                    \
>    (config_all_devices.has_key('CONFIG_SB16') ? ['fuzz-sb16-test'] : []) =
+                   \
> +  (config_all_devices.has_key('CONFIG_AC97') ? ['audio-cleanup-test'] : =
[]) +               \
>    (config_all_devices.has_key('CONFIG_SDHCI_PCI') ? ['fuzz-sdcard-test']=
 : []) +            \
>    (config_all_devices.has_key('CONFIG_ESP_PCI') ? ['am53c974-test'] : []=
) +                 \
>    (config_all_devices.has_key('CONFIG_AMD_IOMMU') ? ['amd-iommu-test'] :=
 []) +             \
> --
> 2.47.3
>
>

