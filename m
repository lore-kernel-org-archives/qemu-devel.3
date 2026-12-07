Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BBC606E490
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oCzcj6sM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabJB-0000Ta-Qd; Mon, 07 Dec 2026 11:11:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabJA-0000Sx-7B
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:11:20 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xabJ7-0005Np-96
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:11:19 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b4ea3c5afaso23551017b3.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:11:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796659876; cv=none;
 d=google.com; s=arc-20260327;
 b=Qdll+kCeu6qFelmvHJPfZmtslkW+AVrf1quigWCaewOrDVKJ7EaMm+PGPRXsBLudph
 d97wcS68LlnfNNxNz2bGjWOvEt9x/GPgTzRCrWN6IMCtMiPyiRFNBYqdVljlJTu79gd5
 xYQAkmWN6d2csHRSyRw9sKedaiy+lXOsMfO9qEfsj+jCZqhVDideKCmQ+AI/D7LfHeTy
 x4wL9ZP2MifyTWo2tgvYOwokb8kOWEuCazzFtwJOWPUsAnmXr6rHKO2Fo781vfrXcPm5
 Xsw6ByCKKZrqxy0+Y6e7N72kJmMIAFcPnzxQEV4fX2V12Z1XopKJ6qnDSjG1UfzU7TCC
 +Nag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=S3XJlm9fuxQ4pJv12u9dVYzAjIiJvf/LR4FZLMq1SGw=;
 fh=OiRziWIJHeKy65XAWnCY/nFFZjC3jC51mT/U7prh0tI=;
 b=eTO07rA2pBSb5dIvTLcMan8Z9AxnqitkKBzrJ4GvGV0/0rdOdi8t2FjoEEnrZHfaG4
 zIe30ihudPMxO/Nr6TWe9xHxXc30+hDJTHJ+YCoZmXQmR4sNXefMQpRhyYxoGwqyKIco
 47JmcUXp44nRG2MN1Y59YUHfNxkEjL+D/N+NpF56H4WMMumf1RAm69F3t3qHxQli9/1F
 EBCJoK0eKg/kZy8LN6IEcPtWYUWOL9Hj3ctxSatA8ohev/woxRHJTTtFWDLhPnnMOpQx
 Of3KWe3+yLpEYjTIHifjP8cBLNiTXiuJTwG3XRuSnHvsH4+ArAFtrYrluK7E9IpWRMCq
 h4vQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796659876; x=1797264676; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=S3XJlm9fuxQ4pJv12u9dVYzAjIiJvf/LR4FZLMq1SGw=;
 b=oCzcj6sMfpD6oLLWpQOaY1Bce7KZa1x9qeVxQWTi8As6N5tiDaBeyo/ue+afYl7Hok
 4VFsHuJWL0n7Qi0fUp1+Xo7LBogfdSVRBWGdYDP0YxARTDF3SDsec+lDbDGQ+vCWsSnw
 q3mxwFgumzfREEmw+HxaQJD9bil+H2ck+L5YUpfXNemKuTosw5UzoEVJmz5ojw5pCI6C
 tO79bTSHytlgdIpOiNdAH6WmvrickQIAZ8jh/Wb29lt9DBQZ/tswaQbO/sT7y+OZEDMi
 8z9WKKatBTs+UGdEeQHb1iRlxbORWRB+Ta5g0WvgYNqex97yLQonQZo7CeMwR2YhcCxt
 5GUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659876; x=1797264676;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=S3XJlm9fuxQ4pJv12u9dVYzAjIiJvf/LR4FZLMq1SGw=;
 b=eVYtyY+M2xtKim8SsyZdxrSf9Az53tSZWB4umUrvPphQuXSnRG/+8gb8DDFeXRUhdf
 PkQGFEjY80FriLX2YMcFOdO1A3VC5IDYoF2Ob3hSkLK3F3HZBZI4vkMk77h7P7OxjISM
 y7WRmLVYUyhrMYXYCImSA0J/hJjm20Hd1Ik8N43nR7IEjx4R9h7x67Nta28LUgvHQKQX
 PAVMkNcWaW8hJpf0oU19NhOLw4GCfot+xxhnNk3D1LHHaHqbPCLxduLmXCZsJTyui5Zj
 0GTpdPU0qm7geiWtNMbhemfh12D35lz7oNCHNsQs55CSxtTdCF9pMvHcvZEXdAZBY0/a
 7K9w==
