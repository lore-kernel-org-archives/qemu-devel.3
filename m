Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C530606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8twNxni
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsey-00041L-4V; Wed, 02 Dec 2026 17:18:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsew-00040w-7Z
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:18:42 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYseu-0004Na-31
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:18:41 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so9307612b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796249918; x=1796854718; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GBh7RraHSb+VFcuL8oEpoW5wSl4q65mPCjZG1rmWwvg=;
 b=f8twNxnixtXrXuj5qOjnQEqzCYgG1/imohj6bylFcmsDBi2cny9eouIuaiYkGOSNV0
 HBcubeXly+6Wvvu8MI74UrQwVe03Xmof85H5D2XXEWaq1+nlxj95X02/0r78ryqw5iw5
 Xk57tW7U1/8J1/6tdyZa2ULz9SeAJPL92iacLKVz4S2IaoApwPUrwOt8Olh7iMB6d8G/
 rraWG9IEJ/5pSIKJUidot35IE0yqk9A9qO9guW/VSzoj2VNJ3TgtiiDZd8wy1koCAv68
 /XihXrPJx9tMuXa2e9Op2iyBGNHfHv8Gv6WgYiuKRrJC+3gw7SkoUUeVrraDL8E9tvjk
 LVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796249918; x=1796854718;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GBh7RraHSb+VFcuL8oEpoW5wSl4q65mPCjZG1rmWwvg=;
 b=v47yNBEskHIyUsQt3ndhy9CvSJkYnzHH5Nooph50HItYDYkMDJ9lLu2qGOmNiHtIxO
 zlk8+vmLuzKGbPbqGB9A1WE1DNddsDBgdOzZ3j+2dvFt3i5uq7wzTNgFmu8g9hGQTHYm
 UIr1cWxuHp4Mj6bpkwi5Foi3h69YPfGDve2LWCbKElA6AhiDgefCgyZrGRdloE1fKcB5
 QWSQIYpPleR272d5uqrHalNPVdOuBjzC/IiJhbKRcc/YsomLEcNK4r4eehosMIwSfYtg
 dCR5p5U3xmHAfnNHF2Dtn2R4TS/y7djf6da3KCLOj3SI0kndeIiyD7NwKQtHXGTkgJex
 9vHw==
X-Forwarded-Encrypted: i=1;
 AL+hErG/RoaeOx3AeGD/uTHnJhVpWOlRZOXP7MsUX4D4bb4/gg04G95mAut6qLj45hvIDGpWve5w4aMMa9T9@nongnu.org
X-Gm-Message-State: APuU4Z84/LnsGJryj+XxtqE3sd4G7BeTvgfmDrSxi8YbWsY6QHRAcphi
 jaai5lVDh/Tlk5BmO/n45oZlAanQfCnn2e2QPjAUrWFX8FzYtizQUqBvCYM4j8VzitU=
X-Gm-Gg: AZFdTZcoFrHGIk4lCBgjAmGDZoJRsM+7UfmEoynBN93hxScKtYtGeVhcNzhIsIAZLs4
 9H/j0CLkQCPTMLn9lLWOeyW+m8giCZ42ZA8T4BrILQniGqAj/TKTE4/jybc4tBW2NAYluf6Wl11
 nQ/nhjALHaOORp0FBvD+EZvmiADpDe9EDVqZ7yxmCkLHecjhJznQCV44xAbARmpxrJVa23lJwrH
 3c+URfs+lpnqvKVCaqNI/LGQn0lylMDGpk4ygiKWenTrV+eW2Up+NPyE8e93kdg4b0eETT9XMsF
 QjU8pHGllN7zWGeVko3QZdTCoBbDT6pzOfKTEJYG51slW77tSFLF8E2CzAEQt+eEOS/f8z4QqIO
 31U9Fbj/ysxm6pCnmj10EM/ScvDFSU4GdFO10AEUvlBdJv4FOWfRNYPyxQ09XYTVyQFztr60u9F
 M0jsugHdHmwVL8lwbHwOqdmfjQFJQR/D50aEfE1dKR2rbt59z8KYDVSbtp9kzsU5sb9iAxcpfMW
 UwXjhAK5sZAgqrmNQPIP+jVpsWEgnv/HTX8bxZnFZu3cIulbPc9Tbwgo8TEu9Q1kRP785nd27yT
 M+3WgpNqc4s4//bNSDGD3xwtOWX8GBITg3Pte56Da0nHrBqOmhw7FxtNYtaJjZBEgH2M1Q==
