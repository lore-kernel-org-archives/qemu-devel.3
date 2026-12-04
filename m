Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC623606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vU5ckCnS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZXAC-0006Pa-MI; Fri, 04 Dec 2026 12:33:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA5-0006Ou-GC
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:34 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA3-0003Rj-Sb
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:33 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-170135e43c7so2394857c88.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 09:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405610; x=1797010410; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UD+RSzky57f1579vOY9g1IqC/tRDZSm8qD8QmkMSEbo=;
 b=vU5ckCnSq5CPPhdX4y6bufCOvnyirrSSimeiGik4yQzTYUkojYBVvCfpn91zOp5FHw
 DWT8yq1P4+vodUMSy3uhcIJp2HLs6BzSA3BwshX3NuhJ8G/nJo1r21l/KsGcBNnUSRQ4
 dcXs1uPfw00oGTIWjToAyIHbWiz1dpYsJvbSvpS4ONtdv4PMu9I3dMuu5KEbzhgxxTzN
 gXg8GuZCC8tSm+gOWWxuJqOkzBMIAc3e1hqDR8muQcWI8f643yNVWJz+NXcpl8EKTH7b
 kZJ7mjHO6e6LPcmWnV3Z5X8Ks1R9lGwMw4gOgvqoHHFMNuBf1675s8CDURowfKLFUmuE
 uU8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405610; x=1797010410;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UD+RSzky57f1579vOY9g1IqC/tRDZSm8qD8QmkMSEbo=;
 b=v8DrugKkL5KL/dNdTpMeO3NCvyWN4Y7+l4A57AKxPpVPDSXEoWS1czGtyX6f3Rw007
 Jxn1EfavIkXC56NL70ysuw/rjrqq3w/8oroF5nez51hBpm6wlvy8RIN23FnpRb+eb+LT
 QTrgf+A7B0Ha7flVNvqOgVDNjzPLc3L3fE7KMHr5akYwBP+YYmqGjPE6VPKceFfvm6ra
 pS2CPAvm/bXl6pORhs8XDt1VM4tfxpWOij/1mze/HrRy4pxZHppj3UzX9pzW9NBOREEY
 Ruz/MbnBLcMuZtUZvFZ85eNVz6i5uDy9CxucR2xS0uZMbU/YIf5OSFmJ2curb/CduFaP
 DvhA==
X-Gm-Message-State: APuU4Z/pqtMchLCKudndYCLI/wZbTvkukD+Ca3eGz6YpQgxHFim+/Eg/
 9KbVQmEk4rFel1LkPfwNTIZBY4pJ0142WeaqIZ+g+RfcR84/SmS2dD5uYLnwD+etJm4=
X-Gm-Gg: AZFdTZdLwgEK7JsU3WpkvaAEH8IWO4FmXamWDtwHEbfK/IVRHzNZppqTVvxlV88W3Vu
 ORecJSWIGnbix+SpI9JKw4uts+R6eAHT8mdVHl00IICI5Zt5YZGW4en5WPnr+sEieHJhV2KRhdh
 CyllxrKUEXk942LVt/18Ix2NAHy9+KdWZOazysB1dWwKhOgvLfmAyUkOe28WolEl3S3Z/QMV+pw
 T3knw8LTE3H9L3P+BEJ2oLjQeCRnAScJJnTa2F91ZYSJ5jui/GKNfJJ0tDzqoXexWcVm3iJGOFP
 XDym5dJviUxrN0hW/tN7JYkiszO1D5eqmpGPmn3H9FJTASHgAInXBCP7+F0HY5j4ohZDNGx5ZYR
 cabrxO6v2oOMrWnjxN1YsmCCjLKntfg9+wyG8CFslOtv2imvjTXZaOTdTbexBlCmKhxKJp2sz8f
 kJNYrM033rqg5aDfOMFLJKdGSqP/8UBsn954CNELkXlHmLm8PUN/liazNIyQp1lxqEMhI+3u3mi
 mePkXnoSLSrgEB+yaXSsBu7JS5gDk8KPIiu/MwfcaYzcCVxEja43bmkv0e69D78EzDcTFR4mMm8
 e4bo53fC7AwWtqeCr+kkxR9iL0d+ao3qNSRuJjaV7juqPUWrmCoB7MS/elOnqQ==
X-Received: by 2002:a05:7022:f903:b0:192:e5a8:6bae with SMTP id
 a92af1059eb24-1b5d71241bbmr2404335c88.40.1796405609747; 
 Fri, 04 Dec 2026 09:33:29 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm8776562c88.1.2026.12.04.09.33.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:33:29 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH v2 0/2] target/arm: Fix Outer-Shareable Stage-2 IPA TLBI
 instructions
Date: Sat,  5 Dec 2026 01:33:23 +0800
Message-ID: <20261204173325.2007500-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x122f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This v2 series addresses Peter Maydell's review of v1 by splitting the
two independent fixes and adding Fixes: tags to each commit:

1. Move TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS from tlbios_reginfo[] into
   tlbirange_reginfo[] (Fixes: 7113d618505b).
2. Wire TLBI IPAS2E1OS, TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and
   TLBI RIPAS2LE1OS (plus their nXS variants) to Stage-2 SoftTLB
   invalidation handlers instead of ARM_CP_NOP (Fixes: 575a94af3c11).

Tested with the 5-case bare-metal Stage-2 IPA TLBI reproducer from
https://gitlab.com/qemu-project/qemu/-/issues/5093 (15/15 PASS).

Xudong Zhang (2):
  target/arm: Move TLBI RIPAS2{,L}E1OS to tlbirange_reginfo[]
  target/arm: Implement Outer-Shareable Stage-2 IPA TLBI instructions

 target/arm/tcg/tlb-insns.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

-- 
2.43.0


