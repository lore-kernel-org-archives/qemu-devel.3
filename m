Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14EE606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ne2zMOlw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYLb-00065H-9K; Fri, 18 Dec 2026 08:50:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYLS-00062S-Dy
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:50:04 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYLN-00085B-KM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:50:01 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-680b930cf8aso1824906d50.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 05:49:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601796; cv=none;
 d=google.com; s=arc-20260327;
 b=ViYZ7sSA7faYeYgEs9KU7T474qjynULeoH9e2X2iL0knD9XwxdcTXoCqK9hILqiuH+
 +fZg3hyZ44LOQJTy0mZ313nY9hM8lVp66E0bGeb2jDnTUYhLj0tn9kWdHAE0qR4Nv0fe
 TVEtq9Gr6w91AZuw4i+Q81zAIzyXK67tUwO3g8jY0PZOGGhsnbI0s+TOowKgcz4mtHGR
 buRWVQS0793dRy/x+azNkN5GxBZsg8qSRlU3L547XDs6doaQYRL1lNPd1S+pQaG4kx9s
 Ti6VxUesS5ozsP2wDyYq2cECWXRwEmaYwbUvRMr8oewUecgdjBy4OmYdWL7Dr7fmQDIp
 F6Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=F/HWDLoQ2GdHEx4tq/JCjH9GLgQITqRPIAAuukWJKok=;
 fh=nwzG/mp3Gwv6ufqWextYiiHtznj4jiKwblZtNm0Pc2s=;
 b=c+AGB83Pp1wmbgCmLrmKxnLWZb9yFtDKPdHu6NJUI85LOJ4vngRmpQoWgX3Ai9eMc+
 vRDWWjwwlRafsu3a0a/jX+qHBcUmFo3PBW4xODugrlKIlPAHBGVy4odaz440tkDw1M/Y
 lX1e065eLzjc5TEl4H34KfQvJnk2hmbf4aH4OwcniIz8IWZifKbQA8b1aYkXTfxA9pp3
 BBdWaWkwXuXq2Zuvgm1WTimi+V97ygykiMr63itf9sqiMzRqawG6HAQIKdPAROTKbyFX
 BPffWJ92tnriCrYijqoRsBU5XZCNU6xV/tnnSwuH3ljBDpRn9Ju13pqCH4MtVg5PBVTc
 yIDQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797601796; x=1798206596; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F/HWDLoQ2GdHEx4tq/JCjH9GLgQITqRPIAAuukWJKok=;
 b=ne2zMOlwIZ4LMnwDfML5j+c+sVv7S8H3ifXBA7pQ093X2JNiEnupJbOAtCSuqVRdXf
 OHxeqbyjWiXprEiqHY4vJj5t09rLxGsOSXpA5rPTBClzVFsrjByJzef8BgJf2xdg+5DA
 UR3Xrz8s4YzuzUPfY2stgYYn+mfOauUw0oIiQ/MvPuV6eyQuoeoA8ArKK7uDCEnx79tG
 lwsJ68RyAoCh1DM8OrYf6fa/F6/QP/09PJyZbYNybET1nOrwkzHEv+GuKDLt6jMMBeXN
 8aR+WLLg3YGBBN4wyiOb8E40zw6do/b/ZVrKAM5Yhwv8dXSKhPwxolMKgL19zZcrmHQK
 9zng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601796; x=1798206596;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=F/HWDLoQ2GdHEx4tq/JCjH9GLgQITqRPIAAuukWJKok=;
 b=ut4QuVnmMRbNzEachJ0ICOg9+mfz7i2NrzhYVKgPDfPXP73o0JUgfNHs9aiLWpvFCF
 uS4yHEVOi3ulnyZkJ+RAeRJGYfiAxGc/zdXtoRTeExMm2FqBtln8lhVMVBw9H31F9Kq5
 M0bhiC2edQsYcfzBpgRenp1aPCUH4EwX+CE5VROuOwTV+VUwoy/dPdrXDBLKl+j0N2ny
 9os+9NkZO2ecSyA1Dq2CipaAWeybyEsgEAl+hU30Yl4QXDlmRvFSY07MhKIvndz8oFop
 sj9Bqqbcht6EYnfDJTiDLD9FmyevzCTt4eGLzDZjZDZbmw3T3395a1fR0x/g9l89qgGE
 rc1A==
