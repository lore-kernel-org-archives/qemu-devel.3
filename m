Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2E1606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gjYeOJAj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYT2-00082n-5G; Fri, 18 Dec 2026 08:57:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYT0-00082G-W6
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:57:51 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYSy-0001JB-Ey
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:57:50 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-68081eb31cfso1552648d50.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 05:57:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602267; cv=none;
 d=google.com; s=arc-20260327;
 b=OMmFIRqD2hx5B6uw+Z531XOFDvZSGPHh5EY+7MLkdk5PzNrCG55E0q/WGQHQ5gKMZq
 VvY3VZ063XG9eMNn4ZG3NI/f82NbziSZ6EnlMQR+gJlLLNSYS9kXD3584gJqSb2hgivv
 N7e+FvPkT6e5vXDTdh5dVXQ6pJA5++qpvIXQYpLXj5/U1u9PfrV0t3SPEetNIR4wivuH
 1dBDHnM1CHI8GercIaDHT/SUO1kFpRuv/DXCdLnY9Uzr2hMFeJCZh/Zgh7w9ZqqHOBPK
 7i+7o/EnAC6oTNX1OTCGPG5ZJcZX8gzINBLr4dWKDXj4YtkB1Y5dFlgP/3Z88/Le1Dtq
 E6ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=12Qb8XoWpSCExO/MtIlElJSnjUkpQm7Zqiz1y4lUc9A=;
 fh=8kNkd1yHbiN6CA0yx5Hd7cXv8ZMCxZFZlREQkgup1Cc=;
 b=JCANhyt3FkQS/Cp5ijA38R7sFWO9/fW0DGQ7GlYDZCduwcdeU7prDNpa6qjnQGgZcq
 AC3ep2CFTh494uh7WyiqDrFgv+Ats/QkIXb16QuQDgWbaYPS1TWKvXWdRH3uctf6/LQQ
 0zhHJNHDbM07xbhWTKJ1Pvaj7J1EB5pdKDzpcyz0NIxK0hw3DRNTPbqvKC8DiVcJaxQk
 flaRelb++l1v1ckElrtrQ4+CRkCw43ZfczObSOEX4MIgETFLZxWs4Mz5ugsmCH2a5QTU
 7/UqT9Io6udrPt0vEhXLnIsilAsMUdxMbRjpo+23FRbjrMuPtf6qQuyaZBBt1pK3CbZS
 2YDg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797602267; x=1798207067; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=12Qb8XoWpSCExO/MtIlElJSnjUkpQm7Zqiz1y4lUc9A=;
 b=gjYeOJAjNtNcUzCRlenmjjm9xJCw9GJ52CQCmINAHVAKGTRcQKQ1paWOltzolIZZ9+
 ztgG+3aa9lLyr+yOTFxRdkzQuFU44CrPppe6Pn7r273piyk7Wna6in1Mx2z1FTK0zDnb
 WzPQorMgx4C4Nl1ooY2aJzFdycjgErqPIpyfHBsGVAQXryhGxrCM0NQElQOGq/zcAdBH
 G4CuCA2IA8r9A66YxhS2ikUvqxyFWbZYgDO6bx5EUKTn3P0+YhxTbaejvHqhYeJGM/bT
 zj1duhSvLCVWPIAtql8Bs9+79mckyNPkRVuk+TDEVSwdDlckLBWwQn/lfGb4DhhcQH1C
 +FJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602267; x=1798207067;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=12Qb8XoWpSCExO/MtIlElJSnjUkpQm7Zqiz1y4lUc9A=;
 b=cVCgkaW5x+Wq3CpWC/vSawPz9sRQrbawc7rwLcgTNu7fnPQLnBRJwkjeTBD2aeYGKM
 63tHMxsNBgAyx9cHlbbcTpE7F1vhIjyoQoDy+VgFbEz51JehGUNCSXx536ntFy7HgfUN
 bQ1D/zWQ0xB8m24FtQ0R8yexc3JHszvgTyHgxlVkMcpdmNUocNaWLH1Gw3KMcY7A4jtL
 qGHv+sSzePJMZJGVkzCVWy1EXHGOSyCIkA255vsFelTInWvfHMsLuekVoXbdubeKNKSp
 kjOrtNtUHGcZggLPu1XNU6MzI6nDAin29cg/wXaoQvpHNZaKYfGbgH++svhjhsKB77sM
 EYdA==
