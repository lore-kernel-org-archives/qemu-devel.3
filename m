Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976B9606A33F
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyAzTtMr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO7Q-0003Wx-7D; Tue, 01 Dec 2026 08:42:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO7O-0003Ui-GE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:42:02 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYO7N-0000KZ-2U
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:42:02 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67db1f6f50eso12389444d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132520; cv=none;
 d=google.com; s=arc-20260327;
 b=Ll9eJ4yWWJAw+6IFqaIX2ILAO1OlT90HdLb37AucNXdwjid3kQ6nBc0zQFpy/71h5r
 am60YBcK+A6aZg4k1Gqmvm953FwRYf3oHMr8Pch+gkAHnvMp7ebZtmXrPaSAG+R8tXhE
 Rq3Okw+6QNc7nJI96QjQ0hbbOk7XdmBlWRIbFOWxTJBvvDDeT3UEHICZISoizeWL/3g7
 GFmvSEn6pykpHgkez6U4/pXtQsEvYh/9BWe9hjFEvaIbN5o7ea8mef2C/KC/f4XyE/GN
 cHvPqSZQzjyxS4whB8gV6szUxClbW+Ph/woUXwCPCvX0ZgwlMk6NB61LuBrcjeoa6JHm
 Uadw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Rb1zf8jaV8nTv0+91ySKn4Ls0VC0VsjZuCx0lPIt2vQ=;
 fh=MuU8N0uWW7PeNKqGeUofsHdO7XwlZMrJJGHcs/6hKRI=;
 b=UMLyJ6/XkRRRTCZqnNlcXqOVW02NhEv5M4FBakWqTb5jEOogg4ogDbclsoIgEeU0IZ
 CeqxUA9RKAL2TEG3mfF/l1JHtHuJFSwRkce6VmvzcEPOGnwKekNZKKAvcOJa4cJws3+f
 wf7nFelHAmYlceZnYcEWD+G5TUBv1TCnQZisgm+bfRmt2IdSK6cOPYuNerrcdEqzUtua
 bzwrMw9fQm/MrrTXSDBWaRYo1R4OrwA4x89o8nIODO5o/DFn1/jX8CKIB0J+SKXmttbO
 EQbwTr814Z1AqByf99nlTujD8hBOIvBixmhaOANU6IqcfMdrhKzOP/vjQqvcM2JFCkSp
 RaHw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132520; x=1796737320; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Rb1zf8jaV8nTv0+91ySKn4Ls0VC0VsjZuCx0lPIt2vQ=;
 b=VyAzTtMr1MsCT7F0uXlE/QP37TMaSaZfvmy/HKyrnGEW5Oc3zrO/BnJ3xbsdlEj9xV
 OAejzV7/jcQhiRmtaU0dFABdoSzF+LqGa7e7TTd/QLieBP1rigQ0EMH8hXJMv6kZMCwI
 Aww6xW0Piuh+LYiyZyr7j+HolWa5lH04u9Mk2J2AYfrriCrKW1pIR8yajtt1+s3ctRB0
 zqmNEcZAt103srC71iKun41311nxVGGmxe2TxqH0ihBpvkdPfEA77wfIGPqjkIL1Gp1x
 mOVtEa86suXu5klaWPoAQWlqAqUuPk82EzGYrrqf5b9mzwKnT6bY3T1LFtCja5vsKFiz
 uGRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132520; x=1796737320;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Rb1zf8jaV8nTv0+91ySKn4Ls0VC0VsjZuCx0lPIt2vQ=;
 b=NNCxmfWopxbcp5i4y1/golP8rWHYgLI30QtARKgPZG34p+mAlcjPTh5K7FmXz1h4ir
 YhBKlTXSlvCSYnTYc1fx2USxDizYVdUYeiT5fQKhFhzeIdrmBNCquHh3llcvvo1Go6Ge
 1MLpgd0Hd7Z0pAgrgA6x8Os9Fs8hSsH8k9AO/miaX+70Fi6sA4/0i8VYL02SoewoFwu1
 VPASikAt2InfI64jUv8FV+IBkLFcMXU0l5+WTzvDDnBHLZIqDQt07A9uh9/ZQsclAbe7
 R6pmWLvzM8+8nnrstersqkzoIXzg1yih936pwfjD7JhL38KRzeOXq9rmoIrIyjQ0jASR
 b0lQ==
X-Gm-Message-State: APuU4Z9rTKgyV1UPkFOM1SUrYWAq40brwHraSvCzXPh8cXHatG/PrwaT
 l74Wp7Ut9OVfybFO9PMzvLYvvwz6hKnz8tAz7Mc7Z2ev3EMn/HSbdyDaQF/nbAx/LrRQwcqC/wj
 FRNtts5kc2JiJj1GDk1Iof0nHdki+NdU=
X-Gm-Gg: AZFdTZfh85z1P/4+oBPC+jAwvYJQg+m1aMs6J6WgcfGjl+h/rqFVr1Dvx9b2J0PHqOk
 pEqD28FQ0LDF2sYcuySPUaV2zK2QmIBZrjenQgMPr/GFBW4I8xohliY/lsTMxVbD/wHXiib6Rs6
 /iujYCEjx6qgIGBOHUfqafT/y3pA/Iu7h3rSf+bVQob6gjUK8ZHV3Ad/uuyXXcCt2QZEEAgsQHF
 SLY5m2SkZ3+nKYaRQXpHUNRLrpOxH/e/15jnJ1JjVy0OanAQO90xaKiDwfMy86jKq9IJxtD3/F5
 7cCgB+KziHJDUENJNp+UPbL+ReZHNjCNE8SxfJ5AMP6XMa8woVBV3OOCsicSc0xLq0UN46Jto2o
 /GcDDCRcj26hozKtIYxJbpR4Dg1+CXBVIxkVVJqBTuRieaTDPVXiBG6YZNAiyW9zz4X4=
X-Received: by 2002:a05:690e:4105:b0:677:d31f:5a6b with SMTP id
 956f58d0204a3-67df43d07dfmr17216627d50.16.1796132519787; Tue, 01 Dec 2026
 05:41:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-hyperv-resettable-v1-0-bc96d292edaa@gmail.com>
 <20261130-hyperv-resettable-v1-2-bc96d292edaa@gmail.com>
In-Reply-To: <20261130-hyperv-resettable-v1-2-bc96d292edaa@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:41:47 +0800
X-Gm-Features: Aa3M54r6BC5okK-NThcepzcALgLAvptAUYJJFiLxJqCGjSd4NEa1maKqgVKob4A
Message-ID: <CAEUhbmU76Q79PW0=7AQ7VL+L95yJi1ZRCv_dtsx52U44tZdCZQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] hw/hyperv/vmbus: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12d.google.com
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

On Tue, Dec 1, 2026 at 2:34=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> vmbus_dev_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/hyperv/vmbus.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