X-Received: by 2002:a05:6a21:6e82:b0:3e2:1656:b7c9 with SMTP id
 adf61e73a8af0-4014e949c26mr43799879637.66.1796249917700; 
 Wed, 02 Dec 2026 14:18:37 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfc80d4sm23201617a12.6.2026.12.02.14.18.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:18:37 -0800 (PST)
Message-ID: <748789ed-bd3b-493c-bed0-fcc97c4e872c@linaro.org>
Date: Wed, 2 Dec 2026 14:18:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] linux-user: retry ignored ELF load hints for PIE
 executables
To: Artemii Mashanov <ralerrdirsardx@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, laurent@vivier.eu, deller@gmx.de,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 alex.bennee@linaro.org
References: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
 <20261202135444.34994-1-ralerrdirsardx@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261202135444.34994-1-ralerrdirsardx@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x429.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 05:54, Artemii Mashanov wrote:
> On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,
> mmap() may place the main image near QEMU's host mappings, causing
> subsequent brk growth to fail.
> 
> Retry with lower page-aligned hints for main ET_DYN images without
> reserved guest address space. Add an AArch64 static PIE regression
> for heap growth, memory access and restoration of the original break.
> Allow individual TCG tests to select static PIE linking.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
> Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
> ---
>   linux-user/elfload.c          | 24 +++++++++++++++++-------
>   tests/tcg/aarch64/brk-pie.c   | 28 ++++++++++++++++++++++++++++
>   tests/tcg/aarch64/meson.build |  1 +
>   tests/tcg/meson.build         |  8 +++++---
>   4 files changed, 51 insertions(+), 10 deletions(-)
>   create mode 100644 tests/tcg/aarch64/brk-pie.c
> 
> diff --git a/linux-user/elfload.c b/linux-user/elfload.c
> index c188fa0..f45326a 100644
> --- a/linux-user/elfload.c
> +++ b/linux-user/elfload.c
> @@ -934,7 +934,7 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
>   {
>       g_autofree struct elf_phdr *phdr = NULL;
>       PGBRange range = { -1, 0 };
> -    abi_ulong load_addr, load_bias, error, align;
> +    abi_ulong load_addr, load_bias, error, align, mmap_hint;
>       size_t reserve_size, align_size;
>       int i, prot_exec;
>       Error *err = NULL;
> @@ -1073,12 +1073,22 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
>           align_size += align - 1;
>       }
>   
> -    load_addr = target_mmap(load_addr, align_size, PROT_NONE,
> -                            MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
> -                            (ehdr->e_type == ET_EXEC ? MAP_FIXED_NOREPLACE : 0),
> -                            -1, 0);
> -    if (load_addr == -1) {
> -        goto exit_mmap;
> +    mmap_hint = load_addr;
> +    for (;;) {
> +        load_addr = target_mmap(mmap_hint, align_size, PROT_NONE,
> +                                MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
> +                                (ehdr->e_type == ET_EXEC
> +                                 ? MAP_FIXED_NOREPLACE : 0),
> +                                -1, 0);
> +        if (load_addr == -1) {
> +            goto exit_mmap;
> +        }
> +        if (ehdr->e_type != ET_DYN || pinterp_name == NULL || reserved_va ||
> +            load_addr == mmap_hint || mmap_hint == 0) {
> +            break;
> +        }
> +        target_munmap(load_addr, align_size);
> +        mmap_hint = (mmap_hint / 2) & TARGET_PAGE_MASK;

This makes no sense.

There's no need for a loop.  You can choose the "correct" value straight 
away.

(1) ET_EXEC of course requires exactly load_addr.

(2) ET_DYN *could* be always 0, allowing the kernel to select the 
address, but...

(3) ET_DYN *should* be load_addr if we can allow that, to support 
prelink.  We can do so when:

(3a) reserved_va has already has split the address space
(3b) load_addr isn't "near" brk.

Therefore this becomes

     mmap_hint = load_addr;
     if (ehdr->e_type == ET_DYN
         && !reserved_va
         && !near_brk(load_addr) {
         mmap_hint = 0;
     }
     load_addr = target_mmap(load_addr, align_size, PROT_NONE,
                             MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
                             (ehdr->e_type == ET_EXEC ?
                              MAP_FIXED_NOREPLACE : 0),
                             -1, 0);

Writing the near_brk() predicate is an left as an exercise for the 
reader.  Note that we already have tests vs brk in 
common-user/probe-guest-base.c for very similar reasons, so there's room 
to rearrange and share code.


r~

