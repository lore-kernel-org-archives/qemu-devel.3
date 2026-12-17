Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62135606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Zv4/zn1A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKOC-00049v-Nv; Thu, 17 Dec 2026 17:55:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeJmG-0006B4-11
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 17:16:46 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xeJmE-00008I-CP
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 17:16:43 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b51871c5c4so109397b3.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 14:16:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545801; cv=none;
 d=google.com; s=arc-20260327;
 b=ZOkpLv8Wk8M07sTmJ9uL7FwWLhwblB1GbGXEag9HIncjlw/4528T2R5fsu3h5kacFq
 wqRD9cscSUPK4uGxJB9C8cvWzgwSUFDnPOsmolWgdl1lDz+yumxxKDTDl8NfuY/MFCm4
 U7sbU0HkCIu1aIvE7k5u+HB5mdDRuPiPTnqFB9B7+zX0Wj98haiO5LXwt5U5R1MGxtLh
 E9YOzLQ9uey2X/MuGNHHSQLvNabJizZyUL5Q5TKjKZELjy6RvF5aI9JRSPEbDgFV+MuD
 WfV7Ki/qQe7cl8SBzS8/JFI8igQX055zsJPArJc/UkWkv82cmZflJX8QPhlaFgRdEkwY
 /bXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xAoArRCGUSxLlM/u3v/sf1mZZUU+6qfcPgqIilnoUQc=;
 fh=lzWCnX+ulv5uC5tJHqVa5ERUyqSTalmwKZTfbCCmcSI=;
 b=BXOkzrOQ/WupK1rLWi0J32spSTsKORTi/JMIqAp9BgBJmvUb1P4mOMu3h2LFULq4n1
 axzfp/UMuPawN1+La4HV29kOR29TTqtEguQyCVGH5bRCrYvwfi0oIPxFJkU/mdRfbQ1S
 RhCd54RP919LgvlfajPGpiglR9meIrQeG8ysShP5ScNm2SPLdihKG3/Gnu9whiRqU6EI
 E9ONx35h5dVM/yk5v5hA1NPI+g8DCFiglDcwOurTHIDartBUgBrue9wwBfeu3An0B7BZ
 EZkZVhYsAN9v44/oSWKLsgDUivBkWYkAqo1M/tek8zHSfe1dIU3Aj06/rT8BRH+S5IFj
 QRHg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797545801; x=1798150601; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xAoArRCGUSxLlM/u3v/sf1mZZUU+6qfcPgqIilnoUQc=;
 b=Zv4/zn1A26bHOc9A8YQrjmNOAI99nAg/Me9miWpOug57gpZouCXHX9VwWX0aB4Gh31
 LT/lk+dt3JXNRU1dmMOEeoF8jRRv1+wP9eSMDpkxqYcLltrL7eaqH80WFKVCHCd+yiae
 x9tBSFRuuvAK3rSHNKXrfiA6gtaeMogvgIUBl/kChDPpHqjWUNRF8LU6WdRTqUdu0AL7
 Bx3Pzx2ptjdAKHKRWkNMrsTTp5NFGNJBs+orw32YHacti8IQOVEF0f/SlKO0rJwT7AtK
 zPM7klpUeGWSHd/szORNmpLumF4hsWtC3mrMO/DUxW0PS3vVCkPZWydMMYA/BHtipmSP
 GbwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545801; x=1798150601;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xAoArRCGUSxLlM/u3v/sf1mZZUU+6qfcPgqIilnoUQc=;
 b=1Csc1UuqiZZa/mEiRJXqjDPFjlm9AhXa3iTxmxETF+MkXPV65KA9s7w/ZhgjLiDOgp
 7wDn3eNwR9U5sVz9szo3BOmKA3qV/JgGPgxViBqUWVD3R4JRjCThvdn49bDmw9wk4SL3
 D3Avwi8zlTXlxqVxyTKyykEjg1E+LJk+hbx1PJ8ZGqFnPkRTZcn9WNtBIY332VKIx+Kk
 wGiyOFnTqHRO/NyW6DOe0bA+8I1a2GXnlTUmkPtSgfcq9HuElgifx0eqmKTVm8+gR2Rn
 ++epgMpf5uW17XUw9AuZZ2n0bcGWkb4tvxl5HU9JvAzZqHnFKOS6wex0H49gKw2V5kbt
 +8HQ==
