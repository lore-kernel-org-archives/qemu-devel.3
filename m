Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B5E606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PBUWgGw0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe2Ou-0003k7-8c; Wed, 16 Dec 2026 22:43:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xe2Os-0003fn-TM
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:43:27 -0500
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xe2Or-0000Ih-6w
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:43:26 -0500
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-4d7034a99a9so206067b6e.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797479003; x=1798083803; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/h8UnesJSrqhjB+RUpjsmTN8XAv6qTj++p37rfZRN4U=;
 b=PBUWgGw0150oD4HZfB3ni5Uh+PBPfdZENSy9DZXzm0NX4xxywtQAYsEiHObs8vDuwm
 ESzcHpJ4UPVgUBzsXvoM3zH0pP8h0f5w7QTUvVCRFxd7T9YptJIyLiwwSme7DuzZ4DBk
 wmBYUNgfy8yoOWXEBxROEW2NcQql9mxTY4XFy+qZX49Syoe3HzwoJY3BwR3DfpTHraQ0
 4sNa+PDvJVvXIacbwpHVxae2YOr/FPfsRXSLeEdC3rUJx0+0QNWyE6c2tDsvuY6g62tI
 JZRDEHXQhnB/RY+UkPcos/bQuYcukJ1mAsVczxkJevY4ubNDXe+dP5UuND5h1+BSPikX
 TQRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797479003; x=1798083803;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/h8UnesJSrqhjB+RUpjsmTN8XAv6qTj++p37rfZRN4U=;
 b=o2A4a9Embd+016GgreJdeuDPqobBhVmEqX0Aujg0nwh9OzMlR+MWqvAdouLKBBlPOC
 SH56XXfdAZ8bbSAF+agdCY3x5G2iVLr1F8YKtyuoq8lTUhZYjguiiNwr+oDm5bxoahwm
 vCfIQHExSQztpHhZHJFN8gSYusbrSauTIKXOW2aoHtzarM3rgf9YHGMSe5+kdCJQI9dP
 tl5wgxMVYAsR9fgLdNnR0GbmVKROnrwD7rY2aNKvYMNvVzyL6eYvA7ThHtfIvemwnh8d
 /YrpNjyRsusne3PjXFn9gn8bgspmd4CWCLFrQcVUs/ayGfSslFclIV81v9/WTKKs1ozz
 jzGA==
X-Forwarded-Encrypted: i=1;
 AL+hErFlL47xqu6zRu1FI4HR7TsHVFyeLt9TppRBVRLSNFwCSCqax7jIG1RiiAobp66Z+H91UKF2sg9kT77P@nongnu.org
X-Gm-Message-State: AB4q+uFzs3DuFwosWlXDHse/qYfNV4luFJYYtFBftrKjREuEX6iZ23vL
 xAz7VedQpetlqnF7CQTNGmmqcZGtFqxqjYCL358AwU5GE5PKdHV+bdwVaFz3ETZxxBM=
X-Gm-Gg: AZFdTZfPf36MX5+KJipCgQE+/9dzuXKSLRvJevzLzwzF8OFBzBwEETlwARfIRHcIOV2
 TdlmLYb/Xl3U/5wZ3WVTHIf8zexHmMGjs9GSBD/3pZECueuLgZBCD08QVu+Sc+DoNU8tIja4OBt
 2ylIqJ+ZcV7vCmLU4bpkYsiAvi/bhfb/WdLPO2Rao+mocsiXGYb3yTBM3xSRVdvCZ10mEgqCA85
 G8gyEV3g/PPPOm563JFGgo6idllar6v3DC4LSR/8ydwPcF1ABnzzlphIFUyRguBUwvo6sTeS+Er
 HRMzrwWBqEyQJpCW7wcxwHWrWDl7D8HLu8doTLIZiauZEz9u814/+H0eoL3dtmb4uFk7pAWD00N
 9RudB9ZFpDKh83cqJ1jo7LKKaAPtXW+LJjJup3bwAG386AILgSx74E/e85rsSTBMP8EuFzFVKhJ
 HWKFVWk3FgVAxd7JDEn0DMLrS3aeOdArs3GFkX9WICwhvLjVaLW2h5/vqh1budKECxr0d+yKqkp
 5er23ZbcRSMCC4KFrpZVyK16JN95zPcWoORTrCDxMaNClzTE56XvIcxfzjFU4gTnt6f4L/oezn/
 iDWM89Wk2/MqazMIV+4CC4ouXS4KwQ0fOD6ZNthIB0k26YqBmad5SM3vWK+VsNOf2reK
X-Received: by 2002:a05:6808:c124:b0:4c3:bc6a:a328 with SMTP id
 5614622812f47-582715d938fmr301069b6e.31.1797479003081; 
 Wed, 16 Dec 2026 19:43:23 -0800 (PST)
Received: from [10.36.243.227] ([172.59.186.108])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043d4b1b6sm5406025b6e.8.2026.12.16.19.43.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 19:43:22 -0800 (PST)
Message-ID: <486882cd-d270-432d-8a61-7774c8c01117@linaro.org>
Date: Thu, 17 Dec 2026 14:43:15 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] tcg plugins 20261216
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, peter.maydell@linaro.org, pbonzini@redhat.com,
 stefanha@redhat.com
References: <20261216231626.87519-1-pierrick.bouvier@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261216231626.87519-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::22c;
 envelope-from=richard.henderson@linaro.org; helo=mail-oi1-x22c.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

On 12/17/26 10:16, Pierrick Bouvier wrote:
> The following changes since commit e2374801a0d8201897006c43ff05173d44308fd8:
> 
>    Merge tag 'pull-aspeed-20261216' ofhttps://github.com/legoater/qemu into staging (2026-12-17 02:42:40 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/plugins-20261216
> 
> for you to fetch changes up to dda031ae484267ad5ac9a6eb23aff7633f586095:
> 
>    tests/tcg/plugins: fix dangling key and free records in insn plugin (2026-12-16 16:15:33 -0700)
> 
> ----------------------------------------------------------------
> Changes:
> - [PATCH v3] tests/tcg/plugins: fix dangling key and free records in (Guangshuo Li<liguangshuo@mail.sdu.edu.cn>)
>    Link:https://lore.kernel.org/qemu-devel/20261215070818.2156413-1- 
> liguangshuo@mail.sdu.edu.cn

Applied, thanks.

r~

