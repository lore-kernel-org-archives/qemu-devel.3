Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69552606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DAZlVRMy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYtEr-0003Zn-LX; Wed, 02 Dec 2026 17:55:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYtEp-0003Z8-K7
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:55:47 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYtEo-0007P1-4A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:55:47 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso190390b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796252144; x=1796856944; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RqLYRuH5FOId1Leag0d+BtXm5NK5kWUo/zD+oRxXifs=;
 b=DAZlVRMy36uLN71L375A5x9LenIzArXzSpoeNNeDDtZ4yhTjILQMnwmnXXekhYQTgE
 O1t4tiwEUh1uTybcze+qQ3Y12tVBV7cAQHDoa2dh/pcVAi2zj8khsOxBppOsk0FnRsGT
 zxqWEd2Gm+OJpcJf8R6wWKaPoU/zfycGX0Y9xzOjDgCFUA4VhAnFf/oZDoAzZfJZ0eVC
 JcrhgIwFyyLNueNJcyGWWppYLgyxF8pqcIggs4zpBkrxFpkcfStoh20vNSvDmfYw/Dgj
 VEI0qVM91a6qy+1ZGQps221sU9W0lguGGez3o027rksDEqArFB1tvf2qtJYfjjHsAFio
 LpLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252144; x=1796856944;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RqLYRuH5FOId1Leag0d+BtXm5NK5kWUo/zD+oRxXifs=;
 b=JfE35e1vyrrJ42COQ87XLyHq4Te+h2bIwLLgjSm1rVzvaAriytaTN6itn8VDsFDUKF
 KDNxbbWpauvAkuKa7kvwJY2qFjLB+LThrwyyfv1Biq0nM8k7aKA+TuWc6t9XaZ19alrV
 ChuSifrpRXBIvka8W04YTjxMRRlsGEt9+xCKN178g7jiZKyzZAfuzNT6GjYk9USGfxcW
 cj3pTAdo3LSUhHoKlGdue5f2ddDqzl4jHs+DQGJ0D3ex049R+epJPozoUAjeG1kG0rk5
 cIwAzvtMKabResIJc3DYWCwkzqPGYT7KFmLX3lPa3AGhxiordHb4xljsahm1vQvLwGxA
 s8ag==
X-Gm-Message-State: APuU4Z9mnrNJ5w2h87mTTnq9UOdwM6J3PGmwfSeTsBOUZ9ZZbD1zFH0I
 bANYkDRO97NDnDmZMa0cJJ+ZCJPn0ntJnT+47mkRzvEvTpskMH6MqBBllyzIgHjvm85D7825DYD
 ElED0
X-Gm-Gg: AZFdTZfytaGcw8R9+sDYjk1XOaPaRR9fpGDeQJJbDDQyt3ALrpLD9QlvfCzvctZ2XZI
 syAXnz2r0WJPWrLKrSf/WM4eQgjhNPVKooTgxUsK/23jEma6MNNdUTY+Xuul2V/CQv9u9u4KgcU
 SsYypg3NNknL74VkY+/Z1uiLSOoiP7KlUdG6yit3gQoGK/0JRrj37XxKx2NM4QYL3qPAQhub4Q1
 RhEtIsybYwW3JYsBVFWs1NyALHB667hhk8NuMIdHnAxHs2uKffz/ncvIAQ/GHUwEI+OdnG39p6j
 JkuqPm+eNMhsnp00XGJHUM/0FtY6z1tpAYta32l6ybW/UTqnFjM9h/sd7afkvQozEjL18C0ZLHz
 s2m6LNFcOkn27BJDfT7sUs10aDPgF2H11g7KbLG2pHNc4nyLnPfXUgXVFi/Rbma+VPFKCL9egFh
 mH6BHn8XLLeUAEctvgs6aXSwZIl4ID2aR1HHkaQeFm+uxXpB01om1VVS2/oFLTxdHeMWA1qUTsR
 HU4UyC3xPgkSoSSvGLccAtWod7DsKqamyPXBqpn7iUj/bND/P9KEpnw14R9736f1j4KxBI2fo2r
 eZIA4l3REdr8Ef4xBT8rUqHOX0c8p7/NW3u4cgV9xgVUvh+zrWOgjLJlFovhmwr/7smqZISxeDB
 fp80SZ97pni9T5bM=
X-Received: by 2002:a05:6a00:908e:b0:888:cf3:e4b6 with SMTP id
 d2e1a72fcca58-8dccc50bdaamr130789b3a.30.1796252144019; 
 Wed, 02 Dec 2026 14:55:44 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8d329855224sm10842264b3a.38.2026.12.02.14.55.43
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:55:43 -0800 (PST)
Message-ID: <c7b7341f-7ec3-46cc-8c87-cf435a09b74a@linaro.org>
Date: Wed, 2 Dec 2026 14:55:42 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RISU] risu: Handle short reads when replaying a trace from
 stdin
To: qemu-devel@nongnu.org
References: <20261202215113.44179-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261202215113.44179-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x429.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 13:51, Philippe Mathieu-Daudé wrote:
> With "-t -" the trace is read from a pipe, where read() may return
> fewer bytes than requested, which was reported as an I/O error.
> Loop until the whole record is read, retrying on EINTR.
> 
> Without zlib this is how a compressed trace has to be replayed:
> 
>    $ gunzip -c trace.gz | risu -t - image.bin
> 
> Signed-off-by: Philippe Mathieu-Daudé<philmd@oss.qualcomm.com>
> ---
>   risu.c | 16 +++++++++++++++-
>   1 file changed, 15 insertions(+), 1 deletion(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

That said, why wouldn't you have native libz.a?

r~

