Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583BC606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Or+/0wqm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbo3o-0006bn-7R; Thu, 10 Dec 2026 19:00:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbo3l-0006ax-1j
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:00:25 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbo3j-00037d-9U
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:00:24 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so552346c88.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796947221; x=1797552021; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oZMm0SUDqVZtNwxOXaDHIa9pUrdTXR2oEFysQkJSRFk=;
 b=Or+/0wqmR6s3V3u2L3LA63ZP+Li2r63eFb4ijbc/GN5D9+IE+Bt2b6eT8+lcgNvTvw
 wjsee0Ri9yqs+7EmzRByoSTa2W5UOSN17hst7zJab/9U7hSUPnGTCxsgSU/fjSpt2fOh
 36PGTtoqT2M2vt6rgk5mL5p4dDj/Oihje9L0vesRZ/af3JreTcZw2kXdK6rrDC4IasYG
 nRBOMMmtawLikLhpH5FYbJyI0gJDEdnB8ooTlkkRSMKhzjh436MQqu9crByRae5MG7w0
 qgLTyX9ab9b0v5xczRttZqnrAHzaEwZYLaj3YsMIqGxZtW+nOMyMBxeSE+LCDwuVeT7R
 kBxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947221; x=1797552021;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oZMm0SUDqVZtNwxOXaDHIa9pUrdTXR2oEFysQkJSRFk=;
 b=In6Qwg3Ay/nfH8H+BwgoJEAWjL4B0w59JQKiIhNqX5MtmwUSU3xATp78TIwsWU8exB
 flTdI52VZ76T8e/3FhzVXacqIhzL+XtXBchxgMtMzOHIECTgwBLY3ik1yluoYpQIlDed
 sFB5BM6V4paK5BXioNUv2oQ+CozFcysXWq2FsVIpalIsXooPXmREJb7+HPtwHb6/QswZ
 8UJD0rH4DuEtKPhq3o7Jy87cxuaEHu4jWJm26Wr6ruUxmRe+EOMjJk3beeMdlN3JDeBw
 mmdZEVDHPCyGjE9H4Ay7+vuvUbEivQH8qhjgqDR5+TLmPCURunI/56hTT0Qds0yUrmP6
 6yiw==
X-Forwarded-Encrypted: i=1;
 AL+hErF+7CADvMabHV7aeZpRe5Zxv3TUu4kuA5siIX7B/PtHDWrUA0lzigmUtEWBzAnHgXO+o2fiPcRdt4M4@nongnu.org
X-Gm-Message-State: APuU4Z8c8WHAHoVjRYz5UjLfVj7f6lrJFZAueghg742hJwl9t8igrEbz
 M9f7JV2LPk26feUUOZK3IPgoz0Djbi9GZo86gNVmzB4muJP35bgA8hfcTNGWZBw5CJ8=
X-Gm-Gg: AZFdTZdPA8SOrcR9DIp8UO0VpkdK98l0M5ZRy1C1VTZqWg3WDRMh2VpJ2BQJgd1dcU8
 T8SwKGiARmygfC3TEuAH29Ysf8cL2nDDSquZXMOxj88D455VUXRC5GfhaqTmXrQo+F4+Cub3zQV
 L0zQyq65S+rYDIWVA01M/vS4QeAcKVABQfftH0GF+CaD8rTeKKeFnvzGVo1BVQ8cvDhgy5VatbU
 SbGyvboV1fQSo8rwkWy4JzQmBRU2XTinnySZJKgxywEd3dHpZYyUskigfzuvK0CFt9Zx8H0KEz9
 STPkJWGAlJygpXjrxQQOWCU5lPFm3a9yBAAYgCcWZnItZxJVPGncpy/7hugAeStr/vLOQQSoK+W
 usfNcza2ifAXQUP9MLpIFbeiuqqzdjo3XR/JQumEGuiAjzffxRFXpTbGETy5Vxtz8fwtQtqILbk
 DHfGe0FCKkdlrjc4jiVcSHabF0Ay3d0iHMAJRSgwXabTg1PuxfaK6c0fnb4XYX/OqXC5/+zAqOz
 xQbt+V0O/YftHNtXNRsLecf4n6DYhpivggjKRmCmlI94+e7svWLO4bfTBYSdZoTJgjgu7MnHlFd
 9z2CgPhI4Yr1nJqVdsQPHvrCqUX8a5dSugPG0EcVTWUA6u0fAlmMQNF232np+g8o3oHSGgLtRSg
 GZH8vchE9PK0+d8bcUcZd0DUhKM1Epw==
X-Received: by 2002:a05:7023:cc4:20b0:1b6:bd6:2e84 with SMTP id
 a92af1059eb24-1b614d766femr921420c88.13.1796947221237; 
 Thu, 10 Dec 2026 16:00:21 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6168de63asm1132612c88.11.2026.12.10.16.00.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 16:00:20 -0800 (PST)
Message-ID: <9026f4d1-246d-4b3b-a211-a07d1271584f@linaro.org>
Date: Fri, 11 Dec 2026 11:00:14 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/10] target/arm: translate-a64: set BTYPE for b/bl
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-7-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-7-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122d.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:46, Mohamed Mediouni wrote:
> FEAT_BTIE has BTI on PC-rel branches, add support.
> 
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   target/arm/tcg/helper-a64-defs.h |  2 ++
>   target/arm/tcg/helper-a64.c      | 31 +++++++++++++++++++++++++
>   target/arm/tcg/translate-a64.c   | 40 ++++++++++++++++++++++++++++++--
>   3 files changed, 71 insertions(+), 2 deletions(-)
> 
> diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
> index a64bb67d00..c3e793927f 100644
> --- a/target/arm/tcg/helper-a64-defs.h
> +++ b/target/arm/tcg/helper-a64-defs.h
> @@ -131,6 +131,8 @@ DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
>   
>   DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
>   DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
> +DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
> +DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
>   
>   DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
>   DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
> index 7e96f25033..2d60f6efee 100644
> --- a/target/arm/tcg/helper-a64.c
> +++ b/target/arm/tcg/helper-a64.c
> @@ -1796,3 +1796,34 @@ void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
>        */
>       env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
>   }
> +
> +/* These are only reached when FEAT_BTIE is enabled */
> +void HELPER(guarded_page_b)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> +{
> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> +
> +    if (is_egp) {
> +        env->btype = 0;
> +    } else if (small_disp) {
> +        /* Small displacement */
> +        env->btype = 0;
> +    } else {
> +        env->btype = 5;
> +    }
> +}

Is this correct, that btype is always 0 with egp?
I'd have thought !egp would always be 0.
But again, where are the docs?

> +
> +void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> +{
> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> +
> +    if (is_egp) {
> +        if (small_disp) {
> +            /* Small displacement */
> +            env->btype = 0;
> +        } else {
> +            env->btype = 6;
> +        }
> +    } else {
> +        env->btype = 6;
> +    }
> +}

Long displacement is always 6, which is detected at translation.
But again, seems wrong.


r~

