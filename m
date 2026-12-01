Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3D8606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtCcFqaL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYF76-0004I1-FD; Mon, 30 Nov 2026 23:05:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYF75-0004HY-2r
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:05:07 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYF72-0001Ma-TJ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:05:06 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67db0791748so12886530d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:05:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097903; cv=none;
 d=google.com; s=arc-20260327;
 b=Jw5Da+SZzJ25yY9TpNmgqxxV18oqb+Ac07MXH7/WFZL2uIst23zU+eWmdj4lPfn9J+
 0SQj1DsadsZrAsVWlEVvktIrH0NhLGbFbwexXY9MtYTIxxYP04TGPZPyKeVr3qO5I33O
 rhs0X16z80R78Be188OIjdyDSkIAw9etz9ebyFVrRq/3NnyjRYKJOYu2aZ2gwRQNillO
 EvOt/ru/QRP8xvpcIY9KtpawVLb7HYesIp4kA/Htflq9jJ5CfTv3o0gPasnBsoxb9D/D
 aQiYr50U4SLyJqVC+xK1O69AGWYiP66Srcf2/YsRbhVQ7iSodMkJiNRPiOTRL4B2xvJE
 W7DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=db7CCkA7W0x8qOXHRAyXLtynMY3BnuoCRxKkSEajeYo=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=WGfxo6LBWPaG2QVYaJPeMWoEVuSMdfPh6P/UQV1DV4FphXiuhuEt6O/5SDFQ+GjtK4
 iaJf6wxivQxGojrEGHcBOqe0sEI0FugHNuirTBMRatWh8jMWdurAq1W/W5rrHo1eiufT
 XihWGJ1s6q6hFpW4L6Hp5IQAZeF2Kx54UM5kf7YeCo+GMmpVm5quDMS5yNQNSZcfYauM
 arYkiGqKGU88WDDpCoZWQxJOFnVq61yzdVLuoZsQyCYsI7QKMTmSSr6rXagHSP2DFef3
 fSwft7wczft5LuJCpdYflNMAwJ4U+79nWlFfZB/+ms1pTcnpEd1avjxM4bhJavEhqAJo
 obKQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796097903; x=1796702703; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=db7CCkA7W0x8qOXHRAyXLtynMY3BnuoCRxKkSEajeYo=;
 b=HtCcFqaL0Uk0+/zk/UWC0rc/ysU7HZuyJLjRe6vglx1HZomiceSZxg2hTdFiEAXNgs
 DIm1ymXrUpJMWz+FFzdy8uF09/M0zx5t91FOqOMaXx936cXGfChxGHfUmPUi2a7sMWR8
 oLA1bY3toMz1vYZdt+ewphTn8YXJx7/wYDAtCAv1Vx6Nv5ZmToix1qokGVfL6ASFV3It
 La6gtQZ2j+FiifzUnCnhD2ScWlWmBeKPpgvYpHgLv1m5raBGlSXwVtg1UoaMbFi/2j0O
 E3aCX189+B0Pdaoxdkzesp1SsuhfbOSpsQWFqjV27gy+rvBHW79pbvDHmxMn5+R2bOY4
 nfsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097903; x=1796702703;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=db7CCkA7W0x8qOXHRAyXLtynMY3BnuoCRxKkSEajeYo=;
 b=lzgGhg3mEDKAdM//EUmzZzp/L/Hmt3+b/h4WMU4YIzihYWGFJUgwn5d9NXvb+Uzv4r
 Ya9Jk6A0zvS/jcGOOp31U2X08+sPsNDn9d1DHvkbsDSZNdG9opVg+tvpUaa4JuhzPf2N
 8JrVeEbq6FoGLZunh9GBaqik9E5Tay71mYnswej4WSJ6LU+NDQmAXFC6jRtGed+deuLf
 jKSsW1ZKsPrqQUoh/5/OSvwswQGl/0HCuOeT2kRd7X+vmMe9Zeg2TrDEKe2ljHuIAyY5
 vHWP/dYcyZ/ozxtrhejBDtdC+SDZAtZ5d3DsA7N7sHxRXsDe6SGFBWP2XWiX/+zpcfeq
 ZC/g==
X-Gm-Message-State: APuU4Z+jx39ThIyHyDyrf9XkMI8PQ6c1FURcXCUOBcaM4j+Zjvb4t21x
 f9ApT8TFLzpvIdEh+YJbAh9lAMnmxfH9YvpL1atGpr3kXDWxAkGtD13UoI5p43qP63YXNIbLsZT
 4gHyLfEgB9KobnRqsxAq8CFOKvgNVBtI=
X-Gm-Gg: AZFdTZds1diR5O+6hLMgU24ru0EL6V40hW/9FftBTkhqrjMe9pnEg7XeVPB5zVQVYCG
 AMCl0vGtiZ2ROcxhd8vUQRnCimhZtJjWrCGlwGsTO83APW0Z1zwEm0WXIu5rVTTxFli8ysm0C3m
 vIIIQYbW5ugQ2PgBTHdQevp1h5OheNUkmASBEBZr/HCTuJyRZnVbyuWZzKbkdILb6ZlhmFhaYQw
 9C8I1q98Y+rF4nrDf25xbO+H8OAaaUsplbJzGVg1cWq2YLHh9LCWkC1iOzKb1+F8Yq4bdGfLf5z
 YixsswpQnGwcWRr0cCVDbcLUieqrHa7Xj8vH/yUOld36xoGyjDYYNVhiTB8NVa6JofWOrkxiHog
 8qGtiXs+6FzEKJORAqalC5DKetSjojLVSgwd1JO6G/aIh+1mC/9M7JTN5MNJe1G3lV9Q=
X-Received: by 2002:a05:690e:400b:b0:67d:e499:b287 with SMTP id
 956f58d0204a3-67df43ce1e3mr17954583d50.22.1796097903560; Mon, 30 Nov 2026
 20:05:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-uefi-vars-resettable-v1-1-b5d9c3997ce0@gmail.com>
In-Reply-To: <20261129-uefi-vars-resettable-v1-1-b5d9c3997ce0@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:04:52 +0800
X-Gm-Features: Aa3M54odmeY270wX46dkEmj7qYLibCqVY9uOZJlSrBqCBcaiC5pExs99jhgCsp8
Message-ID: <CAEUhbmWWkUA_p0p11qYxErs9VPdgDgVKKsNzZ5j2QfZFy8f7iA@mail.gmail.com>
Subject: Re: [PATCH] hw/uefi/var-service-sysbus: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12e.google.com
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

On Sun, Nov 29, 2026 at 5:17=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the three-pha=
se ResettableClass interface by setting phases.hold directly, as TYPE_SYS_B=
US_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/uefi/var-service-sysbus.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

