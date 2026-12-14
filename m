Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3C7606A33E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dED7KObB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczeX-0000zr-Ql; Mon, 14 Dec 2026 01:35:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xczeL-0000yP-66
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:35:06 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xczeJ-0000vH-DS
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:35:04 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-ce1babf0ab1so448917a12.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797230101; x=1797834901; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FZYX0t8h0K09cDOALlMA5W/y7ELlILPRi7amGp1O+jM=;
 b=dED7KObBVBTY0OHlvj2lJUvxpaJUULTunj36UCDiDyUsQTTjZLFJ/Gk5RGaFCVKuPc
 f3cB1W3f1rAu4pS+DR29RYRN6qrNG+vPNSUmTWMxGMtPbnwtNx3b6+CyjFnom9Jq08TZ
 0HBeqjGSqrEiuIZRFs4RP731i4D+bUNPNlEhZXy02fH2r/mNQmpWZpV7GMQRYQZ/j4w7
 dmlfvgbaCfU/uUWbJOBx90I7YXOdPb6C5gZF5qkL8mALiyFbhyNC/RDJWJIp97Duyob0
 uoqVXwhL9EJsCwk504ZubUiZi26UYtIT7EZ6vkJRj2HSaix8SgA/uvCJ/lDkAP5Tkv61
 F04g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797230101; x=1797834901;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FZYX0t8h0K09cDOALlMA5W/y7ELlILPRi7amGp1O+jM=;
 b=q38yvbA59NSUv8aXbB4NJlTiJvbhi1OifS6I4rMYg22Lau89l5Q+mVpvvp9FZzHQ/J
 80DY0nQhrZVAOV1FG4wuZIUmleyo67KlX6sFLq3eqY3V3kF1p/QbBUUvmSKa5P9A19qS
 IqXROiF8Zc/Fx6BUJaAKleuQmcPCiF3ErAPK/zFsYb0++uQyULqgYqwuDasSGZUivHIV
 A0/QEbetcd+PYy4dYIRc8uznQAiVw/2sRicaOeOTyhaUZgCVArn7Li/BMXLCQYxIYFXf
 8EAPEK63IpUJKdlFyw4rwqx7wELpshPPXoxn4EKXHMTYa6/isLKwIWBWyb6E8K8EkXrG
 hqFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFn7lpF9k9Y6yh3vDBZCQ1eUseYhfS9Q+P+z/CHlas7etyAVytawE8+Wt4oBogw686lTvIz+05sh0Ra@nongnu.org
X-Gm-Message-State: APuU4Z/hBR9CZaL3pAOCKW23leJfqblloQDy3bY46GIidKJ62btWN1aC
 TZyGT6Pf5rhCCyGnwtvtTyViUyFHpdz3z+ykr5UDTuV46HeWlF57kgMwt1V/TS75yRs=
X-Gm-Gg: AZFdTZdAjFlP8wqZOufjcpV44cMjIiawTXgJQv+92YY7gxdxOrpLKcyl0beFYJxxU/s
 L3PjXs28rGDDpWyNJmUZM56MrGe4Hy0ujryq2xVJ/XkKfr6iTA7BaoQ1OQ7x5lGYE79gL3izPSD
 DEPs1+Zwk1En/i6+rZbrrZA2kgXr2GIGxwN/5VjDqcmO8eMoGZZHk/qX5P9qD4NeTtcRB3r4mtK
 zJWP15AprXt6F0Uhk31sAWVK0bS8u+J+S6SYPtoLAinTY3fH3q+D5U7TXK6CqxrpsHVrziToI9S
 nGIjDnT/KM/WhZK09gid7JNNofCMJxYIQdTbxOYXB3wgUB2RFcv8WiJ91Jm5POmIkwnnz9cai/R
 AsVokaw2bcO1nQtuRMbv16srnybGzXT9NFgs0T4nsepMITgC8UPbOI6++54fXLtM6ykbUPr9Pji
 C0JX+ZgHXaCV+yje1sVjVzI7+hiUXj+h28+U4lQWKnl5hZ0apYvLksJtHHwl0sDU9XyI04ZoOGy
 eBy/jj/LKiPFfj+4u3TZBVwp164MiUQZdc+rx1YEc3myMcTXYayczNI1QGW/BqeiIRfweX5P/oo
 C7bgsl2vBMOau68b/1hxMIIz/Ven5dYddgXeH9D/TlcW6m2yi8YF+2hH+b5uPigYX5Ne009J+SS
 E02bm2AAqHRcDxpDZvr3WAEu0Jh8F7Q==
X-Received: by 2002:a05:6a21:e08a:b0:3e2:acd2:b94 with SMTP id
 adf61e73a8af0-4234131d54dmr4480900637.35.1797230101374; 
 Sun, 13 Dec 2026 22:35:01 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1bbbda057sm2533485a12.12.2026.12.13.22.34.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 22:35:00 -0800 (PST)
Message-ID: <2ae91a83-24a7-471a-9bbf-d2f0468b11b5@linaro.org>
Date: Mon, 14 Dec 2026 17:34:54 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/tcg: Swap victim TLB full entries under the TLB lock
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-stable@nongnu.org
References: <20261211182028.80979-1-philmd@oss.qualcomm.com>
 <422b0319-fd4a-481e-9416-0508230c6b51@linaro.org>
 <15e14b68-3484-4721-aada-9703f3e9161f@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <15e14b68-3484-4721-aada-9703f3e9161f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x529.google.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 04:26, Philippe Mathieu-Daudé wrote:
>> For stable,
>> Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
>>
>> For 12.0, I hope to remove the victim tlb entirely:
>> https://lore.kernel.org/qemu-devel/20261211234202.2345016-18- 
>> richard.henderson@linaro.org/
> 
> Nice. For stable it is simpler if this get merged first, then
> your series on top.

Fair enough.  Queued.


r~

