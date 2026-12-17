Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0B9606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HzF+5VI0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBq9-0004A9-L7; Thu, 17 Dec 2026 08:48:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBq6-00049N-8q
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:48:10 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBq3-0008Es-7c
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:48:09 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-680abc553baso1138858d50.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:48:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515285; cv=none;
 d=google.com; s=arc-20260327;
 b=q9bREupuBR4QjZVaNSpTGk1zG53m1GhOSIpBx58pOltpl8x2cogJfUVSP9UNT2hYgZ
 mp6acglLVLOlydnChjGweejTHcCBpgwDRUlRs/ITmjFgcn0Ymjc7iKatuBneZUlTSz0i
 5cEYgcpGBbfYZz5ruibQtkdu9giae5CWEeKXzn1qpY9TRettLKzHaCRHLafNzBi2k/0/
 NHJrvnWJ/HlCe5YxXezFJuSdln1lRGQUCmf4ThlND3dWsIk2A3RCFF2vZgwlyZYYum1M
 F4sq+eScE8w/vml+O4oPITY6dMlO/zf+50T94K3wNG2eQwWGwcw48F6e5i87JjrZZCsM
 sW5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zJIaK7htmiJKxpFKPFb9nDef3nkLGSQho+0o6DH0auU=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=sD5Gg64km9MmzEwKa41xW9Sp0uR3TqI44HNUqvrJNdoViQcP4wlxQiG5ik3S6rbbTF
 /aFEHiCI+0SgQOp2qKLCFMGRZptqAaY1Y55YHsaVfoSY8+T60k8xjRGEbAiQAY0zjmyM
 mDoBD0bvJec/12svfJDeJBZ+5mZTUwniZUdEPhNmL/vVQ32lLhO7wU/C8VNKC7W259+V
 uxnI5eIG2F8L/Y8DsSNngSHkisSm99J/dul6Oe6DYr6/xzCWQPLeRMbEaAj6RAxNtpYd
 WFP76mx6DhY5aOd40qndUFagQGuQc9rAE6jp6VITkc9X5s7nTvCxIfM47+HUOanc7NdP
 40jg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797515285; x=1798120085; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zJIaK7htmiJKxpFKPFb9nDef3nkLGSQho+0o6DH0auU=;
 b=HzF+5VI0hVRt+GPDYWJeebj4W+1cZk/7W/iZgJcheiqU70Dh8DES/8gmVFU/suticq
 EpnkX9e6sHneHw582zs+4fXV7DewF4oe1So/Mu0fm6+s6kjJidRfz2P2Zymofojfs9KZ
 igho8fwuoUY8gHT7FRJhixIrWxDoq+sgZhb4pSOfvvANgZ38McCd+lHqqOWnx2RoW3EZ
 91fLK/aY16t4StOz4l79Wfj63xRX0ZoQPbem9XXKkkKVcocA8pMSvTqOd6glYmkOeaHT
 iEgO/dQeojq+4YAZx7jwDywrS4Gf0t9kzSuApdFhZd25J7AdkFMIYQwxGkhSI7zUwWSN
 2Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797515285; x=1798120085;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zJIaK7htmiJKxpFKPFb9nDef3nkLGSQho+0o6DH0auU=;
 b=R1Kw3XF8P0KCEWQHhUWLga18vtPsqYhhsHZGSwpfZdTTl7VTNPnUHtdTRxzL7qxvq7
 faaZ+6yOowuFDfgMpdsLuhN63/Z0G66joYYrpxJmvmllVRC2xNBNuJjDRrKWtdfAZJaH
 QlNu6XIZuHn6dyZeCx+eOR3BZ9Ai4F+3Ilf0gfMIBklmiWlamlri+LKVgaECu2c/zGko
 Fj5qnQ41lP5Uzx1icog7QQrhMgocAmD2Gf01LMdU0A2KbvlnRNRPm+ub3W8GmrzAQtuX
 FTkBqbaHg0WE9WpFNEVYYbvjPL09cjFB86AajInObdczOVBRQsALW+l23fS1TJlwUpdA
 BXgQ==
X-Gm-Message-State: AB4q+uEq5hVxDTDeP0d1mC4OA+25hV5bfrCMnZ7WsjctCYBbibxkuu2R
 wYiLlXIvbEvm9Wx9bj7Cw7RHdWfhsCLjY29fjrNHhoA84UyhnZ3csThFpCGSq7Ey6RenIPoi0Se
 llaN5eN4pGHzH6lNpu97C30OPcL5Y5xvmaYOHCHJJXA==
X-Gm-Gg: AZFdTZef2agBYpUqgaLKJnuKzl/x8FHqxDvtKIuG+Nl3UtlkVZaHQJzNj5neCz6gCwD
 /q+9IYW2jCdVNrzCkbkk4oD4gAgmxSoQKFPBrom+sDfiiePCT1uXVLnqnpRxQoUlTk6siesGzH4
 5tR2sA+gNWW7UvG+Mr/sC3TZL7EDRju0DdvrXkFaiT2QLtzy2s6Q4Fr/ZkldzRPBn4IK75k7rqU
 SJq3JdoXsE40fQ+SbVQaSmYLJdcfLnyYC2y1NrHpFaswZ4yiG9HhzTqn1NYR3aBhiPU5dK16f4L
 eeoE8XDw0wyQY+RxUktvOJrE1YnQyLXwN9wvihKbJprefEjAnUbIavLP6OKdt3IuOt/r6QjH5I1
 Svm7RRTNRLRvc1CTUDeNnY+WeSmGh3DSzp7O5m/VBujz/xIOr+CxH0jBo8Ek7SmMf7+PpEctNIm
 IQ7hHoSXP6fyu7dRWfJEOpYhrb39/QbZrfqLbtSanhhzQ=
X-Received: by 2002:a05:690e:58b:b0:67c:2350:f9f with SMTP id
 956f58d0204a3-680bd60b7admr497309d50.45.1797515285257; Thu, 17 Dec 2026
 05:48:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111104.3402089-1-boxzxd@gmail.com>
In-Reply-To: <20261203111104.3402089-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:47:53 +0000
X-Gm-Features: Aa3M54qx1iTxFJQ5laQf07MXAn3kBuAT1rigrQYS87AzXZYSiDqSH81BV6KVikw
Message-ID: <CAFEAcA84BcuPadFEGxBRYg_Sqgdb7U84fnL4nR5VhTP4n8YEwA@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR
 and GICR_INMIR0
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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

On Thu, 3 Dec 2026 at 11:11, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> When GICD_CTLR.DS =3D=3D 0, Non-secure writes to GICD_INMIR<n> and GICR_I=
NMIR0
> cleared Secure Group 0 / Secure Group 1 NMI bits instead of treating them=
 as
> WI. Mask Non-secure writes by Group 1 Non-secure bits per Arm IHI 0069H.b
> =C2=A712.9.18 and =C2=A712.11.17.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5094
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---

Applied to target-arm.next, thanks.

Where your patch is a bugfix, it's helpful if you can include the
appropriate Fixes: tag(s) noting the commit where the bug was
introduced. In this case that's

Fixes: 44ed1e4b9a4d ("hw/intc/arm_gicv3: Implement GICD_INMIR")
Fixes: 7c79d98d2e4d ("hw/intc/arm_gicv3_redist: Implement GICR_INMIR0")

-- PMM

