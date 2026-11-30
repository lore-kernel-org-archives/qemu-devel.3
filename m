Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738DA606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f5dAugKf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1dG-0007ZA-F1; Mon, 30 Nov 2026 08:41:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xY1dE-0007Ya-HB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:41:25 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xY1dC-0004jg-Fg
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:41:23 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso100564755e9.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046079; cv=none;
 d=google.com; s=arc-20260327;
 b=KwNOnYVto1Rwl6ZeowwUbgdb9dOF6UW/rixnWuj5pJBhqIjn9/iMv0Pi4R24LYBl/8
 ILLJEXETCHk1cGptUNOisq7y6zQC/0JNmU5GVerg5ujma4AzaUKD7E71mmeP8KikhjbF
 RIMcHn26jBmdVuqaXbwQnaE16IEmyya2GQ87WRANjIcT4gawnvAQ54ruupDOrgQ84dwA
 RVSVp4cGt55d1Bp2w+VhoAHbMgR+m3mIbC3rHQZb7QAyelgKyhavF4Hwldn8vHXrmcS4
 7u2geQ5MvTQcRDb5MHzoltfC+k6VvzTxZmilmkSQP1gbse5qFZx+a8A7/UsQ2Rq4fXKW
 3UiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+wNuktv574uNcenUWxDSxwKbOcpYfF9EwqZzUKya0Lc=;
 fh=5awu5RufI4lykyPRHU5J3x55E327QWTVDBEfAnPXyLs=;
 b=oQD+NxeQMdp7RwnugV0oou8uV/9QIR5US4A6NqD8xfTJ7PBBA+sh8r4NwgNU52dM0z
 /DzOnzjFBT+UYdI39lv3n6IhEKjd74xmftam3+ZRkmpnKDFKfL6f3Q34QOuWmrGrhR7m
 +/8Co62tL3wXga3gj4OMrQZ/hNi4lng3QJlmHRrUcxVNC4a6zORI88nGnehG6DM6HZVu
 L9Q8ZXYrCs/NmHGj7GFW2adGylFXnT/ToAnhWjNqyo6ANEbg0YO/R+XLjk0nV1nJFk5d
 uiJzqlOGEdh4HqZWS8LKC4IXHPkz7aTrZe15I1xV9r+KyWPMJa6T45oJ0QMkDssjQ3+n
 EEXw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796046079; x=1796650879; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+wNuktv574uNcenUWxDSxwKbOcpYfF9EwqZzUKya0Lc=;
 b=f5dAugKfj2ADOSHFF9WHLXuJV48Z9gsDwJRI9ALbYs+tMtRy0SFtrpW7azKj2kYLse
 idzObPOD52XRswQLdtThWM3EL+GBToN3fP0ZmR5FrhB0GFSB92F0VV23+VBecZyR0Rwz
 qrw2R6OBXc4vt9lMD7neqUTUlSc3a38zwqxZBluXvj78Hbt2qNbSNjhypnbytyaz0wTM
 qgLll2WBQF8iLCUu/31IFP00ebqofEaQ8E/dYLhffSD2Fn+8QdgiISXHjS9HGZbCVbYe
 WWdMprYyoiFITACtDxgROZqTyJbRXryqwfF5z0pveX2eZg9iKZy2g1Mk8o6Q2Ub3qeQ1
 R6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046079; x=1796650879;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+wNuktv574uNcenUWxDSxwKbOcpYfF9EwqZzUKya0Lc=;
 b=S56AdHr5fHvA79+SQQhb3laVWzdsTY3ggXQRljd7LYyw7p/pjmxOFiQ0AwUNGMis+V
 kWxkNhWEZACsYeCuqQL3UYJ54rBd5gzhIvphIHYrO6iExSEcLKFlyBQPycCmiCRmuFOu
 3MPmdX3q5PCADqgZupJ08ZehE6kGUzgzV1EKHKvTRZh+eUNY0WO3uOh+Qz3XQAJVgxrH
 KD2A5DvhNOENsYOp4mtfAVw+hA0P5HLIxWOqjL6V+gGDsnHJHgwfz5oQ5C2myCZ9ls0X
 D7YFeMN95E+kdYd3VRADmKCShvYzcYhvAK1F4/gBmskPRAEgyPpfjipx0UTltKGHg5yF
 Omqw==
X-Gm-Message-State: APuU4Z+Et6u3gi830TgOh9rNnZR1S1Pf/H18W2LYXiEeiIk8Btfoiu0y
 r7EixZa5u1xrmr/DjnyIre8eCuoyN9JmHIJcuvKL4RURHFNSw/quVL4+3/haXoameHJtFkoHLuf
 QQbWelkaYOqf5KaNvVOqiZetD+LduSKzAKaQdVtchwg==
