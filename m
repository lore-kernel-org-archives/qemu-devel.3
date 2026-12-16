Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CDC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=S3Oinu5d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduPV-0008Kr-Cn; Wed, 16 Dec 2026 14:11:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPS-0008GN-4f
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:30 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPO-0004pA-I2
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:29 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b7bec38038so12165757b3.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448285; x=1798053085; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jfqfzhZdfin/QwnF94IkzFKzFwrG48qIY9qSoekljGs=;
 b=S3Oinu5dfJCFBCZjWvG1Z8dd+gHo/RCvTQFbXb/y5BiVxRM+gyDb8pgjMre0tTPQgp
 W5Ohgjajwg+Ces+A4KXH3XcnBVmwfUuJ0MWLLUqHhLevrydMRJJw4/cUF1kRK4BbkMTH
 hJeCbq1iTuaEIw49G1dIKxcKFPCpQ65PKLzFrs5lrSdY1Er6XgmrLaBYqi8swYi61gwt
 h2I9ohIlh9J6hA+aO+LMPeMLq6X1m7VEjBhlLrR/q8rkAYfpxpmdjIC2tE5s3VbgCIoP
 C4s3nSNs0K3SbIHuPl8BPxAJzXb7SCfZsQHXTMN/O6V9J4KTH31QKTeYcXksEgWtYT5L
 eRHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448285; x=1798053085;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jfqfzhZdfin/QwnF94IkzFKzFwrG48qIY9qSoekljGs=;
 b=dZB2nceJMT6TXBC7NgH46IWpV/lk7rw0f56EyHm0pUpmwlKyLe3wlwqtcME754UlCR
 n9JtR8FS8FWFbCmR/K6rEwcVCrax+fwXYxopit4cVm928m/2WGe8np88ZV6QuoFdzI5j
 8DNfLV/rX9J3EbGBA9HH+1JypYzVsAE12Rw6iIwFiSUDlxlJMXIXGGbU2N9O859H4oFP
 Xv/9RS9nKnc6R1UY8AA9pHZE/ZMNm5DaBrlVRS6iquWc9W32ciYjf2Kb0gsXK1UVPkKo
 W27/2Hhb3H3u2TcAhKbUdHgjqmm+asHkJ/xsDO6z9zRrm7s5l7c3QvTOJr7dB6o2Maff
 c/WA==
X-Gm-Message-State: AB4q+uGLB6VJdPhPCiSNgbCdfG5dZrpiZBLfQMQedQvEdYyx4ZlFQKq7
 r0CTBrrXgKHcdz/BvdzJcpSRzPhzjaaEsTpsVK7CdYa1dsgMpM2L2AELyKP4tgGcW8k=
X-Gm-Gg: AZFdTZc9rYWhwX/eyWia3ukTu93xuvIpdfyypQTTQnq4v6K/axlTJexsP0ogasMAE3u
 zA7JkjH3N1hjWtIaswHEJ0wvsy7z9TKBXLEG2Oih0QsX2pF4w5xExVbL2B49RONMk/hwjsLtjLd
 4k17IvUVX4tt3QXIsYa2L8wfjfmIs/7+Sya9ADD5dz9pSyuhv1nFDgFGrFFQA8j4HOAC1e1RcSG
 m+YD/YlrFwLFE18tyafT+DmoeGO56enm953OMc8zl/LO84usz+ZMe6hrO+KfvSavZsA8MYZF8ac
 uCfx4q76U3SlUGUg/6SkfTwHJOuOwq0oMqg5cl7BBik8Ndwgth1CKf+GPppsl956Uw5egxyREcN
 AmrMcpNl3ASz/vLB0LDr5ba/xQPf7PXOhqUAMEUyC+JwyBaJEnnzzImtdWLKtM40svCLp/vBJFp
 z64eXAYQXTJxydO+JmDpMdM27AbxxkGlbgRs/HQRE8cERomitrBAmtHdFdbehff1KbTzVjZvaqC
 ao6nQYqlqTDrWmqDf6FMCR+lX1dGx6zCvOtBUrDp7gvk7kNjNGG20Hbicqb9UGxYA1/0NFk2m6v
 MStVSVuK6XoRScaJJnHKxwgKdw+8lzkYV/FRBoIliJxv9HMs17m2jvhH5jDRjKXHyZ+BJWtPX2U
 znXNAqwwfEEaNaRuR8GaykWIb
X-Received: by 2002:a05:690c:c386:b0:8b1:43b7:e2e0 with SMTP id
 00721157ae682-8b7bf287218mr12091927b3.50.1797448284802; 
 Wed, 16 Dec 2026 11:11:24 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] hw/misc: Add Kendryte K230 sysctl-boot device
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Junze Cao <caojunze424@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-1-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-1-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827749.1512119.11805296654755257926.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 02:11:32 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> diff --git a/hw/misc/k230_sysctl_boot.c b/hw/misc/k230_sysctl_boot.c
> new file mode 100644
> index 0000000000..22e2b24579
> --- /dev/null
> +++ b/hw/misc/k230_sysctl_boot.c
> @@ -0,0 +1,395 @@
> [ ... skip 67 lines ... ]
> +#define SYS_CTL_INT01_MASK     UINT32_C(0x00001fff)
> +#define SYS_CTL_INT2_MASK      UINT32_C(0x0000001b)
> +#define SYS_CTL_INT2_CLR_SHIFT 8
> +
> +REG32(CPU0_HART_RSTVEC, 0x100)
> +REG32(CPU1_HART_RSTVEC, 0x104)

Are these registers set/used anywhere? I don't see qemu setting the
resetvector, for example.

Does sw running on the board use the clk registers?

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

