Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0923606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V70+5OY5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbU28-0000k2-Uf; Wed, 09 Dec 2026 21:37:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU26-0000jG-9S
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:22 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU24-0007o2-Mh
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:22 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b503e2a87bso17342237b3.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796870239; x=1797475039; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4LJZD9bCxGtQS/xvlnTQqt1UZzFE8Ce+Rb6nnlDQW6s=;
 b=V70+5OY58HAN/J0qMmyjbi1MtOSMMG25XdS9vgetlXr2QvXbzrKDaJQOfAp8x6Jg4s
 h7hO1p7mOWZp5c5k8nhAOf3Fc8CV4D26U09+sijX4GcD4tyTgsURgWESrAHibZ1JWrG3
 oLdMkq/pcX+srt6YQUxxc2xYOkKj++iFlmCi+cb6sueev7TO8C1F+R7Nayz9x7blW6sJ
 UgCHCU//Zm1gHsibzMtdFPbvNacyhxSAdDgF6u9laXHHky7entmFVsYw58TGYuIRQd/H
 3cYRV2zQUOsi4/Jx9s7e55byCh9YvFpt8bNFdg8SKhRyR5j94qLMWXTEYgRSjtWCDafo
 8mIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796870239; x=1797475039;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4LJZD9bCxGtQS/xvlnTQqt1UZzFE8Ce+Rb6nnlDQW6s=;
 b=BpvI0vp2o7AanYLpLhPSxo/7e4JeCUK0JaQvPyuy5Shvp77irQMCa05zh8ao1tP3vW
 0sYIAjrrP+FAggNsKmYdJUiPhFPAovp4Jqt0rFwFycFIdj7/7gY9ubksflp4aE92rHIy
 I7KU2JWMML4hAe58//Auu8K8jymdc3nFVX6bHKei8u8f0xcK/92lJ5vNTovhkW+0iGJa
 9vQ/Trf6ITDAi41wbVguhk+R4fYiwQF5hivcVSF6oR3nImKxuTsGSl8K6JU0qasgrlzI
 MreayMqpaEvL/kF82b9NFCboX8QBrPJdsp1bNVYOOaNYoOnZhrdIUPqxoEltDGMPRYVw
 xykw==
X-Gm-Message-State: APuU4Z/zU1unKDD4y7JznU+1g+nl0yCUAYcdtwaeA5Lu/zL0wIwj7fwX
 kAnjqcbpOWyi5uBnCrIz69P52vuDly8xIghDjTEif6bKy/97gSBESzoA
X-Gm-Gg: AZFdTZdmaTX55cZEerEtrA78VbhqUP0ZEEHZqJhs8HORSxLMTuXR76TR09btY+WDbnj
 ACkkcW/AK6Fj2eQw3GRDkNCkxZh9jHqZGQKMhVhNpKUJD2A8ha0KwQH70ULq98XwwY0t0O3dMG4
 BpiV+4B8GCdPp+/sYp2QQLAA9qOjftp10Jy4qzR/sJ3gBfU17WpSRa5OlW75HiJhL8/czKnqhIM
 uZQAB9tvwCAPBIeZmYLtfoVRUK/1hmc7KsEMBcf4mp+xyJJ7cZUYAA2/oHUlOS3ji8Q5omz+uIn
 IpqcD4hnjgaj8jKpajlU7KNr14CdkqUjBYow4fwLOAuzLh1VrTNQHAXTSCfl08VwJk6Q8oVSSPE
 h3vBDTVOl1kytWjAfyeHOQE7GiRHUdQBfTPGiVYPs28+shxZZag09kNVV7R4/PIOxT1Q0GQhH8Z
 zruxJJFlq3/34Vowb5u4x1/7MgqvzGKap+lB+wHjNko7jnIqbHYU49+F6eogmtx6/xoYN7P6B7X
 OPSk1aV9aF+ByyCr91PKPJYo17vRPoVVgY/+XjxWYO76EvsyvEOltXo0IBRzTJBDhgz54ta1/eP
 MQV3DXfW581xqMPMEFlXM2xRA4q4FCPg3b2vrpzsUxUfJeLNmaI20XbuvnnVLT/vZhlvbnppyvm
 1FEqYJvDgXotWvR1TRGEt6SGQQdlNI7FBhM8TZ7nC8A==
