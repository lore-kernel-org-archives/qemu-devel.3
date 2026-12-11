Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C20606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmxCWP4i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbrGF-0001jV-BZ; Thu, 10 Dec 2026 22:25:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbrGB-0001h6-TG
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 22:25:28 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbrGA-00033Z-3W
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 22:25:27 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-ce14f644f55so235675a12.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 19:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796959524; x=1797564324; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SSqxXIlCQ7f6BYStL+d6/jws/5o6wdUCHkRRztu5isE=;
 b=pmxCWP4iu7hE0urQKMXqalI8z+VGAF//PWgcieyTshd7ps2lm9oN+bl/fMV447b7rf
 K7tS1xyc+TlNJ4kla5L82uA6SLBT3eYlcNP4XfOgk1A+NTFf6UWmNOUXv/nbp9SurSpd
 hd6Yjkd1ciKNR9IvezGHlkVl9hOLsR94ejGle3xPiYestU/4FyHJRNzDehxIbH7PDGuP
 r4nS7i7jDeQiuatwiUzSByUW1iFWNRwf5pfLCl1ekddy6Y15jenlfEPExzTHxhNMMhJP
 OrBnjnw3p+ZkOj0yo+JdSHRFanQxEsyOR/wfuPkIGtZAEcnZyMHBFaYfReyqt1kPpGDV
 xXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796959524; x=1797564324;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SSqxXIlCQ7f6BYStL+d6/jws/5o6wdUCHkRRztu5isE=;
 b=O5RTeb5bVxxsKS1f7gbmh0k3oDeFClLU976BkdH1W629K1W7UkcZLdj6PECyKi8qTx
 dSKtEGUshuHuXnjwrTfjqxKgS5Gp41BgCtqGTO+2u7eP1MShBwK+lfJzUQFeC3w072as
 3CnEIuyMLJFGsjx21IE3IAwynYTspetVvTb4lfjWJIM69rfYaNVwRWw0FKCp+bn9BFNo
 heTx2gKJ3mw+m/t2fNNKGAWKA85/48KgMkzVABAIR85By74eHBzc7uFRpHADhPBB0cQM
 Fsbm287fQM8PKpZMF9qUqAYbNq5wvSplG3e5qK5jh9dDuIcXx6svXaySOxAs3GYWaBAU
 +TRg==
X-Forwarded-Encrypted: i=1;
 AL+hErHrR/gj++0ECHBlLQlo9afRFul8SNXPkZkMm6zKUBNk6ZnfoyvTaWsiGii4gp9oNUrzhtbbxTaTdBua@nongnu.org
X-Gm-Message-State: AB4q+uEylN82g0EfXFZlDD52X59U/8Yri901b39HraSMgvuw6IT4jRRS
 cFYHNloy87l6UaQPdkPw2YnobhdfE/82TRfqlAx3AGOGHOiIQc4+oa92
X-Gm-Gg: AZFdTZeYtnzv5eZ/Escud57g7zZ29+dM+klSP9tZgmOziFDio7TouYXXhnYAUeS/Je6
 IRXUmWARWOcJXKRv8pArD84lYSqicjEFaRkS534A+XfwMXbCiXczaVUfWb32RjjT8i4aiGA6Emg
 XQkhkW6mR1r6Ti/LR9IvzslZ/sAlu2MZ2jEmbR8EXfq+zzU6T0s98/n8ueNEj3/xM4N2rpiEneg
 wTtbNxALcWf9Ad6scQsFn2dXKp0oz6LeWWlrLtZGp2P99n11leEqUY+BSLEHSVUZRtDUbobVnr1
 BLFcULuhG00m540ZPMx7P50TB5wlcy9hCI7d3kRaGUz4MyV0GSrNxb5Ep2Yzh9w5s6MXLagqYbT
 dk2dytyzCOHC7O8XAL9v2DWBO1MYdPSo1RiHZBqyEu6XQL6D9qnCpjT0pYyPOWUh6cclq/UTzAf
 WOo+wuZ2gGWSQ7ZsmM9Cjsj48tHyA08cGPEbsmq/r1SERKzuFyrnpPWgYMB2sVEL2XGIJm/Wi66
 XMUSicVGP34CSzzFIn9aZ+pRalmj1pbuESK7oLvrZi3IH/DTl7VzaVnOD818UOQVWKP5S+not3q
 FIWlmuOnni123dLSXqrewfxtqHCAP01UV90=
