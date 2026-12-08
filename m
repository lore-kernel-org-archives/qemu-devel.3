Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFE1606A33B
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PKOVhmjG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawhD-00041Z-6f; Tue, 08 Dec 2026 10:01:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfZ-00034x-NI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:53 -0500
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfX-0008G4-DN
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:52 -0500
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b8a1f59d5eso5780198a12.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796741989; x=1797346789; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mnHBZR89olRzOuOD0OPAs12SU1WeU+xU4ClK202ugSc=;
 b=PKOVhmjGLFUh/g/qoVqRdn6f+S9jZgpCegBU9r/Ofzqw3+ev9UjO8WxzP0VqxouiMX
 215kNZDqjdQMgk0VRJmt6A49NEEk5G/mjrlgjKcY9FVrz4qZyl0wYHOmCXcNXET9I7Ek
 cnIeaWM3tZNvWJlFzS/lUDv/NW+l//Upp9o62f3/NJwEtXBQfEWYse66HxnzQO/omFq6
 TsWP2WiiiCmZzBN7nz7BuLOZLRH7z2WPaK+2kdUsY1LMIVORDWubR7huE03QkVzsuqOR
 gpXnPKdT/Col9HBgerAAej1UpmsGTyUSY7W3qNXiRypisFEId9mHIpABUl4gfYLQsqS/
 qHNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741989; x=1797346789;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mnHBZR89olRzOuOD0OPAs12SU1WeU+xU4ClK202ugSc=;
 b=kBlSc61GFoQeLaXj5pnHUN/yDrROB6AU+sVNJWpDMNVqdmGlR/hLskuPcI8SVVFV/q
 Bln1XLtjEgm/kz/ulCliJrDNnIPg19I0cjnfqYPIR5dgcv6ubcyxzOymd1oDOCQGnHRs
 59Dy9mSlFXDaDTrruOnme8wNe4CXEw0C92qQ4S3ew4hqBaGTMKN+nu+OjC4pPZypvZ8n
 wsjHEAhz3o5YsqTmsviTBln/IK4cD7zg8dmxHo1wIcHxZl3+6ne0KHZlDB1toNADH/cX
 an2TbaHklxK9RNU8pLuH9FQ5GRcR8wPiGy0q4MKQWnz+G85dmnHELdB8QOLJknE07zUZ
 Y0Rg==
X-Gm-Message-State: AB4q+uH6QtRnN0PVHX26ywI57bs8fhZvUfozBXWhSQyQZsm37qIjXpAP
 DcC9zxypzi55KwHXFvBR5kQhDopXDw8eY4UKFQsxPKo1P42uAlkCEQrHckrzSZKN4HNjzjDq3Pz
 tAlg0B9U=
X-Gm-Gg: AZFdTZc0sAThlsmHjMPOmjAdGAkwOBs3B92PTI8RW/y3D1LGcKUhMSK/PAfu7hjgD/c
 YLdoC1pJhvASAtjLIcJ/jS1ImkTs1lN73RN+5h7CEqb83Q7CAM/VBwV9iaFwdsq7Z4c7Jhyho94
 TMCDgLIqfeKtqJbQmv6I1OMMzWraXmC/6TWsG/7TxyBsHMhQGnIqri+MdA8rk+s36XtcfjkvxVz
 QsbJ78LRzgWPpnh40nL22crv/knlj4JyF4A3ama3YtbAiHcDCY3v6nXafWU5o+RUDuorUNmKmWZ
 uZ5f5uf+cIjfWGT+x2BunYiudIdNc48sBDhJ1x/PBYKlx3BQOuhZBkrQxvfccIjaYcv2cr/bZ9U
 GoLpxD7ElPfCMrIYHTybMAFwdmybzgPGEu0uMMcuMOI3515a4rODOlzpSyO6W1NG/Y+RTKBiPfi
 tJglg5K7xpCirdtfAB6rjfPPz5PYMGQ+GlgCneaRFeLMK/fLYNJs5FBGiEGN7nIUgE6vm+mgLvX
 hJoWw9CxMFvE1EpuxEme/evJzkHFrag2giCUa0qNAQDsJekv9Du7MlgtHtPBA9vqbh6vbuNdj1t
 xH4HXMxqRk/kL0cpxyZCSWXT8sb5S2G1YDH9fF0kqcyXw6qIiwu8PbgNvA4BHEeiPrEV8RX3Unv
 b7jVsFBZluQPxdKrwM2OR/pJ6FSM57s+/PAluu8M=
X-Received: by 2002:a05:6402:42c6:b0:6b2:2339:370d with SMTP id
 4fb4d7f45d1cf-6bcc1163ab9mr7729593a12.39.1796741989144; 
 Tue, 08 Dec 2026 06:59:49 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4214453a12.33.2026.12.08.06.59.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 06:59:47 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PULL 0/3] WHPX for QEMU 11.2
Date: Tue,  8 Dec 2026 15:59:42 +0100
Message-ID: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x529.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:

  Merge tag 'pbouvier/pr/fixes_11.2-20261127' of https://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)

are available in the Git repository at:

  https://github.com/mediouni-m/qemu tags/whpx-pull-request

for you to fetch changes up to 632b0c71d358b64139af06676a2d279a6ad0cbdd:

  whpx: i386: do not override CET/IBT CPUID values (2026-12-08 15:57:41 +0100)

----------------------------------------------------------------
whpx: x86 pull request for 11.2

Hi,

Some last-minute WHPX patches for QEMU 11.2.

----------------------------------------------------------------

Mohamed Mediouni (3):
  whpx: i386: only do partition reset when exposed
  whpx: i386: make nested virtualisation init failure non-fatal
  whpx: i386: do not override CET/IBT CPUID values

 target/i386/whpx/whpx-all.c | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

-- 
2.54.0 (Apple Git-157)


