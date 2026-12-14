Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0179606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSg5HSjc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczWX-0006P0-Bj; Mon, 14 Dec 2026 01:27:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczW1-0006Ia-NA
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:26:32 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczW0-0000V6-1Q
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:26:29 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38431138772so4246272eec.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229586; x=1797834386; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xtp3fmg+D4lyG+Zv/n60n3QB83wgkmBbKzoC2JigGOE=;
 b=xSg5HSjcBmDcCcwSU5AouYgADsWV9khngO9aH2DG8BkDeQTy23FmuMaXhnJcsZEInU
 e6atQMVWxEgR8/EDhMlw9Gb6sTecx4sa977YQ6t1PdMCoIlAbQdU0TuL6+WDYSvcfFVr
 CE2F7cXK4xD3TdWC0Iq03gp3EMBRA1aiWNd96XvgS5sPv70q0/BH62OUhXu6wHzWEMZA
 Xy25bCzRnxNJBQZDJ8IFvwPUvJBVgiEIqqJt/Ymap11D/OfXQ90PslnDhbiFO4cJi0IF
 Gk/nNhFl+h6GKYB0SY0ZE0hJfCdYaEm/XWR3v5aKcaBH1UOw1vzGH8osb0m3tr0IYQ9k
 807A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229586; x=1797834386;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xtp3fmg+D4lyG+Zv/n60n3QB83wgkmBbKzoC2JigGOE=;
 b=kjHDJCOHH0KYJk1mZ+42apPc/1xm84PJA0mnj+cWJ59uXAddypV9HXTedpxg3CRwoj
 UqHwB9orKJslv+4zJbKRYUkdMN7bwojpgt1vcP1jk2aORYiqfr472ywX6jF1XVXIdou2
 tttkrDjskCOhbS9cU5JmqmtMqCiVLVLer89DN2wt9ylHj0INELpTz6v5Aa83hRPdo7A4
 GNSnbNAWreaa0nLB1XpYkjYydJ4Zyj2VrVa9odI6tLDvELYFp2VUHuOVnQQ0iS+v/ddi
 KouACk8RQ9UdSkWSb66bv8xAqwwSLfzpTZT0/3NGD4jpqETxiXx2xABnHKf+nQ+BQver
 4ibQ==
X-Gm-Message-State: AB4q+uGSrYUQEWfnmgVCWcXZNv8OggKP4vAjsZL8fdrAp3l+2dyqLBOx
 KvfXTzdX2F8Suu6YNmpsiv/SrLVMfs7IA20dZVQk7M3hUPppp6As/eBskAi+N1RCQ7Y=
X-Gm-Gg: AZFdTZe3nQn3rxZsh6mjgsw6Ni8FahDfIWSOh9by/15z/wJuVwjM7NwHS5KWp8aMBIk
 ncIJfvdflpDU/dae2gaWSa2tz/MH8QJtDQwFaNHUxvMHN8/qVwRGnlGZfPs/vT1ABI3CSAfXNek
 b3vcJuuB1tZUYnUUQGHbYopa/iFpIDeHMG1FDb7q8ZUbBfNOl7VJZCqJYTVnctaT6feHOZ7+mXq
 9spcQmrzJH3oov8nQtLcb3DwWiNzdPlQ7exji1nk0KA1LGP5GGTnIa++hNjGzem2cf0pYyDFImt
 cQNWHCmjYzOVLVd90ZT1A+Z64wlMmx3HqiV4ujWXKbgrJJNEO8d7xaO9EdVXV4HrBBNLA/6gB+D
 VM4qKJcAcHwpvVRJ7W9khy9xkPnjfnWA6/bodtR0Q3ObRqCKjjdLg2KquLa3hOunSY8Jox4Seij
 P25eZ2QAiSyMJWbXH0byIUFPwy0njvEfO5AwiqAanrTYGelrO4+0zevybl1FNNoI/0wjrliY+gL
 rD0DjzgL8VVxPDAMKFiFe6NmC97ubIjJ+PZlQ/7wBnJEvl17XCUH/1l27VgOZQ0FNuJnvJxUiiT
 0J663h0ECohtm9YxZ6W7HVDANml2YYr4
X-Received: by 2002:a05:7300:2386:b0:386:b5ce:4627 with SMTP id
 5a478bee46e88-389f6416dd9mr7980473eec.30.1797229585794; 
 Sun, 13 Dec 2026 22:26:25 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7702c4asm23356403eec.22.2026.12.13.22.26.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:26:25 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
Date: Mon, 14 Dec 2026 06:26:22 +0000
Message-ID: <20261214062622.5172-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132e.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GCSPR_EL3 entry in gcs_reginfo[] sets .fieldoffset to
cp15.gcspr_el[2] instead of cp15.gcspr_el[3].

Because a64_translate_init() maps cpu_gcspr[3] to cp15.gcspr_el[3],
writing GCSPR_EL3 overwrites GCSPR_EL2 while leaving cpu_gcspr[3] at 0,
causing EL3 GCS instructions such as GCSPUSHM/GCSPOPM to fault at
0xfffffffffffffff8.

Point GCSPR_EL3 at cp15.gcspr_el[3].

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5172
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
 target/arm/cpregs-gcs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/arm/cpregs-gcs.c b/target/arm/cpregs-gcs.c
index 9c9ae9c..ccf7c7c 100644
--- a/target/arm/cpregs-gcs.c
+++ b/target/arm/cpregs-gcs.c
@@ -121,7 +121,7 @@ static const ARMCPRegInfo gcs_reginfo[] = {
       .opc0 = 3, .opc1 = 6, .crn = 2, .crm = 5, .opc2 = 1,
       .access = PL3_RW, .fgt = FGT_GCSPR_EL3,
       .writefn = gcspr_write,
-      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[2]) },
+      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[3]) },
 
     { .name = "GCSPUSHM", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 3, .crn = 7, .crm = 7, .opc2 = 0,
-- 
2.43.0



