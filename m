Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCEB606A330
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 11:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0EMjsC6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZoJ3-0008JQ-8t; Sat, 05 Dec 2026 06:51:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZlzi-00064U-4W
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:23:50 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZlzg-0007Jr-Jh
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:23:49 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-386bd881d39so3113134eec.1
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 01:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796462626; x=1797067426; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BChSmxW9zzYtxITHM0OCdxjr0PeBRsmGw31UvpxiCZM=;
 b=A0EMjsC6pdJ0QjTG/yq9+FPCGign2epxk0qnaZAWB/PHaMHoKEHknzjK4wfDs9CkOc
 4j+MEml8dKwoR7it7qEtRAv8SzhFwZOExc2FCDLo01geTiWTNcezQyV1ZglGlOxQMzr/
 BWLaFK7LM6z1uEbmkQ621KL2LG0BdqtAtxUXsCB6e5FykJYLHYBN3YIeWNjy27HBiJnN
 cUn8+lw7YO9JAcuDD5Z2XBkVh6NpNCX/AGXaDn9PG6EBo/HMOx1PxromBC81/Q5xkl4U
 LdRSnwLxBl4LGl8edc/icI29qazDdtglkPGcKaCeUkohGBMMmdoWtdD1eHyM/+B2ohTb
 BmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796462626; x=1797067426;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BChSmxW9zzYtxITHM0OCdxjr0PeBRsmGw31UvpxiCZM=;
 b=2orHLX3Hr+llS1uxqGmWklkFo4rFSXb2tXWTdQCWoRT+6637rXq7gDvBdVzM2Yy8il
 3qV8XuOTrpS3cpORsmr4CTlhph3bDatzOZSwOELW6L3Tb7/BBHeNVONQy9c3hD3UrXHN
 EaHWzaw55o24k0v6w7znjIS+HyWQ9KJjm2RlJyT3OFIG6IMGuwUTyy9FfU+HJOyJVez6
 vlKSvW/YVaHF2VmB8rtXYOeCZolDQg+MsdUgnWoTrcXJ5n9mVfVE5eLYS1sUWqBj8sW1
 WDWHVo1pbKGPUK1NX5L5y6gvSJ5lXmbaPWj7FQjZc6XUCUnHjMKhCcDQVu3xI3VRNhfN
 6Wkg==
X-Gm-Message-State: AB4q+uH/xuMTeFqrXrtRXQvJshwjS41/K2ThfMjq+B3WT05purl8qrIH
 owP+ciDdZGv4YORBPZEl9z4XX+jSDnExM/iCaZftU9oDCRVIPdxgDyPer3OYvSX3
X-Gm-Gg: AZFdTZcSABl5eMbGKRshv+bgQnxbUpBp9DkpFMRqoRGMvW038dNQPYuV/ew+6alPgLJ
 84mEMQ72J9Tw9NiK0KEKQG6Xju+CC3mf+0yHVR3/7mbhIVlOnRBAE9xPiGUZZeW/MKwW3a7w0QM
 pjfIEmTD7iGa8GYolep2JG9d/gSE3LZyceTT6GLiFZxsf7hJKJEdk/WxGW6JwEXcnknXNFdHR2M
 XFkK7Utvzc18/0nwIARuZ+kfnWM+/EWAUkZx4vqGZBLudURapdNzKMQ+z2ofy1Dx3v5EAxbjdyW
 fdJQDEg+v4sCBsgPCt4vGUrrQ8Hi7A/oGA2RbpKnAcIGFWuer+8or48c74ngmUglUElf5IUdoBl
 mVm9fb+bkaUf8cOkRRsPzGUJBGDlDMUQfqZCipXqF4eDPOJLKgR4ohqlikC9tpIJ1+A81xqRZab
 JrnwbHReF/2p1olULq1HS7Z/BgfVGp/bhF9FiuVGDRzvAbkVpXpNabY7J66c00+CoVSevgoQn1V
 io/hKGOGlBKLg6uvwF9ozVPs9IJJvnVACGINP4soxUZN9vJXWD21SB629YYNt54/bkDDvMxAoJ8
 uWh6dFbblzKoyDkt6aFPGPuPLOJst7Hv8Q6WOslfqI8ceM8C7ovtIyQKDwOU
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id
 5a478bee46e88-387521a1addmr4468204eec.41.1796462626386; 
 Sat, 05 Dec 2026 01:23:46 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.59.25.166])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm15773333eec.29.2026.12.05.01.23.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 01:23:45 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 stefanha@redhat.com, fam@euphon.net,
 Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH 0/3] block: fix FUA flush ordering with write_gen
Date: Sat,  5 Dec 2026 09:25:11 +0000
Message-ID: <20261205092514.404-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=akshatrawat095@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 05 Dec 2026 06:51:55 -0500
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

Hi,

This series fixes an ordering issue where emulated BDRV_REQ_FUA flushes
can be skipped by bdrv_co_flush() when bs->flushed_gen already matches
bs->write_gen, including file-posix under aio=threads (GitLab #5056).

Moving generic FUA flush emulation into bdrv_aligned_pwritev() after
bdrv_co_write_req_finish() ensures bs->write_gen is incremented before
bdrv_co_flush() runs. Updating file-posix not to advertise BDRV_REQ_FUA
for aio=threads lets the block layer emulate it uniformly (once across
max_transfer splits), while raw_co_prw()'s thread-pool fallback calls
raw_co_flush_to_disk() directly if entered with BDRV_REQ_FUA set.

Tested locally with unit tests (including /block-backend/emulate_fua_flush),
qtest-x86_64, and qcow2/raw iotests (including file-fua with aio=threads
under writeback and cache=none). aio=native and aio=io_uring paths were
not executed locally as libaio and liburing dev headers are not
installed in this build environment.

Thanks,
Akshat

Akshat Rawat (3):
  block/io: emulate FUA after bdrv_co_write_req_finish()
  block/file-posix: let block layer emulate FUA under aio=threads
  tests: add regression coverage for emulated FUA flushes

 block/file-posix.c                    |  18 ++-
 block/io.c                            | 111 ++++++++-------
 tests/qemu-iotests/tests/file-fua     |  76 +++++++++++
 tests/qemu-iotests/tests/file-fua.out |  15 ++
 tests/unit/test-block-backend.c       | 188 +++++++++++++++++++++++++-
 5 files changed, 349 insertions(+), 59 deletions(-)
 create mode 100755 tests/qemu-iotests/tests/file-fua
 create mode 100644 tests/qemu-iotests/tests/file-fua.out

-- 
2.53.0


