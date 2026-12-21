Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16CA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HOeMvW3z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZ8C-0005Kc-2z; Mon, 21 Dec 2026 03:52:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfZ8A-0005KM-S3
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 03:52:30 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfZ89-0000XH-63
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 03:52:30 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-ce3ea79807fso3226009a12.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 00:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797843147; x=1798447947; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=96mahTUNTH1JdpcXf4rHVLSGkzmq2i+90o/9Qupy9z0=;
 b=HOeMvW3zUCnGmcOrVVp64ypIdY6baMNrvsY9sAsQrqJMIosrNG6O4fzHxDo2Ncw1tL
 uE19Wq1XHyzJioS/jfHFwHrFKo2O5N8gfsSH5ZRsyzs67529xdUStmGabX+xaeHnlD2C
 8xZeHJaN5MoE/37i9lWuB+cMABYbs93OG4C3KkFTNJwSsRW3Rbnos+Le7kNOcZQ1RlpV
 hv7/QrG+zgu95w+/iVnS0M9rWVChQx1FQWG8/iiXTxZTjIu5fkVs4L6bwXGbEDFm3DJk
 cfWnLwZBSAd8BnknTh9xTz2OseUuEO475g9kVOBW1c2AoYuQ6oSEZOwWpNnBHMgMF5G8
 MQaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797843147; x=1798447947;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=96mahTUNTH1JdpcXf4rHVLSGkzmq2i+90o/9Qupy9z0=;
 b=aLy/EbpWPFPcDUSFwf4QJzwH1s68ECGex0O75MZzkRTfBinTYiPfOTzV+gLZNf0pVq
 zzbQ8tzFLfds31ytHVx8zP79YSqQ1wHLjd3t8Sqeg2HpuHMm8L/NneGW68DOqCMKiqTy
 ajiG+j8bDWc3f+EBQR4bfyUtTkaZi1vMaLDRGaa5X3VVgIS8aFzjHlk+YxUXPOJPHMca
 SuptqwoI9l6bPwNuGGpAn7F2XToFb2Y9dT5Yj2OJJwYUabEp+lhg47dPiRZveUHSdZo8
 hOoEe0syaXISPyvev9bE9aRRBhaxiAA7YNIuMog1LFTfSvvfMk8rWD7msrNNTPBHc73x
 bd9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFznMYuhpZDC/anXgKxtHESAstZMbyBM8ogc3enbUy7khOtzqEh4/ZFokZeF/VMTKipvP9dqBVBmyI8@nongnu.org
X-Gm-Message-State: AB4q+uF/V9chcOuVKBRGuch6LtNwv62CnocXvU4sfhvfUEeU2VbdX2nF
 iNt6zAYcN5c/6tKtYgVjMAmsudFl2+5i6c7NjKZlCakMHcUcgr9/UHGEyX5h5PUF2VU=
X-Gm-Gg: AZFdTZcgU1u9OIeuTAWauRxzsa9fJixt8hE0kRH9bX4NoXR4ILxLDifmyRbFOXfDObI
 ZwC1wuZ+lG0kWj/wqDiKLOQj6/INOyRhSWziIucMwJeBcbMFCJdySJ+9aAwwPd7sQb+Jz9+M7t2
 hgCR42V7YjsNWpcE02Pkzhl3hErzcJd4DXEEnelAFwDVUt9nFOzBbE/SUEzI2+EDRn4oAzO9TR0
 X1f4mX/BmQ5wfopU1bVKb0wXOZTzCMV7un9UrYK3JadFzix9J3A/PMw7SzKcH1a6v5qEyL93rrI
 4PEQenq/CoN3klEoHrn1vnM2SZyQO6py+7QWnLZpsKvvbsxbdfge0UYc77aa6w3IuJheJI9y80j
 ln2+jD4LsMGkM4ZTm7+V5TzXitTQxC1UKMVZpnBWinUU0bx1GDA0IEcL0/DPfxiGirgaLJHr7sl
 vf34Rf+e8NPckX2NL9NvPMiPko2NpHRscHC+0PY7HGKz42ynVVwENO61uPeqmX3fcW2Q4UlqcOf
 KnFCpH3B8BLlfsyLiihZHjOjfNnOgbK7yEw2CkCyuUKxfIM+YIuCImxqCqKOhU+JrEz4DOEX2gm
 JFqriBFs2KXcuzdG0L3jc12XcW201+BWoXIWY8uG0HgI1XL1aoUN788bLSusxVPDwe1aGA==
X-Received: by 2002:a05:6a20:10c6:b0:423:c74:7f0 with SMTP id
 adf61e73a8af0-42cb389e637mr6405050637.6.1797843147215; 
 Mon, 21 Dec 2026 00:52:27 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d12a258sm5199353a12.8.2026.12.21.00.52.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 00:52:26 -0800 (PST)
Message-ID: <74cadb91-1e1c-4ecb-b9e7-aa9a6daf392c@linaro.org>
Date: Mon, 21 Dec 2026 19:52:16 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] Harmony fix
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>
References: <20261220042304.5127-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261220042304.5127-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x536.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 15:23, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:
> 
>    Merge tag 'mkulke-pull-20261218' ofhttps://github.com/mkulke/qemu into staging (2026-12-20 13:22:04 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/harmony-fix-pull-request
> 
> for you to fetch changes up to af5b7419dc4dddfa826159edc3b50a6ffe48709b:
> 
>    hw/audio/harmony: don't fail without a sound card (2026-12-20 05:12:14 +0100)
> 
> ----------------------------------------------------------------
> harmony regression fix
> 
> The new harmony driver introduced a regression in the CI for s390x.
> Warn if the voice can not be connected instead of erroring out.

Didn't work:

> 1/9 func-quick+func-hppa - qemu:func-hppa-seabios                      TIMEOUT        90.02s   killed by signal 15 SIGTERM
> 9/9 func-thorough+func-hppa-thorough+thorough - qemu:func-hppa-openbsd TIMEOUT        90.01s   killed by signal 15 SIGTERM


r~

