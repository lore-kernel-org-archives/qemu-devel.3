Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD5B606A32F
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rsWz/r34
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZZ0S-0003Bw-3C; Fri, 04 Dec 2026 14:31:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZ0N-0003At-NJ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 14:31:40 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZ0M-0003iS-16
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 14:31:39 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so689779b3a.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 11:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796412696; x=1797017496; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oqYf7opIzPEIZub1yC2khV5MO4e0bXOuhESlYKpSvPk=;
 b=rsWz/r34USTHMJ1UAG3igAXYvLxKDsvcR3xxK6/VsnDMIpeI4SDaE/hc9yBMNjzyAR
 cctPmyt/vesbzTzTIja73mB5tbAIXzcQ8Ed/SfX1Sh+9DXrqcnIf1UtbGtupUaNExv6f
 sE0yPCV3yeD4cIcHdo7bjjKJoH2ZHr3sZJW58l4iZRTHI99MwsH5KZc1mYO01d4h7NCd
 4fxy9mtHNMf8er9FPYeMgQR/4RIk2woh7fUMFQcEorj06e0VIkoxw/ZwxZwUhWUGTWsZ
 uqrRKkzfcJ4biHtvozTdgwBZ5pQjJMqlGeVRUKBu0ICD0oG0CIv/q2dBaQE4bOVKl4JM
 79qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796412696; x=1797017496;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oqYf7opIzPEIZub1yC2khV5MO4e0bXOuhESlYKpSvPk=;
 b=v1WoIiW2B3ZGxN4U/Hw0+iqXoZMN2/OccsysRA48Pj/+UJ5htQSt/qzw1WGyVfFNcK
 YyZfD6SHoiZWUydZKh+Siw1YFIg3pB6iT4T8AlltuBmXtShzVQsrRnC9pughTvfC34qg
 JhTNZLnQTXM0ROy+vu5t7LTTgdljW1GDrLtfyJfi8w5h7KgHvNjOzBs8urEEgZ1yv6BM
 rkqAan3Kf8xg2rlwijtBhLOUmo8ddhu79QQ6Vq5bIgTr01f2MZLj/77tHRaq8FRzpHOu
 LNHcFm+HhWLkcF4fkUC54TGPF5fUSq8nwkyFzi7cHKOCyuOmlE/zLJ8qXH4OCtK/jB6b
 eUrw==
X-Forwarded-Encrypted: i=1;
 AL+hErElWXAQBKUnxBD85VhMhl8JNOqmCb4dCzLarou7+SudGgqVKLiO4lq5gH5hvcB44Jz5HsR6zYpY/Znz@nongnu.org
X-Gm-Message-State: APuU4Z8FZc0GFA0O9FDETN6+1NtwbGdHsdVBzD9+m+2kzFp8c6bHn36V
 7pDz8clMAD38XNHuowutiVUDwxr7S9EI5u6tBj0GybZiG9kZgiNAUS5jTwgKR+rjAtF/x1c/poR
 ZqYrF
X-Gm-Gg: AZFdTZfPjL5XM0cudAauOWPXjsGwfucLBq1loZtAxDc+BlVaGWi8trgEgyicbN/1qW0
 +sRZidiubtCzwgcWB88v+fmsTiJrRx3fhE7coW7Aw+Em1+ccuo8uPIUIXqFAqySaCi8jpK4aoEh
 Fk9WmDpXRY/A0j1aTXbNB3GM1igog4kCWVoRlj4qCBDoyqZB+uno1RxmFqwTu+qq8uQaWPJ6yHZ
 2n5GG/ssd7qXrQ9Z3VE6H9HBIY5j5oaY6gMnJDvvNhtC8OomTcC/mBp6pKfUd/x/w96q8cmazrZ
 yl19tTQe7SXAnINjz7nMTUA6PtjN/DjLRMaV9JQXXvGUHTrZ6G5mUHzABWFImX/3WpI0rSczF3e
 tQKu0SgLwV9RD2nL5M6Vor/E5/HHkftdWLQu0Qo26tJy040TUtStg63v/SkiJQEdunA2ygV14Fd
 ANfdLtgm/L7IwwiGaQ1o1kIJ5n+M6NDrtjKAxG2DyW3qir76slROGSUSp7aLksnan4cgTClZMmo
 1fn3VRB6y9YXchQ/4DQqlAnl54m3DaunvjXn/0ISWbzvymnNZmUyoc7A55dJ2jMoA2/5j5Wwxq1
 4DphFr+13j/H/ibYqfNe0D8RuoihbXmnq5xJ6m7BRdD0EWq1tLnkw2dlHX2XfId0s11aJg==
X-Received: by 2002:a05:6a00:2906:b0:89e:9560:fc7a with SMTP id
 d2e1a72fcca58-8de2db0b726mr2602136b3a.29.1796412695976; 
 Fri, 04 Dec 2026 11:31:35 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de0f109dbdsm2236318b3a.8.2026.12.04.11.31.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 11:31:35 -0800 (PST)
Message-ID: <e7118f58-fdc2-47d1-8468-80f4cf90cb3c@linaro.org>
Date: Fri, 4 Dec 2026 11:31:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for-11.2 0/4] Misc fixes patches
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
References: <20261204130510.855744-1-berrange@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261204130510.855744-1-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x431.google.com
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

On 12/4/26 05:05, Daniel P. Berrangé wrote:
> The following changes since commit f210851c088e477e9b79fa906b60c4f15a8bb011:
> 
>    Update version for v11.2.0-rc3 release (2026-12-03 07:27:42 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/berrange/qemu tags/misc-fixes-pull-request
> 
> for you to fetch changes up to 696f0d77439cc2a5f5cd04818ff0b0ffc7123418:
> 
>    hw/virtio: don't mark virtio-crypto as secure (2026-12-04 12:46:05 +0000)
> 
> ----------------------------------------------------------------
> * fix denial of service where TLS client can cause QEMU to
>    get stuck in a busy wait blocked on I/O. CVE-2026-141376
> * fix denial of service where websocket client can cause
>    QEMU to get stuck in a busy wait on EOF. CVE-2026-141286
> * fix broken sunxi kernel URL for some arm functional tests
> * don't mark virtio-crypto devices as secure

Applied, thanks.

r~

