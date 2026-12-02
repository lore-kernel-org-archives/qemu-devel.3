Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A68606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LMTTAqHR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsre-0006xQ-Hf; Wed, 02 Dec 2026 17:31:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsrX-0006x4-Ho
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:31:43 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYsrU-0000rf-Iz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:31:42 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso8131191a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796250699; x=1796855499; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3yBoN1Jai+HdRdJKkpfCpB4TxV3wnUXiQiYx1o3+VlM=;
 b=LMTTAqHR/EP961rC8qfWKgLs7QH5cSyhyv3z5KbwwCUEPjzF3tJvBuK2SFeip6QhIo
 urr2UAqHh2uSVIuzJNMQXT4ZrFScgQbekjy/CoCgs/0lZquRL4bkw+llqT3tKyU5YfDG
 uxpkx09yuyVg156eq2R0TO48hc39eUh53KYm2FQo+eofi02Q+VJpEo1VOo0LCahUxeop
 3WZaJUhiJtoRebyfPGOuEizReJcS375X325vZ7JrpifJpSe0T2iokKxH6mrrFKSJlLkV
 a0jBemGZYeYr7A9gh340ehA4wWNqAINXlL8VUcQ3YKOLtoqWVZsviz2YBS81FiPUTUN+
 KcdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250699; x=1796855499;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3yBoN1Jai+HdRdJKkpfCpB4TxV3wnUXiQiYx1o3+VlM=;
 b=h7wkpgofjHzX8FJpQIYtYBW10INr5fEgPcL/iyZg7ZIlLO0g30Tt+azznx4Koj81dn
 lQHlVnhkntZTqT9NywS6pGL+h5DSISxTkBPoCY5zAZv/63JFGugQoY2NJsmlONoszxdc
 xaUFRWphvXvWyO3aFoRg5tmLtJdTIGJsBvY0p/5YNX//CePpIE/cZkVE22MLSLHAHPuK
 lQtZn/s0mKs/uCD7mZTkk5ySZrA/WtdbsgAnXhwLgznn4KBOGNA1oSOsfNT03hwKo0gv
 vspkoEgvd0gQCKYhTSKwMYQY9rwXOBT7pg0+KbXnGc3xRx3Z8NQVtUdAHzoafM7ePI5v
 NzUg==
X-Forwarded-Encrypted: i=1;
 AL+hErE2yb7n93wQvscV8NmumqVyMka5mbLpb0/tzWhtSwq8UTAnOaZLYB1nY65MwOPtKTukFBiVYZO2F/5v@nongnu.org
X-Gm-Message-State: APuU4Z+PB29Fg3NZPVeXDG96tA6Vf3fQj7IPOz+mah1qlFDmAdrZaOD5
 8AdoVoIJoY/RnOMDQ9Cm2G40q6yc6nfm85vhitPnTWdlnwCSOjKUsAGj+lGwzVG/Svg=
X-Gm-Gg: AZFdTZftQZOCYGwTX1/TQUCwloApGsLLeDrP8ypRNoLKeydBQbqC9TWt+g3tFgOIq30
 8Q03JBKmi2EHPxAEJofqdVfAFyr2Byt71vdNG9Qp3zwpin0o6xQaG7kl6qP/tyHNhlKo38nPqh0
 V7/EmJAZk9yYeqsAv2DpIb5jUsCbK/eywRdEpZuyMF6fgJZP3ziGNx267ZfCn3DXrR4LSJtdxHO
 4nxO9UAxV5PfARJvKbCM0acA5k8jAUlvldF0ygExqvDi7xq+wIfAhkxe0w8FuYkd9jmSB+l39/4
 3elFe/Xe5O8V1/p7r38zQHAjAzCKBbYBe77F4Y1fxS0VTmXfZMoDFv2Ys42OgDGhBlGyMFVVHP9
 Lx7o+fEVPuLXGN/e2+xMOBihN13Hbmn1FsqGeAelZ4kPB1KKItS7ZLuQkNFWVoIR+HGb4azExAK
 KB1wJocYma3hEJbuf+u1bHq0YeFpGCALVcJNycnvqWaCmpI1jZSQU1z6wz0eIIkaSELKfpViLR7
 4/+s7l+Y7ji6d5ckGIyZLam5Y/EoVk84E9UZIoQHvhC7TxzAOAkKtbX9vh0AYKpV1EonvG3VayC
 /Fu9T+WNI+ZZlxTuPaFLlxb922hsWiwgq8zTL20WnWRcWXBCb+KQVVmqrfEGUIlm++Tyxg==
X-Received: by 2002:a17:90b:39ab:b0:3b5:35eb:5e86 with SMTP id
 98e67ed59e1d1-3b535eb5f84mr20482756a91.59.1796250698913; 
 Wed, 02 Dec 2026 14:31:38 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7649efbsm1116587a91.3.2026.12.02.14.31.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:31:38 -0800 (PST)
Message-ID: <560d0f1d-c6f3-43c9-9b2f-7ff7b3e95083@linaro.org>
Date: Wed, 2 Dec 2026 14:31:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 0/4] Hppa fixes patches
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: "Kirill A . Korinsky" <kirill@korins.ky>, Helge Deller <deller@gmx.de>
References: <20261201232154.3178-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201232154.3178-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x532.google.com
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

On 12/1/26 15:21, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> The following changes since commit 9751c62358073580cbf330a4df22077a7c6a407c:
> 
>    Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/hppa-fixes-pull-request
> 
> for you to fetch changes up to bd107c56027e297358af8a12bf1709472f5a77a4:
> 
>    target/hppa: Fix tcg_gen_goto_tb assertion (2026-12-01 22:42:15 +0100)
> 
> ----------------------------------------------------------------
> target/hppa patches
> 
> Add the missing FREM asm instruction to fix OpenBSD, and
> one fix for goto_tb which prevented boot of some versions
> of HP-UX 10.20 on B160L (issue #4835).

Applied, thanks.

r~

