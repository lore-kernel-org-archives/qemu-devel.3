Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBE1606A688
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+euEPtW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSyi-0003cz-KY; Fri, 18 Dec 2026 03:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeSye-0003ci-Hx
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:06:08 -0500
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeSyc-0004YX-Pz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:06:08 -0500
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso1688942a12.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 00:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797581164; cv=none;
 d=google.com; s=arc-20260327;
 b=EdAa3LL3n7r3yCKYkPbutU+Er4Cy6hKS6He4FE88Jta+8NmqRhlGIG4PLAe7eYUAz2
 WooqsX8/qMGCTMKRL/rvw0zwkdkyPK/IjnE5hnARFmJRlp1wjPXUqGwQtJjkEoHwJ/Gj
 4oA6RAvVnLJKAbySsrGN1hfNcyX1PRFEw0FgxJeUVBefSrR0XxNkKxGxYh356fpJcoC6
 k03kCBPHo0HsoYLpsomYEP/UtwUxAd4lY/j0bvvf6HZmbPYtH6wAY2OX43R8+HUnTr/J
 woh2wHkpk12X4mxI42fFcZBNZuEdtVsH1VUkDnYBCRplARoxnwSzJ6RS88KFKrQ1sexN
 /4Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JFYDMs99Uru0SQBMH20NM/UYB5XdmV7ZrxpdY23U5xM=;
 fh=QD88kLpZJDU3z0XK3/UHQyCePiRnjXQYMg9CTzldYXI=;
 b=plqr9PxzfzlMYWK3O4Br3ErMQRh0i8uwtt+1NCq6x/zp6LYw3mbFnxyv+7AlGA+wBq
 EBz4QgKRvm+qiz0Z4yEt27EJ1G6cTFO0mxMbHuQzJNU6tsEjuPrJnNSRxjP0Dx/Jf0I8
 bIzbyy5M670168mD80+fqyFQomaYfKFgHtbjeZjMOfdRpQPligYC61w7DSoYB/Du8Nin
 zhUCgLLVM+bQkIm8dYtPt3X1i9vB1GxBDPiZqPhmViJQM0nMg+J26/KVE6zivS030UUr
 bgKG50UYnwG23Y5wwlYpNVjADggp9DGiBA6oKLkKdAIkJuudV33PRHrQ1ri3jnn+vEUg
 Df2g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797581164; x=1798185964; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JFYDMs99Uru0SQBMH20NM/UYB5XdmV7ZrxpdY23U5xM=;
 b=U+euEPtW3pgjI3UNzcYagsTl8654BrOBnRrgIAxe1ztZuXWjcF6EduV2cJp/WZuhi3
 rfYTCXj70iPp9P2MT9A/GpF5o0GpSWaWkVzEbSnZSVZnKB1Nuo9bTgJYOgn8ETWvGuTb
 fyQZJQ0zE2IaBrAbK/ECw7v1DuccBV7MOkhydbMaFkJ5QDAjhjTuPT/0Cpy6YuE3W70D
 FUJKVF1949vu6Ur7UTPwcDU5W0p6wE9F8LQI0SBdmWje/SsyrmdkEivVpTs4V9p05WO4
 HIUs5KDE6wShmPMdO5e5Jc3A+vx8gZjhr7wRzy6TtDrWV/xFLwvaN4xfRWDOFDxGYsHD
 VS3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797581164; x=1798185964;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JFYDMs99Uru0SQBMH20NM/UYB5XdmV7ZrxpdY23U5xM=;
 b=VbwcvZJMTkGw4M5ML/b43ZLmnZhCqjaV3hzbiHQ8Vq81bJEs9mIZ6onFTlcGbZxIjy
 wL4rejM+IFOm0H6sS7tazJEMByaURE6Yr6+tJV8EnMb1L0Gf8x8h5x1qEOG9nRTYRXGK
 Q0x5HXTf6XcoMNITxxkHQSVFc2ZGnvOQS2xNratnt5thCOsKDreoTzt/39wqvk+G6xQP
 U0sIOKadgJKRmewsHDlINcKmCpIZZC/65d6ikLedeBqVJ5Te5hXeNVdcq5DbzlcEKb5U
 akvlAOk97iJPGLoShSTI8dQu4me7ecVOjL5jKghfPvsI5jdwb+SgVKQfarZ2qWRa9C1j
 PzHA==
