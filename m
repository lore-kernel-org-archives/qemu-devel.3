Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BF4606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XIHh7jPr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbh4y-00046z-H9; Thu, 10 Dec 2026 11:33:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbh4v-00046Q-0P
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:33:09 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xbh4s-0005WF-Qp
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:33:08 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so1943002f8f.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796920381; x=1797525181; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lSLM4oSH2NGedUcq84G6vYPPSXJRHCuTdBDkSVCzg9s=;
 b=XIHh7jPrK/jLsjyrJ8w76hW0fGJffGteirrPqBmQR66KeyT4uY4ykXvxa0iBU29PjF
 W9JO3uBiPKkaV+rHpMGxBCcd/TTfHYknAEuw/84uVYtOQk/DpGQkn/+HGZds9qO25ZBL
 gGj+gi0On6HXz1mpwboxb6YaYWL2HYhmt62SNeVD032sUIvKAEyXoZ5BPR24WNj4pKWt
 mKI6nxawgCZiThTTVUixL+genks73Sv7mP+IdbFuTzpXXpUtL4vOmISIVNaid7zCtIZA
 zrzgYS6eXc8gw2MGkdJYvu3Jk4pfIsJ/wFtNadyuALTj/QLOoap+rc7+ZIi4w0Q3pWHk
 ay/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796920381; x=1797525181;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lSLM4oSH2NGedUcq84G6vYPPSXJRHCuTdBDkSVCzg9s=;
 b=dfdY2UkWsIuJQl96oLn8BFS7Wnwyi4aYXO5BPt7lFZMYtGd6XuqDQbb76kYDJxaZZq
 xcoqPZjB/3ZpiVgXRanpx/e3+1yNTNXQLQ+caRDZP9ZPL6YzwsRlwaBcVWo4raBKK6wL
 5NBEXk3nR/ZIuLUuYRLONwoKavLuNR0yOiXXblYpBrBM7nTxXrucaWLXyhrWC7DhaBUo
 xlIRpmdrunnWJafcftRSfMObmNgdTclVskYjTuvkiAj6QPNsUu6fBMNDRiuR9FswWw4/
 pZz0CBqizYXaOEiuF6HjYA6hO7cTGybhAHI2rqpZWHoGjp68nvjuN2y0m3sL4lbDuDxH
 2dAg==
X-Gm-Message-State: APuU4Z/cGKJWNCMjQ4b1SB7aZhSCPdSD+nDASE1N6baDRdsqzjt8SOAD
 KE0WytuPww6VuEocXCaXicc1JU0hdl8mpPgMJRWzKn3pWEYS+ts9ubP5TJ4s8RjqM7M=
X-Gm-Gg: AZFdTZeGSCO/dSb9legdAm5ozNDGBLxjgDD5IRfalv2G6rv01V/C7e3hMxm1U/S/6gj
 SQ3JAdBOZ2oTVub4NMUBwmDwfaFWWlxrhQlpYSgqv3lQACj6DhncXO4MHiomE5wle8KOuG2jtfo
 f5P6+yEryqqj/SXStj+4o3bFV68ER05CitBGGrCmkbFu4xx6HmE7iSOFGY6NI8vkt3uDMHOxzPc
 ykuE3biIMfPNdVmAtiWp6gToEPID4wksY1alNj8+LPGU5gBPtai1oxOqiRerHiB3h4eUoD2NSD8
 /MLm4lt4bIUE5eBx2sBDbHxywAwEr+j69mkE9ZmwhAH22PcV95PiI9jjuaUi4zet6WuphPzAOFQ
 ZJk1g3hEyb83L0FHSUmc40f5mRrI4mdniDAz0CoiKPTjkX4jApu1rYDXshuR36rSINQ5meQLE39
 UQ5UmD50nY6Q7IAGq2haqpoAt+1dEmD1KMMWJsF40QfFZdHxoSJ9dXUvc+3cw/a5bvQ63uMZAfw
 p1MCn+dYMHCWWAYJAQzQrz+2UT3A8FK683u9cvDtybNPaT+g5GO8lf7l4Con7sZPZU2ovktkluH
 kaR/DQPRheYZpkDaAboYImFu1vnY/S8bn3sawsS40wZgOLW6fA==
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id
 5b1f17b1804b1-4bc22df928bmr33746035e9.20.1796920380527; 
 Thu, 10 Dec 2026 08:33:00 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc26f4a9f9sm941145e9.2.2026.12.10.08.32.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:32:59 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 719E85F87A;
 Thu, 10 Dec 2026 16:32:57 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Anthony Roberts <anthony.roberts@linaro.org>
