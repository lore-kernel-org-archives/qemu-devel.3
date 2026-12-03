Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA95606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=sQBqZrs7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ6Fo-0007RE-En; Thu, 03 Dec 2026 07:49:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xZ6Fm-0007QA-CG
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:49:38 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xZ6Fk-0003wQ-Na
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:49:38 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so79211245e9.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 04:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1796302174; x=1796906974; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y9Wipzgjkar4ogX7ktpa/DqrUpamXSJE3vs+Hw1xBS8=;
 b=sQBqZrs7Qgn0At8/e6DAjXpmxBPO1p9k4MAhRkqAUYQdXxtcHJ0YW1E3ipJDD3La6n
 tFAXQsU5PDAcIt7XOxzG+P3fzwYakCUGZOg9UoErREvQyvrMZh4ei8/OvscOCLQfWmQn
 I8gZBjZs1IYZospuS7qLd2/brnbJtmdF7DWst88M18VL5E+6f3VTLN6cYmXP2lpw9K2t
 1UU02PqRw1wV/NZCiXFT0K829eX37ecexi8sQs40kmei3HhXx6gp3IABwC0gto8/a4ot
 KcQxTVELF6SY6riz/11/dDmThxTyYS4+xWH/8TaeiH/6aZ2N9xlhPqF5EV1AiXp14WaK
 X3TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796302174; x=1796906974;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y9Wipzgjkar4ogX7ktpa/DqrUpamXSJE3vs+Hw1xBS8=;
 b=wBFofIcZlAAokZk1HQHqPhjpo2QPl7ZSAAr7y+DyYeo85gT9HQ5oOyV4GbfNsmH9D6
 K3NETlEdG4ww7xTVe6htnLzbiggW65+LT06zkoRaY4a/8YAmHlGEH+SZ3+MhFWKaIfyH
 s8aUuGPVQxATTNPVgLLH3diJ5EXUkNHJpEH1LSl5XFlB/4rPcM2mM4PBNx+mvBFRB82K
 gxO+Q8r2iY4LBbmEemBsnTbrSFnDyXDVjsbA5bsCK7m0jkAQN0CqfIBLiWOzMDOuKxft
 RTW5MRxBvfVniguXDp3IVK6l2xtYXM1IWvi7pJ6l7l1vFqknEqNstsyqTQ3ReMQQ3fPi
 dM3w==
X-Gm-Message-State: APuU4Z8bByu7lgngpt36uVGxnyjTQ8kxi9Dej0x/rgfHSElpoXToiHTT
 dfXsKFSJwwS9Xp6tyU9kkoZoADd15RrD0Aa/XDc73OHuv50VvqiIuG1/ZRIOh2t23E7QNKmf1k7
 hGQAG
X-Gm-Gg: AZFdTZcLZXnL5BslB/FZsihlI1PeSXHrlymItPkbRbmNMiIGF0yIU/RYyJOpIlXhcQt
 /8G8sY/IhrzwHrO2dav6fBooK0d+k6KX5BF7mjGxBAI0r8dXNjoZvS296yslnfMd8UJNDcsoHgH
 Lt2KYNEhNLp6LBzShQsqcnOv6hUUTX1kZhtCQIgS8vxy7k9avrmxb78vkOMe/ulifaulLoIwnyo
 pgeaqOG4e9fMcqMiohle3rL182uDaIkgv0+wcxdbxRTkq6C2WcjCEJQeHH+uyzS7OkRjwAzG3lO
 4itsLI7G3QAnOuCRzdU1TvsaGmmJHofC/aPHKCfkDDX8dchsZniU6hvsayzdUCuRADLJ18IVaKw
 L1KoOyB+QnsT4WtZ/j90j7AyTu1GeUezbKDkrW84UK+N6aVGoGB18vq7KwlCAF8NybnP0ftC8Cf
 GmGx0JA+oMQnb2BAX4K8/FxeYk7YDcwvwL8X31jZ8pTZfpXzly5PAAZwIA8LpZVU047tQSWGeoS
 0Y9TvzwwZHT2bQSfsnQv7KlEJbSvR+7Nx8uK0ToIAfUP1MoxJLPEdVUD+VLtqLI3p1KgWy38oA3
 nWeOX+mjZFlPYaUl+GsUgs1xVOQ=
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id
 5b1f17b1804b1-4bb8880607cmr840572905e9.13.1796302174239; 
 Thu, 03 Dec 2026 04:49:34 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:1546:7287:1411:1d02])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm74386935e9.10.2026.12.03.04.49.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:49:33 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, "Denis V. Lunev" <den@openvz.org>,
 John Snow <jsnow@redhat.com>, Peter Lieven <pl@kamp.de>,
 Thomas Huth <thuth@redhat.com>, Hui Peng <benquike@gmail.com>
Subject: [PATCH 0/2] hw/ide/atapi: fix SIGFPE in ATAPI PIO reads after
 migration and reset
Date: Thu,  3 Dec 2026 13:49:29 +0100
Message-ID: <20261203124931.3371149-1-den@openvz.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=den@openvz.org; helo=mail-wm1-x32f.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since 12289dc700d9 an ATAPI PIO read divides by cd_sector_size. It is 0
after a migration in the middle of a PIO burst (issue #5087) and after a
reset with a read in flight (issue #4512), and QEMU dies with SIGFPE.
Both are 11.2 regressions.

A PIO read interrupted by migration still fails on the destination, as
it did before 12289dc700. That needs more migration state and is left
for later.

Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: John Snow <jsnow@redhat.com>
Cc: Peter Lieven <pl@kamp.de>
Cc: Thomas Huth <thuth@redhat.com>
Cc: Hui Peng <benquike@gmail.com>

Denis V. Lunev (2):
  hw/ide/atapi: fix division by zero in cd_read_sector after migration
  hw/ide: fix crash on reset during an ATAPI PIO read

 hw/ide/atapi.c | 4 +++-
 hw/ide/core.c  | 7 +++++++
 2 files changed, 10 insertions(+), 1 deletion(-)


base-commit: fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e
-- 
2.55.0