X-Gm-Message-State: AB4q+uHXts7EoPv0LgKy+WnMPUSQz9frS3HXRUjQXcVnkJvtSgZnfOCF
 sUbGpdY3Xjo2it/EiXZa55o1IpW8T7kzQ3JCuqVOzPZto2UkUUuBJlugauyDSOQcTYZvMp3Kb0Q
 P3y1QPqYLL1YfU8BlY8w/paa9C7giShk=
X-Gm-Gg: AZFdTZcqjw2zRCwvuDYqUbnSFdZU0aZ6jpsHrJ5PUI82ka09rYFpBBo/nJ9edoSaJgb
 Q6jaNvKtfhhI8pugcViTw9GsIFpq1PbZ5y+XsfoPyq7z99p+0ej8eikcCaRFuT022gNHILY57T4
 w1ESAyU29alzvs5Su23EecyXrGtC8hOzuAUQ4uzy/0fkHkptEPyUEPg5A9/JJPzgZOyYpp48PKQ
 w8y++i1ew6I7hKkBgWaizhuYvqZzJK+7cOLsb+cSOqN/z+lwmOdsgNMbU6zqQBukoGULxbTxx9O
 0ZZZxN7KGxzWWPSWTt5vFWj4IOOQ15Mxj5j+tyWr9689vD/0ya9H99UDr+PSVsLcpR2YHuy+Ynd
 jy28kMHRP6w+bWRZgNweIgnyG3dsJi3WbtccSZAO8afEEJqWrXg3ZO1xDYlF5t/UOD0lqSoPTYG
 ZI2iCyTS6LD3SK1Mq6kEP4o7laP9JACgY=
X-Received: by 2002:a17:907:6620:b0:c4c:d6a3:f4bb with SMTP id
 a640c23a62f3a-c56a3583006mr306828566b.10.1797581164425; Fri, 18 Dec 2026
 00:06:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_D3B0DC3D8FF3EB5737203010C7ED9DA93908@qq.com>
 <CAHDi9tpHTjABp=L-NciXmX=i886942gHZsMDsegR5Pvn63AttQ@mail.gmail.com>
 <tencent_69EB72379E3072C7E99D313959DC608FA608@qq.com>
In-Reply-To: <tencent_69EB72379E3072C7E99D313959DC608FA608@qq.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 02:05:51 -0600
X-Gm-Features: Aa3M54qLKtY21-pjtocJl2GLIZzkZcYF6_FJaS8S0F5zmPjnY19UOI6Aq5ndvAk
Message-ID: <CAHDi9toaOGFvVnn6FCd7PVVv5-Yw-sCE1e6bJO-HZpT5MQcpvw@mail.gmail.com>
Subject: Re: [PATCH] contrib/plugins/hwprofile: Fix missing output for a
 single device
To: =?UTF-8?B?6ZmI5LmF57Ku?= <2141602904@qq.com>
Cc: qemu-devel <qemu-devel@nongnu.org>, "alex.bennee" <alex.bennee@linaro.org>,
 "pierrick.bouvier" <pierrick.bouvier@oss.qualcomm.com>,
 erdnaxe <erdnaxe@crans.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=aleszlucero@gmail.com; helo=mail-ed1-x52f.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FREEMAIL_REPLY=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi :)

Yes, I already sent the patch a few minutes ago at:

https://lore.kernel.org/qemu-devel/20261218-hwprofile-glist-leak-v1-1-98230=
67d3284@gmail.com/T/#u

Feel free to take a look and let me know what you think. If you prefer
to send your version instead, I am happy to test and review it.

Best regards,
Alejandro

El vie, 18 dic 2026 a la(s) 1:55=E2=80=AFa.m., =E9=99=88=E4=B9=85=E7=B2=AE =
(2141602904@qq.com) escribi=C3=B3:
>
> Hi Alejandro,
>
> Thank you for taking the time to test this on Hexagon and for pointing ou=
t the memory leak!
>
> I also noticed this issue during my earlier testing and have already prep=
ared and tested a separate patch for it. I originally planned to submit it =
after this patch was merged.
>
> In addition to the device list you mentioned, I found that the lists retu=
rned by g_hash_table_get_values(rec->detail) are never freed either. My pat=
ch addresses both leaks by retaining the heads of the sorted lists and free=
ing them after traversal.
>
> May I ask if you've already started working on this? I'd be happy to coor=
dinate with you to avoid duplicating our efforts.
>
> Best regards,
> chenjiuliang

