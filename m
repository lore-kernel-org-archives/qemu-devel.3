Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A52606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xpItXuqe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeP48-0003ZT-Mi; Thu, 17 Dec 2026 22:55:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeP47-0003ZI-GG
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 22:55:31 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeP45-0003sr-Sv
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 22:55:31 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so623515b3a.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 19:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797566128; x=1798170928; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gYXlEqkmICjCBHWaYaz07kvAe8gKjcjJPQpLayqnhVM=;
 b=xpItXuqevZRdn15Jruio0NnxEhrChHxyJwFz5YXm7VFSNN1HqGGUERGFiMyfOjErhg
 PwkhkHD0oYudN3GqCpLVMrqErzvlrLg/jDLiwU78nzxiohVPdQSxc39Sl1Wt7sgnamFr
 EXrAmWsx61Qkz7EiwGmL/lp+vBK7E4zv15axigUE9ZAOHAbZyuQbClreL1CBYCAU+d+N
 +c79b21UNpHKle/SFzxmFUNQFgArVMy9uL68txZ/CIYKeupaWrhfUuv1BXZmg9+FJM1/
 /isMT2m3DGUF2KrRJcP5MAfWZYorrWsNHPho/Q1LsVWTqg+8BsH0OOUR453XITJR/w8p
 NkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797566128; x=1798170928;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gYXlEqkmICjCBHWaYaz07kvAe8gKjcjJPQpLayqnhVM=;
 b=YiDXSrqEXePa4yKuu0TDGJGzMYwrHtQP4WRCR8EjZMGSx49vEdMCfPWwbCMQhmnqXK
 LmvcjWL5fa7GkpMyCrR+TJTofXSEg6IaRYuuwH1nBWR82nfgR9fegft6IYLB5cnetYVo
 niil1Cfd6OoU6Gk8Wm+rRm2Eznf35LjZ9RGAl0qVwDXiub3rrFD0vNtlVeHZOMlkVp3z
 loLqp/YYTbNv15mABctH7K2BABlekZuGGi7TP2AYFZNMH/0M1ojo2/n31M0YLECpxQea
 1j/D5sz4jdcr9KutDa+iLRMaio+ekrEWazwYjUOpzWopBtaYrw3VJLDC388aGGBc+qkn
 OG0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFAOrDUrKKxULmpygpkwkmtOuv1j0jh+v7eEwnyLVFv2lVLgBHqGYG3pExAaG+k6jo4d9P+wp6qXI4s@nongnu.org
X-Gm-Message-State: AB4q+uE5iTAP9BfMpvv3quF8KaRh38Wt2HoEXFj+TfFtTLEPG83sKHO+
 v4mBpjTuC18oy52rBEQVnMLkf4dGfWLD6V4LEicdakpE1HC4oo0yuO+Nyc1UnyUn7Rk=
X-Gm-Gg: AZFdTZepaGqCT1hJwxxR7MkGJTZvN4PTThwCLNgCz1p7y0+Cbkk53AboWZVIRGversV
 0T280YfgcNtArjYVVpRURQdcBIFudHym6Z/ftEqivLfTn6WJSNk8sOBGI+Gr9wI3FTYPdkyo+WQ
 7acidKxma8UPSjWMQUL2fs0Z4b/17V3yvDlUn8eApXycMzxI+zpPVWTqn2AVb0vMZ0aKCuk51yd
 W4nFgSQLfuOqfRc0IDqKxAThxqF+KL+45rq3Uf5/pXMp7pA1vYWAycHOPHUZrUmC5pTsLWTiHSK
 UT1+1Oe3Nsc2Yrfc9jrrEzeFsEwO8bcOp39TJMudcSjsIXVRV21U0l6PFmCBDRveRrChipea/p2
 F28bQg7X8nwOkO0YHVeFPH9llECyJOf3JcfYuU6Nwz0Qpfew1/k/BAfUt2P/1Mg34ydoAaHyf7q
 9ID7FjzRF3iopceJdV0FgTY9Xy2rvvNxopRfCtMl3s2WDQlxGSNOu5vSa0g/5kF1jtoTETMIhcq
 12XdXkM5j4hBaF1REAiPUT6YuQ7xnQLzKjxm5eaH1PLDXa4qXTV3ayKdHFW8t3OTZTj6MWZPAr6
 +DCgwBRforxoWRaXcz69ykWQdFql5ifOn8ANKCI9esJxCH9L3q3kslubck5cXAS7u6tqT1ZfbZO
 whvCa8MQwmw6IjxuGW3wBoqGvBrpIkF3klyt/U5w=
X-Received: by 2002:a05:6a00:3997:b0:8e3:3a31:40f8 with SMTP id
 d2e1a72fcca58-8f210ee6cdbmr2756753b3a.30.1797566127647; 
 Thu, 17 Dec 2026 19:55:27 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8eb8sm9429072b3a.24.2026.12.17.19.54.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 19:55:14 -0800 (PST)
Message-ID: <85050c8c-c4ac-4ad9-8731-4a272fec4cb4@linaro.org>
Date: Fri, 18 Dec 2026 08:31:50 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] QAPI/QOM patches for 2026-12-17
To: Markus Armbruster <armbru@redhat.com>, qemu-devel@nongnu.org
References: <20261217114423.2510252-1-armbru@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261217114423.2510252-1-armbru@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x436.google.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DATE_IN_PAST_06_12=1.543,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 22:44, Markus Armbruster wrote:
> The following changes since commit 7d4a0db378a08964c9926612835471bc32e33b29:
> 
>    Merge tag 'pull-hex-20261216' ofhttps://github.com/qualcomm/qemu into staging (2026-12-17 13:17:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://repo.or.cz/qemu/armbru.git tags/pull-qapi-qom-2026-12-17
> 
> for you to fetch changes up to d2ebf495381b172b235d862752f89068225ecb3f:
> 
>    qapi/qom: Make @qapi-type mandatory in output of qom-list etc. (2026-12-17 07:34:14 +0100)
> 
> ----------------------------------------------------------------
> QAPI/QOM patches for 2026-12-17

Applied, thanks.

r~