X-Received: by 2002:a17:90b:5608:b0:3ac:b867:81df with SMTP id
 98e67ed59e1d1-3b8ba6e1ac5mr899395a91.39.1796959524269; 
 Thu, 10 Dec 2026 19:25:24 -0800 (PST)
Received: from [192.168.200.201] ([14.19.79.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bc431b44sm778569a91.4.2026.12.10.19.25.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 19:25:23 -0800 (PST)
Message-ID: <40268a82-58ce-4617-b146-079eba2a7e2c@gmail.com>
Date: Fri, 11 Dec 2026 11:25:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/20] target/riscv: Add packed SIMD arithmetic
 instructions
To: Molly Chen <xiaoou@iscas.ac.cn>, palmer@dabbelt.com,
 alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu.zevorn@gmail.com, Chao Liu <chao.liu@processmission.com>
Cc: nutty.liu@hotmail.com, max.chou@sifive.com, qemu-riscv@nongnu.org,
 qemu-devel@nongnu.org
References: <20261119074345.866125-1-xiaoou@iscas.ac.cn>
 <20261119074345.866125-4-xiaoou@iscas.ac.cn>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <20261119074345.866125-4-xiaoou@iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=wxchen0913@gmail.com; helo=mail-pg1-x531.google.com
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/19/26 15:43, Molly Chen wrote:
> Implement addition, subtraction, shift-and-add, and
> saturation/clipping operations.  Cover signed and unsigned,
> saturating and non-saturating variants across the supported element
> widths.
>
> The implementation includes four components: instruction decodings,
> translation functions, helper declarations and helper implementations.
>
> Create trans_rvp.c.inc and define the GEN_SIMD_TRANS_* macros used by
> the P extension instruction groups added in this and subsequent
> patches. These macros provide common translation paths for checking
> P extension availability and invoking helpers.
>
> Update vxsat when a saturating operation overflows.
>
> Signed-off-by: Molly Chen <xiaoou@iscas.ac.cn>
> ---
>
Hi, another report:
vxsat CSR is used to track if any saturation has happened.
In my local test, I used an RV64 CPU with MXL=2 (MXLEN=64) and:
- UXL = 1 (UXLEN = 32)
- MPP = 0 (mret will go to U-mode)

Then, execute `psadd.b t2, t1, t0` in u-mode. The psadd.b is:
- one byte per lane
- signed, with maximum value of +127

The qemu command is:
qemu-system-riscv64 -machine virt -bios none \
   -cpu rv64,x-p=true \
   -nographic -kernel path/to/repro_psadd_b_uxl32.elf

Since UXLEN = 32, the computation on the upper 32 bits integer registers
should not be observed by software. which includes the vxsat CSR
mentioned above. That is, saturation happening in the upper 32 bits
should not set vxsat. But for the current implementation, I made:
- t0 = 0x7f000000_00000001
- t1 = 0x7f000000_00000001
The lower 32 bits do not saturate, whereas the upper 32 bits do. After
this instruction, the vxsat is set, which should not happen:
```
mstatus      = 0x0000000900000000
vxsat_before = 0x0000000000000000
t2           = 0x0000000000000002
vxsat_after  = 0x0000000000000001
```

Then, I cleared the upper 32 bits and ran it again:
```
mstatus      = 0x0000000900000000
vxsat_before = 0x0000000000000000
t2           = 0x0000000000000002
vxsat_after  = 0x0000000000000000
```

Hope this helps.

Regards,
Chen

