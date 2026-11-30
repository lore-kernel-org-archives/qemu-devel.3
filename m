Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24C7606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aX7gEUoQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9S6-0004ql-L1; Mon, 30 Nov 2026 17:02:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xY9S5-0004qN-5b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:02:25 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xY9S2-00024f-1i
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:02:23 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so5697916a91.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 14:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796076140; x=1796680940; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IYuTBiR6KjPD3V5+j5ADoTH1pNf7CsMIx5llWtdCfyk=;
 b=aX7gEUoQJupCLgjTC0yog78fDBu7t36mUOPg4eLZMx9rWGR9T2UcWirKHLkBacj2/5
 SZfVxGXaR3c+bN4JESc1clNATBUkmMli/pgHkawsDi5a6D7pJGwAuCfJ1uBG/XNzQhsh
 Fb4YoX+LKdkj9UzIz6eePirPCwdte6GoAFKpTUFAAFHAMy81twH+gh164e691uX1Karp
 dUh7iKCUBNFHc2v/JqlLGOq4Rg0uGUUSSNjkSshmPX8V1f4JjEHs46cTN8eyunJkF6fz
 So3R3pPwjhen39mdCTL7EnYRdwVUKofKm9hajW9KgoV/SSNEVTHF30WDAitTqHMJtBWG
 CEsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076140; x=1796680940;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IYuTBiR6KjPD3V5+j5ADoTH1pNf7CsMIx5llWtdCfyk=;
 b=1eXYDtDTgbBV8iixQEBFjWAl07+jaJrmRhs7X3HTWF7SRm/pbaZ5kWbldccfPhorVn
 6ZxakKqLwuSxkCq00tLVpHQBQmNCm5dHTV9PiMs2F01BC4ti39rlrkumndJqeM2g3il9
 4XWX0u+k1qfZUDE4NvQpWXOLmfafW8WlA3+mjf3G2M3k+CKOCKESK+uVxCMDzI/DtSu7
 VIyW+9bfuRW/NMm9WIHlIajbS5hu+djwknjDJvtHv2o9XIeIK1Wbpiz3pSwJMMinhAEB
 r3Ej6b8ydypFiDqPclmWBqyIJD9dUfBHvsUuBJ/tgW48LWc4SpUlkTjnnvzclME3s7WA
 /Dkg==
X-Forwarded-Encrypted: i=1;
 AL+hErFg2pgiUcRF8bEBtyPqePgs2Grfnq2y0Hi3M49mIbfMRNDVYHDGJ0hzYSdvGeON791GVV81mUwUxtex@nongnu.org
X-Gm-Message-State: APuU4Z9S86CgKItju9a2eSOO0DzWDo9TsnE8Lcs4pJv2bcZjG18cqRNJ
 1iw64nw0tLP6Mwglu/BIGB9zmz80jH/TH8qyGqPl3KjgLtbr8t0DBW5gJBfceHslsjw=
X-Gm-Gg: AZFdTZff1fu5+bTY/PEYfk/m9es+G1Z1b4ytIHzjX7lMPw4qlQf94bdg4aBiuwQqbIh
 /Que5xwoEsmXtiHodcOfmtqbbnRNCeO4ZrEzzqfuToLaDyhe3V35ACLd+7myB15WbctllvWNx9L
 hB8YePc1p2at9Zu4tCVn4INYUWRTLx/o2yBqbeEYP/nNWlF7RNsfZoruDyDSuPfC8ccBamVZtKR
 HQ3HoWHel9oFwpVbXUonHp2ho/MkxKud9f8TkbftlQwN9m0namD4MFxwiXdnWil3LV9tu9i0Bop
 Nnzcpr/w00wZXFs1w/vMSxxIBdHYQYeEtTBBhbgN4l5y0+X0WCmRnvNW2sWFB7bIBTFTa6B/Q8t
 U0H38Yq6ICck4tCeGijWb5zk0eJtk3jRwYhJT2bCY9PgNVKeya2vjByK0CauEnjD1gEYF92evlv
 fbkM7c/2Nw0dfggqgZ6iR80fg9E5hJBG3TFFd33inEOEXfOq31oBeD7GdJRMTKi6OR7Kc5Q5T6S
 w+5TXyjUxDtErOx58DsUEiCwg835O/LOwPCuXxa4nf/FlAUrZ0orBE+I1YNVknb1kjUFWR/NaUx
 hzKSYNa5vGFcP2JiM/SzIhsyZ3pGWNiqv0IOlXGV3uWdEv1TB9knVpZIXPwomVf54uXgb18R
X-Received: by 2002:a17:90b:240f:b0:3b4:a923:a4e1 with SMTP id
 98e67ed59e1d1-3b4a923a59bmr16135217a91.54.1796076139150; 
 Mon, 30 Nov 2026 14:02:19 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde7f91c6f5sm15832739a12.27.2026.11.30.14.02.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 14:02:18 -0800 (PST)
Message-ID: <87cd4d28-eb27-480e-9438-9a339bd1c295@linaro.org>
Date: Mon, 30 Nov 2026 14:02:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 0/8] doc and testing updates
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
References: <20261130131524.35590-1-alex.bennee@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261130131524.35590-1-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1035.google.com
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 05:15, Alex Bennée wrote:
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' ofhttps://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/stsquad/qemu.git tags/pull-11.2-main-test-301126-1
> 
> for you to fetch changes up to 1b8266408913722b6f257f19865993e178f73a1a:
> 
>    docs/virtio: add note about virtio-gpu acceleration (2026-11-30 11:38:37 +0000)
> 
> ----------------------------------------------------------------
> testing and doc updates:
> 
>    - clean-up MAINTAINERS entries for consistency
>    - update the security link in MAINTAINERS
>    - fix-up immutable tuxboot URLs
>    - remove unused headers in libqtest
>    - update comment on cpu_io_recompile
>    - add note on security status of accelerated virtio-gpu

Applied, thanks.

r~

