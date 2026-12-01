Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC1D606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=istLW1CL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMuf-0006IF-0A; Tue, 01 Dec 2026 07:24:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMtP-0004if-EO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:33 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMtN-0003Dc-KX
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:23:30 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso10739618d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127807; cv=none;
 d=google.com; s=arc-20260327;
 b=FGujGJMCMUdQT+xcvDSv5Nio7sNUbEofKR6E4ailHKkb3Gry8BlhBNG/NQTG6smxdj
 YOTBpClnPYTOKeAp6j3UPBDEhhAZDviJmDNIXDIbd/XJ8P8yWreqzBl5stTVgFJHdJlO
 LJyt2mmVVuo2zLwsT5Df0R6YpVfcYA7ulhe9QTZW5RMxWr0khqkH08++sK34+URzIypi
 8riVhkqFXe+ebxe6PXIFgaVV+cbjY7UPlJa2nCpncX/uRWL6J/CcjmJMDzlSwVjQ1Hqv
 okViI6VQTdLFIyaxnYL8z+KwbbS/MdU0tBijUBbAdJtmBhjILaCTxb7x7vVlqVOub/hG
 z3sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Pjc1zcLItPiyqYZ97I5415PWNPPgakH9TGYAPIvremQ=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=CAJxctwClhKgavzxybycQTZpSouJv3ghbtX5yETQ/6VHSPnfFzCXiCW9kYEiCGY3SZ
 GuNSDi5ynLR1pgK49wvCm9gW1C890jzUP8JcFXaxwKjKJ5ksEc59eE4WqP3ooLjRSOIm
 uA9k8/kp0bQI4M82f2Mof0ph5wlPK7PErhiEyEVYGJ816P04deHQyBRE7t8OQa/I8lVR
 6yy7OB/VTzrqxEIZo6csZASEUTR0gMt/j9vPln4yDeyQ6aJazbkv5b7PKZdf/QtElC2O
 EwaHIjLYHQp9xdC2uleQKAUqcIuq8Q5CG/LCt5VgxMojZGK8OJqeZ24ONU9mG3qqNdK9
 SGBw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796127807; x=1796732607; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Pjc1zcLItPiyqYZ97I5415PWNPPgakH9TGYAPIvremQ=;
 b=istLW1CLjUbCy8oYb9r5xCzA9b92PgfouuWq0e08ecRnpbEkCFz34Zsm7nUnyH3duY
 ceHmEU0e9EiHCD8QT9weXedugeF4lv8mi2Ol2XSvGOpgw98O0+pA2D4SUbysBEhUXNeQ
 R9X9p+Qq6majG9Kp5WjsA3yich5At3dqd1Y31Lmbh9aRZLwkeOKR3Wnlo0Njt+x7Wwoh
 DIEcCPKVqr6zl6/3WoxYMDPDDZYk2/apeQwPRbxHFM2WwgzDOyrAetV3i2ErHh9/gKNj
 2Uh2cPNAaccekoUYGmjhbjdMViUMrUddlvxzHL0lY6Avudq0MHKPaLJqyx0zQFgUTN6B
 k32A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796127807; x=1796732607;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Pjc1zcLItPiyqYZ97I5415PWNPPgakH9TGYAPIvremQ=;
 b=sAQjeh8XaXKY2JcgvPpDWnC2XlUsgNn4GowQwtCUpuk2vbknDiTKkDHq8Esog3u/he
 u42+IpfsYWNpRJ7pyTz8MMraXqbaUrrzmKyBIUC2KtUeZ/uVJCsRLyPXP8gvPFv6yR23
 M/3iJproeDJJSRn9nOQwngP2SZQbzgYxIf5bYNV8wpwhhoEPfA2eE8JutxYex3vSHWpd
 SDqzgFIfeZkTMHNW3lyjz3K9K8BS6+pfjwsTrnQBVB2oDmKECxFmR8R2stNQhunBg1m7
 MvsYSwyl0n7sR987s1tDHZj8R/ra/YggBJhlOxY22il7IRtf5LAjmjrgudeOUyUgAX4w
 Olmg==
X-Gm-Message-State: APuU4Z+hBZx5qBeHnROFD7EmVVDo6FosLf0qlEISCXR2Lz67IhkMjdIE
 YZkK0W4smwB6GpZs68capYhpu1woR7ngyMocNjRfupimt/elJgR89bf0wkFsVt+yPAKSeeLQlic
 Rys4Rt5SoZBKixxeuStqM2lM8JTq4owk=
X-Gm-Gg: AZFdTZfJ+dqhyzhfs61oprnBYTmhonbwzvRu7kC+uaDo/d+Kt2ZgkJQ5BWQAKiGh26g
 iDdbkfUpurnKBlv41zNergypne9USuMBT36FxutNu/Zm71r8wijsTQ0ThybDsMjsggw1EvZOpjh
 T2xyJVVLg6bNiCqQixAVmO+PWuDQ40RbFOQYYG+++O71paY29jncb7hRVlcgwJcBa26lc61+Q53
 P8EPcfzCvsNmTzY/d3IPBA3O/EluMdCoVYcMJ2rfj4eAEi9QXq1HW97vOM1fadk17ZFFfbVWcwV
 Ffz/9KkWQQygd3M842HsxM6PXt+oGb3tMLOoUyOITA4Z6wa9BLR/QGgifeVlNZgXtRl7eN23LPX
 R1om1eNGFSteTM9JnAfMFCSMv/eyEwRpYLgBhvt6ruL81Ce6k2tPjQmJbd2RNWsYYEBz7BnHE8a
 6oHFsbVCxqZyIwJvR/
X-Received: by 2002:a05:690e:c84:b0:67c:12b7:3253 with SMTP id
 956f58d0204a3-67df42cdcc6mr13607163d50.15.1796127806685; Tue, 01 Dec 2026
 04:23:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-2-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-2-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:23:15 +0800
X-Gm-Features: Aa3M54pRMmilOjHjilOWDmgaus_HU9PKXwym6-hxhN8yKssV7UV7buLBWkUFdUM
Message-ID: <CAEUhbmVRDm2F+gXBsfsyCQ5Mzr0M49sGDZS4cDHPsb7duiocAA@mail.gmail.com>
Subject: Re: [PATCH 2/8] hw/ppc/ppc4xx_devs: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb132.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 2:11=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly
> on the PPC4xx MAL, PLB, and EBC DCR device models.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/ppc4xx_devs.c | 27 +++++++++++++++++----------
>  1 file changed, 17 insertions(+), 10 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

