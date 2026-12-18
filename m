Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD22607A91F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATygb9m9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZf5-0004Qh-Ay; Fri, 18 Dec 2026 10:14:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeZf4-0004QZ-HX
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:14:22 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeZf2-0001Bu-ON
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:14:22 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-680b0717916so2114500d50.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 07:14:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606859; cv=none;
 d=google.com; s=arc-20260327;
 b=FJAqSJSbWC1mS0a+VmwNGs/uJu8rTmj/OUn/P9XtSM+T7u4K+f4YB3rc2GxrhB9gse
 SehezxGCBrfeFiP/qceE1iATXddKLHaiQa2qfgN82bcuGuBGhjJdvtmtRuJ76DjAN8I6
 qBsyjlEoehyXOnHQBhyCMjP5fQLOi8ZYiFymsyyTdVQq5Ist2YHDGh2YgsH/9VRkS2ft
 qEStPQ266n6KQR87OfncvfQwKK4dic3crbShS9eR6PbDxl2qa280dzZniVHMt8iuCUxB
 4iDhtUu9pY3Fd4H7TWdkVj2jRoqbx7ULp5NCQgTmH4nDKAnCkzUz9UKBL65dOrckjRfG
 pddg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=wcxouf4Uds/t9p8LLitqaB5ItDV4HUi8n9fpyvc4F0Y=;
 fh=7R/RZGD+m7OAV6ynsYAfWZ1IG1hYR0cKwZ0GYuuX0rE=;
 b=sR5ZBfnQjFx4sBCDizAO97NdDwMAm7VxGPuTe4weHn0QY2nTDL1cLfa00erdJ4UsQE
 hII7lrTdmmr9yzfOqO/qHzOegTztH4sFI6JcuyVMip7DRmc2Ye6l2EnIPiZAEjj0aUVP
 DCNvlFGjfnNy4V3o6BC/UrGoPEf6cJTFRJT9blLKdTtjzCXpGuNjLTqSeWQ6typOyop3
 DOrHNsN3FyS6QpF3CAUvtbqwCEOVWtYyppYWdM0FcCeGYM0G7c9pKnMxWAdI2+CNM6pK
 yow1EaPOQ6dzPqEbgGRYjVwt5escC6UuwMLQE6I2xhzs6XGYyyfgfkdBZL1gM2STtZvA
 /3YQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797606859; x=1798211659; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wcxouf4Uds/t9p8LLitqaB5ItDV4HUi8n9fpyvc4F0Y=;
 b=ATygb9m91POGdENWT/cR1pbPdUd7YEzBpx4kmse2dzHXbtNdgcoqGXpXtlc3SaFdDv
 2BVol/JOInKhs1I9VHlND/dYi9k2wCTAWkaVmumPqyyBmMpbal9A15KLsfsRk+LBdJ44
 0xsa9llhHSXHAJpYkHa2s53IITbd2oMqw8SKbFmOlGIXA3A7U3/Y67uQhz6vgQhtl96I
 NMo0yj6RuhjHs8CK9dLgIFkBTEayVJaACuqZWlM5BebrDfka8HHvLbB7+c0jN7RqwTTN
 fas2D12flK4MEh1ieWoKlPx/333JMN5nDasAiPaxyKTUqa20L0YPjfyTUdm/oAnVEfWj
 XBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797606859; x=1798211659;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wcxouf4Uds/t9p8LLitqaB5ItDV4HUi8n9fpyvc4F0Y=;
 b=VmMgsojnJX/opEd9ia6R6J4j3cgdkzvraKuUpsBRbivJ/OSidIvDTKrS3HZt+IG0Dx
 BqJhw+eLAVdIzIg7IDD1MhpTI7YAJXZdUfVg9BZ9hfUsafN81wmL0JnV5z3F9hwAZeL/
 VZA4TnrmbrDcvLyqbJ4f07xcuflagXrKd5S8pEKyaENG+Xs5fLjxiFz3MqHBuft4u/gv
 RHw1DaUjU68xog760xlzHKx1WKKJZvTLBFoqyTah6SZOvdWfKa9hHRWttQCTKscgxozI
 8kgFQ6aTmYWDt9/wYajCyrE5+K2PcunkkS1tOBAtnpWRuHVh9fTzUfU7Dwul7q3d1JbA
 ushw==
X-Gm-Message-State: AB4q+uF478GSjIvcLrJXRVFYLey0305v0rX+qXkME/uKk8hyO+7tMw/q
 1jiQ3tqoSJGNzP97LNsyayfLoNdDv8M1D4/1OU4PQfHY6/KTGKq9twcjCn7PIsYoe4uQdhwtSIZ
 6S96m14fXrxL7sc8klkEm6J7JCA1l3rPyvuDF3xmrew==
