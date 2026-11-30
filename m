Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEC1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0meyhyk2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2gt-0002BY-15; Mon, 30 Nov 2026 09:49:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g9-0001wq-Tz
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:35 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g6-0005JN-OQ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:48:27 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67be1e468a8so10044469d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:48:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050106; cv=none;
 d=google.com; s=arc-20260327;
 b=AoBpjgcUXJQ68mTXasNOvy16crmtGOlGMe9SOnxW+bpGXi4ssW3MEhintEFKDS/eMi
 KQHQKI2UXHw2lkDv0kYaF9LhG76sySYntY9cp+Pq3OBk7KFsj2ELJgzKW0XVzGC/ZIks
 fAGApPCXj8pIo87R+WmchX9y4qV6diqBxfh1uqXjodbYMXcSlR9bK7v2Tj7yC4yLuksG
 GpVBVYScOamgp/izYPE0BoRYfIuylqI2bojOoQGtXkcP9FojyDLgSiv984POa5JWrWqm
 VjcE0wyvx7SF3uUqSRbSWNYr4oNgklCXqrq0v3k6lpOQWIuIrFFTfiv9aJGZ9KfM9JVF
 bijw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5dyv03VxIKvNoUqlJHc9yy6LwbDhWC73pL+2O/URji8=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=K/PloYyorJJiH5RL//pLOdZnMX/YnxiTv87QxuCT2YfUFjrF5O8EKMyw8hygf4DFGn
 J5Mjk1tI4CXLrMCgzYEpxrJWjqcRfuJqyKzBtfYnQYrjip9HfduHoLFB8Q/DWbGIXHhl
 068Gf7K1ogT76tG7pTBE2TdGRRiW45YRkfZqjNXTe5dAO6sJmJYnWClKDlDIIHupJkc3
 gglP56dx+UxHVup1rXBrKVxyw0vGJp/ATv+vsiQ6H5RVdaGHnjMLOle2GE91RGwUZkvE
 VELn53N2j5yap4/CYSZGR5FtlRMPnn3ee6yWfVNJ6BZCDdrlwXOg3ev1q+bFqyKh4ZnX
 LBYg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050106; x=1796654906; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5dyv03VxIKvNoUqlJHc9yy6LwbDhWC73pL+2O/URji8=;
 b=0meyhyk2GFT/q3oIZ0rEnuIhkhwNjdaUTiKanlzZynDPjI77CilppGRh46uXNtVJoh
 RfpmxzS9zg6S7gZ4Rfj3jE6qNqUnujfN2Wj9+Bzc0aUUjX/EmK1vNtd0o8Bv0E9nf6Vh
 wpcDdu1xCevL2J2XuwwhYiSPfAoPuPSuEdrm4QDFvCGoRIDXBjdXJZTRMXERRvb+Rlqe
 yJfggd1ThTw9tEn9JW56qIr/Mt10jb5KP6QnUUx2UUh/2l3nm2TYRDXOqTPnSu+oXHT6
 Tg6IH8kNaKJuEcyvLsExGNlZvpRII3uxUfVQiz4XuuU7U9AFzsnJxKo57/K5JEeK62vM
 BRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050106; x=1796654906;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5dyv03VxIKvNoUqlJHc9yy6LwbDhWC73pL+2O/URji8=;
 b=PDt1CL+FvVtgmzXh4q1SWHmvDPWfJK/+fwBWDHX6cyNmGqxDYPPDZAmXrrx24AW5xo
 8neVTALvVffXkeWdfO1o6oPiq6JXgrCaEZ1ZbN4EL/sQVWkaDqQF13j3s+L53i0IJHB2
 AkKeiTj1rhXI2qEpp61ECFS8VlUFsZYs4/qQFpvb28az0o5hUQIuFcQM2vLuQfsSehPR
 jm5T2ypQOg3nlocCYVjjIIGlWq7Y++mmyn7kVv56ucamUircdFotUfzAWWsFRUze2FKv
 PbdEEXBo6GpDc45X5Cf8Bf7/avvNHNkUvHrzcEQU6fr+jkcN09JHo3c45NYOknNIkbz+
 p8sw==
X-Gm-Message-State: APuU4Z9aDjEX6ZzRq0PzSp3rD8Putst0JUx5v36grz8lO+ifzYeK8A61
 aaYOL4l/Z8ATNNVhWLu6LHLoxYEoiIvx8bzeDJ1F8kOOsUX9eSBxW0yTlMSrTFQtWeaw7xR8OQ/
 T86orziw5nqwCjxpF1/DLMhq3gVMfDCY=
X-Gm-Gg: AZFdTZcFsiCLBkspXi4mfQ7+BzR+Av/fSy4DLg9bDIAR3w0y1d3tj4BEHWH+Tt0mhTW
 R8JE6Na4AEIlXtMbsucoRs4BwRy2XCwhe8Og+Db8UO75mxN2Fr1iwDgIvm+qtoYX4c9dB98v/AI
 sm9cMg3tWcogjG6sZGW7HiWC4yyseCiqrzmGEZWvAGO0rL0bAz/kA7gDjVbo22lclH/Shokt7v2
 fF2o054v3NwoPEE7w13SXXnFo93i0CSTkxP6tXYdidT8DO//qmlIuJRs2jX6IjQxSubMm/YbWqK
 LVCPnU+y2lzQADOJH4Ec9uYqid++Yrc4NGI49wUHunUFQCbbzJi1v7Q/6ZT2EYr11K5PxRJBBeP
 7hio5R4+3tmruYdVQQjCoZCXX1RXLMCeNFT3qJfvTQQLBhsVydhZr2+mlm/EgP+XlWeA=
X-Received: by 2002:a05:690e:43cc:10b0:67d:e626:cb95 with SMTP id
 956f58d0204a3-67df44650a1mr9555922d50.88.1796050105535; Mon, 30 Nov 2026
 06:48:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-5-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-5-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:14 +0800
X-Gm-Features: Aa3M54qjzD8snmqY01HP7oatlAHnscSkzulpZmWZM1n7fKSYJESDmfdzOiY4jaQ
Message-ID: <CAEUhbmU6AFunYBepBwb=f=WOftjRzAGEaNc3WFLvxigk_X-Urg@mail.gmail.com>
Subject: Re: [PATCH 5/8] hw/sd/pl181: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> pl181_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/pl181.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

