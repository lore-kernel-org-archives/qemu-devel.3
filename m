Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94747606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CKWazNJm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzxU-0006Ch-4o; Thu, 03 Dec 2026 01:06:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYzxS-0006BU-TR
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 01:06:19 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYzxQ-0008CX-OY
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 01:06:18 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f066274caeso71472845ad.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 22:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796277975; x=1796882775; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dip7N5nG49Fbwoi/01xHh2ZLbH+KQP/7pN+xCLyG/ew=;
 b=CKWazNJmLUKw+F2EAgVVL+G+2w/ZsFk1xq/XtyrAM/Ko5DPMUS3X5dV4ChzGUojBq5
 AqIdnuf8GRMPTkCXUz7A12mcdi5uc4coxpEbQhz9qMBupXkZ3ju7kxtchKO02Nl2LFRC
 bFqBCQRRCh17vwKQHj5BSNTcNh5KxSD2HZyMJeZzLKFz9+a9dg7iZky3p8HmEaBUK4UO
 3LQvum1ikoA8FzXMnI8eqZH7kNAoiklEbtMTUX0OcJoh8lS8gCMuoxwYt5lPj5QXcaC/
 tKF2N1rsoSUjSkI/7Wtfv239XGWz+i9EDP2EKT889tpjPEYOdErG5BWG53Wq2/A0LKyF
 ZRJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796277975; x=1796882775;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dip7N5nG49Fbwoi/01xHh2ZLbH+KQP/7pN+xCLyG/ew=;
 b=mIhvGzjzjELaian7IWpcn1GeHuz2t9JgHBZDp3y0vm2gQ/d1ffImuYR/b46MgmP240
 vP+qEHpszTACkUxB8YePquacn2kF9xYweIqej2BaskzYgItQS2ktMSdi4dfJrKkrpK/t
 CpxFOQ9cozdcI8AJXBGXFuaUuPNomxBrOKG99fmhB2mdwuBRe0QwAhi4rPmWbyc6CRo+
 BmMT0cAt6XVTymjbpTxQoKaNxtMlKPM6+kFr8bx7YXtKWcjB+Yk51VJrKP+X7E1X6QGY
 0uJZp8VPzKdYZbxPZ8FPkSAvstA3S0e4UseI03rXSPZ6msUjtx2cQjVCO1XLI5pSGbdT
 nZkA==
X-Forwarded-Encrypted: i=1;
 AL+hErGSK4D1fN0+uSVs/dYv17LoEdETWJMhpvfzlk3S19os+shPIFDZxtb0imKOMxpr2Cuwkjf/ialq4gVI@nongnu.org
X-Gm-Message-State: APuU4Z/nFoBkiWWPTzB4LY/Dg5XyrD9xrG4CM0rGTuqmt4UqBS2rAIvI
 UfLDldbhPTfVwpo8W1M3AsrZ9Wo5gJOn8Gg9huClP0J5T+E9erV3Ogr0tSWgFzvxZ2s=
X-Gm-Gg: AZFdTZfcVtB6jFWzgiNr4groYgHJk9x8XLwqJlhFKd/2VZCS/GkS3BK7pYlOVNtBWYW
 LUhNujwcfpGI8PO9UWsfUvS+g9TzXlo6IQZrrLIxrCUBVtX1Kn14rx5mdwEK6KB1XUXkzDFUt20
 OFHG26pSwm4eQKhvLzB7RgwprrhRKrLajVyJCQHx2Y8lFbNxJ7EBbZE1hEypYIaUbC39bpRDGYG
 KkFTLRagL6RclthStRb6nQNy1P/bo3zInKwfm/1PDGx+MGW9mGadV+ezhcJAb6mxNDaD4AYsaJ2
 REEZGWZI0OBjFf4p8/hD5pjQ9zy4PPtuwNyin4lCDc/3/+s9G2qUr3PSq7nDRbMDTV70kPLiX8z
 ftpf07c9TJDi0JU0gtkCu4ZmE2+x8Qdm0WsqP5zK7hNEpqxBMeCK/s6v5hG4duaBhKwCXQfA4OM
 RJvqy6W7heyb7SGX5ao1UcY+phCKcc7ulfOT99XB1yVxWZIGiEC3xIfHA576hyiyo9a9Ei2hJQ9
 /C1orwDg2ZAOzOnsYLhfZUdV1t1P+gxo2QAaI1qd9BHMbLHqAKUaDvSeGKBb5BQJDieKZefrHJk
 8/fhYoVtjSfA+kevGT13zqMPjv8PoH8D48L/vq5YXVNNyMegj82LAWCLO13DcfA2YvVYPA==
X-Received: by 2002:a17:902:e5d2:b0:2f1:950d:f7ee with SMTP id
 d9443c01a7336-2f1950dff3fmr13360185ad.2.1796277974664; 
 Wed, 02 Dec 2026 22:06:14 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f04913a77csm206222035ad.34.2026.12.02.22.06.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 22:06:14 -0800 (PST)
Message-ID: <07630416-1192-4968-8394-5a2600e4a5e3@linaro.org>
Date: Wed, 2 Dec 2026 22:06:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] 11.2 - Build fix windows-arm64
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, peter.maydell@linaro.org, pbonzini@redhat.com,
 stefanha@redhat.com
References: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x636.google.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 16:46, Pierrick Bouvier wrote:
> The following changes since commit 3c061218fcf37a98c944ecb88cff56f94f5c0a43:
> 
>    Merge tag 'for-upstream' of https://repo.or.cz/qemu/kevin into staging (2026-12-01 07:34:03 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/build_windows_arm64-20261201
> 
> for you to fetch changes up to 36dcd51bbd87168879a29620e8bbefe678d82c12:
> 
>    meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) __mingw_setjmp (2026-12-01 17:45:13 -0700)
> 
> ----------------------------------------------------------------
> Changes:
> - [PATCH] meson.build: windows-arm64 build fix, (Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
>    Link: https://lore.kernel.org/qemu-devel/20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com
> 
> ----------------------------------------------------------------
> Pierrick Bouvier (1):
>        meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) __mingw_setjmp
> 
>   include/system/os-win32.h | 14 ++++++++------
>   meson.build               |  6 +++---
>   2 files changed, 11 insertions(+), 9 deletions(-)

Applied, thanks.

r~

