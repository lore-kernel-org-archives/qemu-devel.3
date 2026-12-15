Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1F8606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 05:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TE8P//NS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdLFb-0003fx-25; Tue, 15 Dec 2026 00:38:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdLFZ-0003fb-2C
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 00:38:57 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@gmail.com>)
 id 1xdLFX-0000As-4r
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 00:38:56 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-387486ad5abso643756eec.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:38:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797313132; cv=none;
 d=google.com; s=arc-20260327;
 b=KPXZWCvvr5Ef5h2eXJ9xtVWEWNNyxien7aeCJKx/cDP8y/f1aBepqxXxOmB9NvzB2G
 ckMCJC8/cqzLKZXBjEH93uY7IPflD5MJFseovsPsYwqMB5JSofkN8UMjWN1Q4J1yqoZq
 u7Wric8cqSWR6MZbQTXMbNLv8M1unPpdJRykaZ1iTXWZDNSWVm+OtaBbqBTRflKnlR/L
 XXf0ycjhZFQTBFBjvkhthu3ceCt2baaRm1utsBjKuUOWNJ3bbPgH1BszlUsQj7GbH/6F
 uj3158cc0gEYDENr8p6SxPVwPT5+yi4wHuE+uR3E/iEKfOnQubKtJsPy4jdekbTjFk+x
 XUEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JFsP/2/KDHdihrpiC1ZJUXDZvLDFTD1rHiR+YtvH11M=;
 fh=pYu0vIHD9VzkBTyEryH3bW4njH/ANvXNN3+J6+4aWII=;
 b=mPfGhedge8bb8MZbMMi7xbJtVpU3EHLqWe43umrXw98FpPUbokfF0kDzY9eyMvEM4O
 Uf5d1RkSDsMhKC8Ur7PA23krg8LYTx+ADF/wnR1InN6GbwCNkQmOGZGDwZ8v6+kU/dAN
 PCRMzrUh2ad3jAtrm9Y3fNxkY4tZjMXp+itwedMz8vEo/SmL2i1EcXewrRs4ofLRYxFG
 IQYDGp4hJXDeH37JRQtEjZRNl4QIEr96+VRP0wawTDQr2a4cwJ1o+mkALvqiaLEj8Guc
 mtY77w9BlObf4nDHri7FZkfPWn569nnR+NXfKBrBpd/wLGnqE546SduPgRjvw351GRL1
 FbeQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797313132; x=1797917932; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JFsP/2/KDHdihrpiC1ZJUXDZvLDFTD1rHiR+YtvH11M=;
 b=TE8P//NSKgVj2oqCBlD+78UWbua8+TIEtPHweKhhQZXnJBpDTazSCq/01hjQVswlhB
 Oo2VvED1UbfidRqbsePd2lJkSWFKdjQwcfFN3clH/gDMT/0y2eqnUUJlEJwFf+ZuJURO
 ercxbEq5whr08W6QIcp/NXwDlqqdwHhfdFKaKM6wzUaGLJ8Of+vk6oytqxLV1MEM3yvt
 CRwhIaHCfzPY0jTh5jwbOHVH8d6V9usbZAfVMJ4yYiHXogXlKfXwtKwT5v9kIS1oKnuK
 pMFhacahu07z6JZwPEYAt2BZDdxc+TnIjo9OOOzWjqZrJVcWNBGYoMVeC8P/xuU24lmS
 Sjvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797313132; x=1797917932;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JFsP/2/KDHdihrpiC1ZJUXDZvLDFTD1rHiR+YtvH11M=;
 b=ZZ0GG15C9iVK+8rdFbDjREIAFhw/tNlvT+RDOL3Aw3xzWoAi5xg5EqWbHqPxy6FvpI
 J+mSDHoFjghQivh2+UHFNTsAkSIcllCyrcrBMJ1X3huuUSz3KFQXGMjWJQy7R+AVwYVX
 wFER/+4bhwAi2I1GY3xJw4YD94+gmxTS4Sj0yFl4o9stjmhkvyiLLmvkM20uk4aXm+ac
 dMsoue5phERdSdlI8yB2x54KJR+3buzq77EQ0WXaDgJUaoQU2mxzMQ5oz5QQnjmyNfan
 ApFvAZP8iHrieA5LjCzu6s57o/CiboljP5ehQ/XPtjrmKdCYI+eoRDBh26oVdo3hRV+Z
 616g==
X-Gm-Message-State: AB4q+uFDb1ePwftpl4GFxTCywDQY/cOS5dYO7NAdTZ0ZCV/DwjMcWLb1
 7ccKuH+zqKKpjCjPMQmNGaa9AhFqI+0DCMPn9wlhOHk+OFr2j22JT5t4GruBHzsA4Cc6HS7sUqs
 dDBjbjjHFCtfyo8tpmCpJmD9F7eIqBLU=
