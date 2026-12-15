Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F94606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqEVRmjS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVis-0003h4-D0; Tue, 15 Dec 2026 11:49:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdVib-0003eE-1V
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:49:38 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdViY-0000t1-Ag
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:49:36 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-170135e43c7so1394099c88.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 08:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797353373; x=1797958173; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FyrPEtrqEwF0PVIuxZ2QJkFTrT1fUBHOHRQyVkCVO0Q=;
 b=HqEVRmjS5MVNkIJZVHqh5SYuKV0kRK/QqeFTdNV8/GbmZH77sfVW6YKcA6JMIz3zpP
 ch/adL/VOzMdghoGIxE5CH85LvMP++s4jlSa3SSWbFngSON4bv6EyI5fY9npwR3IuGBe
 Ryb/JD8z34bNY46ZUn/EzRCxYVSuFrv/neuK56GuN5MGz0l0Zl2cWTSQM+3tD9QOkik/
 xUkgVnk5gYEFbqvTm3l24GHR1pV7vWeVT8y5eXU2KtX79bg58XUlY1sBTMa8/zGptCbe
 lfOWXpmKOi17HOeqJjXma7R11kFnMYHzHVQeFIO3Ibnj8iSLLBKrePrC5+pHypNPLGtq
 JYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797353373; x=1797958173;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FyrPEtrqEwF0PVIuxZ2QJkFTrT1fUBHOHRQyVkCVO0Q=;
 b=OO3mrD06NXMz7nLYlaZexgMWHH6LJaU+AY3zldHmpQFajMDa91g2uA40tAXeXqv0XL
 E/dPq1fJhDgn6+Bn+dNq2noRjqXUtndsV6MQML3cFv6GumuTHwNO4503xxQX+SVPo9YN
 IDQ1ucr2aYH8NrfqlAfqXbbp2tp7mx9SvxcYiWcSwOc/ebgy92rhLubNKZcuYmLTOgWp
 2NdO6kknvExygvRKuIUTYaz3rVfpILBM+gmaZLqCh5dQ0L6MV5NR7QRVBdNToEiKQML5
 Ai++k1KK3FTlJthvqP9PunJpuuX48l/zaiASx2WF1nSp2hEsOjAJr8gOg9D+ejqW3Dd2
 wQVg==
X-Gm-Message-State: AB4q+uH7+7MEWYr4YHW3oNF8c/HZt1bQU9a7d+FeNZ0/JSVC/ejxzdVq
 oKynSRhlOacDK61+h2LhbYCaOejzbgul8yS4EvUuUDqK7jy5nS1BOdx7qpl7vUYoEqM=
X-Gm-Gg: AZFdTZcKQvx6vpw0Bkj8lWtK9Py4HlwIV+0u6cqoaJL1yKL9Fgjmmcz19n/vJzDTZEA
 H8m1bqNm3JmQatTyei15LQDiTkLY2AnBwlWn5brA9MoajXyEqG9Vr0beFXEXSUdOQUmDCEoFZq+
 Pd0IMNYyr8Chj4tilg8nkVAxg1tQcqulxDR5ZX3GPbCS32LGXN50rwvueD76pl9zf3jPLfvfkLK
 dgIPJKrRWbuBTtCS+CEplvRDEIdbfWed1I3nJ+JEAyxFhjmb2X9p+A8KEcrjf2GaSNPNyjPxT1J
 PVVU/mk7GwKSgQxRvzB6nAloqnVp7KIkjJp3kCCJkCz/VZsPP8VEKyG+I4b4WbiLpYMNfCOxh42
 19f+4wcJQTfTzqcf/sweixibEjmeIthZlVXMHRU6Y8EuJ2rhJqmnxLqslBmSa7hTrLo4KxOcLbC
 CX/Brgn5KGivaf08kh1nT1QrBCmaHGsjZLIwfU+4WKyaMj/BHe1E4erDQ6KJNhXHcOphrO8A3L/
 04QMFIsQpuqRXDHfoD4AzmgPs7DofFmjHTMCZ4VBIReYKraK6qNuK0qzzZgVFpQqEJOt0njztpx
 4aI5fC34qWDM2Eu3dSTlSgxZOoq+bAodZQ8ZiP/r8MyUnxE=
X-Received: by 2002:a05:7023:c9da:20b0:1b5:b1a2:9873 with SMTP id
 a92af1059eb24-1b8595174c9mr75549c88.25.1797353372532; 
 Tue, 15 Dec 2026 08:49:32 -0800 (PST)
Received: from [127.0.1.1] ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a59c5sm5084151c88.7.2026.12.15.08.49.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:49:32 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Helge Deller <deller@gmx.de>
Cc: Laurent Vivier <laurent@vivier.eu>, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, Alex Bennée <alex.bennee@linaro.org>, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
Date: Tue, 15 Dec 2026 16:49:30 +0000
Message-ID: <179735337017.1252873.11076477091730662975@gmail.com>
In-Reply-To: <20261215164648.1250646-1-takano32@gmail.com>
References: <20261215145809.1172873-1-takano32@gmail.com>
 <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
 <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
 <CAFEAcA81naW_DUqKesgepLU1z4h4xtyhHRojurk2SSagQrmigg@mail.gmail.com>
 <20261215164648.1250646-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: kpatch-send.py
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=takano32@gmail.com; helo=mail-dl1-x122f.google.com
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter, Helge,

thanks both for looking at this.  I sent a v2 that rewords the comment; the
patch itself is unchanged.

On the ordering point I went back to the kernel tree:

- The asm-generic header, used by arm and m68k, lists msg_stime then
  msg_stime_high, each unsigned long.
- arch/mips/include/uapi/asm/msgbuf.h has its own copy: the
  __MIPSEL__ variant lists msg_stime first, the __MIPSEB__ variant lists
  msg_stime_high first.
- include/asm-generic/compat.h lists stime then stime_high for every
  compat layout.

So a big-endian asm-generic target stores the halves the other way round
from a native 64-bit store, which is the m68k case Helge mentions.  That
is separate from the alignment: in all of these layouts the field sits
on a 4-byte boundary on a 32-bit target, and that is the only thing v2
changes.

I have left m68k alone in v2.  If you want its ordering fixed as well,
say so and I will look at it as a separate patch rather than mixing it
into this one.

TAKANO


