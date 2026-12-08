Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB1C606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mWmF03Nn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazfl-0001jT-S2; Tue, 08 Dec 2026 13:12:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xazfj-0001j5-QB
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:12:15 -0500
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xazfi-0001YB-3f
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:12:15 -0500
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-55e6cf94434so399651cf.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796753532; x=1797358332; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6Zrz1MxqR58j7uOnmfNM9TB2zNB9IDT2zVsSjfFS2Gc=;
 b=mWmF03Nne43JExOn4CGeBDcO86GH7RN8GDpCXPyUubOfLt7AiFBDrc5hKVxFGovMo2
 mii2ad+W4Z9/wnVMoMGZRUr9pyyP6KeNYu5euxoH2uIPm1rTw+oxPbxyrwTnoTAWV81O
 zM0H1aoGIOjSs86kxUJQ0EEuc6bN94kpugm226Gtb1ssgkUnDvi+9cOFqti30xVq78CB
 aOURf6YV150TmonWGhK71GFrGG8EpZEogkVcxrd5pf+G/SbUFUorAz57A/+S0f/AoOa4
 +y61Zdr6croM/6x95QUnMAKf/xuXd7UvAkWSz6p4MCT5zyp8uNEcLYtcZ7kLb9ZW+tfo
 D/3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796753532; x=1797358332;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6Zrz1MxqR58j7uOnmfNM9TB2zNB9IDT2zVsSjfFS2Gc=;
 b=eSCI65/9G0SRpV9DgNC4ZP1qDeJeVi/ERJxeSXR4goQHtPXUvDM+4zCXAiDAGFk28+
 e+2juHGkfXHORylOwM55K1DWM9bQx7C33hII9CuS9KQaa6J5Bll3nlS2ALowY8jDN3/0
 HYkqd78+ejihm94O8vArlmjLZJx8YmJZhErvvdU08YVwnIyBVTZfajPQ4oTx8rBHSCiO
 wZYRiRkaFB2uo/rDkLxIoFpdTc3UqaA5lq50FZRUJF5WMPwW2JckYMsJ2XaeweKF5tb+
 PQKpSEwtP2tM+PZM+tPs9WT4fHayrrL+qGXkGnFv9yKPKpSc8FW8jz2a3+C5ZUXv70RX
 aFgg==
X-Forwarded-Encrypted: i=1;
 AL+hErEnQMir8C9BpCjyx6n1nGTIccVr40CRyVcwoeEtqWyoAeIvkp+VMCOS3jvQ9H6HJ/eokVny90jrci90@nongnu.org
X-Gm-Message-State: APuU4Z84s05+uE3NjsCj7MOygIhS5lj+8sUS9ejfrg2DmqeP+HwMAjoM
 cY63hrvbAJ6MQioqkQSP9uHcr4cH15gJbkCshO5lJDIZcDuf9y69uTfP2jiDnf/KbYM=
X-Gm-Gg: AZFdTZfslAGKEcdXo6CRwmWXufSawwp8ZygabtC5BP6zpsa6MNEc/aSmMMuaE501k66
 VrK6Pie/9gbBgfQsk64kBqp6yfj4Yt9sKlzp/ZFJCF5LsYOonP1pDu9lATrAIt+Agn01meamIN+
 a3Irw7bm8O3sVbYKeJSBAQAuGYdpm6CG8ihk6VxO9py3BvNnstFd3t/3Y2AH2vJKNPbr5T+LqS8
 K6SYwm7UBmgrRSNrESMj21/NkoFPJwtlT4BDxox46wq4wl8ZzyPhfJha3MjkiqB3FrFFbNB5pF+
 EAR6vwiDvKzP5j0DUgVVqDOU/xgMfebaMoCMT6zoMFP/xWsyCEpFsDNzBds7FMnfFA8iuYpsEJS
 oiJXxiw8bXOjPqDhARZpuNqrvo4eFXNDKwqVEjbIY9YMCjFxCmOIgT5BWhwJ+r+r8wv9rmtZhuf
 6koYVJW7SWQ0LvuaTaKlfiDq3j53s2/l+BDQSHLX1f4Gc/au5oEKkWzqxsAM+q7AxsSh0gIgj5m
 orReHpSeBaQPEutIR2YGsXy4JK9v+enR4pVrp3kxk/QIQF7auMbe7Q5uwVJuDJ1kvfPqvFGdr9f
 DVj/xPoJh4gi9CtXjq+q4Jy0IgrXL28TDxZiNzBun5U=
X-Received: by 2002:a05:622a:c06:b0:537:a19d:41e5 with SMTP id
 d75a77b69052e-55e38d68251mr191416631cf.50.1796753532305; 
 Tue, 08 Dec 2026 10:12:12 -0800 (PST)
Received: from [10.11.95.247] ([168.148.246.34])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e7c4cb7e4sm2064341cf.29.2026.12.08.10.12.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 10:12:11 -0800 (PST)
Message-ID: <3d5a1d20-b259-44d9-95f5-ac07378665c2@linaro.org>
Date: Tue, 8 Dec 2026 10:12:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] WHPX for QEMU 11.2
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>
References: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=richard.henderson@linaro.org; helo=mail-qt1-x82d.google.com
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

On 12/8/26 06:59, Mohamed Mediouni wrote:
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' ofhttps://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    https://github.com/mediouni-m/qemu tags/whpx-pull-request
> 
> for you to fetch changes up to 632b0c71d358b64139af06676a2d279a6ad0cbdd:
> 
>    whpx: i386: do not override CET/IBT CPUID values (2026-12-08 15:57:41 +0100)
> 
> ----------------------------------------------------------------
> whpx: x86 pull request for 11.2
> 
> Hi,
> 
> Some last-minute WHPX patches for QEMU 11.2.

Applied, thanks.

r~

