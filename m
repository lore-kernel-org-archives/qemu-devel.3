Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9C2606A32E
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ngrmg5uN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTsx-00033Y-Md; Tue, 15 Dec 2026 09:52:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTsp-00031J-Ep
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:04 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTsn-0004ol-Vc
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:03 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cd69954c755so627087a12.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346320; x=1797951120; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DRZ6TxD8K0vCG8pJieFake6vXvpFPWgOpUXLatscwfk=;
 b=ngrmg5uNs/0c6ZgZfkaW/fpTkOfc/5T4fuXmVHQSuJiHslUh0PpYFcZ0FP9236jge3
 e+jOf02AWmEGgHBKzMS3bA2yymyDWh/Km/DkxPPVnM8F52ivSCdEasEwAcV6T20+Vf3B
 y22/vUJBS4BID6aSYRJj2QT82VBOJeICsbD8mfmo8zl/Z3WP8jTNT4P1Z/Qws7sgRRhU
 0rfa9S7eillCP1nYe8g7Mr5ImzOsmC8HEywKmNGi4vCWSG4moD0AFnZIwV3u6MDdAPpo
 xJzm569+K5eKafEhgQ7xe6tIoE5uAVbGlgA+wLDCIfmrb6vBYhGCVl5PQinda38Ju3YD
 wf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346320; x=1797951120;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DRZ6TxD8K0vCG8pJieFake6vXvpFPWgOpUXLatscwfk=;
 b=LwDsYWvZbZQDfPoLJSTqOWcTUMhsg5VGShkkb5HZmqn/HNmz0xQdICUq657afoRgfa
 cTPHP2kMPBjMjMU5f6mUngzhT0jS3huVo+81XzYRxx5xTgcoCZxxmLdc8DFRoGO9hpZ1
 avpz1X28QBPq49M59bxPdx2tyrY7+snS8c7tUpdcaBq5fKJB+fJ/P+cQ5yO5X3yBG6zV
 pLZ677DjPJrW7ZGu0rlxoM3m2MSJ/O0c2IbMTgMbsZShKIkltwjfac4a4hqyr7MbhOci
 I+JhwBYgmk8gqHIlprmkpaVzO7VuUIoe8Xg9rvBQ4sAW9qgFis84Fge8L9xEl7TKMmW1
 BV0w==
X-Gm-Message-State: AB4q+uGH7dUbh0CTJYZebOsjDiXAdXruOAazJiSn7JGULf/rtG7/0dw7
 xWHzKvAccq94dteYYt9BPtQxW78kcdxilxfQOlL/Y6UGdXbgKVcWqUVkqfeDAwn3
X-Gm-Gg: AZFdTZdgly5PrNOG1md930X2VOzpyW0NEgQNm3jWfrzJSoDPzo6v8wRX27+xbVvYWmM
 Z/sIBIUpSW21UlX5bFbp3lvvuJhkM4l7M70ia1KjVXQ1RnHPum1Y6EG601JbPlUOd4strw9kiaN
 VJS6MPiBdprZtQ6Lr4c1wWHnPkiTXwquj6phY0Fyj56JmpmOfT8LQsALt/uZwCBB3Duqi8bJ2Av
 dz4AFJedAfWZmWSU0127OUPuIU2vlm2+MyCoP0k9a/3smtRam26PXZ1h7PsE41NC3BVS5jcM5aZ
 YPktllvrIb4c3L5VNWQSS7wIOk/3Dw02tx0c4xoGkEfQHHANRE1mCjiF9yu3zQYRjecCsUWDQPS
 G4bWSY1SWFBUvcArz4fdVc6N5Y/1y2N9Grah+BeEUnsqc8bxkpIUyFJtm22IuVjHWfJ/LGGUBCz
 Ruf9d6QLoeAh+aXDVfZAyFtRHMoRk7TkxZuPsLyiDXTlOMJShw8kZRdfWsPEJn+PRP973g0bpW3
 od2LQkCxpm/OZDVG0aCUdN9OiumP89T1Dphn9c2U5NFAKd5EyrYIEyfcK9OamAHHhTncZP1gu70
 addLOdaeckvnoZQgqUG+WZiIDVtdgdbIwU5qqr8CdEfVln9jJ0sYgQ3AH0wn54k=
X-Received: by 2002:a05:6a20:c903:b0:41a:badd:19bc with SMTP id
 adf61e73a8af0-42341422d18mr9811762637.40.1797346320203; 
 Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c84360bbsm1996562a12.6.2026.12.15.06.51.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:51:59 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 0/2] linux-user: fix setsockopt(SO_ATTACH_FILTER) buffer
 handling
Date: Tue, 15 Dec 2026 14:51:54 +0000
Message-ID: <20261215145157.1163543-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x535.google.com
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

setsockopt(SO_ATTACH_FILTER) in do_setsockopt() locks the target filter
array for one instruction and then copies fprog.len instructions, so a
filter that reaches the end of a mapping kills QEMU with an internal
SIGSEGV.  The kernel's argument checks (NULL filter, zero length, length
above BPF_MAXINSNS) are also missing, so those calls return EFAULT or
ENOMEM where the kernel returns EINVAL.

Patch 1 locks the number of instructions the program declares.  Patch 2
adds the length check, in the order bpf_check_basics_ok() uses.  The
same lock shape is left in strace.c's socketcall path.

TAKANO Mitsuhiro (2):
  linux-user: lock the whole filter in setsockopt(SO_ATTACH_FILTER)
  linux-user: validate the filter in setsockopt(SO_ATTACH_FILTER)

 linux-user/syscall.c                          | 18 ++--
 .../multiarch/linux/linux-sockopt-filter.c    | 84 +++++++++++++++++++
 tests/tcg/multiarch/meson.build               |  1 +
 3 files changed, 98 insertions(+), 5 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-sockopt-filter.c


base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


