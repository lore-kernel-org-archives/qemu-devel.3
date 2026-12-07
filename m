Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FB2606A333
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Em68doJc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabNa-0001bB-Ej; Mon, 07 Dec 2026 11:15:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabNY-0001af-HR
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:15:52 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabNW-0005sX-Lx
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:15:52 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b335eeb340so24925247b3.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:15:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660149; cv=none;
 d=google.com; s=arc-20260327;
 b=pQsmmsdZvN7VQU+kTChXYt3L5TlMmiMtTrtFpxxV8TiHxFMfbpoX7JbTEP9P4xZxRY
 3ZSZueCYmKCEPoEWqn0MK3zSXnw2varRiskc+4ZC+VQq8HDyPOKjp2xHMh9JW1XwgbBZ
 mltTIPdsikfCg5ghEfl+8mD1OUt1PQ9NOeSFNqwmHgZ8+El2UZqLcu3Yai0WW7VnoquG
 xkiusE6URv+HXbUN+X04ZlHsLpKpIUjvXIoGsrLmTSBcsVh3gnFYUEVbEFWkqiVqbnIl
 hDEjfM0rsqppnZOyA8EV4elrTFVI3gWWk32PxtJ02TjMhD2qkROvX0kv+WiFwlAY59fW
 Bqqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=JzGv68KgymRDYxdESUcfeJJcW3Pb3P0atkFwq4NrEtQ=;
 fh=j8GBcp6Gr6Y61TV0ixUe7fK1XHgQMCblR/ZJrlslvr0=;
 b=KbSZW1MyX6OLpX0g0DNt0Ol3ikUgGV8GCIQRNAlWCAIXZUCCCJLyMmLaliiJ4z4ZSx
 cIn3hb5lBFgdfOVov03L3aVTP9GxIQL32riLX/5B3cKkR1ek4o4sRswJkwaKGGg6gPP3
 T/lE9dPlFLP93CXTYfeVdtJNZlautr5ZtUWFud1zeMKZibn8oMYF5GYjiCI5FxTP9yj9
 06+Il6Y0RLL/ilZqbkzg//do/SPTh/3mkOdDKEfUw/VzcHOH7jDvTB48pGgGi+UDMgKd
 /2S87nqc3JTfdP2bePm8+uO7Lf8q7cvZd2Q4UsInsdsdf53U2bfSBj5PQAesY4KgoVp2
 +p/w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796660149; x=1797264949; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JzGv68KgymRDYxdESUcfeJJcW3Pb3P0atkFwq4NrEtQ=;
 b=Em68doJclHL+HQgNhBieLwc/l3lbpZ5QRlQsrWr+dJvzDuQev1ksT4DYXVRAmmLx4E
 aW6pEH4YxtKEKBOiYzJDbanN0uZtJ9FZkwTEzCF7ikb8tMrbpUpSW7FJYEIVHhnPdbW8
 gBRbMCmkoRdVAjfVfjHDnwLzqgDs5wuGegi7OJ34jWDiODHYL2nuxuFa/J2KQUJRJuTo
 1in1SPunr6xV4q0vMNOGKiLNDbZcSfqkiooxS6D88pOUzlXNxfCPxec25PcGB971ee4r
 KDH21Zlrp7g9hQTasupi3WEHHROH73O+5tYJZmnryKSPj4X9htm0lTGvmlai1XSTSPG4
 dm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660149; x=1797264949;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JzGv68KgymRDYxdESUcfeJJcW3Pb3P0atkFwq4NrEtQ=;
 b=mZ0U2Q7Hd+gLVAGmLcJgiWB/h3jqKPqWtZlajyv8G1idwTp2/zUtJKFcOVioPXsD4S
 GkVoLaxv810FsM/nJ5Z+27OjC/7iXtknNoj8yw6VpypUMlWn24LTRxGetFa3TxYOC+2D
 mWPncO6YIbQ678Mh37doT3O/49sHRpXQykBXKfSujX/jAzUTECcpL5A5nWaKLBo6pUyC
 q9enTLp7yGvKsQL+iVXrBA++yWOZTArLFclitsHGVfqB6Ze9SD4/Fp3utNJ9J/g5OVAM
 MmhhoPSe250ddMeGjF9n6gE+sGU86NsujuCHVV64jrayFUGMMsOYg6whG5ExG5U1WOJn
 q9Zg==
X-Forwarded-Encrypted: i=1;
 AL+hErHZtmHyzOhtwIbMNVvBqDa8YLq9dqXjdmyLyB0iMNjs5wpBVRB8KaP0Vr6KYoYP5lHf42NRceFKWxOB@nongnu.org
X-Gm-Message-State: AB4q+uHsJbHo+1Iw2BNlUtJKmhmyxtxFGl6wSXSrTeYXQNnmkRKxtUS6
 ewa/54Yct/nWmHvCMg4DJBm/45CnbeVXHhfaFDm+mQSZAIwaf9LASO7MqiPBlq9X7k0RK9THmWn
 hInQIc+c7WCOABSLfgxCcId1S3oQzTaiRqBbfDjVVAA==
