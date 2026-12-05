Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49185606A32F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zixdCPPC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZkBT-0000fi-Jm; Sat, 05 Dec 2026 02:27:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBS-0000fE-DN
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:50 -0500
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBQ-0004Jr-SC
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:50 -0500
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6b8786bb305so2073113a12.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 23:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796455666; x=1797060466; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XoDOWSCh2q+xrvkf7baEkIRo3quWwIRXZlzWINF9efQ=;
 b=zixdCPPCU4cENnVxwonZHBhSOjCFWFhCOjV58N59+KpoPTGHQ9376zsLGW+jOQzOQb
 07eNeo+5S/gDuSs/A7tYqrTVwlJNo0Vygj/2lnQbaGQ6tlOS9vKduGELMlaJiwGOaWtO
 HlNzdZkHnjeJvcFt/wswIp0nHAQ/rGlBVZMrWMn1LcfGiLBhhou5dke0vHJllTLJYuYv
 S7jgUD64gtX0UhrgBS2sXublBfRtXip0UWFML0skQHmbK4hqln8+Hyzo9in0xJVmNt26
 zX/QX2ZGfD67n7SKXJbJBBwTa5jbGq8VgcLKA2caHnhvwAFlR39gHOdSKofBmB5oSmw3
 /y/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796455666; x=1797060466;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XoDOWSCh2q+xrvkf7baEkIRo3quWwIRXZlzWINF9efQ=;
 b=EiaC1UawMOkcEIldsxUV107LCZXIaMdhtzqFCdrvNJTvSsEaSM2jefN3h+5uyzUZ2m
 v4fsrfzev7FGGuCiVE5pO8BfXgN8tRt1cKrSdtBUHq1ab2GcxgWUxMwlVG5mj3pwR2iA
 ZVtAz8eGBzr2r434P8Okci+1Huq4SUD6gmWnPA61y31cDMvmJVnXgLSW/v4TwZuDs+pN
 EU7pRc5atmoXMCjtmRAx5H4/Zro0lnMrkc90jA+rJ/kWJ85GGuyZ9QRkbID4Gh1xrOBJ
 ZWeHsH1603CdWHbl4YHTgSS+D444PMlvGBP0HpxQ5jdhQ4ibQ4SLFJvJ/jWJwaqRGTRj
 TN3w==
X-Gm-Message-State: AB4q+uFsQ4ECUlmeprk+hF98CcjntoV5jWoWpWVEOG8h3DN6smqqVVK/
 ycnuiVKWlI8mf/S8BqQ+Q7747bo0jVj3qUVrfxXhMF4PBUqAKEw9GrFflGoJgWIT
X-Gm-Gg: AZFdTZfuLBdSLSgixkpUUy1Dp0bCxUyQWnGMAg542QBwNIgNzbEteflpaj21iXogp6H
 46zGzZ8K6TkT6a9Ku/TIvEZTtsnDwTl1io4GzGfVxsQPbXiZIOFY+1c+K5de8VdbvUGcqVgM/m6
 sGfNSMD/V/+iatWK5dd0YLPgmrW0+2UrKWEg3qXDIfN0sP1n1MLSQjsezee9C1mt4h2BmJ8VPMr
 ND9Gr6UhmrkPhz81x8DwFSCrKl9A1b2mfXqBRB4VKydJd5aR3lTjCRNtB2btjj2iV575dN1v3wS
 64OsSAA2ffOCELM9IJUKWRHP4+j2sV2Kqxh+zg7T2ElUCN5CMyZzLx/I5HxKUDD5EDWYT7/LfCK
 ta10qCSnm+Xoc1B2jxQye8x1m5aTdmd5P1zQU4tIbJdq6Z5p9gohqMebdSWkabCUZk4pgHmmRfl
 MgoXtw0YVUtjy1ZWlUx5YzNvTBQHVgNd2NTrEYswme/hKP6O5+BgsU1fnC+zTzbcpqNXoj6wzEe
 IkSwwzGrhz7JGvL6bgl/Q2xI0SgJNM0QrKG0rACDoCYBSSURgSs/H+4KhAAQ+FiifwXjikPSkEN
 lQTFnpiZp7QEfqfxvmpMgCVpkW1bbg5Swt/DCEYayUfguu39xsBMLONf3XXVlSTW0BJ4jnhJ2f1
 XVyAZKBBmumaSCJK48C3TBDg2H6VbmAywDKOgYik=
X-Received: by 2002:a05:6402:194e:b0:6b8:85f7:ed7 with SMTP id
 4fb4d7f45d1cf-6bcc1641bffmr2511071a12.9.1796455666000; 
 Fri, 04 Dec 2026 23:27:46 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbfe0f76sm1590857a12.18.2026.12.04.23.27.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 23:27:45 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>
Subject: [PATCH v2 0/5] qga: implement more APIs for FreeBSD
Date: Sat,  5 Dec 2026 08:26:31 +0100
Message-ID: <20261205072637.90459-1-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x52e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

This series adds FreeBSD implementation for:

 - guest-get-vcpus
 - guest-get-cpustats
 - guest-get-disks

It also adds new test-qga tests for 'guest-get-disks'
and 'guest-get-cpustats'.

Tested locally on FreeBSD -CURRENT amd64.
Tested with libvirt/QEMU Linux host and FreeBSD -CURRENT amd64 guest.
Compile tested on OpenBSD 7.9 and NetBSD 11.0.

Changes since v1:

 - Use less confusing "since" tags in the QAPI schema.

Roman Bogorodskiy (5):
  qga: implement 'guest-get-vcpus' for FreeBSD
  qga: implement 'guest-get-cpustats' for FreeBSD
  qga: implement 'guest-get-disks' for FreeBSD
  tests/unit/test-qga: test 'guest-get-disks'
  tests/unit/test-qga: test 'guest-get-cpustats'

 qga/commands-bsd.c    | 171 ++++++++++++++++++++++++++++++++++++++++++
 qga/qapi-schema.json  |  67 +++++++++++++----
 tests/unit/test-qga.c |  66 ++++++++++++++++
 3 files changed, 288 insertions(+), 16 deletions(-)

-- 
2.56.0


