Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D75D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J/e5EM/V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeWLx-0002kB-71; Fri, 18 Dec 2026 06:42:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWLq-0002h6-Mt
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:42:19 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWLp-00037F-AO
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:42:18 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-680b4095e4bso1636498d50.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:42:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797594135; cv=none;
 d=google.com; s=arc-20260327;
 b=Yvogzyfv2YQDf5H6rahA7dFGyU3mu9XlUafyGaYEzwNK8EL8TBdpBxIs7QpkKp5hEy
 AJ4rFb/ecv6sQEEWZtHrmKQd3BGPkV8FJgECr8rac8R+3H6/tmrlOhi8I0N08EeFVddc
 V5XGG1Lo3pUd3eqpTBLnxeERrbQLE4WNT9BhsfvNpuKqi7W29JHshSyH1MVRU660IeR+
 sQ6kiRbvCw7XlHZgiuZfh8gxtSeklcdR9bgAqwf3gPgCCNp4IN3kcVd5M0/y8094r8Fu
 OsM9EYwrON+v+N/2etGpbVK361ena2JU6Uz2h6FUu+61zn+jRxp+GuUHgpvkJolf+4YV
 AmIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Q28azfZ5v0rey3JtH3nYLGt0/ftRot0/2pFMTEwMtQk=;
 fh=Qpl77bHkcE0bYSjiKXT9vs9obKUyn+uhBwvH7ERnfRM=;
 b=AIBIw8oRTMm0/apwU7W9wMTGvzvYVNfkPBhgVPe1BLkun2PrXFzE4fw6/MObO50LI2
 /U715pSBKEtENZkMz5m1X8N0uhxMwoscJrOXjcYIeJFrGnC4sz/oz7hepAnZrROwfdKJ
 KJX5jLzdAIXvAJEYPLstRnEyxDJBUs4gbOFvH5suap+BqBNtdqfKhM7yz1xdP+Wp5tCG
 2lsOZ2nFkw+VofS4xr1JRtnSjEIHM80e2FAKRKFi0tb4TQufGYTsv98spCADAd1gmlAh
 XFi6zXEL1rK4AXaUNoPkGoHomh5cFT7qfWJoDP+ITdRgv5kgqDMBFtaNR6Cos4LmRG+I
 EC+g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797594135; x=1798198935; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q28azfZ5v0rey3JtH3nYLGt0/ftRot0/2pFMTEwMtQk=;
 b=J/e5EM/VLXfOwcyRNDS31bmRuWEQdVZD4uCtwIYetdMaPg4LHldsTYb4May538v796
 xTgcvEKcNJT2kof6kj8QMMF5TwGfZWQQjFJiDX5ZFf2gNjVRfZbWup27w76kWiA4ES/p
 MoT0jpasml0UlVUeRXbAFdnFticxuHqZV/gTThGL1+pmiplciuXRkcMvINfJ5RZwjzhz
 vBc4awUDQhgbYP+S6x39GVueKvgyiwDQueAJTkEBY7ubsEigLW+Dh2L8JKc8zb82khj/
 7kIHY+PWwtkMzZS5rR5m7h3CnyCghKTraTGFJKfZcJTjitYKtZJzkVNjw/ZM079yFKvP
 L68A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797594135; x=1798198935;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q28azfZ5v0rey3JtH3nYLGt0/ftRot0/2pFMTEwMtQk=;
 b=Vk74i/OY2p+DI3KyU8VdjJ1Biksx2RLAUf4keCPpvCFmP6xLMhfkOsX8IHCpIX2fUp
 e02yNW1yJFcEDPY1uva0I7GdG+DVMAkKJFKnt7NS7aCudV7XM7Cz75jx625NmaTwZQHQ
 JBjheFjdQP0Xdv1KOPuBXiefdF//FRcPoGgx7RmgM4f6ZUGCxtnumvp6IxO+gEQeQLHj
 yLYHGotJohS8mPwrcgskJyspMhGG1A7ONu/FK0dtuOygIFdNcHZ2YVNqPjbk5ezpm5H9
 9CfXfsAwuSetI/U0P7Sf+iawjIk3O/GO5eowwLcCbuG/RGD7ZRP2DhxL7YUK+FAZfZco
 lfUA==
X-Gm-Message-State: AB4q+uF8/jT0eOaGjiQ9kc/JZfG9rxc0Y92y+C27al2DFsfsPySoVgnH
 Tyyz1Nr4RB5gPm3qi5aMKCsUv4BidC5Q427tDXbiu833GWWwGx8Xe7ZqPCDtS9pk8XWPk8e3cJd
 oshDOZ+dCZk+opUIoJxZ7JjXgVsQya8qfAhupudGf8w==
X-Gm-Gg: AZFdTZcpxjoVophyrYtHt2F2IwS6zYbbIO3h0XC0p60sbvqfEgHYSPodUoa/i96NLGR
 1Flf6mG9PZ2eZN3605rx77B3mTkMqNRINZvYf0GdqZqzWKxw2ToG2nYQisl5QtSUIZoElKuq1oG
 O2V0Bidf8rcdsOxLoIYjcc7hfdvgpHvnIZLLCUC1fUu+CeBownQaIp9tGBrMaiXnFYhYrLZkpz4
 uUFUqf2MIj0yuH/Tfqx1MvfqOluTWqwGAnMEStxw5uL3pKEtsl6QeE9utKGMXbPbq1nK45vjrjj
 cIUgO552wRqcLKCXh4Cu7tqGtKhiRZlU+AndhMH2fLMa+bcRwp+O4ZwPzC+5vhWotkuoTc1O84t
 ugtqTCK59hagS5YWMeu8Y2KBKSV7Q9WZJfzoTlBMiS5ksscqpwxgzPE2UB8tDdYeDZg3IKALg+r
 vSzrp9tSFfCAm+K+ehi91Szq8EWuGAX2d51IKm8SPPPQQ=
X-Received: by 2002:a05:690e:d5b:b0:680:c48f:aa8a with SMTP id
 956f58d0204a3-680c48faba8mr1538371d50.2.1797594134594; Fri, 18 Dec 2026
 03:42:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-14-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-14-berrange@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:42:03 +0000
X-Gm-Features: Aa3M54rbg1y1yHwGMC7-DhSKYUS-R4zuW8z4u0KPixg94KHk9B7lr7gLEngWtaU
Message-ID: <CAFEAcA9RVq24T8b=SdsoOsTg5=bZUGPxUHNBxFyu8MRZ+Hbq8Q@mail.gmail.com>
Subject: Re: [PATCH 13/27] hw: add 'secure' marker to built-in devices for arm
 machines
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 11:19, Daniel P. Berrang=C3=A9 <berrange@redhat.com>=
 wrote:
>
> Mark the devices built-in to the various secure arm machine
> types as secure.
>
> Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

