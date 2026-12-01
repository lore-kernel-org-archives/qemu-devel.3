Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3DE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 04:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg6ulnqW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYFBz-0004yZ-IU; Mon, 30 Nov 2026 23:10:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFBq-0004y0-E4
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:10:03 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYFBo-0007dz-6g
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 23:10:01 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67c58f18765so8912297d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796098199; cv=none;
 d=google.com; s=arc-20260327;
 b=DxHNNdsLYPViFYxc0qSpciSeEDvSYImGGmOCnquLPt3lupEuN6BT82e2FEXmbNV5cE
 CAKvnGQevqiQkEtur3OhPGFpiVHmf66IaEGNgO1WslvoZhkQxBfSqZayp0tau+BauZYa
 o+waPBG0DLsfGFBs7I5b20eUM3lsV+n4miJl3S7sGVV01rAhMFraz+vZnyrZg6IqzLCY
 BNblhZUS6HZtlDUZwjrLrUO6kKoXnUWSgN4KMSgbI8JO1I2zVvIXa2uXsHa/X5ewCP0d
 vuMzwoWuT4qHgPsDvyf5I3DFKlLZcfon00W8bL1Y16i/p+MFy7OCB9c4QsI3w+OJlDPY
 +wAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=r5OW9oFoNcwnlsdL5k6eCI09r4BdpPgUyQ58vG+OoNA=;
 fh=35kIKQrXWgmCWdQfnj/oFiCVSORbAs1wgvDjRKekzR4=;
 b=AVoNhqO1Meex4+Rib0k3sTcQY+cjnWlpzBRqlkykxEfFjD8AFjhU9oPuiVF5xZMhW+
 FNtifYgk23E/bB7JIS3uk307g35FefcxD4K2WpmZFwMuFgpd3QU9WaJTcFFutmGszds7
 BAhdIUE/4iAac8SnldsBNRpZ0VHBaAz8Iu3zRjM/nRx+pzsGj5bZR5RJO/BWJCVpUB6Y
 GA5ZY2XtmSj3P2WZnXjOi7kEtBScyAE9avwiq87+i77NcPXzS9rDeeijQRR2qiAzIQoJ
 7pYzZ0OI9N5hYXHWhGKHGrxEN+KBHZ4mcI/F1qbg9J5E6RnCsNR4rzDP/kGGespZx9pJ
 HetA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796098199; x=1796702999; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=r5OW9oFoNcwnlsdL5k6eCI09r4BdpPgUyQ58vG+OoNA=;
 b=Zg6ulnqWF7vk9BCTTDPqVD0YDzHx6WyNJ+vyspjIv695h5DQaTgLQOO4SyVYb3fNSG
 ftOOVriwQdyLoYEr3ktdW6eF0gTFaxPJht39JqZn5Cjd333gn+J/SzG6cqeFXpqUyEai
 DiPfMlJjnd6nYatzYE2JDiLj/moAY8ST+QXtBSHFRxbp8GVxG4AprYhXha0AWDcQqLUV
 I7U1SGZsJvjkJzpwq2EddonwxvTonGZPuXzs1yGeEwi1EsmFCR7QRFZRA8+RRVi5iEZ6
 iCALK898kcMdcoU/2q4oxiFDVBWwuwx+pUHtxWorhl+3Tnc6rlCSqp7nPORhjH4WFnu8
 Lh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796098199; x=1796702999;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r5OW9oFoNcwnlsdL5k6eCI09r4BdpPgUyQ58vG+OoNA=;
 b=xuZuG3AM7WsDaZNxK3uneuqWIokwMEmp+PR+46GbW+xgce+LCM3wKcnvV04f7TG/aD
 JOyLT0IIfRaeN192zcyOezjs0SW0RkPyGIXtl8TlxeJlph1UhVIVHM15ws0pQ4t5SRiN
 XtnYoIk4zodHoijekFGRT7eK1MwYFtw4v5YVddisRHOyIU6aptaqaM62h9GxILJoHpiM
 gZuN9f/+TAdQobsOm6+YDhTyNB8gwbgomRv80S3arZArHm6H4AKbWnrJOeCvuMKlVHJ5
 xau6O5uZFdwIGpopmCX7keNGVh1Ar4SYPcMII4rNWWcYwZBW+9neux5hSMOlQIMoMZ9F
 Cy2g==
X-Gm-Message-State: APuU4Z86BjCbjVGuGj5ZewGYYwiN+p/uON/0LSaBXZFiYXu+SMR1zVsE
 0XqbiOUmH3K9zMVAubYUXOxzy4sfLXt6UWlseGab9EgMHB6EWlKHmPKxV6jiFHZmvybl09g5ywk
 19rozcgyy85bbFgmEbPXMOOm9B27z7ig=
X-Gm-Gg: AZFdTZcWJZlatR5r+5N94Z1eow4gyWkUh6dfeEUsVPFRipENryHTQ9oP9D5mh6BfHb4
 u/qrf3cj2NSxQ/UCyPSubZN6G53lUlP/iGVITN6UgnON/QFOvg9n9oKQcjzDCrB69S4yEIHjY7d
 6C7pWTIMy8MJwh7rGtdBJOAugBjyY77pP+LVMmXJcI78Kjya7JcI/AlJp/mh2+Rp9V4Y3r7Z7pm
 j3ZKuMYsWU0gFbjl7mfKwoyiaYspfmZ8WXRBgd9xcvhIiUAjYXj4Zxyh0vFkOveBX4LETywR9eZ
 UgCmzpv72ObvmvM/dCIyMsvT32l0pKXp+0b5u+hpkI2MblUIFHyHA4NXW0kxoSoh/VYxMgXZ8Fc
 PIxz2uUP2LkFRJ130E0hvuZrQD9bi80Las1ck8mc8vssYdaKCLy4uvhgCqntm3gIyamM=
X-Received: by 2002:a05:690e:408c:b0:67e:9b9c:e8bb with SMTP id
 956f58d0204a3-67e9b9ceef9mr1950914d50.47.1796098198782; Mon, 30 Nov 2026
 20:09:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
 <20261130-vfio-resettable-v1-1-e98306f1a06a@gmail.com>
In-Reply-To: <20261130-vfio-resettable-v1-1-e98306f1a06a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 12:09:46 +0800
X-Gm-Features: Aa3M54qoW6ROP6Pu5l_dnNcAvPL1KMZ1klrvp6br1D6hVyti6Cf07-a--8VcccQ
Message-ID: <CAEUhbmV41aHzbQgTDJu7jYEL8BC4C2B=HueyqaVWvbXz0phcyg@mail.gmail.com>
Subject: Re: [PATCH 1/3] hw/vfio/ap: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Alex Williamson <alex@shazbot.org>, 
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, 
 Tony Krowiak <akrowiak@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>,
 qemu-s390x@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb131.google.com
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

On Mon, Nov 30, 2026 at 10:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_AP_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/vfio/ap.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

