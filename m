Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88734606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 19:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uVu/qjTY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcpi8-0005xR-7t; Sun, 13 Dec 2026 14:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcpi6-0005wv-Uo
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 14:58:18 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcpi5-00025Z-74
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 14:58:18 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38747f42472so4108161eec.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 11:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797191895; x=1797796695; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FSuS4TPev8HtyUTlANh8dp7xoJmOXejOEDMM8/jQStM=;
 b=uVu/qjTYGQVdsbLVLOkcZDaLjebdE4ZGyOmHtoxrZXRoh7gFKhf4S7azZ2a0d40Fg0
 A9AZJRmXBh1dfZacReIDf5TWuNvuAJXzjVkLi63hm1MCBY/q9AaU+FoRiE7X5pz09BZW
 nAg50i/5VRIHF5kQPqsRanMNEBoUDR9R1oaIaBdnhRkTX54Q0DBK3uKZCjgVQhCiwZf9
 6m0GnVgJAr5x6wFWWC+aVexfj/owTJU8nBEeVUGxsWeinvJuE3Y9z9LiN+XrNKa0kdDg
 fX87PhX2ODQ1PQ2o3ncYxYbvUTNa+lHbVDCyNyUld4rIArD3vZyBtibxIlbHF/CnGFGY
 brgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797191895; x=1797796695;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FSuS4TPev8HtyUTlANh8dp7xoJmOXejOEDMM8/jQStM=;
 b=kx5tgZQpiW4hKPCX3ZnicEFt9K+9XKSclPfemabcr6Bi4DWyS70aAwB6xuThyHrGej
 Gs3SkWqT41iXjdfLaLox/DqoGWlCdp6dbMdLtjKSalhKdg+BD7FUlY/EZlhP3156IrSe
 ynqQbPaUTvBNuWq4vogiTWDQlU/QekeMhqr2uxu6orkdG4VaNDZfddG6J6FTkBwGnc3g
 Ji90gJL8QBeuIwfs+r7V8LXiezaLNDt969icrEi/XAMOkzQtwSiUavkBIEhgmUy89+ji
 4k7MzeK1dZCgNIE1Zbj4HknV3H0PeSb13Rel9XqIfxTXH69kQGcOiSujXZO+ZCZZBwRF
 NYmw==
X-Forwarded-Encrypted: i=1;
 AL+hErGXIC/FESKm5lITNLvZiDNCMrnjAbixnzo1mqtmsTT/XHmrFzsKTiMaSVnt6ne3YgXDa3GvgNIU5ZR+@nongnu.org
X-Gm-Message-State: AB4q+uGQfe4XKE2FQuCo0GvN/tZidOOc7MbMVZCSQMhgGZeuaeJsWw/d
 qUEn68eKzDeBKqe94YDpDDMzmN6AHl/RZmQ4iY6ooflJjhcWXwE2EJi6Ulj4d+hBMsY=
X-Gm-Gg: AZFdTZf+kE0nPzmEUP8d/UU2nnQSKreU7+CKs05LkOA4ktHl680ES03XGYvNKiCscKV
 /yoKHE09gJ9CWDZERmuuXTYYRwngajCbrZ7NW2Q10X5ohdACxLigXvUSa6/CJpwQjA0SC2JRldC
 WEhZe4d6XdEDw5K4el+BbI6ZmSCLLhqbXIAYMhbX3A7UvQLu6UtaFVbpGJZgrLflJfLZSRz6G4S
 LHQh2Bg0L+yf79g5VtqlJ5eMFUcZ4buo2LbfPTu7b6J90inHPmR1weqacdO5sqzc9OCosBQL1Vg
 HTWY6ObcjFIL3F5BowT8WNIM6TlOHLwUa4LY30x1x4eFJEycqi3OVmavujy9tcxLWbiO59fOQy4
 v7boOsU0pbsF5tnode9xLON7LbXbiISVplMKoM4qutcuQhnv4PFlImbHzTWfxVlT29uRK06WJCG
 FCCiyDRqLK86fFnox4SLG/VbPsHbhvtJkTkbr+yjOyHvTIqmCeIpm9gqz6z1qK8QHmUR/OSCCfV
 l/O0eVl1JdQxU73cW1zvSGYr6nxuIvI1H+WMMvtSYimnETJoc1tJqo7hTM+gnZ5n+h1JKUhsPtH
 949LwWnu7QnsV4NZWVIX+bjVAlzp+DiHtZbJnVoxttljI1rgR1q5jJN0AJPL6n+YN166xsH9sJg
 z3of/Xz32
