Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ACF606A6BB
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K9T44zGW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYpIL-00033T-7C; Wed, 02 Dec 2026 13:43:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYpIJ-00032r-KJ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:43:07 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYpII-00008n-3u
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:43:07 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso8999671a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796236984; x=1796841784; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NpJQxdS9UGsdPf60jyaP3j//GN8CNVPTPrY7uZpX5Ww=;
 b=K9T44zGW+pFCUxt1B9IICPoX9MGlYWHR2aBPsRn77RSZlBxewOEi0w3kn+zu/vEJri
 ooJnWQrAjhHzJUZHSPTnYYLdyXg8ymzgZ7FsQv4Fo+59V/b4ObDqqa+JEv/AOKQmBekp
 JNfCLNaKC43VlnphpZ/x6jUs18rbQjYhgSCU070ofvL1JbTlQZWK5btbCM95DvpTcbsb
 dSat7qN9Dm+L/hDRVua0sxIP6rdF1sYtQrU9hmGC7PWElAJfjSNB3fOQkuw12OmZBWC/
 AhDYPxFlxMfLJycdVmZ1ToUrw4Qqkvk+NilzTNmF6MaiNiEDy9C5xx/RD3umpqjrSM+i
 SHVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796236984; x=1796841784;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NpJQxdS9UGsdPf60jyaP3j//GN8CNVPTPrY7uZpX5Ww=;
 b=QywlRrZHCyrtoAWSvx4FmP+oPrigMNbaIERQceCS/XwrUDaIS4ix6J1P/DuL+UIDny
 u5UNQxdNvFcvkmv0c7/+QN+i8G3bkTuUTd/W0FMSb4BmlkIw2+GMOD571UpzjKrLKEOK
 OYb3xtmR0ITWv/iNMpPKVGDXdXnkU1xjJJA7OrKkBVSs3N/8+fuSshAchhSAvUYj5vzc
 CbBobQb6w7wiwO6E/ernvTcVBFWvy3Xr0ngwBX3seXzMJFq+UHGHFStZLgI+6MJpoA4n
 Sqhd6cYZ/PCWHLV/oT2ykhv7yC21qBQQ0mG/dSfTzHFiARw996rgckXwbO1MJFPKThhj
 zRNw==
X-Forwarded-Encrypted: i=1;
 AL+hErEv5OK3iCZ+y3Ubh1hL9D0/9JL8GEwwtq3gIHsqe9ZUlzXVCxvcScTb2U6nQiO3JtJP/iTmGpT9+Q1T@nongnu.org
X-Gm-Message-State: APuU4Z/xErF1APO7ED1cWyo9lRY6G14mxN0AlAY0KwdZdHzIBsvz0vsQ
 tznn7c2nhwhjYoahnDyx9uaW5oMJmLunSVIUTNLoVv7ej20pMAsR4DZl6s/BIzrTvZM=
X-Gm-Gg: AZFdTZcWu61AHQ0pUKUfB5lr+ylRtpW5w7HW9RUOjPFuD/ySeoczSrnrLt3MLKHC3cy
 agql+TjFQX/AwFpaAgq2/gOgm43iVPKw7HqA/uMnclAgAK3sADalJg6voIGBZRAgYqT/cT7ur9R
 isDzEbh8Hb/rrAG9hnmyua7E9bBObpPiwGlTB7nNic6yMH70OG1+lS3U7Fdc5CfcerK49kf0xGt
 gJbhRlQlRqWB0uVTiHZnN+o6L3B48uNU2NFCGmkSGawroQoAGZryY1U34SeguZzZY8ZGerOFrQs
 HEf2uQMIoZ0REzJsmX5ZjVcE/vvRuZme2Du+yEY53Xq++YrTamjUZBZHoTFbzvqFx6qWOvfvAm6
 Zc/AAQgq2eBy4QcQNbV0OR5JKSe6LReHI72iwPtiJsPdr3BKJ6qPLcfc6bAZLJ/2ltgdELFKcj7
 qIoQuc19KU/Ut+9y//Oma2uoIuJ6oNS3cHXxZ1tdt+nCMzBSH8FWpeC6cdGDGx9fUhiQEkQJH+s
 5l7mfdv7MS8st83VT5/E4wOSeliQ+J5PM7sORXwsuQYo/OvArVTkGkVH2nXi0hKrdy9lJz6oasW
 nG2FcRW6iaodm+baeQ0Wdj2FKSxaoUzzeG+BTOpmbHpDYYYf+5nZmvuSaok792wRilgJWQ==
X-Received: by 2002:a17:90b:39a7:b0:3b3:9ce9:f747 with SMTP id
 98e67ed59e1d1-3b41c9b2d4fmr41738409a91.19.1796236984283; 
 Wed, 02 Dec 2026 10:43:04 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c78561fesm394563a91.8.2026.12.02.10.43.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 10:43:03 -0800 (PST)
Message-ID: <1baa3074-15b3-4d29-b12e-3affd81e7c4f@linaro.org>
Date: Wed, 2 Dec 2026 10:43:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Implement FEAT_HAFT
From: Richard Henderson <richard.henderson@linaro.org>
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
References: <20261202-feat_haft-v1-1-eda8a1a90816@linaro.org>
 <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
Content-Language: en-US
In-Reply-To: <02a6f11c-0913-4bca-ae44-39a9ff6e6395@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x531.google.com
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:26, Richard Henderson wrote:
> +    haft &= ha;
> 
> Or move ha above the whole block.
... or mirror hd and perform the && during assignment into the struct:

     .ha = ha,
     .hd = ha && hd,
+   .haft = ha && haft,


r~

