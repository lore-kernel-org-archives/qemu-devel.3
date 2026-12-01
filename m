Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056B2606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ssWgxoCR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWJL-0002aC-8x; Tue, 01 Dec 2026 17:26:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJA-0002Z9-Va
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:47 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJ8-0001pX-0K
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:43 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso118016605e9.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164000; x=1796768800; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vf/u6O/4oi4ODeeRYNIIl5waZ/9QGUk/BK0ehxkZL3E=;
 b=ssWgxoCRuOorcKjzNqWJ/J26I4OigiaEPSq6er3jZnNLEzz9cvzRLWP9W7oU6XWQno
 5tETQLIzlsTUkyzLMBw1D9Ikc10WmFHdewn4sgJKgAogrIthagHTPu2VQZDkGvwn7SaK
 8YTiE+M3DdFDPdE6XDhfCboDwYjaBOlAwQeg+rdYN8jj6sUo60V/3N4g7FRuiZ+5N9n+
 KNmPQK013ZKLReHj2dTTAIzCCPkCD2Gz2oDmS4S1Mxa5Tch5AWeQsNzN3HjL2YkCLoIQ
 f6DBBH6rns0gourw2CtMRdo5CfbrNgNuVzcUoR5nyOrDIH4c96a5Qua3Aku8HGJ8/Q9t
 OAvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164000; x=1796768800;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vf/u6O/4oi4ODeeRYNIIl5waZ/9QGUk/BK0ehxkZL3E=;
 b=G470+G0w+2QSjTUCxZ/UGapA8sGyPrS8VUOPGr2acBkxlobUuw2NN9i3uxEMgWXGK9
 jQezE/xAH3rVlrW4oSXaRsFnxyKb9BPEDlFg0LbgEF29WlSwU+kPtumtyuBWN8SxvrFf
 MPh6WM4OPjwUyRbFA/jfUR9Y7Lb7Iqfce732DlWI8JM7BOyC7LaiXpvIaBJJ0iAB1bCr
 2q248M2ctL1gCVoZE+M+agKIv8YPR/zrBMYCSBjBrmUhCj7/Jezvwf0UZeFHTQMh4O1d
 CrgrvEiR3yXiiTn9Mpnqgre/VZNQPzxYGDc8P0Ejvwp+oU6zi1MEbB5AOsqXm6H8I7Fm
 DmPw==
X-Gm-Message-State: APuU4Z/VZWFOgkACRQihxqw0jorz53k/3PXeStHygrODsFTFGzX2lSm4
 ieug8twABmeQ11DuFfu3s/IZsQl9hpLdq3D77sXUeVBs5A3c5YWBOhBxbuN6iZr1JRtUlZqknH5
 aa/1Jo8A=
X-Gm-Gg: AZFdTZeWNym6b9jOPMalrmBKFgw8T1dCvI9JaTt3sFylYAs2kBBZUHC52n4HyNHkxhL
 gH9s1MUpQYg2s3Gxoze8Z2ZfC0C+TPUw+rqrQ8ZB7c59jMPgIrhpgZObc11dg2Oobox7PVv7boV
 k0CM+bKQBT6JLSx7NIq6dPwGsc1OG+r8ZoKV5Xnf2nsx7+bM2bookcx+2A+v2k3zBJ6+GX2RrbR
 sV7qKsQFchkHbu4kPESLo+ObyLGqlDHoBBBQJyrrvHq8nTFSEfXDup/AUwhbOOSraFc7WayjOyf
 Q1D4AkAelXrYP5kk21ABzMznPm6m/K1HGTBIS3ZTUcQGAHmwjbFBXFao8lcoMj4isp9VHABIFuZ
 VeJxaPKd5mnfK9tUDaC7fu02RZKqPj1U2rKsZRdsS6Rt6tvqg3z73ddE1ScyCljqdcWyegF1Xo6
 auS4i+MOAE0KYdEoDpPM3ly9xUpMa4Lv6UY8/p6Vwo1O6A3R51s2NkRSyB9Kf8AC2h9ojpKBNUA
 hC9HQwKLWWNcdOx7KLW9cjOwgA+DMLhCdGEWac1V2rtmzwNApgdVjASj3wBCzyiyeZRjSx3uRVk
 MZwgQLDi2SzTduzYNddg7duF9Bou3T+KuAkaxfYVoJBpLyiwLlZEw7gb7/V3BPTDQliQB4HSrEj
 3n6VaPUqcbXomEx+mI6jRHvgz1bO7naJ3PUXvaxT9Q31aIj/dzS0N3LvHXUuhNRkJrQ==
X-Received: by 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id
 5b1f17b1804b1-4bb88816b2bmr817335695e9.27.1796163999870; 
 Tue, 01 Dec 2026 14:26:39 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:39 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 00/11] Implementing FEAT_BTIE
Date: Tue,  1 Dec 2026 23:25:32 +0100
Message-ID: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based-on: <20261030194318.319310-1-richard.henderson@linaro.org>

FEAT_BTIE is an Arm extension part of Future Architecture Technologies.

It has a high level overview documentation at:
https://support.arm.com/documentation/109697/2026_09/Feature-descriptions/Future-Architecture-Technologies?lang=en

And is documented more in detail in the Arm FAT system register and instruction documentation,
together with the pseudocode in the XML provided as part of the Exploration Tools.

FEAT_BTIE is a prerequisite for FEAT_S1POE2.

Git repo: https://github.com/mediouni-m/qemu btie-v2

Mohamed Mediouni (11):
  target/arm: ptw: implement enhanced guarded page bit
  target/arm: cpu: handle 3-bit BTYPE
  target/arm: translate-a64: query whether the page is an EGP
  target/arm: translate-a64: implementing btype_destination_ok for BTIE
  target/arm: translate-a64: determine BTI state ahead of time
  target/arm: translate-a64: set btype on returns
  target/arm: translate-a64: set BTYPE for b/bl
  target/arm: translate-a64: set BTYPE on conditional branches
  target/arm: translate-a64: set BTYPE for an always taken B.cond
  target/arm: translate-a64: rework BTI for BR
  target/arm: cpu64: add FAT architecture

 hw/arm/virt.c                    |   1 +
 include/hw/core/cpu.h            |   4 +
 target/arm/cpu-features.h        |   5 +
 target/arm/cpu.h                 |  12 +-
 target/arm/internals.h           |   1 +
 target/arm/ptw.c                 |  35 +++--
 target/arm/tcg/cpu64.c           |  21 +++
 target/arm/tcg/helper-a64-defs.h |   3 +-
 target/arm/tcg/helper-a64.c      |  41 +-----
 target/arm/tcg/translate-a64.c   | 216 ++++++++++++++++++++++++++++---
 target/arm/tcg/translate.h       |   2 +
 11 files changed, 274 insertions(+), 67 deletions(-)

-- 
2.54.0 (Apple Git-157)


