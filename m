Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCB5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=byaym7Db
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQha-00017I-KQ; Tue, 15 Dec 2026 06:28:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQhZ-00016c-4l
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:28:13 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQhX-0008DL-C0
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:28:12 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8e9fb9ca464so360074b3a.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 03:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797334089; x=1797938889; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dBYGQ9ZeYdUEzbvZqgpF1sEHLzuyz++IjUc5JLroE5Q=;
 b=byaym7DbXipjWF0JfSO4DEVaqA4eSwzfiZIeNhqpJeOHc746vWFAA7VFe6+vnl1ACr
 u3m8uJhXCbTh42HS55k+imVSk+U3ENKX+5aoCmHHMvvut3n+RJe2iIAdSMD6LbKkNGPL
 itF6xFbiP9sgdo9STCYtpgU8K+IT+NoTG+FW4bnLojms82/u9lMmcyXGQzXwZMaJOBbO
 beEPU/naxg0Do+hD6/Zl5/PLxfU3YapmNCtLC3T6rJTaJoD1N6J92iMAnVGfgD/0DeTI
 kr1vAuRnoCkoip33ACybLlQclJeiXKOw/MLE3lI49Cxh6S684sOYk3VtilHSt7YaM9er
 NSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334089; x=1797938889;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dBYGQ9ZeYdUEzbvZqgpF1sEHLzuyz++IjUc5JLroE5Q=;
 b=dvxcSENF2TvjGs9i+xcZELdi5C2PpqsQrvtYYXUkRHoWJWfdbetafTeH3hGf8JyE13
 rlfb/zy1Z4OP9bJ1pLwLE1rVQdCzSi5Rmd/CX3DlSWvLlxQrp8ZoE+ZRiXiEuOJ840gv
 hF41/pHw+l5v8JN4CZm2FvgNKGzNFELII1A7X+eT2ObPdyJHTi4KihxXK4T7W8+6v/Bt
 jA+nUkdMPv4aaAtFwjlSzIoRMZ+K4Ql70Qc+jqT8YYvDpJttKqbOp6X7B70fTpQmqDA5
 2jUXOW6ZzNINBTap6A4+bi3irikNdkuFG/qKrJzoWaWd62UcZYUq4CrZ4JeAJ6yB6CKZ
 BWzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJmOlFVMWvKcXGPehsIFgS+pBOPODGwO/A9tYfLW/Z5mMnViuVJ1x45BHMt6uP6nBvICWfD4j61EfP@nongnu.org
X-Gm-Message-State: AB4q+uFk3A8tDvdXDMwzvR53cKZRiBsRqjEGy+qEd6lTFt3Ef+B4Wg1d
 1l/yPF+iqG0xWPbc/1csTl2YDugb6nC2nAVnBaDLtFf72iW8lt7POaX8L3Qc4Al2UXc=
X-Gm-Gg: AZFdTZcOPkTtThFAAYdrfhe3R4rDAVOppgtwnCLmR+n83hvZkRnOEWT1RLVvBXrmTWm
 xUlBPAOvvKDW2aWN1PLqdt7QpaMYe1ztP77UMCwPcaR14n6/BepojeOgu0r3DcJY2qnJrTG1J7V
 ihB6I0qbeXhfH9srWBQTqHEiWej+g1Uuwd5KWOKtrrKhRjLU3vKVlsfQSFi/GPIyiXQht4osYrQ
 3jQOEgmsuvrE5v7BiBnxd5A0fW/1zkChUHKYt9VKhwHPfBK8tLKPshp0pzTYbTx4o1zzGYhbAfj
 /VrlISPIViWh4jiwrUKP+2/D12nsuTY607I4n/gMDarMkNssVNS9BmArXRDZGVFo51D9KBmcUsK
 fS6CkjeD43yBTw0elFK7Kat1+3w5MvNXbfJgprxBvLVHOtZhJ2Mufw6B6Qa77fnFvRLeCphxH6w
 TZ/sYHNHty1EJiX/g+DMKE04s9bCWmRdyAtYERQcrjnmq5fbQ2aCMsyoWgKu/qUlxT2YNpCu06V
 sGk/UC29KjG+4peTuf8Q7zlLIYLlaX5JDwee0orjy2CLrbBuffkHS5/0YvfK6uPdtJhR5HEIlj1
 rwqMYOG+sdeHrnZEW8X9BE9aPSLPOkBNezliYM2cVbMz74RjkXlTqjWe+V3zSZFE6LNTG0hE
X-Received: by 2002:a17:90b:2dc5:b0:3b4:a63:d581 with SMTP id
 98e67ed59e1d1-3b8e9d2c36dmr7262443a91.7.1797334089390; 
 Tue, 15 Dec 2026 03:28:09 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bc40ce49sm13800073a91.3.2026.12.15.03.28.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:28:09 -0800 (PST)
Message-ID: <5c391d7f-4fa2-453a-9ec1-041b5a9d23bf@linaro.org>
Date: Tue, 15 Dec 2026 22:28:02 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 8/9] tests/tcg/alpha: Add a test for underflow and
 flush to zero
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-8-01a5c85b22b9@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-8-01a5c85b22b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42d.google.com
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

On 12/15/26 15:36, Matt Turner wrote:
> Check that a result rounding up to the smallest normal is delivered
> without underflow, both with dynamic rounding toward plus infinity and
> when flushing is enabled; that an exact denormal result is flushed to
> +0 with underflow and inexact, whatever its sign; and that a VAX
> instruction does not leave a flushed flag that zeroes the next IEEE
> result.
> 
> Signed-off-by: Matt Turner<mattst88@gmail.com>
> ---
>   tests/tcg/alpha/meson.build      |   1 +
>   tests/tcg/alpha/test-underflow.c | 119 +++++++++++++++++++++++++++++++++++++++
>   2 files changed, 120 insertions(+)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

