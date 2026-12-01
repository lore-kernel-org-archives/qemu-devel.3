Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA06606A68D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6OUrGNk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHi4-0005Bo-Uk; Tue, 01 Dec 2026 01:51:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHi1-00057R-78
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:51:25 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHhy-00089L-DP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:51:24 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b51871c5c4so77765267b3.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107881; cv=none;
 d=google.com; s=arc-20260327;
 b=FUu5ljUYG85cLTwVD3PsMzbo4cgs57Knoh31G+GiXNZtXly4lfO/sL1c1OGkWOuK6j
 vTWTdXqDaa2PNQ3a9el7Y+WpFfc43xJGO36Tv9CtpXmE+3P63FIIRTm9/qRcK3capLL9
 UWNvfVgP5Zlj2EwvuGr1uDbiGvNlC+rt5C/k5pCwhplfQoOOXjV4DHn4Tt9csoRKY69w
 d1b1GtfsLYV4P5ZKkgRA7fR1iJirBxR/o5Jb9uS/9FNbr/N0m5D42//1kkhHwDQkNojd
 jJFt79s8mzY8y4OjedPsuetFfr/k88nXRnQcJXR0aRpZ8VXa6CsyEXfBzVehzlYcE9uX
 gvsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1IQLfXHaUMSdCpyPm7Umi/hSe7h7kLWU9ij93KO/6qQ=;
 fh=tJpRG1/HUqnTWhLiPJfR6yR8zNwm5TsoCmbS9lhin5M=;
 b=XZV67w5Ty8gfB+LkI1s291e2SVnWYxAuW4+S+uZQ/Cflqo4MsoAvqM2ZN04CHFoLCH
 osEljM/5+UHVABKKoHeg7TVuyPeLNMwqbG//nNMu+6gGaSBrtq18ho+k5peTgM1w2X6R
 j+xJvizJtAkVL6yMeo5pscUjsbv9Hj5wU81dZWKN2oRUCv/VGIAHtFp4BKQf3q0CIls+
 TgRqGQ6dlSWW5i5PaX6Up3b3MG6CpO+rkW8ktd3zxhuz4CDstM2izJl2tdw/+FwbyrPh
 OlZBg9eS8z6ITL0uz5Ht3spOg/v4b80Y4w+hDcxdT9wQdc4Kq05krdZuG2c8j8ioDLRX
 6exQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107881; x=1796712681; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1IQLfXHaUMSdCpyPm7Umi/hSe7h7kLWU9ij93KO/6qQ=;
 b=w6OUrGNk45XoRDllEyUTbhSmWD5mcNRayYKFstAkHaMgeOUKRwZxbD7G+9V88k4krn
 2OKG9BFZJecjBBpFPCQOaCQVU7lKcI5vRUa5SvDbGy2pTk0spJ3/aw44q6jsti6JNJJP
 C0bqUum+FgUcjeBpEVVLiedpLvUcZB0xrkaL8uBGPmsjmMQVr1kUXq7z/Nmp8uAi1jO6
 6FL+G4+Pqx9CLkxFsDYfus4/cEyC5StJem27Ew+e5HbEZq83qsoHmdoHhM1Zx2TiaOQG
 NOgjknQsB2P7G0q+QCl4utpPwUhLSxLvzyndvxiozVDjqAKekAmofYeDCK3TqhSYYbHK
 gFeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107881; x=1796712681;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1IQLfXHaUMSdCpyPm7Umi/hSe7h7kLWU9ij93KO/6qQ=;
 b=vmSToUJchhHIl2TINrXoMg+pf/MuE/nXUYvQyEPzvg4BFphMa/HRmgXyZa25Q1SJ0J
 8rJtIUtDcokkn99Pi1dX44wlvMrtOsGtHs3e6HoNpSWBYTu4Ne48O/VfAp5cydNI1j8w
 r2qK7nXzVySzN2WEzW9kgmCRRJJs3gxMMt1FO3dPh5HV3pvK3TtkCAW1mCwUesbUU4qq
 kgT5Z23fMQVE7pLbbP9sltB/p877jjJfyW3L37OrYKMIevJJDtdkF37FvsEyTau78jPx
 mKvli6RwrfrTPFMpcyDia0LVHLkEQaWbMAkLEaSYp1iZsB3Z81eJoT0EtwpD/5UGqfRY
 dqlg==
X-Gm-Message-State: APuU4Z9BlXwYW7pYQUA5H363kvSWPJD9dyAg98aGnPm2M1gTNJ+lf9nU
 bE1AXj0tymEANEqyFCnxXbgoEp2debt1Nmm9TZmx6UagXbRk+vGhKijbz4IU9UCcmtSum9YpM/o
 qhnSIjK6l9fNfaxBdGAGQZ8ye3MSvtbk=
X-Gm-Gg: AZFdTZffJoggumgc0hrJJk1RAOLH3iyZf+QdhCitnLC8DYa3LaPdKOIBHS2LZf0s8UR
 zjM9duujbzvw4xQ8Nqww4cdvGVdAXIcZc8FXEFqwIHjoqptX4rgAnV3eyUOmKcGkqjU4YQWK7WY
 s9BwsjoaJzwS7ydqGeyAISlhZPlYrIbGWxAt2pouPFar8TSsFKAjOMPMAdLFHOqjuOQwjFNHaQR
 SqZ7q0oryXmYB+n5HMRcp+IJzDUOt58lz3V0Ob1pOmV8KnMIQ3R3f6XGfShETA8UEbVALb7sD76
 Tqt1v65glGHbXRDbwrqKBNDBkeo15Z81wpHnmUfd+TRQpo42OWPsO2C3kd4VfZN5V9p/DsnmKH0
 oOY5e6Tx+dKvmzbOVHHO11YiYIMk1V044Efn9tuol7f/Poi0KG3wbGPUHGdDnZviAzEW73j8=
X-Received: by 2002:a05:690e:480c:b0:67e:5e84:85cf with SMTP id
 956f58d0204a3-67e5e848679mr4245143d50.31.1796107880831; Mon, 30 Nov 2026
 22:51:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
 <20261130-block-resettable-v1-5-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-5-4abdcf28df01@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:51:08 +0800
X-Gm-Features: Aa3M54q84ITXxkZDyYXj_qwqSjUXXU5XQitaktD4aHqdpa1lqLq0eC0XhdkFa6M
Message-ID: <CAEUhbmWOnXNN-pGEiugjLtgfaoGmEQNPVW9Upxg=O8FDcCRvAg@mail.gmail.com>
Subject: Re: [PATCH 5/6] hw/block/pflash_cfi02: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1136.google.com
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

On Mon, Nov 30, 2026 at 12:31=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/block/pflash_cfi02.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

