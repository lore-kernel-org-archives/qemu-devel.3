Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B438606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 01:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ifm59AA5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf69M-0008VF-3U; Sat, 19 Dec 2026 20:55:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xf69L-0008Uz-2s
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 20:55:47 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <munkhuu0825@gmail.com>)
 id 1xf69J-00025g-8x
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 20:55:46 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b9ad194012so396514a91.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 17:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797731743; x=1798336543; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xcvJqT5Ccb3gS7ODeH15zogB9hTUbaOTiR5dw0qS68c=;
 b=Ifm59AA5piCD7A4ssNeKrtoWZPDasZD92KxyJ7gtZlCZtaGiDZBsPHuWiSh4MIgSeb
 1eRDuErnAyQiBlZTfRopdiEj5xinrRlwJQ8z/kBwVJhbfZDimv1B2frOjwIIxMYmqQfR
 WZjuPCKZ8vZY3KZLqdA9WOQ9TZ9gTh7uyhOFg700QPWULa8LMddh3qgmdIxQC4jpryP+
 QL8MfD6wkteZ5IJhLjI5iH8IFtufsMSvLWqcgER2E+J/lDR1O1g5DrBxiOWhumjIqRWB
 Hy0aaMAsbZpkRqNolXO4Qi53g3Qme/PNwwShG1/LSBtPNuAP7NTjVijeupNIAgnLK7ZC
 TReQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797731743; x=1798336543;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xcvJqT5Ccb3gS7ODeH15zogB9hTUbaOTiR5dw0qS68c=;
 b=mL2urpIEqCP+x7aY4bQ3BJrjutOZOOy5VTqOKoqLI/aR03DoF5FDUxsJVUKDvT1jen
 7hhER8EyaPD6ixWsITYQ+CftyB16Qw36ffNQjhcw0dtg5HjECfpVzsqJ6ViAdRUHR/B5
 ROqi/YdwzMg0UpI18+PLG0prxc91CqK36f43E72ogDBOz9bq7FiCXbOxXiWEP6fZpcTt
 OI0YgrlmJ/9413pq3CK6Ad9/AXGWXK83Rk7Cswz5+m8aAaRE+uZWRz3krN5x0qDg1txi
 CyVDF3hhivk7d3IxnQHczHmpBkj5lIyErB3T4OUQJLy26Rq2v7QiYdX6xOSor4fG9zOX
 fmow==
X-Gm-Message-State: AB4q+uEHrx16676/7EW9AVZfOsH5LT7zf3ZrjxzDSvWfWDSYT2Om9XJt
 0rrlK9mbDAtNfkWbdHVjFB1SY2RAbp+2i6UymIF42HF3wRF4ONQotfWw
X-Gm-Gg: AZFdTZeNuqyNMrUVmQCQsifqraVDktK8hOWNlVadJw5o800JWbmvuez9AplJmHsZoGo
 MnoMZByyb+Xsct6GIPaWtmzDfgKpbq5OyX60VR4jMA5Da8cpRcNhdt74s+bk8fbpLJzuUXU+aDe
 tYcS8/sdGEntz1URQKf9viLh0VShZHp+VFMN9rKOIN3o1KlqI8F18SwFQgApG1Cw4xELWmF6zIM
 4MGFZM8yvx2CJXIB96eoGKeT1IFKTj8jXolV+4j+zXKLcHWoEGla7PG7G4+zo8/uzmh88nRM5AJ
 TWxYI2qTeNpBgE4DeV15Q5a2/EItYkh/0K58hSEvhO94JNAqgH63XiYZvrScGcTD0VKnvTEQhOS
 Bge+b/RMwC7lgDne0bVaRnWX+JbmKr7LnB/BVE3WfP8raQNTOznLFgPOej5xVKYlTQqtRJG/nyA
 y3w0OBolbR5Nage6VKBiV+PsnlF1kcoNqkhjzZASw9O3R/n0UBHCUuKXNUnfff1I1PQPO1geL89
 leIJ9ouuI+fphRMRO3odhWBhbruVhyd2/UlP0DjLLhMv13kxEv8FcM60dOUn3EoBpoFsDoI2sUZ
 +siBHl4dkaqfYxz8beBbWZZwYC8VgvyoiqBFYSEhYlUBLr3JroZzJ599hBC2mflgJgyOjzNK9pK
 VfMDp+N0eEuAALFKA
X-Received: by 2002:a17:90b:1652:b0:3b9:60b7:c27d with SMTP id
 98e67ed59e1d1-3b9b3ad409fmr2149585a91.31.1797731743193; 
 Sat, 19 Dec 2026 17:55:43 -0800 (PST)
Received: from [192.168.1.12] ([162.4.129.192])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9893a2793sm6486182a91.1.2026.12.19.17.55.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 17:55:42 -0800 (PST)
Message-ID: <29f9cc7c-71f6-4777-8e41-ac811c3302ee@gmail.com>
Date: Sun, 20 Dec 2026 09:55:36 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
Subject: Re: [PATCH] hw/riscv/cv1800b: Fix timebase frequency to match device
 tree
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, qemu-stable@nongnu.org,
 palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261216100855.34564-1-munkhuu0825@gmail.com>
 <ayVv7b5C9rpFCKkx@google.com>
Content-Language: en-US
In-Reply-To: <ayVv7b5C9rpFCKkx@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=munkhuu0825@gmail.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kuan-Wei,

On 2026.12.19 01:39, Kuan-Wei Chiu wrote:
> Hi Munkhbaatar,
> 
> On Wed, Dec 16, 2026 at 06:08:55PM +0800, Munkhbaatar Enkhbaatar wrote:
>> While looking into the implementation of Milk-V Duo I found that its
> 
> Thanks for the patch.
> The code change itself looks good.
> 
> Just nitpicking, "While looking into the implementation of Milk-V Duo"
> feels a bit redundant, since we can tell from the subject prefix or
> diffstat that it modifies milk-d duo code.
> 
>> timebase frequency 10MHz does not match the Linux timebase frequency
>> 25MHz.
>>
>> https://github.com/torvalds/linux/blob/master/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi
> 
> Also just nitpicking, the file name or path in upstream Linux might
> change in the future, so I would prefer pointing to a specific version,
> such as:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/arch/riscv/boot/dts/sophgo/cv180x-cpus.dtsi?h=v7.3
> 
> and marking it with a Link: tag.
> 
>>
>> Fixes: ec48d0112915 ("hw/riscv: Add Sophgo CV1800B SoC support")
>> Signed-off-by: Munkhbaatar Enkhbaatar <munkhuu0825@gmail.com>
> 
> With the above changes:
> 
> Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>
> 
> Regards,
> Kuan-Wei
> 
I agree with both points. I'll send a v2 with the suggested changes.

Thanks for the review and feedback!

Best regards,
Munkhbaatar

