Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7144606A331
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0icD+AGq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHsd-0000BL-Mc; Tue, 01 Dec 2026 02:02:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHsZ-0008V2-Uu
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:02:20 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHsX-0000AN-PI
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:02:19 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da564d9f2so14728068d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108536; cv=none;
 d=google.com; s=arc-20260327;
 b=nUJ0yeppIbdP7T7+fM4ywZQ5ZRxnvQTPlDb11PZs1eyrcFcpC9da5QewiOReaaN9AC
 Y/PW0Pfhm4S9wVDObNz8AUeXaqK9F/02y3DdL86cdY7bwvi9snsjn8vWCfuU8nXEdefs
 4MWSTWKv6nJiFuHheSCMRU9ty+Zl3Hpj9c4LnZ1oUNcc/5MKuPh0WRA5CMah3XmrgcsW
 YZLG1oWilhCPdDJu+lP/5MOQIL9JFAWXRsf76HK7COzmU+N78c19CiEp4odrbYESu2kk
 kDC/Chx/j3aTM2Mt00u7KDBQXtJbnYej9XmpYATO/kGQ9zg/N2+r+kvuCjDKVhZ+rzue
 1vwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=KrSqkQge4+Sp8V98mN/GaxGGHwDgQPOw9wFpqDRt2FY=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=l6ALb6LeGdNZG/XuXrmf3+uP/7Vvo7k/m0UzLgFAKHL/3Dm5o7uRiGEU1shy/be3OA
 IPST2sDxIYfeU3RCnN6r/VNy9nxWP5+Zx+oVminTpe0jE72iJLNzcbybuvou82BG3Ddw
 jylaEm10P7OHL4Y4pfgX8dGSm11KK8zcqrRHgVL+ifweWzWItg6lwV//2ijWkMJRu5+M
 25PEVQU7hul9vq9kgV/awbzAr0u1kPsan7JkCJuOvut109+qz2pFrT0jaSXa/n6ONbvj
 KZXWKN8TZQBjoaImRtdDx08QvMvbPDQuoElTVhhETDCGxj+nt8iDyOT0yoxfyus5HExc
 sflA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108536; x=1796713336; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KrSqkQge4+Sp8V98mN/GaxGGHwDgQPOw9wFpqDRt2FY=;
 b=0icD+AGqp5SfFybupWK2aJ1d/Us6NwSwBF6QNEnyUKHDQdyYI0ZxvN5vNNFKB3YLCs
 VcZ1x64aaIRTw7uXqiCOPgUAnyvEStVbAMBYgfVusUSSSm9HydOP/cFZipgkOz2xpGN6
 CEXKJDk+5lxxs6++YnyUeuKKakvgYFAU9eVpc3CBGoKIGMD+zWp8Cmju7GfG34VEibD0
 X4xmyzheeLq7QQIYkNsaNxyHVJD6NfKUfcWt6FsJR2bvK9iwVj3VtYj8LS8xWA/apRlK
 VHOnbWoJQqlIXu81Ylqt6K4jT90FKKhUlORJogfSR/Pd22+etJcUNgOEftq4hJMLpwZI
 wWjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108536; x=1796713336;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KrSqkQge4+Sp8V98mN/GaxGGHwDgQPOw9wFpqDRt2FY=;
 b=WwGG2QqWekar/ShU1LiwbWPtmqg9L51Bmv91xLw9uuwjp5ckPDQwsRIOxoRhAkIkvA
 Donh2sgT8E50GLbyvIvQq+zmyOjYDr/xOGV9VNoXKZsqhpiMnjj7NXJjcUiRQ2588FxV
 8tV3UHMfSlSoRHEuSeoLa6DOyXaXoUA07K5zyW9P4YYfLQcB1rwFp5hJIc+putyczGoI
 ENRxdAJsIcCKf3n8dOpRPw5Jk8fMmRW+8FTLK9lkkjXnICeRTUwNFc/jspSszA1NQdkL
 q3CH7aZZyeq5q7gBzSHPcS27h9M6ACLwbja1TwW+gAVpZQ7DKCOqrufuwgRylmyXvdSi
 f67A==
X-Gm-Message-State: APuU4Z8ADhKF6kWyrLR+lrD76RVwI4tvxVEFT6rXQmV+lz3zvgFmlspZ
 aJzeKODu5cHi5fem/CChJs09LuiHsQbetuxOxrg2JO8Aknk3ewGm9FWX7fklyXbtmcNDHi7v5VX
 1aSkTqRxL7EJveCIfwTQOITJhX5u4WRM=
X-Gm-Gg: AZFdTZfVWlBpFGyozR0NUeUBXM3eAquatoByPyhCvQeX4ucQ1sw08IvFFpkJi7FPVsN
 5rDO8xuEINZgi0E27hIoyCiBbY5Maka4RZ1/IN+fdKPGFY/2uNHYGoPqdacIVY4hiT32qe3AtYW
 qba0sZ+/3ygUXRgGkVmRokAFjjEOvcRhXDD1hAiheiBtrKaMwj4NK2Ndxet3vhDaZEZlHrqXkY8
 y13g7roU2ia1XyLSsgVYo9ATt1qqfNzQ9deD3IopsTYWoqeBIsW/2AwRoAlozFHOpCOYGX8jsyp
 b9CbG0kfpZdXT4R9Fl7IqF9DweRhjOyM91lLvBT1/lmF/rNMATXX1gwZ9mg8UpI4bAI2ACbtPhQ
 8g2CGLGi0zD6wFcTttRUZ+idsUbBQpOxDTVFdtI839rZd81qaJdHPRwesf/z2ZWCy64TbCvU=
X-Received: by 2002:a05:690e:4594:10b0:67b:eedc:481d with SMTP id
 956f58d0204a3-67df43f6dccmr10981041d50.35.1796108536268; Mon, 30 Nov 2026
 23:02:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-6-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-6-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:02:04 +0800
X-Gm-Features: Aa3M54ou1afh7VJYMjMDjrQeOEiIE3SvyFloeDFQDreuCZTJSBXelc792ABNAiA
Message-ID: <CAEUhbmXP986k0+f4bo9AsL-jNcp3Nh7TgP2m2qiu431T0ZpAYQ@mail.gmail.com>
Subject: Re: [PATCH 6/9] hw/scsi/mptsas: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 1:15=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/scsi/mptsas.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

