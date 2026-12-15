Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2FA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHVLcibh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdboh-0006uC-6Z; Tue, 15 Dec 2026 18:20:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboY-0006kv-JP
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:10 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboW-0006pi-Lo
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:10 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4e2fcc300so15211887b3.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376807; x=1797981607; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WFLO8mq9nWiD/rj0L4yBN6+H8ky+VvLuIYnVQhHhU4E=;
 b=IHVLcibhJZOj2WzFgoPu4wJB2t5zRH68+chtPewu3FxBTEend/ZN+sCqdfrbWg9vWR
 pavujdSXya8nRPh45AYDgRThsekcO+V+bLGTxfoMpQkoZhVfRkjy+fhy4tSMKGb723s6
 SatMzM0DBHIyegGavpSaWaOSUKFjyYYw1SppR7bUg306bnECtLAPpu+35eeGOB+dUlO1
 0I/aqMno4RF5RRaFheANT6cySrp5WtGCfRePoOkzwi0qf/hJsGuih0idjnxnstbJul/q
 oJ3Yzo74ZZlsfmnjtlYLdenOA8sMKV4M0hIWaVG0ZjWmuWCKwUTe3Ph8kseV3Z+SXw8S
 G5Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376807; x=1797981607;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WFLO8mq9nWiD/rj0L4yBN6+H8ky+VvLuIYnVQhHhU4E=;
 b=15DnOCGTWVDoYOh/ri4W03gZMj4phWXw9P2FIh9RhImzahFMPSBZDScaBJlA9ZLg+I
 tM8RZHmEv250BczCoMsKcB0dWJHL/aUdRDFDMktESo8H4qlWCgUApqlVymk/3PIzoF22
 A91212PHgWiiIU9WhL7ROtE6J8IYm2W51r5wgFKBQ7zfAIx9GlXBI8xzRjZYzDrzBRP3
 5y2vZxLukRbfBacGJJKNMhZsc6GuF6Jh6QaIgKqQehYzCyUuL8P9xfYtNRufHhki/bEl
 i0ef6xCkcU2U+YhAqvDh0b/u9SOsXwscVh8QlOIBle87UNtUgJGlQUQVjf+Z0xKmqPvd
 nR/A==
X-Gm-Message-State: AB4q+uHQpSJBo+D1yaKV/+4XoOPsyf/rPZ9AJWjOINoDQvEl8yAxOkb3
 dvW4tSvdATfraWAv6ObS04HFC6MDUXKOCK1BQIYiItf9hVeTdG0ylDdEatmIQrTxPGT+bw==
X-Gm-Gg: AZFdTZenbUfPCC5ndNCKCJ4a6OVZcg8VZ/kVm+Vl/n/+PZ+uS6GqtsWoXMqLYNsMVTJ
 OXlwXjloJOVFzoISq1MLGJ27h+34Hn4cohPxcWaNUt066m9ENTUHpq60w3ZjDETBLxzPdkXWSi0
 DrGFohHBixdq+NG7bT3jAOymmcXkLS62AcsJz/lp89Wbnx2PZy0REzJ/lFl53WD5HciOzGlyphu
 8bbLCgruqL+0SPoOAcgQfxjQAT0llncfhJCwmBLVYf6itvP76nOwWIA/Iufx+d2C7+MOB2lwV0G
 ldsKBggbgeqAQSQdQe7CdW3hEkWkUpmLdZwvl2GA7UFGkLWVb5J3GgMS601p6qPAf5nyy/cijVl
 bS9ESukRB472yYtudnU/it+tMcQm8P8RC8BvVkphYgaRJ3prX58N2wOKBJEAtIQB3ctC7rUSubD
 JmXDzJqMmRnA63BcOMdUCQj3BmJgp/txu5QQQ9tNmnLImXmN0Bsx04SBEZZlHeLhLpYLhNGT95d
 c7lmutE5iLuktG5QNFaG5udMBr+cekshGbIuEXTGFleEyYKT+NUTVYsIev4VHSxoo2Tb1/E0fkH
 JTXxSujiieSZuyq8dr6ttiQxhtvJLxesUXw5hrbZBOwvukyHRtVnMZcdMs/F9BzDyXth3VGjwhe
 Vp8oJ9M3Cke9JJmylWxem72qIbUsv9kHLGXHrSSthfOcXjguV40mcrMxCCEL6CqQ=
X-Received: by 2002:a05:690c:e1ca:20b0:8b4:e2dc:3f13 with SMTP id
 00721157ae682-8b7bf2486e0mr439717b3.30.1797376807257; 
 Tue, 15 Dec 2026 15:20:07 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8462fd7sm16148787b3.27.2026.12.15.15.20.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:06 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:01 -0500
Subject: [PATCH v7 05/11] target/alpha: Determine tininess from the
 delivered result
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-5-9724d5f78f6c@gmail.com>
References: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
In-Reply-To: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1588; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=qzeNYabjf10PC6MWoY2ZFM5GvXw4wU9fdGtlBTvP+xc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8v6Lzi29Jdfkc1i+aLeOTMeTzpod+HUTyNpjkU6H
 898jTCT7/jIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrZG4y/NMKrb7Q3v
 jwssW9uYdP8n+btzu/vu3ZKckHpcvf7JraGvec4a/8q3zHxhl+Bx0+nwm4ft/8WMSEQz9NHi98G
 6ct8Cel1IUPAA==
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

Alpha raises underflow only if the result it delivers is tiny.
softfloat implements IEEE 754 tininess after rounding, which rounds as
if the exponent range were unbounded. The two disagree about a result
that rounds up to the smallest normal:

  0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024

The binade below DBL_MIN has a finer spacing than the denormals, so
with an unbounded exponent the quotient rounds to a value below
DBL_MIN and softfloat raises underflow. Alpha does not. glibc marks
math/test-float32x-float64-div as XFAIL on Alpha because of this
(glibc commit a32db99a38), and under qemu that test unexpectedly
passes.

Use float_tininess_after_formatting.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index fd099c8e70..df985412de 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -220,6 +220,9 @@ static void alpha_cpu_initfn(Object *obj)
     set_float_2nan_prop_rule(float_2nan_prop_x87, &env->fp_status);
     /* Default NaN: sign bit clear, msb frac bit set */
     set_float_default_nan_pattern(0b01000000, &env->fp_status);
+    /* Decide tininess from the result rounded to the destination format. */
+    set_float_detect_tininess(float_tininess_after_formatting,
+                              &env->fp_status);
     /*
      * TODO: this is incorrect. The Alpha Architecture Handbook version 4
      * section 4.7.7.11 says that we flush to zero for underflow cases, so

-- 
2.56.1