X-Received: by 2002:a05:7300:b599:b0:387:474a:c46c with SMTP id
 5a478bee46e88-389fc92dc25mr4927348eec.12.1797191895142; 
 Sun, 13 Dec 2026 11:58:15 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76d76efsm22942320eec.17.2026.12.13.11.58.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 11:58:14 -0800 (PST)
Message-ID: <f4e6c11a-17db-49e5-9df4-acbd86f507be@linaro.org>
Date: Mon, 14 Dec 2026 06:58:06 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gdbstub: avoid reporting stale register values
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Florian Albertz <git@rlnm.net>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-trivial@nongnu.org
References: <20261213-fix-gdbstub-register-request-v1-1-65351dd71e95@rlnm.net>
 <9cd387b0-0719-4e4d-8e4f-84e5f0967c51@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <9cd387b0-0719-4e4d-8e4f-84e5f0967c51@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1333.google.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 05:04, Philippe Mathieu-Daudé wrote:
> Hi Florian,
> 
> On 13/12/26 12:22, Florian Albertz wrote:
>>
>>
>> ---
>> When connecting to qemu using the gdb stub, the lldb debugger uses `p`
>> messages to retrieve single register values. This is in contrast to
>> gdb, which always uses `g` messages to retrieve all registers at once.
>>
>> Due to a missing `cpu_synchronize_state` call, qemus handler for `p`
>> messages currently reports stale values, resulting in broken lldb
>> behavior.
>>
>> Some additional information (including packet logs of comparable gdb
>> and llvm sessions) can be found in the linked gitlab work item.
>>
>> I failed to add a test because as far as I can tell, gdb only sends
>> `p` messages as a fallback and I found no easy way to provoke it to
>> send one inside a test.
>>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5157
>> Signed-off-by: Florian Albertz <git@rlnm.net>
>> ---
>>   gdbstub/gdbstub.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/gdbstub/gdbstub.c b/gdbstub/gdbstub.c
>> index 38fe56a5d3..b5b4984948 100644
>> --- a/gdbstub/gdbstub.c
>> +++ b/gdbstub/gdbstub.c
>> @@ -1247,6 +1247,7 @@ static void handle_get_reg(GArray *params, void 
>> *user_ctx)
>>           return;
>>       }
>> +    cpu_synchronize_state(gdbserver_state.g_cpu);
> 
> Indeed. Someone also sent a patch for it and we were waiting for
> a reorg from Richard.
> https://lore.kernel.org/qemu-devel/2a5309b5-41af-4166- 
> ba03-67bccfcdea18@oss.qualcomm.com/
> 
> Richard, should we proceed merging 20260920023640.1861-1- 
> bodenrandin1@gmail.com?
> That would be a 1-line change for you when rebasing your work.

What have I got pending that would have been blocking for gdbstub?
Anyway, sure.


r~

> 
>>       reg_size = gdb_read_register(gdbserver_state.g_cpu,
>>                                    gdbserver_state.mem_buf,
>>                                    gdb_get_cmd_param(params, 0)- 
>> >val_ull);
>> @@ -2521,4 +2522,3 @@ void gdb_create_default_process(GDBState *s)
>>       process->attached = false;
>>       process->target_xml = NULL;
>>   }
>> -
>>
>> ---
>> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
>> change-id: 20261213-fix-gdbstub-register-request-515595ce7eb5
>>
>> Best regards,
>> -- 
>> Florian Albertz <git@rlnm.net>
>>
>>
> 


