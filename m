Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EF0606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD+XNmMJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9im-0006Dw-7k; Sun, 20 Dec 2026 00:44:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9ik-0006Dl-C3
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:35 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9ii-0002iC-DQ
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:44:33 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b9c0600071so459821a91.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797745471; x=1798350271; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hPMDnZ7YyVJmWYkPm9M9h9/kTOqc9ZHHaFCDUnU3jA8=;
 b=uD+XNmMJN90PxJBENJ4svRADzFL5OxSfbLW8yeTv8r4zY6KXlBjKflZEwhm9lkqFBy
 Syko1XFjafWS4C8uuUg4wJ6vS27WNkbAwTi847bt14RBNURwAVvJiglzDlSM0qMjUrkS
 MGyxnqt4S3G/JnXKWTbXxK+pyPMHWSYmjiAd/z4HfAnhRaYLWlsqhmGahKq/LFot4vt1
 DCYFSg7f2z2gP/Q2pPlm1RCFXVYRjVI74y07iUPwvM8L12zA0eVokFtZWN0ESIBlhjbz
 BNivUZx4yH08wUQq7MT6ozKjeU4LYcGBdfnqpAv4GnCLVkBiGMj5kmvFRonNE99zYi5p
 PE8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797745471; x=1798350271;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hPMDnZ7YyVJmWYkPm9M9h9/kTOqc9ZHHaFCDUnU3jA8=;
 b=urnmTJXRb3UG26+dgDtGqj0sIZdaLIwXIvORAWcRdmgUVAZjdrEv9CMbLAJgYDghJb
 9WkcgHZa8+MmtO8lqEQLV8dMhXjycuHyWrFhkNF+AE6GSin4xfB4Gj4ynBgaVdKtTqyW
 Ayds474mGQ0PEhsWsV4n4EysAj43VjkX+xEqmDoUgu9WJU1+meNIn0I2eVaAg3XI5Zd2
 xzXCxVZjqxLrYBy9bS/UepQHphHZwgoiKsSAhRGi5zVchajDo9eE5x1yu/EQ8PniJhLQ
 Bli8GVDT1gf5f2ULq8uIWXA9N4sVRmfxS3dGO/64dcRvnCqNkoImXvTLY83dXjcKN863
 c9pA==
X-Gm-Message-State: AB4q+uEdVK4lgMzX5FV9wSC+TZvU1LEVmxtNDogfKmXVlcQhxWsi7z8C
 wOwYnS+ZhlJ7NuYk2Hk4FAsqlbGe8UVdSSbxm2/12eJ+BVLIjeZC0hasMO3VW1cd44U=
X-Gm-Gg: AZFdTZeIU74O1zbXW0Ag+cYCC0Eo59diRqLTg/dbz8/NaEwqhjpix1rMu8kyOYeJZmr
 QZnd3L8uU05PTnTGVUQNndCrm/MJnqBw5tMtuMrKnKLq2DfryJcir4ol30hzmzl1p+6Ej5Vxrlq
 JPTsw9c71F2ay29YngYzZ72HEGHhwTTpBOSWwcvBtg1rH8l5hKZknFvQ8GZA6SnmfT+o06GxHhV
 WTMhiY5t5pVHJjP7o9XpEpqe9dv9S2fwjwkXXqGX3DnmJdavWdJpqyiJ/+Nw5xcwPOLCVviXsCz
 OxiQQrCYH0B8xd40L7B6V1yGoNderpdzIxnMjg5rGKs/lmj0doa6BAtFt3PTMZY6YicegNfzL+q
 7ITgiVciejRs4ktDxID7UnrdTIFArlchiUMlbK1WqDsGbl9F/lmQk5BxjPrwZobMZdqQw5nPi4t
 G45lAJ5YDmKXWavPx28ifjRaIObg8zxpPbd2NTfrJiYt5wpTvNzEjLUChS3YwbHasx+XLwdDbBp
 LJAR2oDBrPcuXgcKj7CsSmUFxWXwlydh8rOUx5ntL38Q/dHv56JjJXNqv91dXljLKGQdFu9B88i
 ijX3HrBjrjywDYqO2jeriEmtEyN+qLuFrr8Gj7MOcw==
X-Received: by 2002:a17:90b:28cb:b0:3b9:7d36:bade with SMTP id
 98e67ed59e1d1-3b9b3866542mr2749854a91.2.1797745470956; 
 Sat, 19 Dec 2026 21:44:30 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98c4ed87bsm6019962a91.2.2026.12.19.21.44.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:44:30 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 0/3] linux-user: stop putting guest-sized buffers on the stack
Date: Sun, 20 Dec 2026 14:44:24 +0900
Message-ID: <20261220054427.110917-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x102e.google.com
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

accept4(), getpeername(), getsockname(), recvfrom(), sched_getaffinity(),
sched_setaffinity() and poll()/ppoll() allocate buffers on the stack with
alloca() using lengths that come straight from the guest, so a large
length overruns QEMU's stack and kills it with a SIGSEGV, even when the
guest has mapped enough memory for the call to succeed natively.

Patch 1 limits the address buffers to a sockaddr_storage, which is all
the kernel ever returns.  Patch 2 moves the CPU mask of
sched_*affinity() to the heap, and patch 3 does the same for the
pollfd array of poll()/ppoll().

TAKANO Mitsuhiro (3):
  linux-user: limit the address buffer to a sockaddr_storage
  linux-user: allocate the sched_*affinity mask on the heap
  linux-user: allocate the pollfd array of poll/ppoll on the heap

 linux-user/syscall.c                      | 43 ++++++++------
 tests/tcg/multiarch/linux/linux-big-len.c | 70 +++++++++++++++++++++++
 tests/tcg/multiarch/meson.build           |  1 +
 3 files changed, 95 insertions(+), 19 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-big-len.c


base-commit: e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49
-- 
2.53.0


