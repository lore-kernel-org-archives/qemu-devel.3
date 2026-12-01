Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB19606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PID6ubZI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNzY-00066r-4j; Tue, 01 Dec 2026 08:33:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNzW-000660-R5
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:33:54 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNzU-0007wN-JT
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:33:54 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da62357acso1691488d50.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:33:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132031; cv=none;
 d=google.com; s=arc-20260327;
 b=VY4ci+T50MoF5UWplS+PKi90vdTjnHRLzC7gOG1Vl+kU2+itzSxnFh3LFRGxjlj5dm
 iyZQk1xWqybSgO4r3DVD9KWn3XWcgdUT3/Iite94mgyEqC4sDVUeyJ1P8k5OFwdFWPGh
 1p5HNZnmg6/M9XI1sQEbXpxcRjUSaohCZCV8FJELydV/kd1Yiru5Gheo3OFpG1ZlI832
 MjE6T6StaDjPK5D0HvmtRs730yLY8ToVHLfWUCTS/kZhmsjXQCZ6bOuxcCMJV4T3ep9M
 3Z1qmrd1LHEo20XHOzbK91RtpEPkDb06q8GFlrI+ixJt3zIRMh4Cz74b+TidMDso7lZn
 tl7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fR0UETRnSMs95I7Nww44auYZkEabL4tNvt8JXDhcuRk=;
 fh=7k27nEIy1q8/1UeAqbuq9ps4/oa+CQt+Pmi0vqZ7geQ=;
 b=XPnkVO13IyNu7SL4vo8SxulCig4EiBS+y3oHi0nFz0PTGYKZJWGIp0DNYQEq6ctlgb
 fAgzFden5IRKeePDizb/FKswsmZmDoZhf1TtOYxv6zYuRHxgCJsgUFcNshJ2PFkM9wFD
 lk2kLhyONppNg/DKXBiaN6Kd3hIWb8nLJ+nJdmu2sYz8EZxkAoU7QZ0E4C0FEB6SoOqf
 d8zh0Jr1RJeQzv/bvE5/Yfx/m+ikoJSZXMzrL47ilL4AFmaw1D32YqmAhgw29MCSoykY
 g+/THQV2JKHSRoJWIDwL05ELkZ85e3TneMIPlbN0nNe5clu6RTj01IbjwIbQTIsLiY4v
 b2dw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132031; x=1796736831; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fR0UETRnSMs95I7Nww44auYZkEabL4tNvt8JXDhcuRk=;
 b=PID6ubZIyzsiYOZZzYxLwCg2ApOVwb7Oe5ZmGZih7tMCp6mD8BftN26UHrI6dWW6Cs
 tdhIk81uz8kOfQJTDZFP7CC6J7sxyaU5xFsTbHj5DThzuCX8S0ozgTtajjncQDjX/476
 YC6XgJnqHP6PSVWvD7/cBsbrR+pHZ7Qk9XSQAMWDzSTJQiljIMGEPcYbOu+z4QRlHRcI
 pbbO8B32ut8pRamcabbJa1NxVq6yivXtqPg4wmbzSeuSjiaprNMfPbuCOFkAWJYLyUZS
 vcp1OgXz7QdC8QjcYK3lPXmqvlvekGcW0RdiAu4GJcYhxj/g4Kid6005wfxtZ9OC4ERj
 8ccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132031; x=1796736831;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fR0UETRnSMs95I7Nww44auYZkEabL4tNvt8JXDhcuRk=;
 b=oR30EAvKzU2V1qR5J36SU7fOw1C1dCtyAorhVLFZEN8wxvYHVu+dIFX3eMbwJiWVPw
 1oRVBr7FNwpfeSMTLeEun+seYw0iv64nKUriHbbZd/rNkilxM3g9aXWbozGbpCQLtzzH
 1O0RjprC0j0CPNayLTQklZ+NxTA9q/Pkpo3jHG7TIW2Upz7vSXqphJ+8eXOfUirzFzLy
 8+xuTveehZuqfwWSlm1Q8bUwWKNqkf/QhEjkpwjLoDD0NMa/AS884ZKPwH9lVF/kTUW+
 uyvgXwj6LHlPh+cAB2md/xqaXUadWhpbMKbkr5sXmE6FP1MUzIqtR2hDZvTrBOwcCaJ3
 Qg5w==
X-Gm-Message-State: APuU4Z961ZuBT05xrQxi1uqXBSwVIfAiUpYf3aucj2Ed7eyL9V6ayaVc
 q78VkASx8D3mpGFyoZnMwxLQB8fBCtRTfNcu2w/T6YHFfTT2B0yiAEDV36tgEXOlwZmhSQ7TkQd
 HPZLGKWQxZhK5rY09TQsPsAYq0IgobDc=
X-Gm-Gg: AZFdTZe45c+w2cT02rPTLaVZU+sC5+53bo2pwPATMwq5Dm5hP0jXokedgY5WlLUtRnK
 Z5CbUyvLDgo3koaA4/Okm4yHX6Sx4/RmeEgGKekhX+ruB5mPjOglnHfkcjJ+pN6YsIrCyUVs9SB
 5nR/nI1Rc84zkwTZ2wGK00w+6LoXMVIfGcfBHd6nNAhJ6yXq9am38nQkez1WLMxtjObElbkPtCR
 8CnDbQ1+N6SzbvZMZyohzpFYicr/0uG+EhUZJltLwEs0bOrpZ+j8Vb2sK8xQ39I+PqHBo/q5q1y
 t56tjtdefxdXZX2D4eZHYnWUBWRXFCKJk9UCiYuZrHHKTfBaPPN39dKLChzjHWzMkVEVEYcGKjX
 GOyyIKCCLEL+42F2h6wS9oU3Duo1/T0cYaCZbGXK18AcnznmPoHxL9OwDm+GQLCEWxHQ=
X-Received: by 2002:a05:690e:d42:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-67df42c47a7mr15007072d50.2.1796132030996; Tue, 01 Dec 2026
 05:33:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
 <20261130-ide-resettable-v1-1-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-1-b4601db78a8d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:33:38 +0800
X-Gm-Features: Aa3M54ouwXfZ-k0uLoz6c3w-44wp9ZZVNdxmoxruLAmWk30PWbgbL_wDvcIDoM4
Message-ID: <CAEUhbmUuBa0PtJzLZFx+D8evBjanc+X6=PjKh8FVuWD0_tCrVA@mail.gmail.com>
Subject: Re: [PATCH 1/9] hw/ide/ahci-sysbus: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, John Snow <jsnow@redhat.com>, 
 "Denis V. Lunev" <den@openvz.org>, qemu-block@nongnu.org,
 BALATON Zoltan <balaton@eik.bme.hu>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 1:41=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> sysbus_ahci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ide/ahci-sysbus.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

