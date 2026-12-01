Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15069606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUwN75UA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYEWU-0005ke-H8; Mon, 30 Nov 2026 22:27:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEWT-0005jj-1r
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:27:17 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEWQ-0001Jz-D8
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:27:16 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67be9601f31so9699499d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796095632; cv=none;
 d=google.com; s=arc-20260327;
 b=GxCJ1y/SnIUXxLByrIpZbQbq6BY8GY/nAxg3KsIZ2jJWuA0cWFI1cbaaqmdqSyzBIp
 ochL76+o2IyGH4fkLnNS6iRjISjhxAOLrDV5UrBrkRyxSXeR3tgP+AKpNpj68L63CEXz
 Bwvm864S8lWT/9xJy7tOLUTCnnvKGbrwh5R+cxRO+JWG/Fa7wBVqnmq3Qr84qcFAfmr4
 cCJGHWkYbgo/gv1+t1vA5S4rTPn/6+BEPzmPe5m2r2beUtzhIC57hTL5L5cykT5WT7Iu
 KTtQW5vHGy7kXgqPLUYCqTFhH8RNOn18W3nRn7zgTf3B+d6/LuTCZEMzpMRy1umCFmfM
 2VZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IbR7nDB+V/ChR2GCpQM0n/u/Z3+uTwbhdHrRGujFcUo=;
 fh=LWIVHlq1HPyDK3np6boIgRBq8n5LU1I9jpD4XA5wSWw=;
 b=V2X2XmT68DV9OPPOtsHL66W/y+k2C+0ykyGljur+H3zXAQCm3ongxnnC1OWvXXwGx0
 qRoeC/0UF14wZ73WviIesDR31CChEDE3Z1PWNjznVsK6vpQaOzZxPvGhgDmdvO5n9moi
 AN9SLQLtA9mz7aFhnjZC43cWlFA/zhnPMJ5MG0lTAdlKTPdWVhel0VC5C5dYw52IAupe
 xvcemqZjgAMnLkmZsQV2QvS4979vNle+DhcPmYiQ7fqG/gtKRk/WP9L0D4evIKW46h8+
 UF4RR4sXhvesG2a1w1mXmPBAsG59U6kgOBKGXlC7sTnJSeIY7vgd4y0FFZY6gpVcenhB
 CHFw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796095632; x=1796700432; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IbR7nDB+V/ChR2GCpQM0n/u/Z3+uTwbhdHrRGujFcUo=;
 b=dUwN75UAMNMZR7HChvN3AL7m1woBB6RYoxIX+/b6VAMBmmrlicn9bDSFi/m2wKSLlx
 HMw9mAdeUweGAhDealgExC9MELWSM9uJKR+75r9DGwlsnP+EG7HXTQUSbdWKUZJ8eO3o
 qDIfutpm5AEkh+MaHI4/C664nvJhjiPH4pujnOosOag+/+HmwJM70F4rkHp6qdFafGBq
 tTpcaW+u6bPbRKS6aeVPRK0qJHZQoRqqWQO8Uq8COFuKoAqE/VEy5Lz9yZkCXVKoxr87
 4xJ+yb4aZRxMDZz0tBCjSIc5rgzzxYy/iEgicaGSWFv/XPSMVGCFFsGZsdKhrKM08Dfh
 KI1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796095632; x=1796700432;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IbR7nDB+V/ChR2GCpQM0n/u/Z3+uTwbhdHrRGujFcUo=;
 b=KCr+pZ5x9Gp8e1bQnHRVP97h6jS/JTeQ480EahFcvSirJJjDZg0r96cqi8xDfXwuMh
 Yd8nfCDZ2A1a/i5pD6sdXGqTkylito4jg/kJdg4ZfQ+dk2/B8q6kpLpWZeoE7PBa6q/7
 yWitsqlI6pV3K9rxEWb4M0pRNQbKMQXoXR5kmL0fNl0yisQGZgnp5Wn9DmjmPAXC+HWD
 WmzKQ9WtMHLXeOt7vdaAKz4FJw1R+c0jRqoLTll+nf5FTJKpWwcYv1PIRm1z1WLPHmKO
 zAWOS5V/+ww2NLBQzshW+qNt451grpvk3sKLUye/klDzQnJe9sUgNsKMhKk34KE4dCzm
 l/qQ==
X-Gm-Message-State: APuU4Z89P/MuHkXWtQZh8x0NF93bIutoYnAwQYrH+EtY0dsdR3IUdcac
 IpWBf/BOMkc/jYR7e2r54HmpiiKhzNSt/mqfeR85+NsLsqHuWx2K78bUYwKn0bsqg3A8wW47S3b
 GSOWquLi8jchpvhH2fjSyloclJIfiQZw=
X-Gm-Gg: AZFdTZdotOGNd2STXeo1IVUAuPl1PkAroVytyrOIuj1Uk2iKPfSp2yDAXagbvUz0tWw
 w2EdQXCSUk36KDiJbhfOSJnyKIr3t99sXgItobjLimzzwb9ju6ja5CirVK0pvaexrOmo3ndWUvR
 E2TV+PK9tnSrA+0WAGwW3UGQEB5ymFvBEd/UZcPqaHIuprRTD4Xi37v+B2OviKJO8r42CUcvqOT
 Et6Mwtl09b3YSavaVwiYwb+YNHIhV3FJAkc8jBUnYATCF1ty/APvyzJIzS3sD4TQldN4gykH+tW
 Z1/BXZWZlEr+LHFYj9XMvLKhMD9S2rGYgPD/F2JRqBdWaFYtyDRJRx2f4tG8LwBLYukhZaE2NFV
 ndjBSumdFc1KxT514EIg4DT5q+q2J7lYjKP26KryL1r3q6goMMkIbxDleKmJxzCsr/Rhd
X-Received: by 2002:a05:690e:450c:10b0:67d:eb6d:7458 with SMTP id
 956f58d0204a3-67df44555damr8898256d50.55.1796095632247; Mon, 30 Nov 2026
 19:27:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
 <20261130-sd-resettable-v2-7-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-7-865a72f1ec6f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:27:02 +0800
X-Gm-Features: Aa3M54qUHJhGKI5E4MFI2ulf6owhjNKLMUdvxs4oTkmDh_J--5wOAX4L9-j6qVo
Message-ID: <CAEUhbmUzEtU=zPHZrBAHpDW85ZcF1vmS_X9mGGO8QS67=8xAYQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/8] hw/sd/sdhci: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12b.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:14=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> sdhci_poweron_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/sdhci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

