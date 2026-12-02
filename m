Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39511606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jwjWKaH5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsun-0007oo-90; Wed, 02 Dec 2026 17:35:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsul-0007oG-CT
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:35:03 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsuj-0006Et-HQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:35:03 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so6816676b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796250900; x=1796855700; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5+Nan6gfmtafdK4xsTHPSYx5fB2F7cooearWJPrKFz0=;
 b=jwjWKaH5uY5D25YO7OB6P4Y0/vzm0TvbsRAuQZMfA0KRtXTizws2I/OQZkF4RcApXu
 TjR2WnHz6MW4/DmXevilLRi5SzFbtmgiVkw4P/dG9MNWdVvvsm4b3lBfxuU1LWkx7ZL9
 /VC35Xv0HteaCTku4NqIA252CVzpIdyqkU/Z8QU5XP1j3ZBsMlx47FQ+T5pdou8Z/5ar
 //OkbYSjdz+1P1DEbVf+sXBLrmJWKfFT8rfeOrLH1Mk4Z3mR3ldEhpquOrV8qa8M2215
 alH2msv6IQQyJsTdiPlDGHhpQfY7aiCO2WE9BB6YoOKrlvddxWoYRHdIITM6kKwQL3Fv
 kigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250900; x=1796855700;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5+Nan6gfmtafdK4xsTHPSYx5fB2F7cooearWJPrKFz0=;
 b=mXXEm4iXwGzGadJ2ySdRVwWpl3k1ChXVbVMOc9oxUZ4BVNoMp+rE5GJiph6uIBzU+K
 uIfEjUloAxcP0AqVhFJfZbPzbTRG2dxAgfSZvK5MDyzmGb/d/uT9l5IJTbffslag3joR
 LTjkxM50IfCy0ehllbKLX9M5OZc02JlxvTgvnmazmhFsxCP2voMyyDBkUjCPIATBN4QV
 o/wxxwhww9wAgNKaEDrUWbON6jlYNrg1UB+iWbMrI9EJukmgMZKSUotxbzqPMXehy5R4
 RDAcdMMp8j7O9HrTRA7SBWA5jrHEArIS1IsiQdJyzPGvjLCVrX/DyX/+wKhKQ/Yqi805
 ZnUg==
X-Forwarded-Encrypted: i=1;
 AL+hErEK6shxJN3CuB6e8GBMe9MaW8pJIvmY9biWYs3mRyQu3BYZ7L+hgb/A3IMupwQUkRyMVPOie/IqX1Bq@nongnu.org
X-Gm-Message-State: APuU4Z/rSAU7PjThWF9IL14AHij76P+JOumPTLTuSEBs/wlU6js4gFNw
 wrJyH3hx/i+yBUdGaX1SQfzpPJUTob5D326v6E0s9avqwdYPd5x5Gr6udQb2FpLz7rI=
X-Gm-Gg: AZFdTZesthJrYFDJ8qDWMLqFm8XYcPFXF1BZrzwWIGfBCJLpCIhMER6TFMDx4vTWhZt
 S28LIPVTMvytqoOv321yyk+Je9FanJRdmxwwgrmtzY1oG6v3RfIvkFVKfdRsbju0ab5mx9xG3rB
 WYxQRbxh3Gm7yog3kkiZRQde7/Gya1RmVjfEEnRvWC9oQFuBqQZlFrEehDQhNvkuexW0g63F5pH
 sXfwb936EpcSZ8i4SzILcjfdsfNGtWJlEIrra8KiRFtjPL880uonGqypgEP+F0Czi8o8Redr7Xb
 5ulnqF6599PgSVBcVRMeJTtYd68HRMkox5dNp9eys1JsEXr46KaWQtp8fLsjS3yolipgLYW3tK2
 raDCuQgu/BOVylsvqeCn/eZE7AUL98kRqWyWJry6vI2W9YhPieFYNsMv3mIG0WxhMHncSo0eEzO
 WJ3n5FAv8XBGydnz7Az66Xad3turW9EutjXUoNLiBS3XKK8iHrLvkQ3WBOtiY2PKvqREedzfe3m
 c0lCbzKR8otdwsFosrgrqatT0opCJ2V/ZS738Rb22elvPYJ5V9OWehtEjaoIIEvtUGc3RuReyu0
 DwK9FdIlnG9qvHJv791mrhM9k1Tb1nuGF8PzOB272u+FDh7mS7bZl99W6+zSU+6RgaxRDw==
X-Received: by 2002:a05:6a21:32a2:b0:3f8:9a14:4724 with SMTP id
 adf61e73a8af0-4014d456c69mr46026017637.30.1796250899661; 
 Wed, 02 Dec 2026 14:34:59 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cfafsm22909261b3a.50.2026.12.02.14.34.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:34:59 -0800 (PST)
Message-ID: <2f18ded9-29ca-4d7e-a977-513a78042f69@linaro.org>
Date: Wed, 2 Dec 2026 14:34:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for v11.2 0/1] backends/iommufd fix
To: Eric Farman <farman@linux.ibm.com>, qemu-devel@nongnu.org
Cc: qemu-s390x@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>
References: <20261202154448.1590968-1-farman@linux.ibm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261202154448.1590968-1-farman@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42c.google.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 07:44, Eric Farman wrote:
> The following changes since commit 3c061218fcf37a98c944ecb88cff56f94f5c0a43:
> 
>    Merge tag 'for-upstream' ofhttps://repo.or.cz/qemu/kevin into staging (2026-12-01 07:34:03 -0800)
> 
> are available in the Git repository at:
> 
>    https://efarman@gitlab.com/efarman/qemu.git tags/s390x-20261202
> 
> for you to fetch changes up to 9a3f339ca17adcb60cb47d517bd721933c0dfa2b:
> 
>    backends/iommufd: Delete FD during backend cleanup (2026-12-02 09:06:53 -0500)
> 
> ----------------------------------------------------------------
> Fix devices connected via iommufd
> 
> -------

Applied, thanks.

r~

