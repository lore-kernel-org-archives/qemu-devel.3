Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BDC606A6A0
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mm59N1mf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZttl-0004J2-CE; Sat, 05 Dec 2026 12:50:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZttg-0004GD-Rh
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 12:50:09 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZtte-0003D2-Ri
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 12:50:08 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so16678535e9.2
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 09:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796493005; x=1797097805; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iCi0A0lAE3t1z5cf2+asASYihZ1v59KZZJIbZNRDVb8=;
 b=Mm59N1mfTPmMZ6mrvPZWL0HJA54uShDgdt5xEDE7xFUmvYl+XokNKtV+W/0fzpgfBu
 ZaWuWFUco05D6WrgXebybMwckbQi56gGE6bUmF8hE4IqmlGGKuVT+qg5JR8yzTTijn7d
 qWQJQRHf8PuckTA30WeHDMaX3WA2/qCOsxvbCK/RUeM3Do9exxPZPve2FPG77zzfiFyb
 eOOSfRatFuqxbop7cM6/JdhJnJwNFvlw3vulnu8IOmn8gLaoEQ41FN6rImAqdK/OKNP+
 wL6QgjVmcW/WmY5Sp/AyBHgg9Qswoczsv32DMnzImVvCWSJBVzXyWwSwDUXn4a5D+N7z
 4sRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796493005; x=1797097805;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iCi0A0lAE3t1z5cf2+asASYihZ1v59KZZJIbZNRDVb8=;
 b=2hu8qIPwsSBdKKoxE+gAsLIL4PyoUx8mnTHaYchYakSyhPYLok+GLxMohHNK9kGN98
 NGmLG+NWUDERWs0/HCaK+4jRv5x1WJeSLtujZqIMVFKq4lqXXvFFC9A+OOcbhrAAPe9v
 EdPORxQIUICz9zSUcvEADvDauYs3axU42PaO+2IV80kyzkm4STJtuNzQlW4KE5FBCFXw
 Zyu5E7NLS+RuvZIHXBNLq8ydE4W/lizzSfL9O8dRVxbyVy1a5lXx0gYXtIH/aTD+rr0a
 UNWUwUdbd+LhxdZrlwJ/JH0g2/3cQRG7Oi/2D8g0xX55QYyVsUG/1mU5OUKXQ77gEKRI
 aQtg==
X-Gm-Message-State: APuU4Z98UWGWFZr4Qw/469Y66qcRJIIZzoMD+RFvmVygugBEzFoepCbI
 EloFFexV8VpWqvNd+KhkYC2QSZp1TSkSVsbxtJzPP51nhRWBy0PNCO3Q/dBNceMMzLb8bA==
X-Gm-Gg: AZFdTZcANyHd4tCZ9tEJ1Vnxc+BjipAszP7XtWSg9gPZnZgNRYH+hUUPbCnIgw9zhnI
 CXUYK8QVEdxvM7Hw5lLW7qoFh4rF0JhuWbwqvhzW7wCIQkUcwU91mshaUKCbjwnJQZ8aLIbaog2
 14hY+ln9z7BVkKnrHhEXbaZU1YoyQGpLtSJtrHhkAPHJuMYG4BNk/ZwJW5qUqW6eKVKUzCVNfLj
 S5L/98lLNRVDNm54m0eGxW3zFKg9BzqhzlaFs1bY877IDnoJm9fv5jopQzlxPDyYILbdLvS47lb
 9F7RNxTgsWcw/+1gqoLHHjKIzskSy5IN24B3bd0oAjzLDoTtA4T4qklRlGAIndAwtUkwkswSyWi
 0qAt90sIEUaFmHiwPnh9pqccCrzgDYeNXoSQEWisYJK2m94FQbLt+ZZtdno0dwu/82OSXZTvaK4
 qqaVf1Z1V9Tf9vdymuwBHz5mwtRRwt7+AkDRx7S6oKmJutsNp8DoU2kLCbMKcv4AG1CkjFJ9FrR
 MDar11O5xBmRMlq2powmd5jcuiloiGnqIDxiNA8dpL348XEYEbZz77gOq7R1K1j+vQQuwBZ4HIU
 d0/x/5oxa3BOCeoRFf7dZtU4Uojx+0/URv8Yn8BHPGiDw8wRgNXuDdyL1aVCeuU1dh360P47Fsy
 q03a8
X-Received: by 2002:a05:600c:a4e:b0:4a3:5a91:5f61 with SMTP id
 5b1f17b1804b1-4bbeb879e53mr110072215e9.14.1796493004686; 
 Sat, 05 Dec 2026 09:50:04 -0800 (PST)
Received: from DESKTOP-ECOGLG7 (ppp079166142084.access.hol.gr. [79.166.142.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm11513443f8f.16.2026.12.05.09.50.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 09:50:04 -0800 (PST)
From: Nick Sampanis <nicksampanis@gmail.com>
X-Google-Original-From: Nick Sampanis <Nicksampanis@gmail.com>
To: qemu-devel@nongnu.org
Cc: Nick Sampanis <Nicksampanis@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 0/2] target/i386/tcg: enforce canonical address checks for
 WRFSBASE/WRGSBASE and WRMSR
Date: Sat,  5 Dec 2026 19:49:51 +0200
Message-ID: <20261205174954.1453-1-Nicksampanis@gmail.com>
X-Mailer: git-send-email 2.51.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=nicksampanis@gmail.com; helo=mail-wm1-x331.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enforces canonical address checks on 64-bit WRFSBASE/WRGSBASE
and address-bearing MSR writes in WRMSR, raising #GP(0) on non-canonical
values instead of silently accepting them.

Per SDM Vol. 3A section 4.5.3, the two checks intentionally use
different canonicality widths:
- WRFSBASE and WRGSBASE check paging canonicality based on CR4.LA57
  (48-bit under 4-level paging, 57-bit under 5-level paging).
- WRMSR checks CPU canonicality via cpu_x86_virtual_addr_width(),
  independent of the active paging mode.

Patch 1 introduces the shared x86_is_canonical() helper in helper-tcg.h
and uses it in helper_canonical() for WRFSBASE/WRGSBASE. Patch 2 reuses
x86_is_canonical() in helper_wrmsr() for LSTAR, FS_BASE, GS_BASE, and
KERNEL_GS_BASE.

Other canonical-checked MSRs listed in SDM Vol. 3A section 4.5.3 and
Vol. 2 (DS_AREA, SYSENTER_EIP, SYSENTER_ESP, BNDCFGS, CET SSP MSRs,
RTIT_ADDRn, and UINTR MSRs) are left for a follow-up patch, and CSTAR
is omitted pending verification against the AMD APM.

Nick Sampanis (2):
  target/i386/tcg: raise #GP(0) for non-canonical WRFSBASE/WRGSBASE
  target/i386/tcg: reject non-canonical WRMSR to address MSRs

 target/i386/helper.h                 |  1 +
 target/i386/tcg/emit.c.inc           |  3 +++
 target/i386/tcg/helper-tcg.h         |  5 +++++
 target/i386/tcg/int_helper.c         |  9 +++++++++
 target/i386/tcg/system/misc_helper.c | 12 ++++++++++++
 5 files changed, 30 insertions(+)

-- 
2.51.0.windows.2


