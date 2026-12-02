Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B6760A5BD3
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hVCsG7EX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYt8x-0002A6-4h; Wed, 02 Dec 2026 17:49:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYt8s-00029o-0K
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:49:38 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYt8q-0003kZ-4G
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:49:37 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so6579480b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796251774; x=1796856574; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fI5uTNSq6347xLRlFQa9eAm9932OQH6UA7D2exSqJps=;
 b=hVCsG7EXwFiDlKLGY1GTxGHT6nZynxTi4zFAUC5pPRFe5jhq7x/Q8sNo3vXfFDpeMY
 7EKio0n/dsj/mQt6+mrJgNQ2JO5aISeY5SNxqqdoUoAwCxRquWt0uADPv72f3aOJUqAI
 3Qz6RQjWGnUa8c12iBcLsJk8802d6T5N9+v2gcZjDWYBEcRSif59aC7t1QomtQNS4wTt
 Dv9VhJ+lF+zmuChW3RFut0Q/AJfiVbSai6FSbthTpfnP8eMiPgFSphfPtGoHrnEjEQq2
 NSXwX2Kw/Bui4pZKAnDEuFk9I26uNx2NGQCgvbmHbjLwzZM1rJMJEp4suG3QBs8R1R3V
 gZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796251774; x=1796856574;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fI5uTNSq6347xLRlFQa9eAm9932OQH6UA7D2exSqJps=;
 b=keyhMYb+9heQmCOWHHCtSB18E9PGJcKJ76GbuBeLA28ptYbVHdSmODVup4UvMoBZgk
 ROJs1k2GWwIvvKAhaF8h+kpeUNrz/vXGM2XPQjz9JkT88DPnWhftxt1507sh6SW37ZYt
 zp6GDXMRRDVvEkL85ekUARer4nzu8AHmGV9YyQ5eGy7Nm/7yCD4LQYtNiiM6pRsemj2Z
 NID3+VMlgeZcCeU5QkCMTjz1hYfdRqpIUpCevS5D6S3c5siswkLPaE0DUDC8OQR+y/cR
 VXugytP7s6Gj/GNhnQIYBPkLKkZb+7PRWKP8AvfTn7qvqOvmFRdM1s/QcqDV8y3V6YB7
 Jwxg==
X-Gm-Message-State: APuU4Z/xIgds/CCT0tL0NtL4YqRJll+t4xgTzpGSaG+aGqycsWu0RfVb
 xvO73Dh7KYtL0bEBTsoN7h8D3u+Z1B4m6Sme8tzrpmOpWVAOBW3/BMxSxAMFTSsiBKhwQ+eXlwT
 mLKPQ
X-Gm-Gg: AZFdTZetx4darT+LqKP203+HMcCu93qZnRzO//u0IhB0mIDpgbFTbHv4exSj1nPD/aO
 bLQKxS29YWuuX0uiy/gE4i6zys3LDnKKseXl0BRjQP08RijxRiP14GRh8grmyR/vgx5Hx001/kV
 2dhwAjB0LM+t/qALYIIySDZ42RsmU5sgU65M4C/WAkvFpyvW7wM/81P8/Qf8MkWfoZROnmNRSiF
 rx6yOL7Qz1fww4rkzKsIEHEAwJfB58dnk5L2D/aZLHSVoNZYD/WF7DrCk6piN1+Ln0UMyK5fk8k
 2tGy1PA8IDtwMHNfrO3PkHTdR4IWrjJhtS4mrplDbWhF5HpgUDvrHMGMST3C+tWQF7zTduLpDd5
 3kZesjChzRx6zUKaIjDBLBd4Ul/vu9CTNHgImiOCRUE9itnHoV5TvHc3x3Xzgt3TYE/j7RIce3a
 VaBGpHsW2yIRIhyFnIiiW6sawLKz4YASBeNLWLOFdETtKvoLMlvlLIT6AK/ZWnB634KSiUqJzcw
 ZDWTegawsqUYnkc73150sjZoES20YPjl4myCd83KdWrAlrxJWCJMgIKPUpEOFxHGSznikP64f21
 zJNt/7zxh5g+RT6jxBSBT1WKe3zzPwtzU2UQuIWOlOfrKWeEuI+xcJBar02lMxjqn8HkfA==
X-Received: by 2002:a05:6a00:1d8b:b0:881:fffd:26ab with SMTP id
 d2e1a72fcca58-8c87bfa89d3mr41872136b3a.24.1796251774132; 
 Wed, 02 Dec 2026 14:49:34 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cfafsm22922377b3a.50.2026.12.02.14.49.33
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:49:33 -0800 (PST)
Message-ID: <b13ba86b-e31e-4e8c-b5cf-2bc711e988e8@linaro.org>
Date: Wed, 2 Dec 2026 14:49:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RISU] configure: Support native OpenBSD builds
To: qemu-devel@nongnu.org
References: <20261202214336.43803-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261202214336.43803-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x431.google.com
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

On 12/2/26 13:43, Philippe Mathieu-Daudé wrote:
> OpenBSD has no gcc, use cc. Also do not run 'ln -sf Makefile .' in an
> in-tree build: BSD ln replaces the Makefile by a symlink to itself.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   configure | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/configure b/configure
> index 39275a2..ec351f0 100755
> --- a/configure
> +++ b/configure
> @@ -171,6 +171,10 @@ for opt do
>     esac
>   done
>   
> +# OpenBSD has no gcc, its native compiler is cc (clang)
> +if test "x${CROSS_PREFIX}" = "x" && test "$(uname -s)" = "OpenBSD"; then
> +    CC="${CC-cc}"
> +fi
>   CC="${CC-${CROSS_PREFIX}gcc}"
>   AS="${AS-${CROSS_PREFIX}as}"
>   LD="${LD-${CROSS_PREFIX}ld}"
> @@ -183,7 +187,8 @@ fi
>   
>   # Are we in a separate build tree? If so, link the Makefile
>   # so that 'make' works.
> -if test ! -e Makefile || test -s Makefile; then
> +# (not in-tree: BSD "ln -sf" would turn the Makefile into a loop)
> +if test "${SRCDIR}" != "$(pwd)"; then
>       echo "linking Makefile..."
>       BUILD_INC="-I $(pwd)"
>       ln -sf "${SRCDIR}/Makefile" .

Maybe better to match qemu:

# Preferred compiler:
#  ${CC} (if set)
#  ${cross_prefix}gcc (if cross-prefix specified)
#  system compiler
if test -z "${CC}${cross_prefix}"; then
   cc="cc"
else
   cc="${CC-${cross_prefix}gcc}"
fi


r~

