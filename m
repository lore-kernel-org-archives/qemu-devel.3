Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CDB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUHSLycy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe24a-0007Gd-SU; Wed, 16 Dec 2026 22:22:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24Z-0007GV-9E
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:27 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24X-0001W6-L7
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:27 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f01f296937so2796335ad.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797477744; x=1798082544; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vo+3FUwCrpc1MU0phfKN0BEW0AWVVYGR+43MX1EG4bs=;
 b=YUHSLycyOpEr3QbznizSIlauGllgxUqXUAgFUYz52UuOYe+haW770Jf71/E2Vg1j3T
 QsAdi3gOkFNEZSRTB7Sh3dYeEVIR8+NzuwjC3Mn1KxO7J2aJpzfsxGnxd2SQiNJuP+Tw
 Yau5gqkGg+XNgoxjiBB3aDS/Cf6vdi4xzIBJIKs161hhz/zvizx+g2QV1nXL9RTjI3fd
 D34Jc1iuJ74WuJUxX3w1MV4VnUZ1rDS0GOf9SIugws0ZBKj79ihOWLAU5gG3upyUqPXK
 qCABeq4CoeoXoIJv+rcfEx/AD6ttBh0qpP74nW+TA8q9uLF8XzO6tCErfvNurNrSJxnW
 u9Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797477744; x=1798082544;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vo+3FUwCrpc1MU0phfKN0BEW0AWVVYGR+43MX1EG4bs=;
 b=Yf5lz1b8ljGItwTvZshR7iVBDtwaTxdv+S/O+xCuPkPWI74G0pQUwbshxC5f8TuQy6
 Ey8/dcmoZxnFUNKWiyEaMyD6cLf/KmSqj/8TMSF2Rk1U2jkgpRpsegH1PvEisVi8DdIf
 NnSHb2ckYg71adHZJv6APYEKqQA25t4k6roZ5wQ12xT9GU3xQyX+QVQRIXM+fRLw7U4L
 IwV1vyFSCxO3580tI4+ObDOyDh4yojjSqL3tnrfM1e+zKMQL3ObOYvd9h5RwGtYWDUvn
 iGK9sTBrgeJE9d4dQ2AOjiLWLaWhi1Y6mD6R9WyXLNOO6ws13BICuu596yQwvs7YUzVt
 FfIg==
X-Gm-Message-State: AB4q+uFuob836tjuepHsMexn8dhH8htYboXz+GW93jLaI8ccM32Mcc36
 xkdJo3hBJyv/PTM2aeYDe1pkkPIdkIBnc0I8uIZfyynjIKiXJ9AVroHc+GDIEPdK
X-Gm-Gg: AZFdTZfT5UxZyXwkUyq7kHhJYGHCn1UeqcxpPA8/e9VHpNs13OT2XNWhF82IQ4EIq2u
 ht+wIbN447f/577Zrds/zOHMDL9kUqDa+J2FxycygekeN2bj+b5U9X9Qlw7CHsIUa+z5q6+QUJi
 SEx/Fb4LkOh3j4pjcqcZCt3pg8QO850BTEM6zSXcsKJ531X+85aO0pHUrgb1Bn37CfQ2rYETdrF
 3vKNHeUvIGBXNy/olRJK8gF0/ZOE9Ms9rP9k/agJh/+LuvFUPpeD/bwQXpUKN4FcBhAHff5zcD+
 PeK68AfU6XgdNYy2Fuc7wA36GUEmzLHJASxwPwkZMJbZJdnASslVJ5wk7EmZjKJ+hbKR5kzroPq
 WYOMcKVeNH6dbnKdHd02riEWBHUUDRvxb8Tkf6X40Wfvt+T0M5oxhunikw5UxO+q26fnEDf4VNI
 EmkqnPqfVI7QW5feKpBhMgNlkKPcXTebSMkl/z94uX4hoBGU8lUnyOwEbaBpF0uU2fEYE3KGs+9
 MZO9G83z/XHSlc7pXdl4QWMnhA/SRdrLfsr+E9M2ABr3hOp6/ukuZS2abYMd/tPo7MtARahnrVf
 cwqdPanq+FQUyoZ5gcDDqfgJcxUM1uh4ZWDjcuJdvMrxH8v4n+6rdsm0eXV6/MlRzlKn
X-Received: by 2002:a17:902:ecc1:b0:2ed:3c60:7ca with SMTP id
 d9443c01a7336-2f548cad7b9mr5710175ad.40.1797477744108; 
 Wed, 16 Dec 2026 19:22:24 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9f049sm64426375ad.47.2026.12.16.19.22.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 19:22:23 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org, mst@redhat.com, tangtao1634@phytium.com.cn,
 alistair.francis@wdc.com
Subject: [PATCH 0/3] hw/pci/pcie_doe: Fixup buffer overflow
Date: Thu, 17 Dec 2026 13:20:11 +1000
Message-ID: <20261217032014.1498380-1-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x635.google.com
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

This is a few patches to address the remaining issues in
https://gitlab.com/qemu-project/qemu/-/work_items/3506 and cleanup the
DOE code a little bit to avoid issues like this in the future.

Alistair Francis (3):
  hw/pci/pcie_doe: Reject DOE_GO operations if already underway
  hw/pci/pcie_doe: Add a bounds check before memcpy
  hw/pci/pcie_doe: Remove unused pcie_doe_fini() function

 include/hw/pci/pcie_doe.h |  3 +--
 hw/pci/pcie_doe.c         | 21 +++++++++------------
 2 files changed, 10 insertions(+), 14 deletions(-)

-- 
2.56.1


