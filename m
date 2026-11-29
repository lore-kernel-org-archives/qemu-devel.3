Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915A9606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=peaP47u1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXmdP-0002Qj-Ed; Sun, 29 Nov 2026 16:40:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXmdN-0002QE-HC
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 16:40:33 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXmdL-0003lz-2M
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 16:40:32 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b41188c8b9so6518402a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 13:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1795988429; x=1796593229; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XfKnlN1JxNT8Rb2/v3vVPKL8j4d6dvF5FGl5blY5JPo=;
 b=peaP47u1XSx7AdFaxlqKZvI1UfGiMtxy64VVc+FxSRlvF716aj4At/f42EC/cojgw3
 qlNamPbwijL9k8Ux6U5x9UEIHNskJio1rCKwk4tlKf8asv4cPEKFS5SchYAC4Uij0ouO
 82zXtmMKxBqzu8M9OJoY0KdF6CZii8s4ZMtJrdmutYCFfPCo5jRGEJuAtV13Gz6LE56s
 CFxbUgjCnn940y0CLgfLaF+2kbFnt4BrL1Y9zflcrgNsHxrlqrG8ShrN5VzwFTyKkl2v
 69hn8s9cbSY3upyZsz9FngjWLvmqRzvhzGILpkrzEaYWk12SeDgmBb5AO0qLzWjVVghI
 2BNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795988429; x=1796593229;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XfKnlN1JxNT8Rb2/v3vVPKL8j4d6dvF5FGl5blY5JPo=;
 b=ii/QoqVo8B+NREh7A8GlRS4boCHuQY+KsBt1tFkQ/+YVTXIfN85m/WPpMziC6a2eCf
 MWFzhP7c/FLdjWx9f0+kgg/JYl37L03qCd0ZqQflrQjyYOKSK1JDpn8xg1MQKCiiVOEs
 i14zuIgFaAkn861VKyH6+xBEGLn3kyN2TXV7aYL/r/Nm/0soR/6ciQJ7zte28ZvJOpVi
 ThP/58cAeBy0E2xCJTfV6bvZKzfPzDtlF+/8w1ILKCQBqBVXYUbCv40dZXdSuh+dM750
 BeTVW3jPdebGAGc7Lx6zkLY+I07PGzCwE6325wHN56f4uYa6+c/edMjW3NIozTPvZ/8F
 +wNg==
X-Forwarded-Encrypted: i=1;
 AL+hErE7TBfWcigY2SdABOlArxRgP/JObk6X5HLS/tolNx05OBlcsvmfN59eNGaawouqrMJPWUjbEG3ieFdK@nongnu.org
X-Gm-Message-State: APuU4Z/ScHZR2ZoeMX+cFsyivSjDPUyC1QT7yxzWfOu8skq3KMW6EbFV
 e35hKOWXhz/BQo4mNPEYxBIklTOqmV2I0n/X1tHXvhZgY1jfkUCHinDtsnlhYN96iPs=
X-Gm-Gg: AZFdTZflLBqwvQ71DD/EY//evQBp1Vz99q925uDs/n01wvfONWhzJp/YzbwTg2FhPEj
 i8NSmjzH7GtReRsNTdGdnvUGO+vMD6+zpEhmLXkiy8Xs9nXBoyhWaPIE4h65EG7VdXnYCB/xM0d
 vpIMs3cuHuMKQ81v1FMqgxV12ri1sw2v6OZIXZJdjtkQtPDhRX1Nr5dPg3Dt3Q3lQf9cRjExwlR
 lWxNCT11emx34V+qBh/qH87cgBzOvoaE5hMnFxd5rO/MRAwI5K6iX7xG6njaQ3LvSwuap4XA3Vt
 AwyANYM8xKrzw2+XTipR4aYIbgVshpGONbwadxlHjlaqygh7G58CwQe9fNc+It/+cqvrly/Z/Nr
 yOUs+9G4YRxQHsOK6jgpJEYsBWO/4HtNKl2aNB5AuqBkuh7N57eGmej2YVeWZGG6WvG8vLai2cd
 HXtlTuoqlVdtsNYRE/5Mh56NdgUc9Y/rp3QzymC6kEJrS7YO08AeIw1/ptlvR+ah95+fK4LzQAO
 PYqtTwWSOZ0zrixIq/Yq5RL5MwLCmXfsFIFS6Feg6Wv40YsEeEak+jjudJUpv2m8iTE4zdulMfx
 N78xrMnNrYu5hCH65zwzvf3RSe/LWOijvrPwOOcuKmjPWg==
X-Received: by 2002:a17:90b:1dcd:b0:3a6:e901:e79b with SMTP id
 98e67ed59e1d1-3b41c8d9bdfmr30645796a91.15.1795988429449; 
 Sun, 29 Nov 2026 13:40:29 -0800 (PST)
Received: from [192.168.75.23] ([50.200.230.211])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm51753573a91.17.2026.11.29.13.40.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 13:40:28 -0800 (PST)
Message-ID: <e3c523a3-99a6-4816-af8a-53a508f59e0b@linaro.org>
Date: Sun, 29 Nov 2026 13:40:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/4] QAPI patches for 2026-11-27
To: Markus Armbruster <armbru@redhat.com>, qemu-devel@nongnu.org
References: <20261127082228.3907768-1-armbru@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261127082228.3907768-1-armbru@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102b.google.com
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 00:22, Markus Armbruster wrote:
> The following changes since commit 9751c62358073580cbf330a4df22077a7c6a407c:
> 
>    Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)
> 
> are available in the Git repository at:
> 
>    https://repo.or.cz/qemu/armbru.git tags/pull-qapi-2026-11-27
> 
> for you to fetch changes up to e71c246816ebb43a0994b472155d99e0bd472927:
> 
>    qom: Really add 'confidential-guest-reset' feature (2026-11-27 09:03:00 +0100)
> 
> ----------------------------------------------------------------
> QAPI patches for 2026-11-27

Applied, thanks.

r~