X-Gm-Gg: AZFdTZf5zmEC8p6PQ/4w39nIcDcuWkxumtDh4sJzRDQBRwtl/98ThmTy4K2dfw7jrGw
 /0lLS8lqT4/VwVvl18dObYpw8R66mgu2QNXv49HGO4dp7ni4Vrli3QqnaqkQLXhGsh/ZH3a59ZO
 FvvuokLI7bKxAPZw0k3To1lsphdGuxN6ET3y7dXYaGEU0EDqMpWwRFioFZA5lp+GU44xCp0pj13
 MXo4j6r+8Lq0rjAsAgmYY3fLkxx20L7ihZZWjnoce7J7GrL2tZvE3PlSbw991CE+G7/5IRtNWTE
 QSXnTx3uUd0sXseZbw5WS72YQXu7zS3evh8XlnOxbeaxKD6Wn5QTYu5gue1rHEdAyXoSy/hYuO7
 DM0CDFUYfflO6N0rS7QFwjR/PxLlsFGlMn9WlkyfsGNEe1w0N7Oc529xYHSlxPyZlAg7SZsr7Qz
 sBoXQB8VTXtkKzJg==
X-Received: by 2002:a05:7300:50d:b0:385:4c54:3c8c with SMTP id
 5a478bee46e88-38a4081f695mr1677728eec.1.1797313131885; Mon, 14 Dec 2026
 21:38:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <YSu0egPne78wuVaXUzXJxNW_RuX7brK4OJC_yuoXJjepMFU5LITiSGFH-auu-HdIIVcGPQ5UjSe_8L-5Vx-qGzyJL-Qh1sv6xMviLBPaXqc=@protonmail.com>
In-Reply-To: <YSu0egPne78wuVaXUzXJxNW_RuX7brK4OJC_yuoXJjepMFU5LITiSGFH-auu-HdIIVcGPQ5UjSe_8L-5Vx-qGzyJL-Qh1sv6xMviLBPaXqc=@protonmail.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Tue, 15 Dec 2026 09:38:40 +0400
X-Gm-Features: Aa3M54prlUh_qQ8xweFTSCwDtaKrvUFaCzkNP_obJfZeUne6sXgiSneGpuNCbB8
Message-ID: <CAJ+F1CJRv+RjF5JwyULJVzKr9DyO=Ky1Wt=8kd_Js5sJoXv5UA@mail.gmail.com>
Subject: Re: [PATCH] tools/qemu-vnc: use gboolean for G_OPTION_ARG_NONE targets
To: Nathan Keys <nathanrkeys@protonmail.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=marcandre.lureau@gmail.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 8:52=E2=80=AFPM Nathan Keys <nathanrkeys@protonmail=
.com> wrote:
>
> In response to "QEMU | qemu-vnc: G_OPTION_ARG_NONE bool targets overwrite=
 password flag under clang -O2 (#5168)"
>
> GLib's GOption parser writes a 4-byte gboolean (int) to the arg_data
> pointer of every G_OPTION_ARG_NONE entry. In tools/qemu-vnc/qemu-vnc.c,
> all seven G_OPTION_ARG_NONE targets (show_version, no_vt,
> wait_for_owner, password, sasl, lossy, and non_adaptive) are declared as
> 1-byte C bool locals, causing a 3-byte out-of-bounds stack write
> whenever any of those flags is passed on the command line.
>
> Under clang -O2 on x86_64, the compiler lays out those adjacent 1-byte
> locals consecutively on the stack; passing a later option such as
> --lossy writes the upper zero bytes of gboolean TRUE over neighboring
> flags including password, silently clearing --password.
>
> Change all seven G_OPTION_ARG_NONE target variables to gboolean
> initialized to FALSE.
>
> Fixes: 3a453266e334 ("tools/qemu-vnc: add standalone VNC server over D-Bu=
s")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5168
> AI-used-for: code
> Signed-off-by: Nathan Keys <nathan.keys@pm.me>

thanks!

Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  tools/qemu-vnc/qemu-vnc.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
>
> diff --git a/tools/qemu-vnc/qemu-vnc.c b/tools/qemu-vnc/qemu-vnc.c
> index c915589ca7..a59d7dab45 100644
> --- a/tools/qemu-vnc/qemu-vnc.c
> +++ b/tools/qemu-vnc/qemu-vnc.c
> @@ -409,13 +409,13 @@ int main(int argc, char *argv[])
>      g_auto(GStrv) object_strs =3D NULL;
>      QemuVncState state =3D { 0 };
>      bool has_vnc_password =3D false;
> -    bool show_version =3D false;
> -    bool no_vt =3D false;
> -    bool wait_for_owner =3D false;
> -    bool password =3D false;
> -    bool sasl =3D false;
> -    bool lossy =3D false;
> -    bool non_adaptive =3D false;
> +    gboolean show_version =3D FALSE;
> +    gboolean no_vt =3D FALSE;
> +    gboolean wait_for_owner =3D FALSE;
> +    gboolean password =3D FALSE;
> +    gboolean sasl =3D FALSE;
> +    gboolean lossy =3D FALSE;
> +    gboolean non_adaptive =3D FALSE;
>      g_autoptr(GOptionContext) context =3D NULL;
>      GOptionEntry entries[] =3D {
>          { "dbus-address", 'a', 0, G_OPTION_ARG_STRING, &dbus_address,
> --
> 2.47.0