X-Gm-Message-State: AB4q+uGhR17dqcg2Peb5u3cgCzhw8AWqOggYxY3a2uOyOF0xrsVPV+4e
 wwW9SA2JMUiEbZL7ChxNrHCfXqnF2i+hBy1sDcTGG2/hGk20seXgAbPXAO53WwqjU5ftPmSkmjE
 uYfjUEW/tBKt3CuyjobJ8waIxYETJBn3M+G+iQ1JXPC1lc0hr5UtzGPs=
X-Gm-Gg: AZFdTZeCQUsTqkMxIP1nROlAVFZkBaCmhQVJAH/gHEEpwNoktvH2NVK9FknQPmE41ZU
 uoB2xZP62hv4KI9pnhWkrL7P9HDSVtwO4Tt3S6gi1GN+uSDVE9iaQPc4HZ1FOioFKFtGyRVSW46
 jLTtCq1ssFuYiLwdx0cT6A4eDVgJEtFpZ0OgftALafz9q4pCj0f/niNRyLxsitWNInLFE1xmPdA
 Jh8O+ug1El4+c01cLcXaWTNVHifYiq7c6kx5GfT+WM2MPYlkwWSnsTO7aaF90FptQ0PHnSJUWl4
 frvmiBJojzzCvL0anJVDlZpb7casocwqCAF8Sismngjl26uIduTpq5GzoIbkadpExNVCyzWy6Yu
 2EcmbLAwZe7UxjAPgYaet6LTlVLRfvcaW9mmi6xU4IbZJsn3gYr6QdTO9USysxgXY6dXsmVSRuM
 hcCYRX6EeFLYgh0ZwsU8pEvLFcxcmGEDZ7r/Renvq/8pMeEQ==
X-Received: by 2002:a05:690c:f8d:b0:8b4:cd96:e2dc with SMTP id
 00721157ae682-8b7d86a7b91mr13661307b3.3.1797545800999; Thu, 17 Dec 2026
 14:16:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-spacemit_k3-v1-0-e911d6e88542@oss.tenstorrent.com>
 <20261124-spacemit_k3-v1-3-e911d6e88542@oss.tenstorrent.com>
In-Reply-To: <20261124-spacemit_k3-v1-3-e911d6e88542@oss.tenstorrent.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Thu, 17 Dec 2026 16:16:30 -0600
X-Gm-Features: Aa3M54p26GnaNxkHMsGD5FU7I5xM_IZBfT7PYN6Q0Mgn6hpaZ6HKgBaX2IopJyU
Message-ID: <CAEev2e-u-hnvqOtgPXGHv0_AX_5h1y33pgbQjG9vsHY_AWMo8A@mail.gmail.com>
Subject: Re: [PATCH 3/8] hw/ssi: Add Spacemit K3 SPI controller
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 8:37=E2=80=AFPM Anirudh Srinivasan
<asrinivasan@oss.tenstorrent.com> wrote:
>
> The Spacemit K3 SPI controller exposes 2 register regions. The first one
> exposes registers for SPI operations, along with a LUT where multiple
> operations can be programmed in one go befor execution. The second
> region is a AHB memory mapped window into the flash. Only read
> operations are implemented for this window.
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  MAINTAINERS                      |   2 +
>  hw/ssi/meson.build               |   1 +
>  hw/ssi/spacemit_k3_spi.c         | 273 +++++++++++++++++++++++++++++++++=
++++++
>  hw/ssi/trace-events              |   5 +
>  include/hw/ssi/spacemit_k3_spi.h |  49 +++++++
>  5 files changed, 330 insertions(+)

I plan to rename this model/file to fsl_qspi.c. The k1/k3 share this
controller, and the linux/u-boot drivers for these are called
freescale qspi. So I'm guessing that this IP is more broadly used.

