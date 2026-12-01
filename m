Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C99C606A686
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CchLwwvM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHiV-0005eK-Iy; Tue, 01 Dec 2026 01:51:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHiN-0005ZN-Vc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:51:48 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHiM-0008Ac-42
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:51:47 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b10d24345dso102742237b3.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:51:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107905; cv=none;
 d=google.com; s=arc-20260327;
 b=g+u+TA0cFr4REoIRX4Vksm0GSSpPZXPlfwdly0HSVumOblC8P4ZHm8qGrlw+obgGdu
 dCS8ju1cQqjD5Dy+ZE2EwNY8BCC3bntRCwUy5D8JZ5HlndWYQpz1oFM+OyTVYmzTtic3
 UpaTFCejh638aTj0ccdXqFvswzNmx9njG5Cb04FfNh1aHNSxIGxC1KDzDHUSvJmR2wlz
 bjH55rDtypX5CFCS/yxGDLv3t+ynAVOtEAyPuETXeuDwIidF3nMnBDHXO1xxClmmoZmp
 18YSYwA9Jb/Jgl6cGpPFtcJVzK0P6fhYCkwKFTVgkDiPh3QuY90PitlCbp0lvj1jrmHu
 U7ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FDA+s8LwSUinFT06ggZVpxVZi5HCZ6xdwhjTvfumVQ8=;
 fh=tJpRG1/HUqnTWhLiPJfR6yR8zNwm5TsoCmbS9lhin5M=;
 b=QdSSZ6B8QGGeP8p1byOtAxPaOd6N2MBa4GkbwAcnXsk6Ue7qQmCztnUftih5pLc/mX
 kYgiQ27Bl7SIh0QeFdTUrS4l8SFwbYq0n2PtjyB8/YdUB8BpRO6rMOhSDHIypkk5+5sG
 bu7D1NqTVKWT0CLpMbRe6eN9LCTruC4AzrPsz2Yv/KmbJsso8dzdvvjyqq/WaY8nU8bk
 hyJF8Bb1mwM9jX7jbB3aeu8QC7XOT2iWLrgncjL5RcU7Gej9sBXpLWQtoisq3NQYDqd2
 N8wVHwkNCd8UDrL4JWpTlN999Erpp+ystSTvZnBdcSon+Nz05f3GL6Sb0NoA6R3Br/Zd
 Y2oQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107905; x=1796712705; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FDA+s8LwSUinFT06ggZVpxVZi5HCZ6xdwhjTvfumVQ8=;
 b=CchLwwvMGrOdDGUaJeFuV6Xdivm+oOmmv48EufdwO+vWOAXTDxnz8VSY3peGUd3u/K
 gGYCfbS6Dn/rzbQSu82KFFy30KRGzVr/7BSPC0IiO0qOWonvzpUrMbLMiWMzsisd4HA8
 H/uQ46D3FtUKeW6kmD57Gq4MZvm4q6Btw8DfNiZJtWDWV2mowaJgwsc20O0t0uHQDO1S
 0wf5YU9gdZ58WJm0OeIZ6izNDGKNN2c1yGsFjw0Yg3BQHQlMIfi+k2QgCcgF/uPX7uZh
 qs+E2NH3URfmN61YRQ+BgAsJP8pZr+aiusqohEd+yYJvPeQkZdxOv4NFSsvH73rlQnD6
 rI8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107905; x=1796712705;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FDA+s8LwSUinFT06ggZVpxVZi5HCZ6xdwhjTvfumVQ8=;
 b=1z4LzKGh0FoVnsgIlJWhjAv9K+r7ilu36NggKYHGqhY2MQvfTQYd+oVxMCdkpsFi+W
 ymdSARaIUgqYONVwsL8X3KgDn8FodB4A/0SSdpEYZrPeFHOV8fdV57OGPl7ENZUovDbs
 81tHC5jop0VDmfdq9dq6pvDQf26eGZPYHIi1p2acCeN+rEqIhr/Ki0paasnF1WcPq6OO
 8rAoYU28O/aBerLG7t5N/qW6+44OfOF0KB5A7k+zSDIHimEBviROKD4rugZleQrjPus7
 5yGlCTBJyZdIPwlqmj7kcD6stm+O8aF/wVDDLqZQYolHm9ouIUY/ez+uPVU/3f4d6hjn
 PiDQ==
X-Gm-Message-State: APuU4Z/tR9RFcNAUQaac+EC/x2yYSFtZ+Mif6ady+tsTxfOjI4jyM5tL
 +uiCu0n3sYlma05OuWs6a/ML4h+S6WMv8Iq5bbNK4ZQunEoS1vWc153fTKD41aQRwHDOAQxrhbz
 nMgLDrFKjazMiXXm4SnkfCPvAEUAK8IM=
X-Gm-Gg: AZFdTZdlaeA5mqBP1w9bpP5He4VOQdBdL4zO07xvHfPYAfsIcIbaEV1m4pdAN/uso7q
 3JkyPghj9SQw7HNy/+B0XfumXwiJ/uXPkjcJVOCTO5+KjX+Csa7dAP2DYa4y/Xyz3J0bTtmGgfQ
 TauKtzMMYMmm1EbsAAAtR9aeQrugERy97zf9wtBuoXqKoQWyLFHWM3y1Qnh7aRdvZDLXAvbSysL
 ffJySq9T/zy68QjtE7e1R5NQvLsWBpnEB4SmAHFsJKdOGXsyryTR9CEf4uvX2vwHeH0Uk9ItgRm
 MOrMg8UhuIvKhipaaM4RdrXrsA5HlnCjPljN9rdPF7oCJtW+CajujmeF2MV0Y/rQxXf6hwiU1Vt
 hJpZSR/nTZ5qDF7McYfZfzG/b0D37Y4XXNFO+Sy8Y8YRosrD0xftoC/FMyte9u/Dy0/NFj/M=
X-Received: by 2002:a05:690e:1c08:b0:67d:bc6d:a4be with SMTP id
 956f58d0204a3-67df43cf315mr17327744d50.18.1796107904781; Mon, 30 Nov 2026
 22:51:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
 <20261130-block-resettable-v1-6-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-6-4abdcf28df01@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:51:30 +0800
X-Gm-Features: Aa3M54q-OupvlwEyOT81IqPApi2K7l0gdH2GaAIQBO3owFgiTTgZ95q5wVyUS2A
Message-ID: <CAEUhbmUNu8YaPYzJnqypf049SWGqE=SYqRAC_vVtfrAN4_s0_Q@mail.gmail.com>
Subject: Re: [PATCH 6/6] hw/block/swim: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112f.google.com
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

On Mon, Nov 30, 2026 at 12:32=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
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
>  hw/block/swim.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