Cc: qemu-devel@nongnu.org,  Matheus Ferst <matheus.ferst@eldorado.org.br>,
 Jason Wang <jasowangio@gmail.com>,  Stefan Weil <sw@weilnetz.de>
Subject: Re: [PATCH] net/tap-win32.c: fix segmentation faults when multiple
 -netdev tap are used
In-Reply-To: <20261210132238.1208-1-anthony.roberts@linaro.org> (Anthony
 Roberts's message of "Thu, 10 Dec 2026 13:21:31 +0000")
References: <20261210132238.1208-1-anthony.roberts@linaro.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Thu, 10 Dec 2026 16:32:57 +0000
Message-ID: <87jylhm6yu.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Anthony Roberts <anthony.roberts@linaro.org> writes:

> From: Matheus Ferst <matheus.ferst@eldorado.org.br>
>
> The static declaration of tap_overlapped does not work when multiple
> "-netdev tap" are used, tap_win32_overlapped_init will be called with
> the same struct but a different handler, and the already running thread
> with tap_win32_thread_entry will have the semaphores and free lists
> changed under its feet.
>
> Make tap_win32_overlapped_t a member of TAPState to be allocated with
> qemu_new_net_client, and move out the tap_win32_overlapped_init and
> CreateThread calls from tap_win32_open to tap_win32_init.
>
> Resolves: qemu-project/qemu#3314

use the full link: https://gitlab.com/qemu-project/qemu/-/work_items/3314

> Signed-off-by: Matheus Ferst <matheus.ferst@eldorado.org.br>
> Reviewed-by: Anthony Roberts <anthony.roberts@linaro.org>

You should also add your own s-o-b when posting someone else's patch, e.g.:

  [ANH: rebased]
  Signed-of-by: A. Nother Hacker <another@hacker.org>

> ---
> This is a rebase of the original patch, which had no response.
> (20260313194849.859579-1-matheus.ferst@eldorado.org.br)
>
> I have now reviewed/tested this as far as there is no longer a crash.

Maybe a Tested-by: would be worth adding.

>
> I have not verified the virtio-net-device issue as detailed below,
> but I suspect that it is a different bug to this one.
>
> Original message from author:
>
> I'm no longer seeing the segfaults with this patch, but I only have
> connectivity when using the e1000 or virtio-net-pci devices. With
> virtio-net-device (as shown in the issue with aarch64) I cannot ping
> anything when two interfaces are used. I'm not sure if it's a problem
> with this patch or a different problem, since it works with the other
> devices.
> ---
>
>  net/tap-win32.c | 47 +++++++++++++++++++++--------------------------
>  1 file changed, 21 insertions(+), 26 deletions(-)
>
> diff --git a/net/tap-win32.c b/net/tap-win32.c
> index 2fccfdbaac..60c334556f 100644
> --- a/net/tap-win32.c
> +++ b/net/tap-win32.c
> @@ -114,8 +114,6 @@ typedef struct tap_win32_overlapped {
>      tun_buffer_t* output_queue_back;
>  } tap_win32_overlapped_t;
>=20=20
> -static tap_win32_overlapped_t tap_overlapped;
> -
>  static tun_buffer_t* get_buffer_from_free_list(tap_win32_overlapped_t* c=
onst overlapped)
>  {
>      tun_buffer_t* buffer =3D NULL;
> @@ -589,8 +587,7 @@ static void tap_win32_free_buffer(tap_win32_overlappe=
d_t *overlapped,
>      put_buffer_on_free_list(overlapped, buffer);
>  }
>=20=20
> -static int tap_win32_open(tap_win32_overlapped_t **phandle,
> -                          const char *preferred_name)
> +static HANDLE tap_win32_open(const char *preferred_name)
>  {
>      g_autofree char *device_path =3D NULL;
>      char device_guid[0x100];
> @@ -604,7 +601,6 @@ static int tap_win32_open(tap_win32_overlapped_t **ph=
andle,
>          unsigned long debug;
>      } version;
>      DWORD version_len;
> -    DWORD idThread;
>=20=20
>      if (preferred_name !=3D NULL) {
>          snprintf(name_buffer, sizeof(name_buffer), "%s", preferred_name);
> @@ -612,7 +608,7 @@ static int tap_win32_open(tap_win32_overlapped_t **ph=
andle,
>=20=20
>      rc =3D get_device_guid(device_guid, sizeof(device_guid), name_buffer=
, sizeof(name_buffer));
>      if (rc)
> -        return -1;
> +        return INVALID_HANDLE_VALUE;

I might have considered splitting the patch into two, the first to do
the HANDLE changes and the second to move the structure into dynamically
allocated memory. It would have kept the individual delta's down.

However if no one else objects LGTM:

Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>


>=20=20
>      device_path =3D g_strdup_printf("%s%s%s",
>                USERMODEDEVICEDIR,
> @@ -629,7 +625,7 @@ static int tap_win32_open(tap_win32_overlapped_t **ph=
andle,
>          0 );
>=20=20
>      if (handle =3D=3D INVALID_HANDLE_VALUE) {
> -        return -1;
> +        return INVALID_HANDLE_VALUE;
>      }
>=20=20
>      bret =3D DeviceIoControl(handle, TAP_IOCTL_GET_VERSION,
> @@ -638,34 +634,28 @@ static int tap_win32_open(tap_win32_overlapped_t **=
phandle,
>=20=20
>      if (bret =3D=3D FALSE) {
>          CloseHandle(handle);
> -        return -1;
> +        return INVALID_HANDLE_VALUE;
>      }
>=20=20
>      if (!tap_win32_set_status(handle, TRUE)) {
> -        return -1;
> +        return INVALID_HANDLE_VALUE;
>      }
>=20=20
> -    tap_win32_overlapped_init(&tap_overlapped, handle);
> -
> -    *phandle =3D &tap_overlapped;
> -
> -    CreateThread(NULL, 0, tap_win32_thread_entry,
> -                 (LPVOID)&tap_overlapped, 0, &idThread);
> -    return 0;
> +    return handle;
>  }
>=20=20
>  /********************************************/
>=20=20
>   typedef struct TAPState {
>       NetClientState nc;
> -     tap_win32_overlapped_t *handle;
> +     tap_win32_overlapped_t tap_overlapped;
>   } TAPState;
>=20=20
>  static void tap_cleanup(NetClientState *nc)
>  {
>      TAPState *s =3D DO_UPCAST(TAPState, nc, nc);
>=20=20
> -    qemu_del_wait_object(s->handle->tap_semaphore, NULL, NULL);
> +    qemu_del_wait_object(s->tap_overlapped.tap_semaphore, NULL, NULL);
>=20=20
>      /* FIXME: need to kill thread and close file handle:
>         tap_win32_close(s);
> @@ -676,7 +666,7 @@ static ssize_t tap_receive(NetClientState *nc, const =
uint8_t *buf, size_t size)
>  {
>      TAPState *s =3D DO_UPCAST(TAPState, nc, nc);
>=20=20
> -    return tap_win32_write(s->handle, buf, size);
> +    return tap_win32_write(&s->tap_overlapped, buf, size);
>  }
>=20=20
>  static void tap_win32_send(void *opaque)
> @@ -686,10 +676,10 @@ static void tap_win32_send(void *opaque)
>      int max_size =3D 4096;
>      int size;
>=20=20
> -    size =3D tap_win32_read(s->handle, &buf, max_size);
> +    size =3D tap_win32_read(&s->tap_overlapped, &buf, max_size);
>      if (size > 0) {
>          qemu_send_packet(&s->nc, buf, size);
> -        tap_win32_free_buffer(s->handle, buf);
> +        tap_win32_free_buffer(&s->tap_overlapped, buf);
>      }
>  }
>=20=20
> @@ -705,9 +695,11 @@ static int tap_win32_init(NetClientState *peer, cons=
t char *model,
>  {
>      NetClientState *nc;
>      TAPState *s;
> -    tap_win32_overlapped_t *handle;
> +    HANDLE handle;
> +    DWORD idThread;
>=20=20
> -    if (tap_win32_open(&handle, ifname) < 0) {
> +    handle =3D tap_win32_open(ifname);
> +    if (handle =3D=3D INVALID_HANDLE_VALUE) {
>          printf("tap: Could not open '%s'\n", ifname);
>          return -1;
>      }
> @@ -716,11 +708,14 @@ static int tap_win32_init(NetClientState *peer, con=
st char *model,
>=20=20
>      s =3D DO_UPCAST(TAPState, nc, nc);
>=20=20
> -    qemu_set_info_str(&s->nc, "tap: ifname=3D%s", ifname);
> +    tap_win32_overlapped_init(&s->tap_overlapped, handle);
> +
> +    CreateThread(NULL, 0, tap_win32_thread_entry,
> +                 (LPVOID)&s->tap_overlapped, 0, &idThread);
>=20=20
> -    s->handle =3D handle;
> +    qemu_set_info_str(&s->nc, "tap: ifname=3D%s", ifname);
>=20=20
> -    qemu_add_wait_object(s->handle->tap_semaphore, tap_win32_send, s);
> +    qemu_add_wait_object(s->tap_overlapped.tap_semaphore, tap_win32_send=
, s);
>=20=20
>      return 0;
>  }

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

