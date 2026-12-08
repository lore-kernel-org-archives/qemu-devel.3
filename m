Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7525D606A339
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s5fsuq5U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawhW-0004Xn-OI; Tue, 08 Dec 2026 10:01:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfZ-000356-SY
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:53 -0500
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfY-0008GE-5W
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:53 -0500
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b8786bb305so5777498a12.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796741990; x=1797346790; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HbaRmL+E9rf3y5tli4rno7JhPml38InwL/Acv/LeQ+4=;
 b=s5fsuq5UoncRcPW8dCGiSSpK2vhlj2lT38r9h/DO5hXPUiL8vI6+/cuoD8sapO7gWz
 +PymN3MVCM1cSYHdCcc0kKJUduqc5CVwrSgU+jHNzEbR3eAssE37+ncKCj/h8vdSa6Gg
 5X8bulex+u2jVgFqMSghfWaso3NzmS6WeWXKG7l4tqoxj5evQX8gx2oRXA2JQOABRJbL
 bs4ihabBPGtzX0jfanGQrGLu7C9l42RFPGijE7dwipSzJsQ0NhwivuGha2MJC+qaRrS9
 eFDnuxgJ0HrlrJq3RylaDc8KEzUaBAJIJdgXNhZJnlTSJfWrG2MI+z2dA5Gm/8g9oXVo
 Cg6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741990; x=1797346790;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HbaRmL+E9rf3y5tli4rno7JhPml38InwL/Acv/LeQ+4=;
 b=WJ6t2cU7vd/Uts95sU0oNXXRukkyWiSu+SQ1wHIIHqeANIcCirvv5wj1iV4V/HGjuR
 TpPNSltXscUF95gpxlbO48OkobHVftBxjdpJbMj8QIck8Z3stkK3fJIRs38H/fKzSqef
 7Dh3wC/lzgT0guet+HMEUHvjEvCpZIAX6ESkDqp813rC5K1+6kcolCChRKkPzXRNKynl
 M1OEJ5cQfJDoI3WdbFIkEMBkq6E5iTpxAh+C2Ee9MMBu7KjsYEDuedbmTQd8h2XxX7Af
 ygG01eXgsyVCqjmH5GyL+B2QkmK3aUZVAYc0lvi7YG5FZa8Mc4vGNphiOY+uyg9t1GV0
 OZoQ==
X-Gm-Message-State: AB4q+uFZ4cMhT6udomkhuo+wNf6iSN92M52mZvL8iqzNr3IYomBZEh74
 1KEOkEOQxGF3mV7u3Bkat94vAQWA96NcHyUkHsg79E09coobvqrCnVzOFwhYB1aH34OUuiKyWi4
 J/8m+DIE=
X-Gm-Gg: AZFdTZfYrnDKLg7EdXq6OXCfxJnoy5AMb4q/IdhHyVmUxn2kDBiz2lYsuXHIsdWrcJN
 S948vFT/a8kDlIVyt0j9s9FcGKg/K/6OmUm1cqPaRxsVrhHE8EFZ2FCAFUiGWSxmSngcvBODik5
 1S64sNOzjXGk/h0EvkjLXJXErBHd5tvR4HcguXmYNvwvtMlVUhoviesB3MESxuZxwnUWgCc+05D
 jMWnaZE5w7NBcdg02ucJ8ivAEyvRBq44ihhhbnfiXnYYu7xCgDLPuq8wVfn8wUMOpqmY0DMFVB7
 CZZ5q1mBysStqmVFeneVEq1mKhFlNkYiHJYTewYEJLOxO5/PPW+b2ew5149UJFWeTl9mQJiYJjW
 9ZbZNV/vKbuyeV0rg13ziLWGRHPxT/QWnThI3v7wG0iocPlJK3xfgnUohOl1Jszm7V1u6JGA0r5
 6xx/laAp7h/NY7gQruJEdaM3TBnIW59h6+fzaAu/t1krakf9hvzl+Zf5QIN1GJSkcWkah9BNdGK
 ozZ8ycDUT4gsEq/SsCRiALLtOBEv6FbGaQWhTDqnNr84mV7G+lmioEkgNvsx84NG8FoOtR1UhmS
 tUO/5RxQYpsPkVyFapc1OvwqAFezpN2w7qbR9EacpMl9hcOmoMmB7W9QU15vrbS7y1iQNYSi1DB
 2r95axisfirg26vWynri87yzuPCOO81rw8gVHU4k=
X-Received: by 2002:a05:6402:2488:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6bcc1f441aemr8172115a12.39.1796741989885; 
 Tue, 08 Dec 2026 06:59:49 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4214453a12.33.2026.12.08.06.59.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 06:59:49 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 1/3] whpx: i386: only do partition reset when exposed
Date: Tue,  8 Dec 2026 15:59:43 +0100
Message-ID: <20261208145945.56852-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
References: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52f.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WHvResetPartition is not exposed before Windows 11 and
Windows Server 2025.

It is also not exposed on Server 2022, which passes the
legacy OS check otherwise.

As such, gate it behind availabilty of WHvResetPartition.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4908
Fixes: 6275714a ("target/i386/whpx: handle processor reset”)
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 target/i386/whpx/whpx-all.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
index df1c772eb3..6c6af6c4d5 100644
--- a/target/i386/whpx/whpx-all.c
+++ b/target/i386/whpx/whpx-all.c
@@ -530,7 +530,8 @@ void whpx_set_registers(CPUState *cpu, WHPXStateLevel level)
     assert(cpu_is_stopped(cpu) || qemu_cpu_is_self(cpu));
 
     /* Assumes that cpu_synchronize_all_post_reset() runs cpu 0 first. */
-    if (level == WHPX_LEVEL_RESET_STATE && cpu->cpu_index == 0) {
+    if (whp_dispatch.WHvResetPartition &&
+        level == WHPX_LEVEL_RESET_STATE && cpu->cpu_index == 0) {
         hr = whp_dispatch.WHvResetPartition(whpx->partition);
         if (FAILED(hr)) {
             error_report("WHPX: Failed to reset partition, hr=%08lx", hr);
-- 
2.54.0 (Apple Git-157)