X-Gm-Gg: AZFdTZfWBA1hBMFtvFiFk69W1OHHQXfe34Ql/2WDkWFJMRzuwdBpqbWseZZkrMBHuOz
 3geAM3qbAzNuLi7dm8AtIbfCPqD3VlBxG+G4KgD2a5bwRwEkArnQdLx8P2YZCNrKGF9j0el1hsl
 0H0TO7AEiNyXUvjY3I5FLOWfQpk+i1ZXSbZt6TCM2DD4kcfd7/MhjLv/eUenrwennblc9QxO9SP
 Jhm+toiDXcz78NwSpw0yxrFsK7c4IwKS8BGZVH6mgYTZp6NtxZ7KCewF2eURoUdw1ixdOTF62A7
 GiidKmfvf1JAVti2YYFxM2nh0ZqcP47NY1xCCWfmg2BODL8aIromnkcPyeSUSR3raNqV/qNsHNl
 iV50HDDvXCk/QFlIpC6MbH7QIV2qf2s0F9ORx0Y+qCcC83+Xp/6h5LPOr0w26cagK8EwjXKLCOA
 oZPhcQDNF+mGJYPTyz0cqs
X-Received: by 2002:a05:690c:d20:b0:8b5:5bd5:e772 with SMTP id
 00721157ae682-8b660627274mr39916047b3.35.1796660149230; Mon, 07 Dec 2026
 08:15:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206115429.60615-1-root@wjsota.com>
In-Reply-To: <20261206115429.60615-1-root@wjsota.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:15:37 +0000
X-Gm-Features: Aa3M54othjrnahoP7Ky2o_cjyeCdGZpI4riydlhh2ZKBCSz3bjMxowiqa7tg_70
Message-ID: <CAFEAcA-4je-OLJBcuwDpthv+bUip8JEY7Qnp0Shf28wbGtBhwg@mail.gmail.com>
Subject: Re: QEMU emulating A64FX and Neoverse V1 unexpectedly executes SVE2
 FMAXP/FMINP
To: Solomon Tan <root@wjsota.com>
Cc: qemu-arm@nongnu.org, QEMU Developers <qemu-devel@nongnu.org>, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112d.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 at 11:54, Solomon Tan <root@wjsota.com> wrote:
>
> Hi!
>
> Is QEMU supposed to execute the SVE2 FMAXP and FMINP instructions when
> emulating a CPU that has SVE but not SVE2, such as -cpu a64fx or
> -cpu neoverse-v1?
>
> On master (1774f2209b), with qemu-system-aarch64 -M virt, they execute.
> FADDP, from the same group, does UNDEF.
>
> I tested this with a small bare-metal program at EL1. It writes each
> instruction word into memory, executes it, and records what happened:
>
> ```
>     -cpu         encoding  instruction                   result
>     a64fx        64568000  fmaxp z0.h, p0/m, z0.h, z0.h  executed
>     a64fx        64578000  fminp z0.h, p0/m, z0.h, z0.h  executed
>     a64fx        64508000  faddp z0.h, p0/m, z0.h, z0.h  UNDEFINED
>     neoverse-v1  64568000  fmaxp z0.h, p0/m, z0.h, z0.h  executed
>     neoverse-v1  64578000  fminp z0.h, p0/m, z0.h, z0.h  executed
>     neoverse-v1  64508000  faddp z0.h, p0/m, z0.h, z0.h  UNDEFINED
> ```
>
>     result:
>       UNDEFINED  QEMU took an Undefined Instruction exception
>                  (ESR_EL1.EC == 0) at the instruction
>       executed   no exception was taken; the instruction ran
>
> In the Arm ARM (DDI 0487 M.d), C8.2.202 FMAXP and C8.2.212 FMINP are
> gated on (FEAT_SVE2 || FEAT_SME), the same as C8.2.158 FADDP, and
> their decode is UNDEFINED otherwise:
>
>   https://support.arm.com/documentation/ddi0487/md/-Part-C-The-AArch64-Instruction-Set/-Chapter-C8-SVE-Instruction-Descriptions/-C8-2-Alphabetical-list-of-SVE-instructions/-C8-2-202-FMAXP
>   https://support.arm.com/documentation/ddi0487/md/-Part-C-The-AArch64-Instruction-Set/-Chapter-C8-SVE-Instruction-Descriptions/-C8-2-Alphabetical-list-of-SVE-instructions/-C8-2-212-FMINP
>
> In target/arm/tcg/translate-sve.c, FMAXP and FMINP use aa64_sme_or_sve,
> while FADDP, FMAXNMP and FMINNMP use aa64_sme_or_sve2. They used
> aa64_sme_or_sve2 before cc80ed3524824 ("target/arm: Remove
> DO_ZPZZ_AH_FP from translate-sme.c").
>
> If this is a bug, I can send a patch for it.

Yes, it looks like that was a cut-and-paste error introduced
during that refactoring commit. Please do send a patch; our
notes on how to do that are here, if you haven't done it before:
https://www.qemu.org/docs/master/devel/submitting-a-patch.html

thanks
-- PMM

