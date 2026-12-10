Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F08606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGLTMez0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbhmW-0000Gr-NK; Thu, 10 Dec 2026 12:18:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbhmM-0000FS-Ia
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:18:06 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xbhmD-0000AN-Gz
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:17:58 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cdd9d0c9bbdso70832a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 09:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796923069; x=1797527869; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gGOaq9F4KWaPFgdCKZW9Z4CbmL3kWfC8N3eQPAq+B9o=;
 b=FGLTMez0CsGWbXK8ZMragVWeM4jn1fU31QFQDG25XfuUzWw9fGVA/2fKbUJBoxvbwA
 ZFLOuP3Nk+zcqXLvSsT7uSP6hQwjER/lbwdtXhXBbKZ9kq9cmo3gNA0FvwGqBV3ttUGf
 WgvhJz7GjNsB+ULdtKQK3DzX+a+xXZSg3T1qlDMKkofoAVXCC6CFQCFAcdeb3TAON/Hr
 5NdrXPmUjozRV/fpacT3EIbysEdzM/gAV3v/c6TQRgJW5T/8auBxD9lA7iIzQE3Oplzm
 6tHnI8tlV+OwfGYz++UBe3GhT6BdxpP+LprJ8wEp4J6d10CkzW1AcQMHSKI0qMFJsWPW
 eJmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796923069; x=1797527869;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gGOaq9F4KWaPFgdCKZW9Z4CbmL3kWfC8N3eQPAq+B9o=;
 b=DIcVCjCaX8JbvLDOV0pUToVy1cAZw4GUulZdpkCOxo0KSNzoJUgTbC0T3FiVRbu5KE
 wZfSe58UF/fI/aOjbnzFlq8CRoKh3H/CIzclvrl7BqPXRZ2RvyCW6vWJpiLG6u252jA0
 eIGvX3cPLqiCRY3170O/s4nCGR0XQs3BAl01xxWR4tuycrxb18iPRrxfNxoBiZKwOqqf
 3/SKbLLunEiVkPQo+E1QuZEI3wULCDJSpe5KCDCr5BFxku+rwQH9wC8AO/xAawL4qTOn
 uwvbNy1+gu+PwSvZ9SxreV984qs4TmkqgrZthDW9piZRnSCOC7NRngTA3y81TxSi8pN0
 DH2w==
X-Forwarded-Encrypted: i=1;
 AL+hErH2o2tD6n26UVE7VOigdeqBt+2mdKHRKBbHvm6FNrIEYhwpwcmoib3lS8zpymgAxFvulIZYllMGXX/H@nongnu.org
X-Gm-Message-State: AB4q+uESrZ8W8k2qOtHFclHrbdVXaRX7XHwSWKkGaXzrgq5Qa3+ACRDL
 FX+dJqDyV7vHUR8xPYRyJTDfvH+GqlCbnULfMuxs+FknQ1QPkTV+wnJ9
X-Gm-Gg: AZFdTZfBwakWvNFhriw5ODDsqnErs0L2moTriaa6RPzIhlv8H0UAbhk7bqr1KHkIPYw
 Nv4iTdIp1pz6sDHfiQi/zGcHLV3rxsXA8NtPUeaGfiW2x0Ww4xaPKFNFuVpNKtGNPlJ5GGXLnvs
 OHh25PKVhjQG4WwBMjaihbayL5WyrMetdsLgbA+p5Ci8pTUws9xjkgbgSsusmzRnyru/t353Z87
 dhlLxd4mn9UszwWcBbmSMKR4UgVomIN0uYe4WcAWPGnLwndXip93+ubsU05tJwY4zRJSxhCYDMy
 Lyd052IXp6oRPKrDlWMhUPymu0UUCJOWxMuDDdIrwIVlXIeo/Ge1E60DlQSvJbjkl8njWxypdHQ
 4xzE4X4ExdcPoCzNvH6MMS6U0DSSut6Ary40dj0P1wsrR5E8H3oJd3MUI919+rLVasCQCq9hmr+
 lSqedxO+T4ZaccLpPOh6D5dvuP/xv+6FjFo2LPIm5iIH9oQNeVsuXrHROJMUWwEZLfW8ZBfsfdz
 XyMdfA2z5eA8uge//HsTVy9UkIsIJkrlMLgEMJFJW5Dvj1s+R+XfLbYuqWMmYvM7OgLueCYRaIL
 BgUt2fwg7rIQudUkyR2G+GLYGmq8sus=
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id
 98e67ed59e1d1-3b86f4f9603mr7805303a91.53.1796923069174; 
 Thu, 10 Dec 2026 09:17:49 -0800 (PST)
Received: from [192.168.0.111] ([14.19.9.145])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b80e1ccesm164250a91.15.2026.12.10.09.17.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 09:17:48 -0800 (PST)
Message-ID: <a291c391-0c27-40cf-96c4-016c1a8994b3@gmail.com>
Date: Fri, 11 Dec 2026 01:17:43 +0800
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=wxchen0913@gmail.com; helo=mail-pg1-x536.google.com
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
Hi, I found a potential issue:
As we know, an RV64 system can set different XLEN in different privilege
levels: SXLEN, UXLEN. The same machine code may be translated into
different instructions depending on the current privilege level and
corresponding XLEN.
The current trans_sadd() under RV64 (TARGET_RISCV64) is expanded through
the following macro:
```
#define GEN_SIMD_TRANS_32_VXSAT(NAME) GEN_SIMD_TRANS_UNAVAILABLE_32(NAME)
```

It will finally become:
```
static bool trans_sadd(DisasContext *ctx, arg_sadd *a)
{
     do {
         if (((ctx)->xl) != MXL_RV32) {
             return false;
         }
     } while (0);
     return false;
}
```

In my local test, I used an RV64 CPU with MXL=2 (MXLEN=64) and
configured::
- UXL = 1 (UXLEN = 32)
- MPP = 0 (mret will go to U-mode)
- mepc

Then, execute `sadd` under u-mode with UXLEN = 32:
```
.word 0x926283bb
```
The qemu command is:
qemu-system-riscv64 -machine virt -bios none \
   -cpu rv64,x-p=true \
   -nographic -kernel repro_rv64_uxl32.elf

This should be a valid case. But for the current implementation, the
above trans_sadd() will return false, the translator then tries to call
trans_psadd_w().
But trans_psadd_w() will also return false since it requires XLEN to be
64.

Since neither translation returns true, an illegal instruction exception
is raised:
```
mcause = 2
mepc   = 0xffffffff80000100
mtval  = 0x926283bb
```

I also made a test on qemu-system-riscv64 with a 32-bit CPU:
qemu-system-riscv64 -machine virt -bios none \
   -cpu rv32,x-p=true \
   -nographic -kernel repro_rv32_on_riscv64.elf

This one also fails.

I only tested sadd for now, but I believe several instructions may share
the same pattern.
I think the reason is that the translation depends on which QEMU binary
is built (32-bit vs 64-bit) rather than the runtime XLEN, which may not
be appropriate.
Hope this helps.

Regards,
Chen






