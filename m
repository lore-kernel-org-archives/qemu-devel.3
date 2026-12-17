Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27054606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FAGu3gEO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeAp9-00030o-MC; Thu, 17 Dec 2026 07:43:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeAoo-0002xX-RU
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:42:47 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeAol-0000SQ-MW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:42:45 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f04f61282dso3463585ad.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 04:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797511362; x=1798116162; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wZxTCalSvH3GfwlbFFvcKIxbugJ3JfYbqPggkdJyelw=;
 b=FAGu3gEOpSbYQr0trElc6Bu9rfJkZeSvCGLODHQTg+KPrEU0LTIv/X6x2zmrEwEvtE
 kjZwI0nqjSpiMwOziE9urXSwUnG4YWX3iYe6ufp+qe86LmQaLZWQDVsPWgf2cvbekoEV
 BzjyRty/+s3aUc/gWcHlqrpACxB94uTd8qSyTlSuZQopZr2YF8Bkd33KjzJuObaTHVR5
 0Lid9toKWuLOzPsoqcdQq92MEyiPWE+sAM3JQT+jzRk20DZ7nsw4rFpv8fri1g6kN+Sg
 XEGD1Sfvoj+mO31dKUMgC37ZzfbTWXMBR7QP/X17A7AL2KTVseskDNiNT2r1fTCQviGe
 CoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511362; x=1798116162;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wZxTCalSvH3GfwlbFFvcKIxbugJ3JfYbqPggkdJyelw=;
 b=ZbN/KhfVMRmJKNXlXDQGhkjUKOoVaGLZoBxby/0NvXH13lUT1jb9+iRWU94NYOfW24
 NsrCewJO3tiWLTjXVz1gSNSOxGK/dHAI280v2gcxQptel9Mej2hWP9l6BdfZ6tnlfsAd
 9dlxKbS/LD3cZMk6ArH5MpZy5k0hqodVoL7ItIBbnL7H3DuLX0vUttYXwX9yMJ8C8qY7
 UR+Tt0CXY6Qa/S1iEORB+MHpueHC5vOvrByrtdlWehAlaghyfyTsdrvUg7imHisXKdV6
 lkxQceRi+J8iEoOZfyFLzyxt1nqmsis+eW9GFWfQSXa/c5com8o/3ye8MTNgY1smZMYB
 FOlg==
X-Forwarded-Encrypted: i=1;
 AL+hErEK0N8S5hiDTKuMa9Sm1rMO/j89xuZ6Z5AM9C0x+GOlCIdkY1HcTjQNpAFhbXf6tK36CVI/Stdw8Yi0@nongnu.org
X-Gm-Message-State: AB4q+uGgDr/n/5hwlePHNBwi5vyjYhjMwks2RdJ0+7myeFUOlqbFLTqJ
 UFxgXCpgHk8TlNVjIhxZnAohjCFNXcsREE9Uz5BlgOeH+W6ukhB+J34pgIviV8ttTuI=
X-Gm-Gg: AZFdTZfyacO21Bly3EZyimoIhYI4IDL5ycqRTERdGjl9hkDPFTAps3DEM6z9G/Vn6Pp
 Wpu4JgtPZlJOxI9HbaW/FOYTqsVOy3jcT3BYSTitsBt4YWmKdkglkZAxjxOr5mIV4lKQ6DEstlr
 Pnp8TXf/hk+fM0G5+DOCdytX7FGKSUIcizbVU6j6L7I9sbe1mThFXwfOJz5wKt+jVVa/6yuecYg
 Ph/hTj5nFdsHUeuo+HJOZxHjbEkKtQ4D94aq6PWmNj7LkzBV+G7VpQRQiemzHHurjQPzILQc0ri
 N4C8l/YukAEo/+9pvG8VhnPoTRETm0s8/NL62c00HcVhIHOWK1JGs5p3w4//nDG7C7nsKMCx+0L
 eTvXBqF4/suEu756S4JD/0IXI6f1YOQZ/EvipMQin3pHyjQ6SzHGZfbTOI+Xijn9a7p+oMEbc/r
 VfKraVPzja3j7Dd05V74FBpBdcRH8nBc9F/ZaazzEA7QO/BV8yMcBbJaGPzo6FU06VW+FYtS2q5
 AsgEc8Pzo1TSH+B3pazu91xfADLjlFofKWJmRzb2NDwX/UT1GqX/OhcqgD0zD2C3mIdVlgcAVII
 Kpp8XPzZs43/teU2IuepAqsSvdrHOgMVhH6nZzru9g3QBPZYMx9NbJjqwzJh2rT1VFfiVaUstPr
 rVP/uDdRHvNWwEBnUMA==
X-Received: by 2002:a17:902:f641:b0:2f0:4ebf:84e5 with SMTP id
 d9443c01a7336-2f549167f48mr17164945ad.45.1797511361620; 
 Thu, 17 Dec 2026 04:42:41 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a563b0sm73070215ad.29.2026.12.17.04.42.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 04:42:40 -0800 (PST)
Message-ID: <3dfa4471-995b-477c-851d-7b5dd11b6cd8@linaro.org>
Date: Thu, 17 Dec 2026 14:43:28 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/35] hex queue
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 peter.maydell@linaro.org
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62f.google.com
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

On 12/17/26 13:04, Brian Cain wrote:
> The following changes since commit e2374801a0d8201897006c43ff05173d44308fd8:
> 
>    Merge tag 'pull-aspeed-20261216' ofhttps://github.com/legoater/qemu into staging (2026-12-17 02:42:40 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/qualcomm/qemu tags/pull-hex-20261216
> 
> for you to fetch changes up to d7c8fd5513b1cf39f9bea6d078a0abb4c18614e0:
> 
>    docs: update docs to refer to minivm (2026-12-16 19:22:05 -0600)
> 
> ----------------------------------------------------------------
> hexagon: qfloat fixes, minivm, PMU, core dumps

Applied, thanks.

r~