X-Gm-Gg: AZFdTZfvG0JiUujMMY6YCFhmnBMflEdBvmcSwY8RJIzCwFRKgluVK75fM4xo//eVVnw
 O28mImIWsia5wt1wT+mgUb5lBupK2vKRtpEHXyIUBJHo3w2RgvXKegh4UjylylVJ12sPazwokP+
 mSJtwrSC44N2N0fi3ho0ryqnxtyyJytx00uSgK8KpAgezrhwuHYWRB0QVsbWLuKul+pjvYtEGQ8
 4NCYEnHVwFVhYwRqtbH3EDfXRGLsz4KXuHhGbhXxX5JNRJlCzSmQINCd4sxYQ2m9oV8rbF3BUet
 vBwEJ2KioaU3Qtk3Jn3EVw6O8n1l1+v7ZWhJ7x5SsOIra2gdCf9t/6apqVmjhackZJYqbK82u7j
 rhnxOzIgWj4VUcbLhPZrQDM50OelnqfTedCA5x9qKMXa1++yGKcOmxG1nJpUSMScrMj0dZGkG8W
 wTO80YOzlDcX9GHC5iR6UwL6ccLdqtXBaFbyajDRr/xkqD8t3dWt01v5kUu7P1NmId8aE61+IiV
 +PDLW3+0vgTnnMhVyPCrg==
X-Received: by 2002:a05:600c:1da9:b0:4b1:2026:6b41 with SMTP id
 5b1f17b1804b1-4bb88819294mr694686585e9.30.1796046075831; Mon, 30 Nov 2026
 05:41:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
 <DN8KZQZL4RB1.21IXQFUG3RC98@redhat.com>
In-Reply-To: <DN8KZQZL4RB1.21IXQFUG3RC98@redhat.com>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Mon, 30 Nov 2026 15:40:49 +0200
X-Gm-Features: Aa3M54qJoTT5OqNVmfdxImKbawR-7YLcCffopvSN3WJIeFxh6C1dN7w6SVYM63Y
Message-ID: <CAAjaMXab+8HEAsVA2TuNrUs72EaPykQJxCW7TC3j750Ohh-j3w@mail.gmail.com>
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
To: Tommaso Califano <tcalifano@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>,
 qemu-devel-bounces+tcalifano=redhat.com@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 3:31=E2=80=AFPM Tommaso Califano <tcalifano@redhat.=
com> wrote:
>
> Hi,
>
> The subject is not compliant with QEMU commit style: it should be
> 'hw/char/virtio-serial-bus' instead of 'virtio-console'.

There is no such rule.

The documentation recommends "subsystem: single line summary of
change" and when using `hw/char/virtio-serial-bus` etc you **cannot
fit anything meaningful in the title** so I trimmed it to
virtio-console.


>
> > VIRTIO spec says:
> >
> >    VIRTIO_CONSOLE_PORT_NAME (7)
> >
> >       Sent by the device to give a tag to the port. This control comman=
d is immediately followed by the UTF-8 name of the port for identification =
within the guest (without a NUL terminator).
>
> Please wrap the paragraph, lines should not be longer than 76
> characters.

checkpatch did not complain, so I see no reason to send a v2 just for
this. Thanks though!


>
> >
> >   -  Section 5.3.6.2 Multiport Device Operation
> >
>
> Fixes Tag?

This code is so old (over 10 years) I think there is no point.

>
> > Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> > ---
> >  hw/char/virtio-serial-bus.c | 3 +--
> >  1 file changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
> > index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59ed=
840f2f0eb0bd47629 100644
> > --- a/hw/char/virtio-serial-bus.c
> > +++ b/hw/char/virtio-serial-bus.c
> > @@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial *=
vser,
> >              virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NAME);
> >              virtio_stw_p(vdev, &cpkt.value, 1);
> >
> > -            buffer_len =3D sizeof(cpkt) + strlen(port->name) + 1;
> > +            buffer_len =3D sizeof(cpkt) + strlen(port->name);
> >              buffer =3D g_malloc(buffer_len);
> >
> >              memcpy(buffer, &cpkt, sizeof(cpkt));
> >              memcpy(buffer + sizeof(cpkt), port->name, strlen(port->nam=
e));
> > -            buffer[buffer_len - 1] =3D 0;
> >
> >              send_control_msg(vser, buffer, buffer_len);
> >              g_free(buffer);
> >
> > ---
> > base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
> > change-id: 20261130-fix-virtio-console-port-name-32be73542009
> >
> > Best regards,
>
> Best regards,
> Tommaso

