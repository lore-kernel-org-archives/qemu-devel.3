Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA897606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceGbLo//
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHqq-0006iw-E2; Tue, 01 Dec 2026 02:00:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHqn-0006iJ-Fr
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:00:31 -0500
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHql-0006VK-Rd
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:00:29 -0500
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b4d07494b0so119096187b3.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:00:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796108426; cv=none;
 d=google.com; s=arc-20260327;
 b=rolK2f4gLfV4VOr1ZxxY+xB5078DzSMiFWeGe5Y0nXbVdIA8s5QhcGaDVZNz+iPgLD
 j8gqEo5VMkBuwY2E1j3Ogdw82eudW1M7K5GUIBG9Ha8GE/n8w1aiGc5AjtvjdSih28r8
 kRHD9XMf8bgDCF82rosY0oOeNujxxWBQLxgT7Q+20YFMnJ+HRsiv2PmV5qnKvITdaCUn
 aAjqadxNX1N0/fRuUyQFTidIvHC2kNFqvj+bvoEcgVanTh5D3GXU2Z2Zhp1fuGYUq1VI
 LLDxWi1d+q40/pNtBzNJn2pRuKXILZtk5G3JCPvXS/BihBmeYEm9BBiSdqYvnNMoxwje
 uX/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=PuUuX/aPhGeMmxmxomC7swLXqblJ8TmClFr4kvTdx78=;
 fh=ukIoOLm5FTfPMvmaVr4XYHEPSxPSesA4wmTmJxyXQRE=;
 b=Ja0jPIqtl72ZONE3Lq/O3NEcovl1B9+G4EmD/7GExUMTRxBGZOWFi5fPYFXOBoADES
 GNjdiA3HoWSAK7aeSdy2QLrHISEiJ+D8DsPUCw4ySqh6Wqw/0Qay68ePkOQ6VcMVa8YI
 xJQlkzmd1udnBBMFciHz9j+gN/xPF34cJqGRtKkFb9UEMT+Vh7JTBE+QhcOrv3o8tixW
 vtBK7ipZwuvkgaCLYNoY5acXa+OJdVfgZ9+KecMK6Y3/3lZsHQvHhPqh25edDz93FZNQ
 lK8xrZ+nJLaq9YfBe75ZpI4BQZS9CMgXmvxOnqTbypYCX7QAY4SFMP76e9qfS9DFnion
 ZG6w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108426; x=1796713226; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PuUuX/aPhGeMmxmxomC7swLXqblJ8TmClFr4kvTdx78=;
 b=ceGbLo//VZmYuhPkPZRhytO8Cr9d5HCQKt8GNP1VrCJOiv4+R5GtmTVEMdu8bEB3as
 9O9rKtmiHYWrRFI4cCwMMaOSbjYLukakyMaMVckH0pTgenB32U7U9jRHNxGzRr6EJS2J
 AgLKFl9r5YCaplkoq7jKL9KohyFjORZ8yJvWE9AvQ7xdBSrwQSQTOdnM0kQRL6XYxm5x
 XRgyiIQLndY8Xd1hZLl8rhHT+0tah5S5jq7d7lsjxq/3wPnwolRZx4YM6e8D4jKjW2j9
 XN1/bS9F0LbOn4aAt3tpDy78s+WIOszbOdEbPk+eO1arrPtzsVB/7ogHyOUl/F8JDVFt
 jWTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108426; x=1796713226;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PuUuX/aPhGeMmxmxomC7swLXqblJ8TmClFr4kvTdx78=;
 b=HAO8ZuBSnTkumxFvj9qC66gwu6bzJCw+gFbo08hLJythXb/RbUe+cVhJSuihTgQsx/
 YZrlsLN8RCVldXCQ3b0TBk0N7aKZT9KqzK8K4X3Elb6KH+AxNOVKwru6uky802FWEZYH
 5Z+NV/3C6YL52B5AnBI1gUfnr8QQ/9cUH2IuOLh7R4dRpjxRdYtvgCgAdVCL4zZuhH1U
 msVJDys5mbrsFKHf8bujqWgkd1cLT0z/ttlpBnTBKl5g9VmC9Lc1nJord4dlI9RG57RZ
 5wFLSpuSxnv7VVSlJssd/+ORkH7rf/MyBdDyXEMOlQ85dU1ZcWs5XRealJ1x2tC6x1O0
 6D7Q==
X-Gm-Message-State: APuU4Z85vcSydmXLDvYIKXAdNlRkagZZeZWP2/MM4jAwWP3DuUMFvBtG
 X1Rbwjgjn2+d8sKb7S/yHyJ27d/ZTulAlb0d5mOgZqq9V9nl3AK9dynD2h/U8ZRFzoTDY/fH3C8
 wVbwUIYuDCEzv7YZ7+0OpV4+cZ9MTW+U=
X-Gm-Gg: AZFdTZcv2bs5ZJTBOQEKw8ub4hRTvYpcpQsZSbpA8Y1esUlU6wQEQ1l2TTRVYr6HZJy
 2S4NPkNRQqW457pNaZEgBdZiJqhFoA4z5X7ByqQG7e0DJLpd74mGtFlj1CbKxHJ95O1k5Ul1hJb
 arWuxQQPfE77Dr3Xccv0EGI2vxqs0qRSTEUEz+1CsWQHCGp0HlBWI0QEzDbj84eAoBoejzh08zI
 MBfgmohn2Bm+6GBJ/LUQ7F3zcHPrY1oD/AS7lf9Q71fHtT+bixaLl+0HNykb6WCz1Z5tDpSvgMZ
 N8dRU3UCts3JpclD9fSMTjNLVCl22tX0G+0LyhJk3r4ZAO+2KVplKlgTOcCOQF+UgGFgc1Kbz7a
 jAQaGCbJm0peWZr9W+gkhWdXvRyZpSxK7MhGJ3pjyHDyAQAwjw9oKGfvd5KJDAQ4zVbOTDVA=
X-Received: by 2002:a05:690e:dc9:b0:67d:a27e:bc3b with SMTP id
 956f58d0204a3-67dec4422e0mr13857773d50.21.1796108425854; Mon, 30 Nov 2026
 23:00:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
 <20261130-scsi-resettable-v1-1-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-1-5ad16e5754e5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 15:00:13 +0800
X-Gm-Features: Aa3M54rQp4U3jQxlQAvShwH__WU1mpJlITRqYZuPghVVPi6MDCbTZbA0EWQgG3E
Message-ID: <CAEUhbmVaMcWcAdeJcMfBRDdyeHgoZDacE=nqZGuXSj4nNenkqQ@mail.gmail.com>
Subject: Re: [PATCH 1/9] hw/scsi/esp-pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>,
 qemu-block@nongnu.org, Dmitry Fleytman <dmitry.fleytman@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1135.google.com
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
>  hw/scsi/esp-pci.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

