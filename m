Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA571606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8MqcrXq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff37-0004GJ-Nq; Mon, 21 Dec 2026 10:11:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa08-000114-1u
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:48:16 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa06-00048a-Bv
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:48:15 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1468231eec.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797846492; x=1798451292; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ll0R9Iu5fJ0c9ZUoVcCM7MLRqmWq40J7Rt7LKGTCERY=;
 b=O8MqcrXqCCKk1oO/PVn77SjRYVdjDtNfas89bArotxRmL7B90fpvub4Yi3/T5LterW
 k9oJCCgdRETxM+jJ7/NB4fwYIOg7BEZnBK8EchHk0w5Q6sRRdiACVEmQAtAoaGmqUoyE
 SCakUoSOs8TMYrrmIsUUyhsC6yWPKQRCJPFDyXHbVFbnanHUNn0MbTK4NbLP5n6Z4bV4
 3bZ4WGsvO9vrclN0uPf9For64lNEDjlVlENE8xvsaH32x6X3fD/z1ojQRpnmob8uAgsv
 Xxc9LJwgxavKEDlIphA3ZgWITlPiCv2VBSSGXd+NnGqguqU0RJn+wvA/hhg37HLffZDO
 BzjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846492; x=1798451292;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ll0R9Iu5fJ0c9ZUoVcCM7MLRqmWq40J7Rt7LKGTCERY=;
 b=z8wFFjLsBCseBj9IjKP3VvmQDzeWRnnrg7xlscgVhFhfIDm8g81zRGXbx/LXDTXl3o
 3+NNPpgdcaSyd9+c0kam+F4WltiYJOveKW+Y6pJx5oCYIcW4USSSCU/1uiaDZC0fs6uz
 F3FPFwD45oPHfAs8WYM1JX7hGnMFYPwkpoIECaXk73XauZHcHNvVwAWwo1vyxsxrOLNi
 dLFnrgJagFyeSPZbBFsysH8wDtxAjmWOr58d1uTn+GJzljKIC5iJpW05w7hqJEWKcFDW
 yc/C58UvQbdhIbt134KsF+SKKeljEoMo1XkFkjQQmIcGNyn1mXkNCNqFBjt7gMUTOFoT
 BYZg==
X-Gm-Message-State: AB4q+uGYMNNEvjSBtnqZhgfCARwYYdkGY5VP1xyARIxrZ7jY0DpjrRxg
 naHXYRYPvgv6ose3Gdz6ySioBMCF9wxGQn9xNtqd/1xTlQO0qRgW0fkIEE1T2TSc
X-Gm-Gg: AZFdTZd5Pu2BB/1Giygri8L8THPgEqkGtS9S6qgjRLU1Oebe7D2zrIXsq5trkiuk2qi
 6vkMJm6jS1s+NcrykGY2FN/4t6dtZYSCncPwX9k1YlXskdYgcm3JJb8pBYkiuIICO6VlzKbTuoL
 3q6ozCIsECznnjFL6hUbz+aleOTCq/VOvwCSivYv6fwrKhJLH48h2lp8JFQGwyu4EVlOGG/myoo
 sUB0s9Z+3u996lRjTkVUmOXUq7LTQYCQZ5srDJARmkNrfwM1Ya+As8YLvnbThqPDFjwStKmyrpj
 sRQf/F0KLWAQIDu5YxnJXj+Wu4fEZ80tsGCoopp+LvSXuLoS8ZeNhAkKsn+YseLOSWzaQ6YPkh2
 CCZbIn6WQqEt+VAH29s0cLCzF35Aqt4imeSy84TGtjO3WUk0u01NgXFlSHgE5VtZLuqKRQWtgC8
 vY3zFuClsoYBLTo5PmddjZdZrlz+zt2EqQ3yJNFo0J4V0KVpPVq6+2CGWNGm1ZpLPit7afRuEvq
 Nc7f4qIyrpN+fu8ZPQUCfccPSsg5GT6anXKNICUTVKlVbsNQSxM2K+Smn7rLZgRS5+ND1JREtLS
 7w7kWZ3s0SwmmWf3c4J4cJQq/2VEdiDuiP4AcDL3+7cNiVMBJjgbHiW8tBLV3ti+hjwYVkUDYxs
 lwzdX0ZzeWTz87homLMcpkAMKZlJPk0vXHRZvQK2JlDsShQdDGvvxyqRHiV6Sih3rgu062g==
X-Received: by 2002:a05:7300:eb91:b0:38a:b1c1:9bb2 with SMTP id
 5a478bee46e88-38ab1c19c92mr5104641eec.25.1797846492362; 
 Mon, 21 Dec 2026 01:48:12 -0800 (PST)
Received: from t14.dsi.edu.net ([14.99.167.142])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm1905122eec.2.2026.12.21.01.48.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:48:11 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: qemu-devel@nongnu.org
Cc: mark.cave-ayland@ilande.co.uk, atar4qemu@gmail.com, pbonzini@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 ahhyoushh <iush.wrk@gmail.com>
Subject: [PATCH 0/2] target/sparc: Fix directed rounding in FNADD and FNHADD
Date: Mon, 21 Dec 2026 15:16:55 +0530
Message-ID: <20261221094657.2004599-1-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=iush.wrk@gmail.com; helo=mail-dy1-x1331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:11:31 -0500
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes incorrect directed rounding in the SPARC VIS3
FNADD and FNHADD instructions in single and double precision.

I discovered the issue while testing SPARC instructions in Rizin:
https://github.com/rizinorg/rizin/pull/7507

The first patch corrects the order of negation and rounding
according to the Oracle SPARC Architecture 2015 specification.
The second adds SPARC64 TCG regression tests covering all four
rounding modes and FSR exception flags.

The regression test fails on unmodified QEMU and passes with
the fix. All 116 tests in the configured Meson suite passed.
AI assistance was used in developing the test cases and
verification tooling.

Bug report:
https://gitlab.com/qemu-project/qemu/-/work_items/5232

ahhyoushh (2):
  target/sparc: Fix directed rounding in FNADD and FNHADD
  tests/tcg/sparc64: Add FNADD and FNHADD regression tests

 MAINTAINERS                   |   1 +
 meson_options.txt             |   4 +
 scripts/meson-buildoptions.sh |   2 +
 target/sparc/fop_helper.c     |  28 ++++--
 target/sparc/translate.c      |   6 +-
 tests/tcg/meson.build         |   1 +
 tests/tcg/sparc64/fnadd.c     | 167 ++++++++++++++++++++++++++++++++++
 tests/tcg/sparc64/meson.build |  21 +++++
 8 files changed, 217 insertions(+), 13 deletions(-)
 create mode 100644 tests/tcg/sparc64/fnadd.c
 create mode 100644 tests/tcg/sparc64/meson.build

-- 
2.56.1


