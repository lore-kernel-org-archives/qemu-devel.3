Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E1C606A681
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Te1JDxDv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr1D-0007wK-Or; Wed, 02 Dec 2026 15:33:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYr1A-0007vl-SZ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:33:32 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYr19-0000Ef-BA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:33:32 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cdd9d0c9bbdso7668230a12.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796243610; x=1796848410; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qU3p/cs94K1iIB+eJMXKepG0wOd23WJFTKowFY4Imzg=;
 b=Te1JDxDvtUGMV7Bz8/t1vDhlRM0FliO7uENVh8N1r4Nkof/TBCngu8w7U/SLGpJjc3
 fFfwiaBD12fXL6EzmdwxNtOBpOl6XoCjGaZp6y+vhCNqV2dNQKSovXeGrrhMID/LaZ2t
 pZ2K7+hOzlunxQWoOQ8YaSq745t9B9AxTy1wjuFJhC//EjjDS3uTdPLekVzVyWQvVS9s
 w4AHrmlvboXA2dq0rT6xk1NmshK1V0pSAk/Tfdb44pZYAwAPFgGnP+kvhSTFFAEgkulW
 SGaO90CtQx6tzO2wJdCjtFZhDAYkVLMk7fmqVpJUbh0SdvmU9PLBEQNg5MS4CEcEJQ9V
 mvHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243610; x=1796848410;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qU3p/cs94K1iIB+eJMXKepG0wOd23WJFTKowFY4Imzg=;
 b=sE8qJ4ox7W++5bVuvfzUK4qaetxUQW6Zg/r7nkXZtuWpmBWxiID5tddTmg6bW0dmsv
 sNIdZXKAqDtW950tWZ7RkqnWw6S/bGiny1HZwuokBzNX4K5HUkLz+UwzlDxWxa7fUvG8
 mQGdiFTLXX5qVvCmzo9Ixz1fRNWPEiH34t7w3bSnEo1INIMmP5+dNNVnDcCyuEHumGMJ
 oA3x8QJcsPj9jXUO6EZmsnIr8YhXDDeMuFerrc3PQ72I4Il/u3XjCWsmUvIjfc76gnQZ
 TuoUo9JVoxrz8ARj+/qvY0AM9DNXcdDAU7VhhFw27q43p66VnWP0Npu6ppMFiCujLCuJ
 yG0g==
X-Forwarded-Encrypted: i=1;
 AL+hErEAn/PaJCZgPUtu8yjLzNjVzRnaxU85sanuz9kNkzGM62Fbu5PrIQGP3rWmpKnQ2zAoE67pWNXFG7F2@nongnu.org
X-Gm-Message-State: APuU4Z95a8Kkm9sul9UpXIF6sopap737/hBwEoqLpl51ypslCyTU8MpA
 k2lur7qxTWxIHmhIByNnmIcl3mElDRd7dN/8Pnzufa7SN2Y6S6Ua1SkOcrRtty9jazY=
X-Gm-Gg: AZFdTZeUMPH2VVf/P94ckEQu8w57JcA4U70/46En6iYsZ1udJcbihJexOjoATlcTqot
 VbVS6Kok+DmaAXvxDY5C6ZGEF9+PvItx9VM+ku89r0yxgQcCckCz+amuPZm5kcV/oGy+wZrQ+3X
 rGUVE5Cn8JmM5mWmmuoqEYt+qY8IAXPQcx73khbz9D8Rjl4yN3BNIjncZyFBvT8wOQjVh1VkV6B
 sJf2gw0UxeHpmB8PpbpxKZJ4iIMwYzYo4H3MbsN+dIE2FrE8k6GJeQVxXQm/rAQ0zj8E5cbEBE7
 DNJs5fNIscqhqNpJLOFpgrDjTw2bXjRvJ+JkjmS2zH3EL8zkdRr2LwfN0PhBoTSPXOfQp693vjr
 NczKNLtiZmGVYKn4CVlNr2I+M/VhOXImjgcs82P7CPkEMHjgyAFwspiz44jHeCw1pEDDYIRmeCr
 UPb6w4NkPj781rVA8b2ARnjTDt2bYywVXVeTUtHASDecqFeAzem/8BGV1t8DoSl2TAiehObPAxo
 Ote8xtTEbAxhQl5fu6u2/L9ekZULkWsxQkjlhE6t0zWQrWpommaND8XrbJUgycq7fRBxVky7LAb
 Rn0o1n8+Ee7FfXLeaxlk3gfW/S0LR/CAydbGTrqu6Lio2YFJuvPZzXRyCwTOvUwJAK8+kg==
X-Received: by 2002:a17:90b:1344:b0:3b5:9d6a:ff85 with SMTP id
 98e67ed59e1d1-3b59d6affefmr9603361a91.60.1796243609538; 
 Wed, 02 Dec 2026 12:33:29 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cdebb45c972sm13941189a12.20.2026.12.02.12.33.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:33:29 -0800 (PST)
Message-ID: <10a29be0-8b08-4dbe-b5f2-1f54460bcfbf@linaro.org>
Date: Wed, 2 Dec 2026 12:33:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 1/1] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, peter.maydell@linaro.org, pbonzini@redhat.com,
 stefanha@redhat.com
References: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
 <20261202004603.2002932-2-pierrick.bouvier@oss.qualcomm.com>
 <697571d6-8dbf-4a82-aad8-c88e963ba3bb@linaro.org>
 <d0ff9726-51d2-4512-9c52-f5457fef1717@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <d0ff9726-51d2-4512-9c52-f5457fef1717@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x534.google.com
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:29, Pierrick Bouvier wrote:
>> Is it really a good idea to mix interfaces like this?
>> Surely _setjmpex should be paired with _longjmpex.
>>
> 
> _longjmpex triggers a stack unwinding (with SEH), which crashes with our
> generated code.

Of course.  I should have remembered that.

A point for improvement if we ever have someone paid to care about 
windows in the future, registering unwind info for the JIT, if only for 
better debugging.

> IMHO, the right way in MinGW should have been to leave __mingw_setjmp
> defined (and defined as _setjmpex) instead of just removing it.

Agreed.

> I tested this patch on windows-arm64 by the way.
Thanks.


r~

