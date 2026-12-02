Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F32606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WonzSear
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYtqg-00040v-Kv; Wed, 02 Dec 2026 18:34:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYtqS-0003wY-QK
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 18:34:44 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYtqR-0002WE-15
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 18:34:40 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8c6c06b3321so10854582b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 15:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796254476; x=1796859276; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HzJLDliIkV/01Iomi9UPrPwWIf4pVUZjWQl4BcFku9U=;
 b=WonzSearh1HsWgptVs5Ep/YNUPTlbm+gXt5cVSQfcV3pKfFA3tDJVC3bReFl2IXIvf
 6XZIfnJJWvMeD7IcYn4+oyz+4Og5QhxJt8SBJGFQvufOZKu6F2ye8INFSzlrtNmod9na
 OVZ8MY+ClNRoqp0Pi6thnx6uhtXq9WaTHrXAG5cfmDGcit3VwFDK3sFqLqfAFk5RrD/k
 MmnsS9I48zDKouZZ+Xfo0RgOy3vUSPyr0OT/0WYiuohcczEqO9T7BHN2Gp440DbzCm4z
 5Q0Qpwls73bFDTO7uB9IrMpcDPk2kKe4QAtqo2xPZpH/uJpuxNnFetSXlUEu04sS8Gwf
 OieA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796254476; x=1796859276;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HzJLDliIkV/01Iomi9UPrPwWIf4pVUZjWQl4BcFku9U=;
 b=A01Qc33eC/AygHuzQFMJyoJW8ZLqyAKXKl5/xVEgAokZHQ5GYBkz2b/24cInuoN3yk
 j4UFJ8vAyXPKcrNdNxNpJG4DwspvT4A5bHO6wJxFzowlQIQUApX//c9v4NHhb+uF/oeN
 2Z9IB7dwXuBzb6MYgek/lV9C3XRnvwKwts7H3eJ1KQRAujbXGYiB6vB6Au/IBXIXebMN
 HiAAGacv7Tka2DLFeujQxbMB/m856w95BcCyXJ/CNH1GuxzmtmAK34FQ5FlqwLA9/6us
 Kn1k5PF5b7o25TGRvVdD4/PhwI96KUQ/mCvoiO6s1VWydkpMsMPyIRicCEI19RbD9zt9
 kZUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHyfV1PgLnqd8aRYDVdZs3vie8D1sj10UIkR5cSuetL18BnA/Yy+WOHVNSwFeAqOFMoNzrzgpzjSdtN@nongnu.org
X-Gm-Message-State: APuU4Z9z0joAxLzbmba0FLVcAW3eWjYOXN3aBnbcYnc4SSFwx6QvW/1b
 cJ6koqpCQ0duUzqZ5TtQmqduWMlH2RkseAL4C1nO44JjvWnNNZkPncvJUaAzfkscqfI=
X-Gm-Gg: AZFdTZcUK3Pv2F5ODyyG/V/xkq0iqYSOSI8k4HLEch+EmXJAahMeBR6uCiXOgVFtat1
 /FU9YGqpjmdfftNegDf80qaelUZ1NMfXuNfF6EnN5p2ptvtC8HF/msw7v2PaCuQxTz4VCYQSdls
 ozfIPsd8aHxpktA7ru7Pk5clPQc1JW3+o6GRu5rs2jfXgOql6O6V/AeboE/hiXJ/qjAy8Y2Ld6Y
 IpcDQVmApGjAIrdppaYhgdaJH4QT4uEWt3hKwwdznK9kdnx+rZ7UZjf6stAJ4WJjRRKWnQMDyxu
 KuQj/ET9EUNDf88gXE01aTXjuNMYmSVAEKaR08ZVt3pC9BwD72M1cT95THPTLWY7rMkGuB5XJRl
 H5DHg6ooB/SANFxNwmBr98uqFuG4ZQMGD2b5T5T7rbMKDiIPw2fdlHTS76OcYOomIgp7NfnoNaV
 3E/70mDFfbuJt6aUHqa+3DcvGmPUoPOYg4s5/mmRbWrpLv4mLndoz/Pw2efIQyOklpt4ER79euM
 RPyYr9rLdtFMS9LZ0sBz9KCwE+mHN+ojS3ojt1Ac35TacgiNxgE85ktFLKIJU6k3R8pBFrayNoa
 amID5pR59lU5d2PesXzD6ieiUIQBBtPTEPI8EtsdxtHyu+r2vBS0egPlmynIO2dxvJo3XQ==
X-Received: by 2002:a05:6a00:8301:b0:8dc:b901:e282 with SMTP id
 d2e1a72fcca58-8dcb901e381mr350651b3a.7.1796254476366; 
 Wed, 02 Dec 2026 15:34:36 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87392d408sm22592154b3a.44.2026.12.02.15.34.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 15:34:35 -0800 (PST)
Message-ID: <46f6a51a-dca8-4196-8b7f-6d692c7e0d51@linaro.org>
Date: Wed, 2 Dec 2026 15:34:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] docs/devel/tcg-icount: Describe translator_io_start()
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261126211851.49019-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261126211851.49019-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 13:18, Philippe Mathieu-Daudé wrote:
> gen_io_start() no longer exists, and since commit 18a536f1f8d6
> ("accel/tcg: Always require can_do_io") I/O instructions end the
> TB regardless of icount. Document translator_io_start() instead.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   docs/devel/tcg-icount.rst | 16 +++++++---------
>   1 file changed, 7 insertions(+), 9 deletions(-)
> 
> diff --git a/docs/devel/tcg-icount.rst b/docs/devel/tcg-icount.rst
> index a1dcd79e0fdd..6541d98e170d 100644
> --- a/docs/devel/tcg-icount.rst
> +++ b/docs/devel/tcg-icount.rst
> @@ -73,16 +73,14 @@ system registers are the common examples here. These instructions have
>   to be handled by the individual translators which have the knowledge
>   of which operations are I/O operations.
>   
> -When the translator is handling an instruction of this kind:
> -
> -* it must call gen_io_start() if icount is enabled, at some
> -   point before the generation of the code which actually does
> -   the I/O, using a code fragment similar to:
> +When the translator is handling an instruction of this kind, it must
> +call translator_io_start() before generating the code which actually
> +does the I/O:
>   
>   .. code:: c
>   
> -    if (tb_cflags(s->base.tb) & CF_USE_ICOUNT) {
> -        gen_io_start();
> -    }
> +    translator_io_start(&s->base);
>   
> -* it must end the TB immediately after this instruction
> +This makes the instruction the last one of the TB, whether or not
> +icount is enabled, so that it executes with ``can_do_io`` set and,
> +with icount, reads an exact clock.

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

... and queued.

r~

