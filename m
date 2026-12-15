Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF99606A327
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JwC9YrGQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTwA-0005b7-LY; Tue, 15 Dec 2026 09:55:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTvy-0005VO-2R
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:55:20 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTvw-000893-DP
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:55:17 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so534394a12.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346514; x=1797951314; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gjf+RnjjoDcBpMffQzpwn28dpLBu8ao3hOiL/ITV6TA=;
 b=JwC9YrGQCW0UBTOsDYf+OJtc1MVYuL+SFLu3nZda33fx6176M4/ePTWI2eHiLze3ap
 lytwJ7xfGjX3Y620Ul4Q+emTW+B4bLMzDG98fmP7R+lDwX9+jxCWQdvFE8bMRO/vQAwc
 MrCtEnwq1cDWokd3fRn5MAXFRe6vAsj0aFKx16kkTLRhW4fVRf/NKI4fxgARbMIJh2J8
 cdGEDOO758hqivUkXXatM1eq3DD+Pd7txKProMJWKCA/vWMKOw2iUsNgP7QBdDbL0ThP
 bGgxaiPBF0kGN8jG6p9VXanKfNlVtMhZ+gYBOZxf3TuBhTcMVOOvMX06rQcvhG0S2Bqx
 Cj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346514; x=1797951314;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gjf+RnjjoDcBpMffQzpwn28dpLBu8ao3hOiL/ITV6TA=;
 b=g/OmGCqwrj914JjoPc7vhwXAmtWLHr5Iq+oNb3j2MoYE5cqC06lOLHEW6PEgndcYaz
 3BLkD7ASr9GzCcyHighJ8YAA70N7RKY9Jt80167C6hKeSKlKwGGqBvHvBwPafAVWLSZp
 1rbqR+3N1jhZek2SnYJorrNjDXH3Q7ZUsh2piGD6sWb5DyXip6U9QdnoEojsNVbAUnzw
 q5E6C3VZJxCJs8PmrbBDXokK3dnnXH0MGmwerxNA13m7FMEwJfRK5lnr/y52wV60inoy
 gWp3RyC3xY3UV42MXRtZ71mElw+OCkcy3bm2fQul3Lt610X44a2t+Yz7uRZocou4VEr4
 DrFA==
X-Gm-Message-State: AB4q+uGL9l/a37DLzalL0CwBoDQv0DKxI0z1n5vDjiQqRCJcviE0H3Oa
 b7hj5cG3AeQs49kXkWbWuXp97wVbjFXr7vjLfJfs7QyMdKEW0XX+iMm44HNyOGxU
X-Gm-Gg: AZFdTZcDtM7Xpmtz5+9iuihBQOWJ0FcyXroCAeMvuEPf4WxDJtsX6dAZu8stLdAAvY4
 9n/tCCdT16hTIgDQL64roM/IVO9indE9+y9wdCNFL3gF0W0+9YCOM0WIgx06RiHkVj69U782SmV
 yvDXxPxOOm7xq4C3H9BjAgWvT5qMIQYmbhFVkhPUKeeIBeMm80iSnasZQbM+Nq2f7QpZrkM7U4d
 eDpKsWO8Ej6VvFkzFkTEqYj+X2kQ/9DcOIZDnTMvWROVtxhCb/ywoRToFy7u9Lxbj3IxOlFKf+H
 DQ7xU9CIUjahdwtCLkY9dnii6A8PX/EhreHIex24MWgpW5egwP8iNkFnww6yC+SAjrgvDQx1DGO
 Wj3q0u9I5FxEI9XzVDs7H5Wl85OJNfJhsN0D00SUK7C3QAkH2Ha9ZFiFaxL1z+rhVNLqH+nwL3I
 g+jE/jgQRQ4rG+lRgZC+o7rbzL1nnmd0Mz5R0xTBQryqGbPqyMooQ4sjOGcW4RwHyXgakTJAgic
 5sttKp5kPzNxxv2Ffx4O+75vksiDYHFCZQA9GlFgEPM4un1rAkixFuOV600IyZGgaWhF3kobAJw
 HUZEXESc9ocfICpsErNe2DDkHxie4jM32BeLBHIOWw==
X-Received: by 2002:a17:90b:2247:b0:3ab:884b:65a8 with SMTP id
 98e67ed59e1d1-3b931307354mr2464794a91.26.1797346513882; 
 Tue, 15 Dec 2026 06:55:13 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351ee680sm4634853a91.9.2026.12.15.06.55.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:55:13 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 0/2] linux-user: handle a mremap new_size that rounds to zero
Date: Tue, 15 Dec 2026 14:55:08 +0000
Message-ID: <20261215145511.1169613-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x530.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

target_mremap() passes new_size on without checking that it survives page
alignment.  A new_size that rounds to 0 is handed to mmap_find_vma() as a
length of 0: a 32-bit guest hits the assert in page_find_range_empty(),
and a 64-bit guest gets ENOMEM where the kernel returns EINVAL.

Patch 1 adds the check against the target page size.  Patch 2 extends it
to hosts whose page is larger than the guest's, where a new_size below
the host page size still rounds to 0.

TAKANO Mitsuhiro (2):
  linux-user: return EINVAL when mremap's new_size rounds to zero
  linux-user: check mremap's new_size against the host page size too

 linux-user/mmap.c               |  6 ++++++
 tests/tcg/multiarch/test-mmap.c | 14 ++++++++++++++
 2 files changed, 20 insertions(+)


base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


