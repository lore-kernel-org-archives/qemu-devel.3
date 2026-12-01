Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C76C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwbDmfQO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNzu-0006A3-Qw; Tue, 01 Dec 2026 08:34:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNzt-00068p-SL
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:34:17 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNzs-0001U4-I5
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:34:17 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da3d03263so11899711d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:34:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132055; cv=none;
 d=google.com; s=arc-20260327;
 b=klLneGBALhjx1pOm19rc1xPJC2V6ESgUtDBwk7o9cK1/GnGJKCo4NykWZoSwnX5oUi
 B4Wx96q8Yk2CPrnLjtx8QoTseLQ25P2YUaISHqFioKmXAYpQemupejg8D8/Uo6B7Z/Fz
 u/3USXdKjvoph4zTy+U34HqT9v8HTdqWvCP61zuQnWK7wtYte8JmmCJ7akSjeRDVREjG
 VwF1KHtQhMLxV15tl18Fb40/helkHtgy6nXye5d5juHQLJcUdml2Q/B+rh1cBO1Tq461
 FpbUrlitt9neqL69f/2GnBjJfsX3zXX2NEckeaM9Y0cnHQpVwsriTA4sJfKf4zp7WkSo
 4eoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=GEnURW5eO9tsUstud1npFo0UjQkf/fYlLk/4xif/kTs=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=ghE8guyOzva0Reg8MaI8RHAlRAmTLpRVBiWR+nr/v93ky3T6yLi1cuGZBHj8DHaGrp
 seOjWcISMxbiTU66GwhifUa3BeLwl5By9KU2iIsVFE0dMeYIKHabDWVhZ/aKrS7Xxg2g
 dG/LO2ggUkcgz4yBW2eH7wff398lNGLnOwOBMKb8xrE+4sZleyDsElFaIXYagrM2wEhG
 c9u2okaizuBW32OIxIt/xb59cuFvCI+IoEdzNprQY+tT1bwbqsX3964JWXuV/0UTREGc
 M8TAc+udpUQHpq7bibCZySQ1ArkKORcKFa6sRwEbu+hDb2pjjqd2rnfV9K2cWH2ky6h8
 XT7Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132055; x=1796736855; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GEnURW5eO9tsUstud1npFo0UjQkf/fYlLk/4xif/kTs=;
 b=rwbDmfQOkoT/CJ4KTCdTG2eZYutTrzy1cWihNMhm9vqU4x66kWQTJy3gTPW507cRTf
 PS2sSmy/6px2WCTNi7aamv1w70MM+ivzrko/ADYxkGesqq2eLqNqteLsAeaOFro8cR9o
 WEeSPQOE2fqDm31xNEUetbHFPVBzSefwpo+LwkL2tPjf7esQqDwqPgGjp5Fg+JjcTpHE
 9SPgJf7K3DajDerDVWk3GelhJhAr2MOWIE/wD3thEc88dHXvHZP+CDZyVgfSujGoBTtK
 yAXHKZr/nbUk8BSqQZP/BvCV7+6fDdRHsJ/Q+AhYKVq4BTbxswmNhlX31zLC/IJw6WiQ
 SMcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132055; x=1796736855;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GEnURW5eO9tsUstud1npFo0UjQkf/fYlLk/4xif/kTs=;
 b=PN5HVmpcx1/pGE3ut9XcOGked9Jq5JaSpJF3MI+fYPpDJrH42ZF4x1dpqazOCDJZlZ
 1DjukJdI6bwCmO7shNefMjioYnhC90qKVDzT8qlrgOchEZVw0FUr3Z81ptdXHxoi/bcy
 7x8FiVxaYYjH3p2/tJSH5Ff1a7H1rSWfkdY/sSd6CJZDCMo4/IMfNywg4u26meXvci42
 1Uxk22rnxgRCx7upvvAPZo+ymgf6aJswZT0LWbg/tJctLZkijGywPOvh+jXzYnmI+a3J
 eRweNOKyk2W+iflBz4T9HciNk4JlxKKrO9aWv21QDPlv1Sc4zx/tRKosf5CSu3A3mg0r
 VUfA==
X-Gm-Message-State: APuU4Z8v+ADZ7TUvskT+HabQ6yGbYR+SW7m1kqHYMPOqO72w9Ta1qHgm
 l0x4yZ9Ulu9usj+Rc8UI4pRDQBwAO1W5PHx6Hfj13njYiOmIb20Ss/vWimR8tUHOkxVCgN9C7wB
 ptjvWbTplLQkqqnIq01NQLyqfXSUcd0E=
X-Gm-Gg: AZFdTZdCq8Kk7v6/SBW4u9TSY5CsB5MQchYHlH65QDulkX5oypiur92cGjP1ubWTjZc
 BwW1/cBTa5aQrcKp8+D8+DlpXz3elZUNm7EdBa3fliwqXlMTMAlDQDTsNwTIMtHOUbY8S8Sb9wU
 VDDfzu3iJO6H8VByCcCMZUu6RVTtdl31zhqmotW5SrwLXrloCq9B5aZ0YQ6pB+Ha4djASqsRWk3
 p4K68il0zP7P6TQEEO2GHfh0JC4vTxpv9BLIBZ5Vh+9IT4VkqN9XX80tSgbofMAuTg80Fz4GmSW
 YP76a4+jV4eaj5y+gx6666AXRSPi4IhYs0lPOOnB/4Xfjbw0u1vpft0/amN3AFjstnQj3vRI38k
 EHTKJ+VLqLrLUxUUfMpD4NjInpz4PYqezCfNb2vjTo58rbgfIum5tT7w43D8ozqJSo/k=
X-Received: by 2002:a05:690e:168e:b0:677:c761:6061 with SMTP id
 956f58d0204a3-67df42b5aa0mr13509962d50.16.1796132055499; Tue, 01 Dec 2026
 05:34:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-2-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-2-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:34:04 +0800
X-Gm-Features: Aa3M54rjuUPIpIxeJTQWRy0Sn_3UCuvnj3pTslCfC--nbBcK5cVzLW6_BPSNrnc
Message-ID: <CAEUhbmW9N8xs9pZzLCMyindLv=xTqoZQKoxjUNQXbi5ZbVpTGg@mail.gmail.com>
Subject: Re: [PATCH 2/9] hw/ide/cmd646: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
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

On Tue, Dec 1, 2026 at 1:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> cmd646_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/cmd646.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

