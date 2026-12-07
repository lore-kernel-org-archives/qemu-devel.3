Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EFC606A322
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y8Uk278E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaauz-0000ga-Il; Mon, 07 Dec 2026 10:46:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauu-0000ef-AJ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:16 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauq-0008TA-6S
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:15 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so275967866b.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658370; x=1797263170; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JpTX543hZ98dIWk1/CtagjBhc1N6kSrNoNONKoa6cD0=;
 b=y8Uk278Ehx+J9N6zbwyNCFxq6Ew2VmiMDEDEn2z7ZIpTr6REUjTWQ2FbY2mfnT3CBO
 V67hiP4T5tKX0k0278yP173pzyYJXOAxuDv6f25PCfZJT8cByrYztbxVGq3+4RKu5nY0
 hTCIBxtKqCDd8YRq5+/e08gsQi2TmATZQJsnq/Y6/1c8Rwl1x/WGX17dcaNwxspLskue
 C7vPQ7JesWPij+9oOojlgE1KUN43UdBGMyTVMMUrpVj3eomBzAOxQwZ0x3c70GmVUrz6
 6YkjAWusAAOJagJ9tHCJYR3ELdUHoOclhms1vK/A9EfeSIdqSp/uxXueaG5y0nYfl/4Z
 S/rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658370; x=1797263170;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JpTX543hZ98dIWk1/CtagjBhc1N6kSrNoNONKoa6cD0=;
 b=nQbts/qmUAoCbVF8kLLs1ZJb4SABhelbOnm/QwWeEje7VdBC7W1QTCQePYumJEqTPi
 2yQDZA0tx9Kdofq+C4GuxG6dw9recvJcNwEd00r31GeU6wtftAErls7qczbfr7Cgv5Q8
 lm9Koz3eF5GA4Rp+NKHu0uplD+h6qfxNiwbSOlMMi45P/og9Xa0781gVpByEAps85pb1
 /Cc2Y6sd0Cdd2m30j0rAPUH79cJBysD/nc0z7uM5geWRfMcNME7btf+QEf7XIR4LOxh/
 pkIACn+qX9cz7Kg9KBmr6qhuWlwB1OoZjERiY+FMgysZwWUQvAN2WZppIPT1yevO98ob
 mNmQ==
X-Gm-Message-State: APuU4Z+UOqKpEFYVSnrflt13Lkn5Zy4xRb82FhBuv17AOYboZb9HyOF9
 dHHgxriRx3h9Mz8IYPtBrPzt1x5ulMSD/PkKJeQ8P7ZbBVJ2jg4eE1N79xL8Rg1a0UAS/gThncW
 7REn5cz8=
X-Gm-Gg: AZFdTZeQymBewhJHjFSkxcG4iC9ulXOOFc+0RU8dFQJr5W//kJrVtyMxtOnTE2uece/
 DD2no3oTEOqSqhA5x+ytoD8XSYUWZEiv36PFn3ZBkI6bciAATNReu7UqgWeVFMKw8fWuSrPjZIC
 K6CZiv+GUVNFEvAT6Q3+GvkfRIptQaPLMA3NtGHWqsSZfKCBXWhLiNJGqiOcNn4bDgwv0LVtz3Y
 WVoy8hVN/mqvj4AuwXtTJJ+FcgEJoGqfE1z2yE6QiI1kyEND2Eokx4d+n0e8EaY6YheQVfaADgl
 uhcrjoSGvWLLoUyky7PTylkkr9BcMmSdlk/MLHcKeMKVjVeyp/iqdMYfQbo8/mIO0Ap3+51fWR+
 U1DrwoR4dSIKi6E+TK+CRsUyRbfy6gti/4OOMidTYIhWcwAYUjyzliF0K1EljD0XNFmbpuWHXBW
 2o5uHVjPO3X77bbHtv6T56i//eyxxem0Ppjz412U6NbRwmXcBBadJy3Mbr8yg/a0YIX/billkj6
 Xj1wQ8j7TKYIkHA+YJo7ysNOscKE5SffevFrkeYn9/nCPGDGeaW6DN8KwJ0HaTgMQZ9hKWHz++0
 px0W0Gi5GhTpzxSAYMGOtI889xAmWHavtsqL526OEfRfGkzcVPcDEKmOD5UgMkxdyg+/+RA4EEY
 sskCMLV812YOtjQlGY81dKW9U0bEIsI/tMzo3XAtIHoyrueZRzf1wrcr4jFhWDlcmaw==
X-Received: by 2002:a17:907:728f:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c55678c5ea5mr146001666b.13.1796658369792; 
 Mon, 07 Dec 2026 07:46:09 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.08
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:09 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 00/10] Implementing FEAT_BTIE
Date: Mon,  7 Dec 2026 16:45:57 +0100
Message-ID: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x632.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based-on: <20261030194318.319310-1-richard.henderson@linaro.org>

FEAT_BTIE is an Arm extension part of Future Architecture Technologies.

It has a high level overview documentation at:
https://support.arm.com/documentation/109697/2026_09/Feature-descriptions/Future-Architecture-Technologies?lang=en

And is documented more in detail in the Arm FAT system register and instruction documentation,
together with the pseudocode in the XML provided as part of the Exploration Tools.

FEAT_BTIE is a prerequisite for FEAT_S1POE2.

v2 -> v3:

- Rewrite with always fetching the state of BTI(E) at runtime.

Git repo: https://github.com/mediouni-m/qemu btie-v3

Mohamed Mediouni (10):
  target/arm: ptw: implement enhanced guarded page bit
  target/arm: cpu: handle 3-bit BTYPE
  target/arm: translate-a64: implementing btype_destination_ok for BTIE
  target/arm: helper, translate-a64: BTYPE check for BTIE
  target/arm: translate-a64: set btype on returns
  target/arm: translate-a64: set BTYPE for b/bl
  target/arm: translate-a64: set BTYPE on conditional branches
  target/arm: translate-a64: set BTYPE for an always taken B.cond
  target/arm: translate-a64: don't use goto tb when tbflags_invalid
  target/arm: cpu64: add FAT architecture

 hw/arm/virt.c                    |   1 +
 include/hw/core/cpu.h            |   4 +
 target/arm/cpu-features.h        |   5 +
 target/arm/cpu.h                 |  12 ++-
 target/arm/internals.h           |   1 +
 target/arm/ptw.c                 |  35 +++++--
 target/arm/syndrome.h            |   2 +-
 target/arm/tcg/cpu64.c           |  21 ++++
 target/arm/tcg/helper-a64-defs.h |   5 +-
 target/arm/tcg/helper-a64.c      |  77 +++++++++++++-
 target/arm/tcg/translate-a64.c   | 172 +++++++++++++++++++++++++++++--
 11 files changed, 306 insertions(+), 29 deletions(-)

-- 
2.54.0 (Apple Git-157)