X-Gm-Gg: AZFdTZeUlamRTUrlcOgOwEHmMt4E1jso3svgRsWdetXVFM30/bmGD86Mol3tG8va3tO
 em7aJYCulVUpRVIfVm7Ziirefb1Il1yqGztwJt94ZN8x7nwfan6IZO/EBxfcCAU19fgm+5Ob2+H
 J+S5C2y+vwbI/cDXT0ik9cxFeZj87OzK9JOsBGjsLW2hqljAv6E94Lcd2PmNPbwHOi3JyCERESG
 CqPv6u5Xwfb5b87x75whkmeYJzduA4JRhk+NGn8oaKgTB1SgmEWiE1ngqumAhApvfWi3hwiJp7z
 fMU7zJfI5S4lkmTLsKs9Aitfzld8tafHH1bA0zweCnsK1/EQSyFPNNnBCEBhEHIX8BTsHv/9Tzo
 d2TZUCfJx2ptNjnq9mGWYspZvrBT6ZYXVbIJMDpRrz/zn5AEKad7FpybRBP2frGtjBIZ+qaVb9k
 TAj/53bGY5II6SwWRfvfG4M1PqkREB6aAc/qRQi+38gA==
X-Received: by 2002:a05:690e:47da:10b0:67d:a3f0:7da3 with SMTP id
 956f58d0204a3-680bd61880fmr1428087d50.149.1797606859261; Fri, 18 Dec 2026
 07:14:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797505880.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1797505880.git.qemu_oss@crudebyte.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 15:14:07 +0000
X-Gm-Features: Aa3M54rjiVKhnzpuf8OPe6kYYxBKYGzNIeihRH3c-QN2VZVJSkI6z2PuDlV0-SQ
Message-ID: <CAFEAcA--QjmKaZaDutpWUf+wdLdhtAv-mkd9jz8ZXVfefUKGBA@mail.gmail.com>
Subject: Re: [PULL 0/8] 9p queue 2026-12-17
To: Christian Schoenebeck <qemu_oss@crudebyte.com>
Cc: qemu-devel@nongnu.org, Greg Kurz <groug@kaod.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 11:20, Christian Schoenebeck
<qemu_oss@crudebyte.com> wrote:
> ----------------------------------------------------------------
> 9pfs changes:
>
> - Hardening against export root escape attempts (as follow-up on
>   CVE-2026-93834, already fixed by fe9e30899ff).
>
> - Optimize CVE-2026-93834 fix fe9e30899ff (by reducing contention).
>
> - Tests: Add new 9p test suite test-9p-internals.c, which tests specific
>   9p server-internal functions by calling them directly.
>
> ----------------------------------------------------------------

It looks like this pullreq broke the "build-docs-and-tools-debian"
CI job, e.g.:
https://gitlab.com/qemu-project/qemu/-/jobs/19097028522

FAILED: tests/unit/test-9p-internals.p/.._.._hw_9pfs_9p.c.o
cc -m64 -Itests/unit/test-9p-internals.p -Itests/unit -I../tests/unit
-I. -Iqapi -Itrace -Iui -Iui/shader -I/usr/include/glib-2.0
-I/usr/lib/x86_64-linux-gnu/glib-2.0/include -I/usr/include/sysprof-6
-fdiagnostics-color=auto -Wall -Winvalid-pch -Werror -std=gnu11 -O2
-mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE
-fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=zero
-fzero-call-used-regs=used-gpr -fstack-protector-strong -Wempty-body
-Wendif-labels -Wexpansion-to-defined -Wformat-overflow=2
-Wformat-security -Wformat-y2k -Wignored-qualifiers
-Wimplicit-fallthrough=2 -Winit-self -Wmissing-format-attribute
-Wmissing-prototypes -Wnested-externs -Wold-style-declaration
-Wold-style-definition -Wredundant-decls -Wshadow=local
-Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Wwrite-strings
-Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value
-isystem /builds/qemu-project/qemu/linux-headers -isystem
linux-headers -iquote . -iquote /builds/qemu-project/qemu -iquote
/builds/qemu-project/qemu/include -iquote
/builds/qemu-project/qemu/host/include/x86_64 -iquote
/builds/qemu-project/qemu/host/include/generic -pthread -fPIE -MD -MQ
tests/unit/test-9p-internals.p/.._.._hw_9pfs_9p.c.o -MF
tests/unit/test-9p-internals.p/.._.._hw_9pfs_9p.c.o.d -o
tests/unit/test-9p-internals.p/.._.._hw_9pfs_9p.c.o -c ../hw/9pfs/9p.c
In file included from ../hw/9pfs/9p.c:35:
../hw/9pfs/trace.h:1:10: fatal error: trace/trace-hw_9pfs.h: No such
file or directory
    1 | #include "trace/trace-hw_9pfs.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.


thanks
-- PMM

