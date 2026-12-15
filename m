Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FCA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X0uKTmiU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQYa-0005eF-E6; Tue, 15 Dec 2026 06:18:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQYS-0005VZ-Iq
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:18:50 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQYL-0008RG-TS
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:18:44 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso438295b3a.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 03:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797333520; x=1797938320; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vZSoQ8O85y7FoGmuaioJbztN2UViiGjDcDwKK8VLauc=;
 b=X0uKTmiU57zi2wHp8hcTbK8sEsUxIBKuY1uNYP32CSChSMHosIkCMvukPYavQInKPX
 0Cwj0IHijKyK8kOmN6P905j4tdcAihuskNHvggl09j71sAuhoYa0iC+tESkqUDWMjtoq
 C8xCoJOiwDZETCowhJpBJdGtpRmRZrey9qcTbsFP/ShAGk3QjCJQ1aLue08ZeFP/VEA4
 kEzfhXCUtwL61fbYdqkRwwCDJCESeAsDUwSmWhZGE/tVBvAgWRA3x/qlWfEvJGrCsfi8
 mmwnbZJlGpy26fYT6pCv/ko5+UU/hlJwHvkE3/mQTZOkkMpQJTSjM6t9G4zeT29rygnu
 ZDlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333520; x=1797938320;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vZSoQ8O85y7FoGmuaioJbztN2UViiGjDcDwKK8VLauc=;
 b=s/EnkdvNrZ6AwKt1h5tJXYzrrLoCH25OBavLHChi0jhyPSJuslCGPtuCJrW3dfwKRw
 wTzY4UrHYF5QZl+04ECm8C8+B/0k2EuF9z7ukMTjEqql7OSDnEMQxLW85oPhCLs/xOCW
 5NtQhIF6TiQd+Vbm6LzYY7dFps/IvOA837+48NlVY0qP5hmitOCZW5/DBWbwidoZyOye
 ZJZZw7CxjPe767rfrPvmUvO46Pg7rdQFb/xGPWbWiSuCBZhw107kje+k23zJhC9bn1jh
 0wBzeocxik2zvj/nL/YqOzM5sWd7hA1yKT7inU4KwUz2d6RLqXT6t0G85maI14H090Sj
 l2hA==
X-Forwarded-Encrypted: i=1;
 AL+hErF7i8I+/nJsLPojckSHsDiOQJ0UyYqgvid/S0TOnXWvX/BcJNEwxRI70uaBgea7oZuRiAOT5qwQoRlm@nongnu.org
X-Gm-Message-State: AB4q+uEgKTn5050/SI3YX+jtW4MMcMNs4xUZk9q6vRESlYR4XWJv/7VG
 dYHiT4xYsiauMm6xME4cuxBpZbgAuojg2Br/w2AVsvQ774O8NYWRg34rcd7aN56teUc=
X-Gm-Gg: AZFdTZcroZvPUeYNTSJZgs6laAuUu2xpaJBi8iCKVB3mNgQulycTvC8jEA7rUPYrG72
 b9qqvo1citnBGf7KatiE1AhLYYQ3k5Dtsn+1XuEa9/Q/3K6rr3DZbxmTd36nTdBPIxGBjbIaoYR
 78GcW5pHKwW3FE86Vaolz02qC8UZbmO9z4F3G73iKfwsOSpLAI32HxF9Q+2LK+vyhscLnPsDhG2
 lD37/QiDpC3rzoYQD5KSBhVpIALwDjcNZ2ID0QyAMLi8KCUeZNb0lB2pE8ndp2gf9gLQCbEAJ9c
 Qsv8zdFt9ryJVIZ5NrtkziPriQjFUfCOGz6+xPjQEO9gEIMqEZh1BU607CgHHsvgwbgMIkqF6aH
 I+EJdH26ocNibuQWYZ290SGtSaskz5Wz112iURIgTYeaXG237E0p4FlCdJHEzZir68NCj7CFtow
 Cwpj9tms+jJUio31bW/ZZFID0rFtJWPrwuJcsRW09j5NauR5yBhOPeQiOLTXhukPh7WUECKpyjc
 weZewGTRwIim22wYg0q3xhX8lr1ZG2v5aRStz5i+zmwRmI+QqCLM7virMzcs+s4AvkDqEjLoMkS
 MeX1G6VZbAWUspHCcdH61NiW5KWSlj5ssuwHibpAfEKUoiVrm3M4/pHEE4inoUqWmCwm44jg
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id
 98e67ed59e1d1-3b9312e9baemr2109171a91.22.1797333520191; 
 Tue, 15 Dec 2026 03:18:40 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm3534305a91.8.2026.12.15.03.18.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:18:39 -0800 (PST)
Message-ID: <a9d02e41-a3fe-48a8-a495-26a042db3fbe@linaro.org>
Date: Tue, 15 Dec 2026 22:18:33 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 5/9] target/alpha: Determine tininess from the
 delivered result
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-5-01a5c85b22b9@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-5-01a5c85b22b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42b.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:36, Matt Turner wrote:
> Alpha raises underflow only if the result it delivers is tiny.
> softfloat implements IEEE 754 tininess after rounding, which rounds as
> if the exponent range were unbounded. The two disagree about a result
> that rounds up to the smallest normal:
> 
>    0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024
> 
> The binade below DBL_MIN has a finer spacing than the denormals, so
> with an unbounded exponent the quotient rounds to a value below
> DBL_MIN and softfloat raises underflow. Alpha does not. glibc marks
> math/test-float32x-float64-div as XFAIL on Alpha because of this
> (glibc commit a32db99a38), and under qemu that test unexpectedly
> passes.
> 
> Use float_tininess_after_formatting.
> 
> On Linux, an operation with a denormal operand traps for software
> completion unless DNZ is set, and the kernel's math-emu detects
> tininess after rounding (Linux commit b74843b38da8, "alpha: determine
> tininess after rounding in the FP emulation"). linux-user does not
> model that and follows the hardware for denormal operands too.

Why not model what the kernel does?
Isn't that as easy as setting "after rounding" here?


r~