X-Forwarded-Encrypted: i=1;
 AL+hErFVLWTXcIAU7FoGM/ZrL3NYDRFMIp6KNZI01Ivpwu0M9mUYLiA5pHDbUX5CKlKc1C13XxaiaDNIhn0Q@nongnu.org
X-Gm-Message-State: AB4q+uEI2j9RgLKoYngI14PuJMw+NUAlsNRwM0DWZ6bIZW22d5ROI/+/
 lpvTdvLMGkLijS+/fvalrUMDkJbvchwwVUKCJiN1JG6uO2Ed0FZn+pBmgwvohuVLpRVXDqHH4N8
 FaO3O/nX1QLLhYsNMomJwiB6GN9IkqLn8PW2X0q5e4w==
X-Gm-Gg: AZFdTZd2HCAF9Htdxb0dN4sgV3R1p0MTZ/xmApQu0xF2NTPQBOPZBIumSySbasZE+X5
 SOXUFtLx6fqq5Xlaacz+ypxU/wONqdnYqnZrlQNTkvcwA/o1/EGJyh4rKe84mo1GJKUOiCGEegX
 PrJ6CLBU56Wk269nzDc5FGdc8s/hz2G62AruIdd6bZW700ecyzoYnM+0uYTOmBAc6s42VOdyXfE
 OP3TBpf+JZqG+Gs7jGnlgTazv6Vf+kFNigFqYNKWAQiJJqM4SknDg3U1fzuN60/P0hix5GN0DbT
 iBUyg03ePPyf6fY0pNS+AJSZwHCqCLvKicNTxK41WNhvVUYjhXfXsz2rzNwWo3mvx11UGcEKHiJ
 G4o/zfGtrbYLkpCjHyZliPi1CsWcwlcsL5tA7F6WNnBw0D6zUNpX6OhmqtQzxQ+/M02jLvdd0/E
 BxcXUY+9IVLeHh3Hb4JUbCaG0WPhXZvfUw6vo40Jx2Lw==
X-Received: by 2002:a05:690e:d5b:b0:680:9545:f14a with SMTP id
 956f58d0204a3-680bd49560fmr1743620d50.32.1797602266585; Fri, 18 Dec 2026
 05:57:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215161930.243705-1-fuad.tabba@linux.dev>
 <20261215161930.243705-2-fuad.tabba@linux.dev>
In-Reply-To: <20261215161930.243705-2-fuad.tabba@linux.dev>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 13:57:35 +0000
X-Gm-Features: Aa3M54pSLnJI0uABI-uvRHBZh-sGGVW7qHp-FGzpdS9_sC-6gHwDk3cdnuXM1sc
Message-ID: <CAFEAcA8B05zBDFQzJZ=mFsQKgPrCLndcOaratPQ5v_VC=eeMfg@mail.gmail.com>
Subject: Re: [PATCH 1/2] hw/intc/arm_gicv3_cpuif: Record the active priority
 at the minimum BPR
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Marc Zyngier <maz@kernel.org>, Xuheng Li <xuheng@cs.columbia.edu>,
 Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
> When an interrupt is acknowledged, QEMU sets the bit in the Active
> Priority Registers for the interrupt's priority masked with the current
> binary point. The GICv3 architecture specification defines ICC_RPR_EL1
> and ICV_RPR_EL1 as "the group priority as if the BPR for the current
> Exception level and Security state was set to the minimum value of
> BPR".
>
> A guest that sets BPR above its minimum and acknowledges an interrupt
> can therefore read a higher priority from ICC_RPR_EL1 than the
> interrupt's. QEMU can also fail to signal a pending interrupt of higher
> priority than the active one, if the pending interrupt's group has a
> lower binary point than the one the active interrupt was acknowledged
> with.
>
> Set the bit for the priority at the minimum binary point.
> icv_eoir_write() compares the dropped priority with the priority in the
> list register, which it masks with the current binary point. Mask it
> with the minimum binary point instead.
>
> Reported-by: Xuheng Li <xuheng@cs.columbia.edu>
> Fixes: 227a8653669a ("hw/intc/arm_gicv3: Add IRQ handling CPU interface registers")
> Fixes: b3b48f529fe8 ("hw/intc/arm_gicv3: Implement ICV_ registers EOIR and IAR")
> Fixes: c3f21b065a41 ("hw/intc/arm_gicv3_cpuif: Support vLPIs")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

