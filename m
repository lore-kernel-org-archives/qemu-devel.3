Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F95606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpV7RXNJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPFC-0004Zc-H0; Tue, 01 Dec 2026 09:54:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYPEz-0004We-UH
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:53:59 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYPEy-0004vQ-Du
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:53:57 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so14417959d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136834; cv=none;
 d=google.com; s=arc-20260327;
 b=KZZOro4dUUtC8zn7xIkNnxo6ZUwJQj+iSTjzRSokQghpzLP62joMo+OsO/zK7Oi0sp
 7ivRZvqbgO4QhnTtw8rvOddk1ohRvz1Op18/BjDdYj//lgqYkbpiwyS3jB/eV02p05iH
 NS/Xkvg1ii7f8IulkIPCzloU/fVeGdaRDAyrYLeaVlleQEGEopZYdLxgh4pIGKy0quPA
 ygh086nVEf0xgaDvpCG55Jzb7QLHLMvB9CIofBPbhPffAUtZiRoQu3ttyvCfxsGBRLI3
 5Zjd3ke+ElESQa482HGPJNhfRNeKhdFmVtJj8XSlFAIYC8udmYaHY3UqC+iWtejAprHh
 dPKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=eCjbS+9CGB2HbsYAN3bAi7e3S0LHZdDE5yccDnLO1Y0=;
 fh=Man6k8A5+jQCiQQ0BuZVP7tixV1DcidhyMvnEZc6Ix4=;
 b=Ur28distAQ2qR0WTLw1pDmJCIO3274ICCNpD+jWBQ78+/PxurGfK561RqK1zIS4k1q
 xsO+xgyXR38SZ34AmK58yduwKZ8XfmUKCR1cVuUD07y/Puedsh6wdIW95EIKaq9jbv5U
 0qDrm1QsDJLTnQ5l28hwhl2ScBqZqbHFRfFKm7I4sBZQrSFeZsAq2RkHtstHi0gG1TcF
 stlStkFtwxO98m5SYH7n+n+CeaMN+1yHROZe/ktuAj2ckAA/0eC7lCT2h7uBPHGcIgYK
 /MK8qd/S0XnPz3QQsLUQpFADQFTBj30CPSRi6WVt0JegCSZnWfDUgl97cGX8CxgC5aU/
 r3Mw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136834; x=1796741634; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eCjbS+9CGB2HbsYAN3bAi7e3S0LHZdDE5yccDnLO1Y0=;
 b=IpV7RXNJe9v6ZlMeEpsGq71nL549xh6BMWzBix02FKRj8IAEYDnWUi2YNlJptvzs15
 9qUMsQ0mx+XQVWyaA+HhcC38wpGgvHGz+lhUnYWOH6KzvEslZLl90wscc7jPFcZrRNp4
 YlPULNrJzw+obKiT3xnvaOAYFY1zsEru4gc8JRUB2vjNIVjTBNTyKypN9ljskuGJm0lY
 No9PDujVmJoO21W9cRn1tR6cdCrwtsofkC/s03BA8xXwRwi3N3wdHUgVYLjJd80m6IA9
 iOYpQ4kbMkPKQurUqD2eoyCBoj5rJYdiEmk0lkyHH29yjaeS7dJxTtmZhesO7DHITIhM
 qQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136834; x=1796741634;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eCjbS+9CGB2HbsYAN3bAi7e3S0LHZdDE5yccDnLO1Y0=;
 b=UuRpipHBKV9Sg62dHDEbjv2BJBYAXfRYkUKDpP7HQBYOuc3X4TItHT+Zbbd3SFRDgX
 9FBL2SpjWWqsZOR7iRVAeYgWglF7ts0Q41UPny8G4OefQjoHMZ3Z/6tRyuA4hUsKt2vF
 zjqJ7d+REvE5Vp/UiJQN6XCvCvkYSpKdB5f7VqfDEEkB9YdJ5e/lZPZWCh0mw9NIHZDl
 BLXZNbeJGzjzoO5M69Rc12sAIbkPG9UYSoFeKqrANk2WeWCx1TX/dOA0d2+LXLZDfVY1
 cEJA9nuoPAASAS3T9u4CKIRiJveK9plz+0N0GIaeUzCWRQwjHrtbT1/1HJtLkTZ438X9
 yCSQ==
X-Gm-Message-State: APuU4Z/kW6E+X//YJQwi+zerhP/ztnho4rscul2YMIM04eviygCTrcmO
 lJLLqxIVhNsLgSao/eJDB4zh45wB6xKc5W2G10CBiAPz0PsNqJOzrr/A+4mAUk6MP31rIvAPlVm
 f8odU9eBWkkFIp75zTPWmbdf0av6Ln4s=
X-Gm-Gg: AZFdTZcc6mPtSKyihTKcR2O5fAkOhvBOvIW5fpuD+G4l24BCRiXpWLkJIZ5nC9GEcXQ
 qcpXODgTbzmwafdH/EEtGvCzgZILbiLAU0CooFaK8jbSChUjAy22CAbt0eu+ef7EAYfrHnwB84T
 g+2PmeHWUPgHfkfRLY+ykSMH9a4IFE1R88uyURHYelVQ7OoeFhWd6q7b7el+fxHW/fD5l6qONR3
 IPIUnd4I2ydO+TQfF2ZgmSDaQLpv2cwsVA9z4i3Tm1MHBK3ciXuXcci2rdKSSWO83wQ8t4ih3Yd
 JtOeKFm8w7cYbGIo+0vc5IBZgDoOTAn0riTm3BYUA6AJtaGg2oKTemP6NuZbG19NTH7zrg/GFKc
 oolyOy31QNI0LDOwDC/cjolCltDzjRht5SyJuT/b5mTo9HPPWxBuOKY9jBLdJaV068tE=
X-Received: by 2002:a05:690e:801:20b0:67d:d7ec:58d with SMTP id
 956f58d0204a3-67df443b41dmr8386844d50.80.1796136834270; Tue, 01 Dec 2026
 06:53:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com>
In-Reply-To: <20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 22:53:43 +0800
X-Gm-Features: Aa3M54pNInt1-pP12-VfjUkvf7oi-Vro35nL9NFLNzgciR0mMpQxwjdbQXTdvm8
Message-ID: <CAEUhbmWorGnW+CwAjZOg7PNHRbsadqc3YQUKJvMddBeP3vGTGw@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/virt: Use g_assert_not_reached() in
 virt_get_caches()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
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

On Mon, Nov 30, 2026 at 2:59=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace error_setg(&error_abort, ...) on an unreachable branch with
> g_assert_not_reached(), as documented in include/qapi/error.h.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/arm/virt.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

