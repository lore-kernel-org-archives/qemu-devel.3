Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D37606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Veye+H6g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc9sR-0006Dq-Fw; Fri, 11 Dec 2026 18:18:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9sM-0006DA-H6
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:18:06 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9sK-0002fB-3t
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:18:05 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-ce170fb9dd4so1083077a12.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797031082; x=1797635882; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mWRpd00up8KOzdF1ZV7T+GBELcZRa2WzX+f+ngxAHAo=;
 b=Veye+H6gUEDitbSnQrf/w2E4PmjabFsbyZkkIx7UfRUYv/MVTeWldlE8Xp09kI81rB
 Xn2DdFqgf0WU4AQUwwdL4GjNAApu/h73OEEPGUgIXbNtq9vBudLgz0pgm7VMor+8kFH+
 YEhI7QQ2WIVAviKsVSKSqxV9pgSHmHQaZ7c2Xl9Y/o0wLerfWIC1yNP7lIG87pDI4Q1i
 czMe3Ux0QX1YvW7zXff5ROrV948CzG/iLqsh+zNE7FWodj6vpZn/8wfjHIAXF0d6TT1v
 dPNRIaJXX0hQlV0eEN7rG65SosE5gRjzQCb/fKh/yf3HnUCmKKpwg+3gh1USc5FU837H
 zTrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797031082; x=1797635882;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mWRpd00up8KOzdF1ZV7T+GBELcZRa2WzX+f+ngxAHAo=;
 b=ljx0qH9NtKgkTT5XPdr2m6+aGf0S8KTCoHrS6wZ69PeLtB+cvqT1Fr969CLWKoOFNo
 bljYO2PG2gt/vlYd3156SJ5yh339Y+Zzhcxleg1En4rUU6u88YQViX51Q9DvzlZF92M0
 GlGRYWFRc5eIwZ3AY8hRj4et44VD5Dea4LmZ20I3UOhupHmMBfBpGDSxheiM5/vPftQG
 DYplD/dBEr+BSO02U9riG7rvpTZ3PJkaWnPV6+JpA04WjtoXRNWctYIpegkPFVnqqC4q
 MKoooNKZTkGX/LGYcgiQ76voTAoe43aK0t/qj5HVqvQirvEjtscjIswcLK5Vx6KquAzZ
 OOjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEOjKbkrwylyej4+8Eq4+M5S+RfUuAmDEe4NgCa5hyiefYlbZac7/KamGcyIjrgcBwrYLAEannUs1t3@nongnu.org
X-Gm-Message-State: APuU4Z+asFYflsviyl8g9XHe58jJOLq2du9yJPbE8VMt5LVK1WScvgEi
 pgrIjxQG9VS1EPVr/NNrayLpnx0C5bpBoqK/ramtZysJ4SnIbZ5tcWw/i9wWMuFR5LQ=
X-Gm-Gg: AZFdTZdxOzwRMJa4CSTOmgQS0ztF7TBb1z/BjeezwHN1lnXNqsLdq9MnoJVZ1hYofGz
 zcbcU1mEkoV23Mtc8Tabs8j9LmaHnDLYcZsW5l72bPNtm1pKPJwXD1DTpq7HUaVoNgXe2IWYkLO
 99h92a5emI/XUzp/zobpaFFZOEoJVRowmeiE0rQmIKPBvI03o20/FRfxrtYmSZuWuY54S3hjdfU
 vgktnnWRC+lJ4tQofAg5e0KZ32N/8GRRXf0z81ASbBR6xf3XblJAm5MRLoh1o2wxtxKskxdcIFc
 hypf/+1ok5c4t9OVjL+tSqeOUxOUR4/Jf6FI0yBORTr4wPwnt161NbXndN7H8QLvoXmcE9vzBdy
 EkeApLmZvyMPQ6W0PJaZxQIAf5rWF0CTu7YEc+P0TFi1AL1XDxC8p1o8b3l4kRDg0KYidx0+RGe
 5t6/S8pn4N6RS0ll5jKMVrmuM/h26/LaPi9wfdpeJLZ67JA3jc6boqw2xX1V3/Q48RR3gFYtsMk
 hIi87sCyRIKp4G+aPIMgwk4a5ixDqYmYYHXmUV6hzDsi1wEXFzleIdgB67nAIZFM+/2OjeUk6be
 Y1dG32cWITcyKgl6HAO6JAgtNNdWKyUxbxqavYKLAbgNVKSXs7N7P1p9uWJkvqP5hpEmBr6+kKz
 QDXkiSxh9
X-Received: by 2002:a05:6a21:8210:b0:3f9:6c3:4c12 with SMTP id
 adf61e73a8af0-41f3147b87bmr4934479637.15.1797031082043; 
 Fri, 11 Dec 2026 15:18:02 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce195c8b55esm2351134a12.22.2026.12.11.15.17.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 15:18:01 -0800 (PST)
Message-ID: <6d2bc255-141a-48d0-8922-769d66f90d3a@linaro.org>
Date: Sat, 12 Dec 2026 10:17:55 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] target/riscv: return leaf size from
 get_physical_address()
To: Trevor Gamblin <tgamblin@baylibre.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Wang Yechao <wang.yechao255@zte.com.cn>
References: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
 <20261211-riscv_tlb_page_flush-v3-1-1b9a6475d9ad@baylibre.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211-riscv_tlb_page_flush-v3-1-1b9a6475d9ad@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x534.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 06:05, Trevor Gamblin wrote:
> The RISC-V TLB fill always passes a page size of TARGET_PAGE_SIZE or
> smaller to tlb_set_page(), even for superpages and Svnapot pages. This
> means that large pages aren't properly tracked by cputlb. If sfence.vma
> with rs1 flushed a single page, stale entries would remain because
> cputlb doesn't know the real leaf size. Do the following to fix this:

Please convert riscv_cpu_tlb_fill to riscv_cpu_tlb_fill_align, which 
fills in a CPUTLBEntryFull, which contains the lg_page_size.

You can then pass down the CPUTLBEntryFull pointer to subroutines, 
rather than multiple pieces (&physical, &prot, &lg_page_size, etc).


r~

