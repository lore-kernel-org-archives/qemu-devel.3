Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FF8606A6A4
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ilqhj6dw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaaa8-00042s-7U; Mon, 07 Dec 2026 10:24:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaZz-00040O-NY
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:24:40 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaZx-0007Oe-2S
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:24:39 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4d26094beso26960977b3.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:24:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657074; cv=none;
 d=google.com; s=arc-20260327;
 b=N22kN4DPf+xr7nFEos65Ip7w7Fg2pv/0IuMSUx6My8JTf6yaxOiJhVLTB4aMnaMG0e
 44ywEsMt0/7+oXgFwAmvJi81V+XpdfMQeHPdXJtfnJBX4rVG/Ex+XfjHqeaALgkc4SYQ
 hCovYIVjssBFjmVfmLbvaBcNSpWWTpEiBUYNWD2GFcuJs+U0xryGxKRb3u5dDGQOTQMD
 EEcuG2jJKZ4XafHsGkWI3xuZRL9XChkvhOk1eiHoLAOQM1580MFHIqpZRqlpE/w/g/FI
 V5Y5FUmV4+Py+2sx3od2tGrUIJ4Q708G4bw/BQXw8dkAcjMvzODLK6aU6uOB/dASfcLt
 zWVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=I7tZTg69oxUk5kUY9a7AALJGhqmzqkA+zfOPGd9dY7s=;
 fh=GRGAhYIRyJLIexm/SQeD/ONQMnKo+TSDqNowgo15cfY=;
 b=cyShdIuDX5W8YGh0HvnXmyhvuwuBjJYhxXNq/pfm/xo3BG7fqiXq9HCX9X3CkYrDfz
 qd3n6lrOGtk2b5UIo/vOXwBzKNtwjS07v1ah4Exekp3x/wVlMlF/kCPKP/vMJoKw/2QE
 DhJtdl0IEyxdPN2BRcfe26hGTv2h2jUfSv8LX/e4InT6AIu7U9BQcr3w5wimhAgchE+/
 SEfBT5oNfDMoYwb3/Fqf+xr+tUl8qrbbV86c2R71UW5phwdF8a0e1aZN6dqrJdhTxnTH
 Aq4Lhrm+tsb+iyBe2hY6a37PKh3d1AwCwvtMZOEiEFOTvCWMOYe2OrK+uqQ3Gn99yohX
 YbIg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657074; x=1797261874; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=I7tZTg69oxUk5kUY9a7AALJGhqmzqkA+zfOPGd9dY7s=;
 b=ilqhj6dwF+nAQwWEyLvHdRnzIHb2isBCw9lab1ZCqqsmp3UNbFUXmJqRPCrDfq6Fr2
 rs/u/UP1fuUFtdh/3tRU97ewC7Wq1C15cdL7lPOsuBwxI2ogyfy0RWKOpk+BgoN7z7B0
 QCTjN7cxKV3sctfDEae1AImBFxXdAJxZDLk31TmEJ75QVs7UNFrju7cLo255ZTm4aV7a
 dgNoNPojMjo46l56bvpokF+uNvZwywuv31XYta4LR9xwakD+UeNy7cfh5RbcRvGAdiwI
 osqS5DeWbcwo50xLeXrBZqs7rtTvLsACkZxTzuQujOHi2Hys20VDSljx8olqbllI2k1e
 Onsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657074; x=1797261874;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I7tZTg69oxUk5kUY9a7AALJGhqmzqkA+zfOPGd9dY7s=;
 b=MMPnDNH+iZNd//6YEdjg6Wf9+ab+vEqNSK9mJScdvNPxLx/APLjTQe/XTQLwE1CMwG
 Zr/e5G9m3vkFmDdOZMvpL/pABaGD0SXbXa+YzyFlkCy+hizb/8S5IwwhplohFbFvRsP0
 c1JzBvYdPXjg/5id1cOF8fz1ij3HqLW7zNAR2ypz9R/iPu880Spmu2C6Kv5xvCoWT6M/
 HgimOwMxw4dBzkeBrYC1gk63Mhc55OU7HHETkFCYfaGtYDbKjUTKpFY72NccL7V96+ih
 NT5sSzVcqICAzdg31pUvGPXJqB5bgo7r4c7FMHyInocDjUPFRvjARG57Lxx/PfqBSHQF
 zvOQ==
X-Gm-Message-State: AB4q+uETnNbs15/kwSI5BmDNrVxyd3Cnte7+W3gZJJS0Ye9FcyEPUHfG
 +zLnJI3YVLJIVNy80krrlP5Irz/HmIoXGAcS00YYqnGztLOsBEMoFDC9JhAYjIA5FrjuZJG9yBD
 TNIKIkbfJJBwtk5w1mcMPwqXafML3XgXcfwHAy+zH5w==
X-Gm-Gg: AZFdTZeT8Ng85pqyIwxdB+T3OAdS0d08UILgAFPO0EE3/hy67vDLHmm9a9VZeQFEaMd
 H1OO/dzxmmk2RBILIU2eqTcq5a0l6za4Q+sS+sEycBst/1tnlBlSNHTj/ok9rcr70eNTGMcbFFw
 OgLHSdaGQpj2NN7k08MKdZwDCes4aIgcr+RleqGyIwUKBSZKQRdjBqqyZhqIl7kg7U8Ckqh3Xxl
 HJTHKdHgIUv7PhZdVGHYOxuEMUVVzwe7bgf84BDXgH7TOq2k3Zx+mxmfaND0b13A1zxJrdBibjH
 nq1PmYQ1pmYqaIxdUxLruWOrOk+D1w4Mxyp3UULg3CT9tIYauVo5VALW7+HlBNxKwYIy4fvoQWS
 RAtLmc7IZ19lzjn8y7Efjnx+fw9lzWMEzdISWOfABai3IeKKef7Mc759lMaJmX17Fvt1HJJmDXb
 zmKMvGgvDNernYJQsPA0/C
X-Received: by 2002:a05:690c:3681:b0:8b4:d6ad:55fa with SMTP id
 00721157ae682-8b660659003mr52497337b3.14.1796657074250; Mon, 07 Dec 2026
 07:24:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203181029.239590-1-richard.henderson@linaro.org>
In-Reply-To: <20261203181029.239590-1-richard.henderson@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:24:22 +0000
X-Gm-Features: Aa3M54rk4YUsd-NLpcaYx0yU_gGPrngaK9Hhq-ZUGt-EMWnXkjmHXZ-M83pUXbQ
Message-ID: <CAFEAcA8+br1DG1-EzKi8-ML60iEA-ZrtH2k6_aw9f5juK67Gug@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Clear elements of vertical element load first
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 18:10, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> Mirror what we do for horizontal loads and clear the lot first,
> filling the active elements afterward.  Fixes the clearing of
> the tail inactive elements.
>
> Cc: qemu-stable@nongnu.org
> Fixes: 7390e0e9ab8 ("target/arm: Implement SME LD1, ST1")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5053
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---



Applied to target-arm.next for 12.0, thanks.

-- PMM

