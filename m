Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00C0606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sTWWZBqX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWph-0006Fx-Da; Tue, 01 Dec 2026 18:00:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYWpX-00066F-IL
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:00:14 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYWpU-00023R-Vw
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:00:11 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so107751695ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 15:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796166007; x=1796770807; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=siXlW46YdNTv9BhOzpa8Sx27CmvadHDcYWTuPtZmGIM=;
 b=sTWWZBqXot86osrSjH7oU9gDuhzZhDcwlb4/tOWBo2DlC3tNZ8gwhDQxk6wQYP1oMI
 YUB5gxlfTM4+IUIUgZaAi95YIV4oMQTTpwNlW/UPAwFAuVrqdYECLOU4yPzHlOUOMtqK
 jRarMro7t+31EjsjXBLSi/S9CmRTMX6sSEWVBIwS6KJ79+HIz72KlpwCx4RWCPewxGXj
 6DO25GM7NSND87IJp3LQcL2ve8VIcdFExWCp6rYLhTjxVpvqwGYGUBjsls0wJNfk61QO
 BLGBpPCHMp5qfS8fnBSmHsqIEvolNWI9Cafe5A1QI2n2SMil0lgPwsHLa0EUCqC23aY3
 FlNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796166007; x=1796770807;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=siXlW46YdNTv9BhOzpa8Sx27CmvadHDcYWTuPtZmGIM=;
 b=LBZzXN7DASaEiayDppSY+P3SqrVHFepWL6CEe+1NlqFh/C/xNnwJUZbRujrTM26zI5
 nG1CnaGQpmkSRWL4dwQTcPoQWwLFlWAx26MU6dsw1tnALqdtDCfEHrTWpkaMHsjQIsNr
 JSjuk+AZoVsDCVrGJtyqTH5Jjv7azhMDe2SfMfyX44pKovKXHUe4swREeX2Sy3kwZML9
 B20dhrQRWAH7zGL0ng/uZkKBYWKOOFUVeU4/q1QK+81WmfMynJEQKRyynquSUn/IhNHU
 a+mvebfrmmB02SeVDXqhTGv3BQ+rfJRh07ARitgyIb2lmUMB+Xx0gn5avaBROaaAYEAr
 00yg==
X-Gm-Message-State: APuU4Z8OhDclLam9dlLTSM8zI18GrekWFO6+DKSELYscvhUHdb4pehMz
 Hjae7+grYFfCQSCcY7/CYruO+Cr2yj/b5ms602MZ6zZLs6/Hvb9rdfPZlfCnN9Bcpmg=
X-Gm-Gg: AZFdTZcMNZdzHIsDUGarRwHvEqqjtJyy5nrQ9qHZC2X+NTWqH0EHz1xWyhClLY4u46b
 ztVa80s4l/Y8W1sqPTsNuib6GKDHwl40VkVUpGRNbF8QGXKntOBNEYRFSgTfr5pBA+NP+RXDaR4
 RBsROFsVBb/RDcGFwJjvBg0uH6netWjLhflZphrU05WsCf754juSCUkjXR33Dkoty3zLYZkPHLc
 yMApbyPKCx8FXlmpIVNEqIDOv6LEwqk8zW2QPAoFsHx0bfwgzouIwVRWdAje/nRTjHjBdKLhcQP
 +P0yxRS6xB4fKY7yMN5zQYMODDhn0OnSVWLFT+vuC6XM8YiHrwMXhPc4IQkZ7QMzfDCJ19fNyQd
 G1ueRjc7jQ7Q4MfYGYpnoiBLuf019SFo2HpqbfbRdC2ZYnm4LtQCCvTT4bBjizUqDleX7cDXKB3
 cOx85il2hFsU6cVo+7tKcwGVvSYrb5xlX2agdmBz8awjFpoC13FpYDKRIirLaq+4EOOiX4W631F
 qtD+E4VizpC/fpr18nha3NPkMjXUQWx3cv3Z+J+eCCKH2UlkJNCd6e8G44VBV5fCC7vekjWhddY
 c61PA8U04ICB+qFl2JPCgQ43fo8tXhWGrsYEAznvA/w9nQ71RYW1oXr/Pd/vDDzT2Tmlrg==
X-Received: by 2002:a17:902:cf09:b0:2f1:751e:906a with SMTP id
 d9443c01a7336-2f1751e9230mr5837035ad.27.1796166007183; 
 Tue, 01 Dec 2026 15:00:07 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0b8a43768sm132033135ad.31.2026.12.01.15.00.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 15:00:06 -0800 (PST)
Message-ID: <688b9756-bb04-4787-af95-f6916a6e9ccf@linaro.org>
Date: Tue, 1 Dec 2026 15:00:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/6] Block layer patches
To: Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org
References: <20261201141826.295840-1-kwolf@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201141826.295840-1-kwolf@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 06:18, Kevin Wolf wrote:
> The following changes since commit fae886567b48c672977acde6b775dd7e2d2121c1:
> 
>    Merge tag 'hw-misc-20261130' ofhttps://github.com/philmd/qemu into staging (2026-11-30 14:02:58 -0800)
> 
> are available in the Git repository at:
> 
>    https://repo.or.cz/qemu/kevin.git tags/for-upstream
> 
> for you to fetch changes up to c06e442945b8c70b2369d1442fe2f4dc84b20a78:
> 
>    tests/qemu-iotests: cover the dmg LZFSE truncated-decode fix (2026-12-01 15:03:28 +0100)
> 
> ----------------------------------------------------------------
> Block layer patches
> 
> - Fix performance regression for non-serialising requests
> - qcow2, vhdx, dmg: Image validation fixes

Applied, thanks.

r~

