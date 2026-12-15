Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AEA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJZU4FT1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVYk-0006q4-5O; Tue, 15 Dec 2026 11:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYY-0006nM-0d
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:39:14 -0500
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYW-0007WP-L5
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:39:13 -0500
Received: by mail-dl1-x1235.google.com with SMTP id
 a92af1059eb24-1aefd1bf74aso728719c88.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 08:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352751; x=1797957551; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=IJZU4FT106Jo92gxxfGhyp6Xc2rUYQj/6GeLAnCAmMBNrQJuw4TgopOymKOzMITa0Q
 aD8DcJ9VrPhR58q2NkSX6B6reknpLEgJc+TRgKeND36yxsEG3C+L5++P06lU9t4EvtOB
 fXAiSYyrRSJ0UxRVklHyqIcdvUiUlZHA/4TL6WJLo24STAKr83nVngr3SrGTtAFjFvmQ
 /94CWbMpJeMAI76hiHwWOzTLIcdmFjG27auC4vQ17vwu6IfbQSrT6+iL//32ap7AxfbP
 2kx0u8RY0SyQBNjxLmG8pz7S3uEIzLErhmicY5iy4bb8unYJLkTd1TNUPRD81NKJ38Kb
 oZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352751; x=1797957551;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=pl1R0fcjs+oxithjCzfRn0CZJA/JaYbTZ7d2bob9/l2STjxZBhysj+C+//jRuumbXH
 Ch1odOM+eRuyZWYF3SoF/bsd6IQwILRH1CokHcwNFPP+eUqKUGqGXYP7CPV+ygPT1JgC
 E55WAvvwpbsKt3TBU5CVst4bvCIVtp9sU7FbBhGyf3n4SuDfftMktH3C0aPXAgGohxHY
 dfRnBUjjU8qavkpPm8jxU9Yhlu9f2o8vHfh6+RiG3Gu9Gkvyyy5YNTw15Gt6+CCwQVMv
 wtVdN1neEftzcvZmBB+B0EjfLV40tXxZ8ZPRK5pVxOyOe7wiL6MnY7fmZziUUs4Pij7U
 yo2Q==
X-Gm-Message-State: AB4q+uEsgXQ7EIUSFG2Rpzpzm2QsL4k4k+FTxGSBSnvxtZvU9PnL11lh
 IGt0dEeJhIw3wbZVfgj6JE87e189Y857KpcwN7u5vTUCRYJECDjx3ECTfuZvZtYD
X-Gm-Gg: AZFdTZfB3E6JqYz09q7hMlJOHjY/3aZTc1y8DUieKHo5dVMvSR16hEVNViaFpnupHyB
 lNtKcPY4zQ1PRvw1QNdPZ8PrOedgFDJBOG2wAuqh0ggG9cm23zxTUyqnJxqIFzPhf8BNqt0Swt4
 xGa7EgKPi8e3k1SEFg/ftRD28P2ga05mgeANFMvKewiRzM2eMGxQTtBK8i8unwDypjjGr0ju/ac
 Tq3vLAhH6L7pexVr5FL2p0CdkNiS5GpiIYhB78O6b5vzuewAJyjjTxwK15akPja1V+WhIDTxqKu
 vB6JYVYiLYZ5ArhcRHDVJhMsSpngdqiFPaO5P/NjKdL/CRtveWRPvIbIi/1JX0NT16yobppm72U
 4fFJFL4yxzczC1PJoh5ZoS+cIxLBivb6e4ionXT/KjVQgk8oI6fUZerIt2JaVsCQU5RxHI3YL/s
 6TQb2DpUdRf/Ctunt0nyouyycupKcI6CZkxeuyIAN7DDOzpqJm006eQ/NUuRDMAz1KVFpOTezwp
 WrhA/hzqqHO3JfpqdbtLSyLlVFdM7JVe8/n0B1MJdBLTOIP2h6RxGamFN7gOZ/OtNykLvviEasM
 tDxZ0vr8xEVNIkSDJhc6jwh6
X-Received: by 2002:a05:7022:b19e:20b0:1b7:841a:d75 with SMTP id
 a92af1059eb24-1b7841a1346mr2291034c88.4.1797352750538; 
 Tue, 15 Dec 2026 08:39:10 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm4772788c88.6.2026.12.15.08.39.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:39:10 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH] hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR
 and GICR_INMIR0
Date: Wed, 16 Dec 2026 00:39:09 +0800
Message-ID: <179735274944.3405724.10508894989413725972@gmail.com>
In-Reply-To: <20261203111104.3402089-1-boxzxd@gmail.com>
References: <20261203111104.3402089-1-boxzxd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1235;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1235.google.com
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for 12.0 when the freeze lifts -- happy to rebase if needed.

Thanks,
Xudong

