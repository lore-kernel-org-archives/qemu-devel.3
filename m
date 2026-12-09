Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18C4606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=wc6jnfR5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGO0-0001cH-PA; Wed, 09 Dec 2026 07:03:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbGNy-0001c6-E6
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:03:02 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xbGNw-0004Kf-Ic
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:03:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=4UUf3ISSAbnR0fDx4fQiqWtLFzEhg9TlrPHkxEww1/U=; b=wc6jnfR5+PnaZ1OZrYyMNNp1yi
 x2JAmtqNj3uz/GEWPcZ4zlRoIW2V7mqQ2Ypj2ekKQLNl1cKhkhhCzjI2xb44gXQwbVoqfI67f/Uc4
 TZUwbFkP7a17WImT56QCXikYlGwkr7rZYSc1RnR6LTpPUsc9qgAf4ysCH0FdOhz218MsvLokBbgr7
 MXXCHNQ8//+Zz5zGJ2fZapXQj8A4/6uzqU0EQN+SqUxE0iYrvtsNYOyJ6Wdtkjyw/69wB+TdscHcj
 KenCTf7AdrXUipaARmaP9pKF70UHfRK/53rZael7MWM4EJ8ow3IZl7hU8NmOqr5ijNtGwDleCkP9R
 dekNsOKBmHubiHKfinp2wX7Easts/yRJr1grs3zq0FCHWbafcaPI5wAozcbH1chs1Y2+qg5S5P9p5
 lIW/QOCQWBKmQCE230suADo5bf218ry9THAqsLR7BXwBuSg4qlOvzBLp+8S1A/hKS7dRejeokNh1o
 Yshv8d/bHBfmzjbYYigAh9pMighKJOzbFWnyNkyMioG5M5FqFQ69oG9cyNSVR6LqJxM1LMb7T2OFx
 eIpRT4bE4wNJsSnFmnwmo/4zR3jbJyIt3V7vkRpta/Q3dHS95UJsyFiErT+uscGtEdu+E48C2UxA7
 J/CWAx0QwrcsHLbwGc+AHgnvQIdk9b3BUKd+AKRCM=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org, Niklas Gollenstede <gollenstede@ibr.cs.tu-bs.de>
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH 0/2] 9pfs/local: allow exporting traversable but
 non-readable directories
Date: Wed, 09 Dec 2026 13:02:56 +0100
Message-ID: <2373616.iZASKD2KPV@weasel>
In-Reply-To: <20261109155503.2530430-1-gollenstede@ibr.cs.tu-bs.de>
References: <20261109155503.2530430-1-gollenstede@ibr.cs.tu-bs.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, 9 November 2026 16:55:01 CET Niklas Gollenstede wrote:
> I often use (NixOS) qemu VMs with the hosts `/nix/store` mounted as `9p`
> share from the host. This generally works fine, but stops working when the
> read permission on the `/nix/store` dir itself is not granted to the user
> running qemu. Almost no application should have a reason to read the
> `/nix/store` directory itself, and since both a direct and especially a
> recursive listing can be huge, some programs misbehave if they can read it.
> Nix itself recently gained support for having `/nix/store` with mode
> `1771`.
> 
> The solution seems pretty straightforward: open a few root-directory file
> descriptors with `O_PATH` instead of `O_RDONLY`, as they are only used to
> `*at` child FDs. Reads, if attempted, should then fail in the client/guest.
> 
> This is a problem for real users, and I knew/suspected that changing a few
> open flags to `O_PATH` would probably fix it (and I did a quick attempt at
> this myself). But since it is much faster and honestly also more reliable
> ...
> AI disclosure:
> I had Claude analyse the problem, find the necessary sites to change, and
> write a test that shows the problem and the fix. The (100% AI generated)
> test is included in a separate commit, so that it can hopefully be accepted
> or rejected independently of the actual fix. This and the first commit's
> message I wrote myself.

First things first: QEMU has just recently relaxed its position on AI 
generated contributions, from a complete ban, to a "work better, not faster" 
strategy.

For details on the QEMU policy change regarding AI contributions, please refer 
to the following commit:

  commit d16faf691ce428691e691dd700be0bb1f8980b17
  Author: Paolo Bonzini <pbonzini@redhat.com>
  Date:   Wed May 27 14:55:05 2026 +0200

      docs/devel: relax policy on AI-generated contributions

This new QEMU policy is officially in effect since its merge on last Friday:

  commit 58dc458073212c91df22d294a3c846b7f10818d5
  Merge: f210851c08 e934c5d9ac
  Author: Richard Henderson <richard.henderson@linaro.org>
  Date:   Fri Dec 4 08:22:26 2026 -0800

    Merge tag 'for-upstream' of https://gitlab.com/bonzini/qemu into staging
    
    New AI policy.

AFAICS your series now matches QEMU's allowed AI generated contributions (i.e. 
in this case: bugfix, less than 10 lines of code; plus test code).

But apparently your series requires some formal changes:

- The QEMU policy requires a "AI-used-for:" trailer for documenting in more 
detail for what the AI was actually used for.

- All patches must have your Signed-off-by: tag and your name as author (and/
or of another person involved of course). Further detail: the Signed-off-by: 
tag must follow the potential AI-used-for: tag (if present). It declares that 
you read and followed QEMU's AI policy.

- And reminder: commit messages and cover letter must *not* be AI generated 
(you said you did write them yourself, so it should be fine).

- Assisted-by: / Co-authored-by: / Generated-by: tags must all be *dropped*.

/Christian

> Claude (1):
>   tests/qtest/virtio-9p: test non-readable but traversable directories
> 
> Niklas Gollenstede (1):
>   9pfs/local: allow exporting traversable but non-readable directories
> 
>  hw/9pfs/9p-local.c                       |   9 +-
>  tests/qtest/libqos/virtio-9p.c           |   4 +-
>  tests/qtest/virtio-9p-test.c             | 134 +++++++++++++++++++++++
>  5 files changed, 142 insertions(+), 5 deletions(-)
> 
> --
> 2.54.0



