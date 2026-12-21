Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594FA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X1oBnVf9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfjf8-0003DZ-By; Mon, 21 Dec 2026 15:07:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfjf0-0003Bw-4a
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 15:07:06 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfjey-00032w-If
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 15:07:05 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f743644693so867625ad.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 12:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797883623; x=1798488423; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w0CSPxtdtCDZ1oVvud/TDIRE9PtkT7sbBUGPJWataCI=;
 b=X1oBnVf9Hgs6DESHPAtvOWNYQKMh8DBJZrLnSrq3K4z2OHdfqGBA98q/5LvTVEgR2p
 llglNW/E6H7O7GqtSu9R0qzhGyeQR5/+a79mncpFeXK0q/HRwjplnwl7C+m8HFXDgJjV
 KVOYgyKCIZ28rXVM4V3TRfwNgKEmjbnttk38MdRwZKxYycaOElor0TVjEeVkDOlnWUnt
 YH8/SaBboADgGwvBpgVgHoCqJRD73NZr+Kt8x6koWbUnW9xCUxswRN6jfpE1N/MfuUmu
 7H4RsFaUQNz6Cwx5TwAudxNmvRgErvGClvBpM7MWzPGBAuRrqWo7sX85VdzH+NDHg0vo
 PK4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797883623; x=1798488423;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w0CSPxtdtCDZ1oVvud/TDIRE9PtkT7sbBUGPJWataCI=;
 b=dIfG2ItiGdz1oCmD0XjZJceRWfh1PsZXS3+TKkwDgkMuYrxG/+RYF1HzN5B82YWjHf
 Wk/6HD+/Jnpc8Cl7pMunZrnL5ikw5raOjIXI9c/e+8fSnB7RzfXcNXwFjm4Z8X3j0i8R
 +zTSQVHd4gP3fd0dTUSt1V4uerSH34OqskuNtSthgMr9b7wLnKNziOYNV/RMSvXxFv+C
 URdzp6ZLEgX3XCj4z6CUTNCUFyFFBS69SeqMNJqkbA47mz8sdiF+Q+3+iGW9rAGDBb55
 ELxzy174tC4UcEwF8aXo9y8PL8F8pIsHoXrT2BZQax6xS9gNF9Wumk/6yn0M3AzrcdZY
 8Q8A==
X-Forwarded-Encrypted: i=1;
 AL+hErFRKiiDvEdE6z10EWbJz0VKAUAKYf7oxH4sw44rpF5RbqGOyr8YBTdcao1958RGCY8FLmcevZWK7nIR@nongnu.org
X-Gm-Message-State: AB4q+uGVyBi9uzsedFjTW75chY8h3U/E9+EpvWCZ5I6kGp0K+/AosjuY
 du/+FHlI4pa8EPNQXrz6qR/D8CHiwWFFUk5aKYPQesA40vFXKrxZL4tYsVPLu4x7+UM=
X-Gm-Gg: AZFdTZds7+HI/1BLQTQa461/DUxbI8r6XGOWhPwufygO0gc0nk7sAacPwdGQT0rCl+E
 abDhh070ZjzkvRtTStZ9K0cJHf9J3NR/nK2ksnCwJtx2ZDZfK8dGdSe+lu3wWLPRYSgNKSEhhqW
 Q1xDGQrjJtCmQCz3YopRK9xyzg94G9Ck48kDkp2QY8GhAOWUymcWN5UDyV51wminNW0lMMXTAGt
 3x2qnz+5Ll9SmBwRCJSyLP4xMlGNv8M+WHWnuRZQLMJ088cjnaQTYPfRmnspnZ5b3omsBLcPSHl
 BkfKJjzYWwAGcb2/Vbcuj3ZgzIHyVOzFe/EFvts/Ejsy8r6mBy9S6Pm4p/UvvkGoUKd9mK1XO5r
 VS4KQ5PoDwrkKb5nTEUR9R8dFigiI4pmTK+ea/H3HJjUbP4UhfTC3e1UqqTop1M4M++azxz8XNI
 GRRZaRLkApPZVY65lqYr5IbHaUxQOloYqesLaW5wlGti+tYTu//PrICrJpp/VKV39MaKhmnMh1x
 +ujlehKTa1ed4TYzRLpCcsNn69RRSZyuv2jKR3UWUwsT1OlM+zJk5GVwO8yMiuhCikP6W/i5aRy
 TnhpSqkA2TkPjKMO/Sl6+x+Y+05q4ycoTKLjO7cbO6koJES2AGk80viSmiHZYPsqAI63xzU=
X-Received: by 2002:a17:902:f706:b0:2f7:3412:4d53 with SMTP id
 d9443c01a7336-2f734124feamr34168885ad.49.1797883622851; 
 Mon, 21 Dec 2026 12:07:02 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f727ade693sm31253425ad.12.2026.12.21.12.06.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 12:07:02 -0800 (PST)
Message-ID: <5024e7e7-13de-4cf4-a68a-2ef4749d1a94@linaro.org>
Date: Tue, 22 Dec 2026 07:06:55 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/2] ufs queue
To: Jeuk Kim <jeuk20.kim@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, pierrick.bouvier@oss.qualcomm.com,
 kwolf@redhat.com, hreitz@redhat.com, pbonzini@redhat.com,
 asrinivasan@oss.tenstorrent.com, jeuk20.kim@samsung.com,
 j-young.choi@samsung.com
References: <cover.1797832033.git.jeuk20.kim@samsung.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <cover.1797832033.git.jeuk20.kim@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62c.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 16:49, Jeuk Kim wrote:
> From: Jeuk Kim<jeuk20.kim@samsung.com>
> 
> The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:
> 
>    Merge tag 'mkulke-pull-20261218' ofhttps://github.com/mkulke/qemu into staging (2026-12-20 13:22:04 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/jeuk20.kim/qemu.git tags/pull-ufs-20261221
> 
> for you to fetch changes up to 370059d1bcc8209bc4f705d0edd40017708249fc:
> 
>    hw/ufs: Add minimal model for M-PHY TX/RX FSM states (2026-12-21 14:45:21 +0900)
> 
> ----------------------------------------------------------------
> UFS lane configuration and M-PHY state emulation
> 
> - Make the number of TX/RX lanes advertised to the guest configurable
> - Model M-PHY TX/RX FSM states for link startup and hibernation

Applied, thanks.

r~

