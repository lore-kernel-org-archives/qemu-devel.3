Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5468C606A337
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDyxygRS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVni-0007H3-Um; Fri, 04 Dec 2026 11:06:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVne-0007GH-0A
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:06:18 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVnc-0003tB-KB
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:06:17 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4e04eda5aso7565007b3.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:06:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400375; cv=none;
 d=google.com; s=arc-20260327;
 b=RU3fo23QktPBKcPAoujSh4F1ZAsjxn3a3vDF9nGbX2prHQlWJdr+xYq6RYr7L5g8mc
 HGPg/T5sDgGEEr9UWLhPSEriYgcA7BGK3aPaaJpjew2NI+lkPLlBydy8mFvp1ZHNDjyH
 /uhY4wDehWEqJeTBIk7OEus6nhAQaW+l0Gn2ix2GK4j949pXpyKxfLyeheVsnzZIic9E
 sIthJIagqI7MvN5QyrPym13Wli7qwtkOSGa2HJxXF0lEj4P/BIYWO2POjrlHxqfy5XHW
 wknLfOCHzZKB1+VloIJihYEpWkQGIVjD5ezLR1TkPD6B/p1Dy4Hx+ajdh0KXuoG5XYej
 kWnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=RBrtL2RPOMRIAxVA5Uslmv062gSozEkBVFBo5t87COo=;
 fh=rFChs95bsnJvyWTeuqgawzQCERMVjkvQmgsbC8SExpQ=;
 b=By501DmaNjEiirr/2BdVyP2025E9cZ391gNlhifGNShuMRqQVxlsLtCJ1LsZwU/fKL
 ooGsbkoFso7++lrHWKKYCJh8HQJmsWkeKvU879CTi4ko3RmL9nxGNvvdWgcgceQWSBej
 g0ebJND5KDji9QG+MmYWwMUi8MywKQHmULozWysxJ9YZqSVEIi5W/+8psVXzT9qy56/Z
 mPsJ9yWLsl9Lx0EFOSE/oTOwSuD3MHrKQk4fPcyHQIeZnRKtrFCmzCpP6MOEJtIEkaGW
 WSsuvonQp5iLyphw/nyoTu02n4cmvYKFOVNdKeDP0XyuZITdCJkpZ4fcehD/ZT4Bqpvu
 7fig==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796400375; x=1797005175; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RBrtL2RPOMRIAxVA5Uslmv062gSozEkBVFBo5t87COo=;
 b=NDyxygRSfxzzr31bkYv2foWTkVU8ltDyMTlv34rHbBJ8ZZ400d16jq/15vROc+x7FK
 1EIakIiz+veI+5TH2Km830JhbInDB8Ps7kyDkd2KNIYS3fdGZN/VSzUVbHVQEVjCwDBI
 6sGRs3q0c+iMvP0ZgqKvQtSaFYzP1Y58C4RD9XN5pLmFhb6GUXAQZwJMXGvDu7otJhjW
 aqO4pqSdXg4t3aPN430lFSxVtmgLRV8RA/dj3rhapTiCaNXacAbbdSx98i9mstIi7lxj
 VF6cJus1duPaecPbirrgruCm40zG3oHVRn62A0ikS8UY+q79jYWxyiY9Alcb6wUssk8D
 82/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400375; x=1797005175;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RBrtL2RPOMRIAxVA5Uslmv062gSozEkBVFBo5t87COo=;
 b=U81sAUexM6S6yRG3K/AKMfz+wBnmLAsuDf/Pd6knNbVj721pCkkyp94dnwvx4twmlC
 bokMJ1gvyT13C/VU08jxF/mgm3f5lDlpO+UzKlfOI2GipsbQ3il8N8D/X36DQdf0xQVA
 zpRQv4nly27prL6yomWM1T/SCCOyaL2UcnkqtY1E+rx0irhWpxmUkyYOLmjITOOiHh3l
 sUHj++6zQRQEv37/Q2KvJbby9RH9RlVwSrpy2tBKfQNVzrQSqSsB0cFVJ/T5ZqQoQzru
 3nmqtYAdeQ80iTx5bPdGHglwACKglLSPzcoUTSSSYMGW9g3BDMdSNKrq2jOMPiQtv3Nt
 zHsw==
X-Gm-Message-State: AB4q+uFZet244pZNxQIciwrrknewW+OcDWef8CYBpzmw2ZgsMz+F0SlD
 Rh/38GCHgX2ODKJaTe6rUgP6ZDt1/ThVY+uaO0d1J3i7ulPOqLJsn6WYa4+qLmm9cUq4ZTQpjAl
 3pKUx2XjVqDd7A5by/wxgy3ETtQowrwbYUGMVdw6WPA==
X-Gm-Gg: AZFdTZcvTaj4amNnWtrdauxs8Z5w8MIDfR+tfcuKqqV6FfghYJW39+Y6V/+OFnzh0CN
 xCpoMIaIHcrPLh8LQwBWaMQMXtrz3hsgKp8DoM+km7kJD6PLyl5y012XPEhw6YTjy513bsLin7W
 RsHyHQA6PQNHZdlgiwhkt6Fa9IPjGtlM2FKJ/rrVt/HyZqAxPgjlzyZZupYXA9DfJAt/MTM5E0z
 VQnCjoKOJ3KnIxt7lMPU79cKOgoFu4gjtf0vi/LpbCTwWOxSJT+Lm0+EF5xAXEpmG504M188wk2
 SOfmC1OQLtL2oCQrEGBfMf0iLq/VWBZ9wHC0qI5f+vKvSm158QMUVjHzG1BcNeyMiVpFvXmb4/T
 9Gwh+sEEFMixtoLEo5Ozv492yqRc7RQBZe6Lz6TWXjx+ECz4JtMOes0zbMszp2iHIK88yW60PLJ
 s3QlMys/7HnfKhGk0Fjhsv
X-Received: by 2002:a05:690c:9993:b0:8b4:d166:1808 with SMTP id
 00721157ae682-8b660ddb347mr16923137b3.41.1796400375208; Fri, 04 Dec 2026
 08:06:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204154415.3751410-1-brian.cain@oss.qualcomm.com>
In-Reply-To: <20261204154415.3751410-1-brian.cain@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:06:03 +0000
X-Gm-Features: Aa3M54qnGDeI4lMtJQWUN4hqwIrWAN1bURoWwjfDUL2zK2Ulbvj5On9DSdxzvfc
Message-ID: <CAFEAcA_gPwW0TV+XzXLkPpP2r2Uu-RD5yx3TyzgTHNq-Fqfzqg@mail.gmail.com>
Subject: Re: [PATCH for-12.0] tests/qtest/qcom-dsp-test: don't leak the test
 paths
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, 
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <lvivier@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112a.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 15:44, Brian Cain <brian.cain@oss.qualcomm.com> wrote:
>
> The loop over the machines assigns the path of each test to one variable that
> is g_autofree, so only the last path is freed and LeakSanitizer fails the
> test. Use one variable for each path.
>
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  tests/qtest/qcom-dsp-test.c | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)


Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

