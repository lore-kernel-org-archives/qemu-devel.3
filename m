Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31ECE606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nY/leGMr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZZ0F-00038z-7y; Fri, 04 Dec 2026 14:31:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZ0B-00038b-5a
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 14:31:27 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZ08-0001TO-5Z
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 14:31:26 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cdb75699c7cso529523a12.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 11:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796412681; x=1797017481; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fs4Cx98egqRAHt690XuQb8joFdLTp/B1xe1Zy9BonYg=;
 b=nY/leGMrJygWkjKfMn/Se1FF+Wbda+FFp78GnmyZ0P04nWnzZpMo3sHJMis6EmLSZW
 zdfNFaKTvS4fQFZe86E6YYYaMLClzMe4VF1X+Hma0xQrWGdsfv6pgoxmBZNU+Dsf1pIn
 9ra8pe5aUzspRz81T0285prM+8G9aSCoinUmgp9347nTaXjj/o5JNY9HXFv+sc5If8/O
 vhldKGadYx9mKXOcCoebE4Zy3VhXhJPX9XJJjOXc3w/iGMJE5qZF7MXoElB9LyS8QH2n
 XMJyeiOHCBo8ojmnotg2cpmcPrXDdEOYQUpcZDDqGUXe3W9PZwSWV4f8Ie5tZgxLmYpn
 DUnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796412681; x=1797017481;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fs4Cx98egqRAHt690XuQb8joFdLTp/B1xe1Zy9BonYg=;
 b=w8T3c1IL27VLVrSM5Ml8jVRTSZ/yDMWXTbXqXrbxmV4DWX3aoccI7fJ7ztfCp06Q7t
 BYUavNpQYdY6IqN/XNV/AiuHSbW4eeNkjtPYAfKYe1gVdYNIdwgsKRxVVPIaovxP0ABq
 zXoO2wBcrr4YN47VUwBXuvQ5wkngnOLTho99rK4ih4ZFchLGANRDwSlVDgwZuJ/mNgtw
 1HdzmabCsow2wkR5ycK57gburxyb0bcoz42fuLXZV30Jcm8+xSgnotPqga8zkZwhiz+5
 Zc9gfw6fgBjnwXogWDNr06X40XnwYIZ7vjprmkBxK+C0glA2Kv8Te6VLlZEdpzJRlI+/
 Wqlw==
X-Forwarded-Encrypted: i=1;
 AL+hErFD+ryHXhynTlDJXXs1UAO6vouNiQFCuTEfkVBIbwDYDtDy3k6DvVSvcIxYBAZuk8pdTUCp/SJb8IEM@nongnu.org
X-Gm-Message-State: APuU4Z/VtozkKeAhwPlIHVbKTNe24TPT+80A8TfyiPE5fgtjYJz/ByUy
 RP9uIhiQ7sy+EUMtQrBeBUS9hs/Bg/VgQasJOX1jmXH2uqXJmc5tJr+l3KIik10b77M=
X-Gm-Gg: AZFdTZeXGo2v9OJjjyKLFbpJhKfFCZ+kjPn1Pl1DPgRJknic3EZ2KFhHlYYGUnZYjVU
 o0dVhWIjKP7tK8sZbXnGc8UVA5LnX1AZ+Qf3EsPR8PCzsZqJG5ImZI0y96EF5f/UasfExEOsItw
 S98YR6Uh6ZvSrdjeCuUhHOXk5csbhZLrzd7FQNXTtYYraJcLbZ2GPKdU89/Vv1bU52wfcSebiX7
 SkyA67rxzbkoM0DcoidqQsrRSEopLpO//xByme34hZNjKf+CnXkIEa2kw1oEs4cCXa4sC/oRN0C
 EMVGclGF/+be9iLgZQos9Dw6n/Awe/twIDrAQSAAFAi15jT3CP1N0igs9SZYsUO7y7WE1N6Zjhr
 M4dQCuCezW4AxtR1nfCQgv1p776a/18iz5jEVZUzi0b2yaREUUYmFRSLr7+9eV5YtEbm5YW6VA0
 +O/W3VfCzI0BakF5iso1VFGHxjvd1CzkQ0A8jJRL7Dyyollj74a2S1DU0ovV05Ni4L4m2RQwCR3
 xSYCqZ7rLeFq/pYwLaYJTmwaDLk1fjMRf/mVLMVtekno3EO0/d7g4HDW85yBt3lTsq2YfG44SIa
 tMpCFPWMTZQ+ph0PEKBKpyDbiwujNwO5VGJ1nAjm2Q1jNPmP92kiZuBNQ2MqgWDxX7N6B6s=
X-Received: by 2002:a05:6a21:485:b0:3e0:c102:33d8 with SMTP id
 adf61e73a8af0-41562621e4dmr3270827637.56.1796412681002; 
 Fri, 04 Dec 2026 11:31:21 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237dfbafsm1887180a12.24.2026.12.04.11.31.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 11:31:20 -0800 (PST)
Message-ID: <085385e8-8509-499d-85d6-905c23954601@linaro.org>
Date: Fri, 4 Dec 2026 11:31:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] New AI policy, and associated revamping of AGENTS.md
To: Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org
References: <20261204075824.1776941-1-pbonzini@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261204075824.1776941-1-pbonzini@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x535.google.com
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 23:58, Paolo Bonzini wrote:
> The following changes since commit fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e:
> 
>    Merge tag 'pbouvier/pr/build_windows_arm64-20261201' ofhttps://gitlab.com/p-b-o/qemu into staging (2026-12-02 14:36:12 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/bonzini/qemu.git tags/for-upstream
> 
> for you to fetch changes up to e934c5d9ac7b9df419d577e6114b96c14577a645:
> 
>    AGENTS.md: make the human part of the design process (2026-12-04 08:56:26 +0100)
> 
> ----------------------------------------------------------------
> New AI policy.

Applied, thanks.

r~