X-Forwarded-Encrypted: i=1;
 AL+hErF/JXNXdMU6AApluFLW4pqR7ncb/VGbNAqLFYYf2vDplCMlDiyOJO56tenwu31YEm40T7d6XRqTzveH@nongnu.org
X-Gm-Message-State: AB4q+uGiUElc7Igx4UfSZ49O4JZfXSZLyiRjZO1kjQsxZ8bIChAuYM2u
 p89AFahbSEVSSqQCSW0MsyTE+8RYW/IUdWJaAl4CnlaI1/Bo2pbmrH0sS1VFhy0/FC0bV9Aeq7e
 BgYv2PRPXlEDUNUtRr5xgqES16sjuXCCBEp7Os9nhyk8zOOtNSc0odj4=
X-Gm-Gg: AZFdTZc+lzmFCzaqzUzwRwk2HKapGg8z83jo220ST7RG9hIZcCXiOFPNAEBTeZccgp6
 xF3cqFYSswaQmNB1rWFduxHMEzIfeqa+CcaVPpnsoHaxSX2YiAa8RRupZ6ht39akzMBaHUHzZyE
 jjf6gfSv+bbZiSZmIGlBfZz9oMl85Y4RJZ+aq4ecUM+XJQ6rpkLj0mollWNGs+k2x/1cWZlmU/8
 eMVqxwP27O2sewo3zwIqylDTd9VSHj0bNjDU3P+2XTsftWYoRqKmKVjfAi+pGOSBJtNMfMdu9al
 /vGPdRegDO8LWw8Kv/ypZ/cYK1UffIQRouWsOuzo+SCdbmJgUd3fbx86/HXaRS9f2cOSMjIlM/r
 xohAIlm0lA88WJLtaHjH992glEmB1kMzmGnatTTZqZPkJP56ZSeMuoRatj0RyPgyzLKOrsA8L7f
 8VEkXhMzDQrNyfu5S4/KnwPVtY99J/B0LSAYhkKapiOw==
X-Received: by 2002:a05:690e:441a:b0:680:4421:8655 with SMTP id
 956f58d0204a3-680cf8f8dd5mr671177d50.41.1797601795970; Fri, 18 Dec 2026
 05:49:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215161930.243705-1-fuad.tabba@linux.dev>
 <20261215161930.243705-3-fuad.tabba@linux.dev>
In-Reply-To: <20261215161930.243705-3-fuad.tabba@linux.dev>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 13:49:44 +0000
X-Gm-Features: Aa3M54p_-7EHVkul7iNk0WjGpicZgT410Qtop2FoUXHxRPcYRBEKHKVsSDB86X0
Message-ID: <CAFEAcA8c8H5aWNLOxQTj6+1t2em_Z5h7CTrpDQXw-Msa36RK_g@mail.gmail.com>
Subject: Re: [PATCH 2/2] tests/tcg/aarch64: Add a test for the GICv3 running
 priority
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Marc Zyngier <maz@kernel.org>, Xuheng Li <xuheng@cs.columbia.edu>,
 Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 16:19, Fuad Tabba <fuad.tabba@linux.dev> wrote:
>
> Add a test checking that ICC_RPR_EL1 reads the priority of an interrupt
> acknowledged with the binary point set to its maximum, on the physical
> and the virtual CPU interface.
>
> AI-used-for: tests
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>


> +static int check_rpr(const char *name, const struct ack_eoi *res,
> +                     uint64_t intid)
> +{
> +    ml_printf("%s: INTID=%ld RPR=%lx, after EOI RPR=%lx\n", name,
> +              res->intid, res->rpr_active, res->rpr_idle);

Using %ld and %lx for uint64_t variables is bad practice, though
we get away with it here given this code is only built for aarch64.
(In QEMU proper it will be a compile failure on some platforms.)

Better to use the correct format specifier for the type (PRIx64
in this case).


> +int main(void)

This main() function takes no arguments...

> +  'gicv3-cpuif.c': {
> +    'cflags': cflags,
> +    'qemu_args': ['-M', 'virt,virtualization=on,gic-version=3',
> +                  '-cpu', 'max', '-smp', '1',
> +                  '-semihosting-config', 'enable=on,arg=2',
> +                  qemu_base_args]
> +  },

...so why are we passing it an argument in meson.build ?

-- PMM