X-Received: by 2002:a05:690c:f15:b0:8b4:cd96:e2ea with SMTP id
 00721157ae682-8b735afbb08mr22470277b3.23.1796870239281; 
 Wed, 09 Dec 2026 18:37:19 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7364ea8f5sm18208837b3.5.2026.12.09.18.37.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:37:18 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/3] target/alpha: Fix FPCR exception status and underflow
Date: Wed, 09 Dec 2026 21:37:16 -0500
Message-Id: <20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDA0Mj3cScgoxE3bSC5CLd4pLEktJi3WJd0yTTZBMjcwOj5LRkJaDOgqL
 UtMwKsKnRsbW1AJrA7XhlAAAA
X-Change-ID: 20261012-alpha-fpcr-status-s-5b5c42702cfc
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Matt Turner <mattst88@gmail.com>, 
 qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2508; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=AaI5U0ZrYmX5a3HJsuTD0Gpmlxry55NdvdMCOlInaug=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlBGJYjXsOeLa6Vr5Y4TbZtt2u2nJ2RbvqV+alrVKXv
 v1bXHCh4yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK5xW8/w33f58455c8
 UXHVlyK0ms6Uz+jgef3xok8Vd016umPFob9ozhn76C4Ua3jHD79/sXpy4pEHors03+BqMGl7nxp
 l9p2xe08gMA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112a.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for the FPCR exception status and for results near the smallest
normal.  Patches 1 and 2 came from running glibc's math tests under
linux-user.

Patch 1 makes insns with software completion record masked exceptions
in the FPCR, as 471d493047 intended.  Without it FE_INEXACT is never
set for -mieee code.  It applies on its own and is a stable candidate.

Patch 2 drops underflow for a result that rounds up to the smallest
normal: Alpha does not raise it there and softfloat does.  With a
denormal operand it keeps softfloat's underflow, which matches the
kernel's software completion since Linux commit b74843b38da8.

Patch 3 makes insns without /U, or with FPCR.UNDZ and UNFD set, flush to
zero after rounding.  The hardware delivers a result that rounds up to
the smallest normal, and flushes a tiny result to +0 with underflow and
inexact; qemu flushed both and raised nothing.

Tested with linux-user.  The cases in the commit messages were checked
against an ES47 (EV7) running Linux 7.4-rc1, and tests of 54 cases near
DBL_MIN and FLT_MIN, with the FPCR set directly or through IEEE_MAP_UMZ,
give the same results and FPCR status under qemu as there.

glibc's math tests (make check subdirs=math), run under linux-user:

            PASS  FAIL  XFAIL
  master    1401   110      1
  series    1511     0      1

Nearly all of the failures on master are 'Exception "Inexact" not
set'.  The XFAIL is test-float32x-float64-div.  On master it fails for
missing inexact; with the series it fails only the four
div_{upward,downward}_double cases that glibc expects to fail on
Alpha.  The math tests are built with -mieee, so they do not exercise
patch 3.

The tcg-alpha-linux-user suite has six failures (float_convs,
float_convd, float_madds and a plugin variant of each).  They fail the
same way on master.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (3):
      target/alpha: Record masked exceptions in FPCR for /S insns
      target/alpha: Determine tininess from the delivered result
      target/alpha: Flush tiny results to zero after rounding

 target/alpha/cpu.c        |  7 -----
 target/alpha/cpu.h        |  2 ++
 target/alpha/fpu_helper.c | 73 +++++++++++++++++++++++++++++++++++++++--------
 3 files changed, 63 insertions(+), 19 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261012-alpha-fpcr-status-s-5b5c42702cfc

Best regards,
--  
Matt Turner <mattst88@gmail.com>