X-Forwarded-Encrypted: i=1;
 AL+hErEoBE5dv3dySrIm9D6PYe3nqJ6GSPvWoG2voct3NAQ2YxaEJ/uPYRX8SVthyBS/rYBDUYQe22+wrYwQ@nongnu.org
X-Gm-Message-State: AB4q+uHkYdYpbnePZm+C+7JV9Ryx+qdI/EPA+Rz+oIj3H/sUsc3dAJ0g
 ktjF9jfdhbfZa87Ou5dfqAlw3jynFMtrP0qnVoN82QeShMUnj0MB1tt2ukPVvY47GbmvMtixuf8
 UXO48Z13/dUg32W3amR8xmKmNTZatYNx4Ymz4W/EhAQ==
X-Gm-Gg: AZFdTZf/dLByrkhEZht+Mqt96x2xkefdFx2ZDKPnq0y6S/8EI2lf/dBQDhcpQmZ6LKl
 3YIJM8celJPPnGLrvLPze1+eSNT/hO9uWG6EhAIs1cBnaywUHtcr/mx3DkmH1KfL+aOCg4bqdWh
 sbT8alX68V+wlo+PPaBczaM1KrrJRWpfZaY5H525yuAXEHU7CQUrkQNlm9OvDNVGG7X2dLrbZh/
 cGIDn4OfQ1sge944ErRtS5IQ7Ibuhqe4nt0c3J8rd8igJNH9DcMa4PxckdsVWspLm1xvPQ7ncjW
 bcRO1vgQK2s/EY9oPFvOsPLTgbtyX/yg+3s59pzPuW3cajkAodyLI1I3r5Nd5Sa7rQ63J4Y/PbT
 MSaaJ7UUg0FMcFn/kXOW2HVMD5rt9vXnKX//08Vk4UB/iaWoHxuhdCbjuslhj7/zpv9QKY6hyyi
 ko8Hf8b5uBTh1A1JaCIV/v
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id
 00721157ae682-8b660d5dc2fmr42552307b3.52.1796659875737; Mon, 07 Dec 2026
 08:11:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115074607.456045-1-tangtao1634@phytium.com.cn>
In-Reply-To: <20261115074607.456045-1-tangtao1634@phytium.com.cn>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 16:11:04 +0000
X-Gm-Features: Aa3M54r4bPDVBbxFNcFp7G4KX_yDP7COG0Y0bEs4BYxlc0i_629q2-KMp79vBUg
Message-ID: <CAFEAcA_v-1iv5kydPToPf=T_LSGfWSa+Bpfb3qPPNiUQFeTL=w@mail.gmail.com>
Subject: Re: [PATCH v6 0/5] tests/qtest: Add memory-access attributes
 (secure/space)
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Chen Baozi <chenbaozi@phytium.com.cn>, Chao Liu <chao.liu@processmission.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112c.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 15 Nov 2026 at 07:46, Tao Tang <tangtao1634@phytium.com.cn> wrote:
>
> This is v6 of the qtest memory-access attributes series. Many thanks to whom
> reviewed previous versions and provided feedback.
>
>
> Changes since v5
> ----------------
>
> - Move the raw command response helper before the attrs helpers patch.
> - Move the generic response assertions and typed failure helpers from the test
>   patch into the libqtest attrs helpers patch.
> - Check for TCG availability before running either attrs test program,
>   and return early when TCG is unavailable.
>
> This series is also available in a branch below:
> https://gitlab.com/TaoTang/qemu/-/tree/series/qtest-secure-v6
>
> The CI passed with warnings from two jobs, which also occured in upstream CI.
> https://gitlab.com/TaoTang/qemu/-/pipelines/3065518609
>

Applied patches 1-4 to target-arm.next for 12.0; thanks.

-- PMM

