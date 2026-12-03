Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED53C606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=taktcycles.com header.i=@taktcycles.com header.a=rsa-sha256 header.s=takt1 header.b=Rm4dEfO2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ2Ch-0007JL-4k; Thu, 03 Dec 2026 03:30:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdmitry@taktcycles.com>)
 id 1xZ2Ce-0007J8-9W
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:30:08 -0500
Received: from mail.taktcycles.com ([136.243.71.244])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdmitry@taktcycles.com>)
 id 1xZ2Cc-0007Tu-Mh
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:30:08 -0500
Received: from mail.taktcycles.com (unknown [192.168.64.27])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (3072 bits) server-digest SHA256)
 (No client certificate requested)
 by relay.taktcycles.com (Postfix) with ESMTPSA id 3B80C9774;
 Thu,  3 Dec 2026 08:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=taktcycles.com;
 s=takt1; t=1796286602;
 bh=AoqZ0k9Bquets57Fyf5DWnlb2VoPNeZGLbB2cw6mKOo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=Rm4dEfO2nzKHe//1H/DmEANdsrR5h8XWXVCh90qY5rnyQosyvwVD82Gwpsoxn1P7u
 Sw72bOUM4ex68DkgEJ6axTycRkl/j1PieAYKpQHqZKcZ1fTinc/AZ2EEBedWsBypgR
 uJ57v3u9hL8BegOCdZ0B6Pu1tydvFGrZoDB6pkjZwrBcrRXFVlZU9JpKqTG9m84kOQ
 Xj4qZjAcEpj00xXVjKQC2yjkGS147xiI8wO6TXrJ8j0XrmQDNDzPxCkeda+XNfrf/k
 wzQf/o8wJundvD7OD2QkdMbiyJQYQPQGy9eZ+L1YXUPGQ2fyJfKQfsioHW1Yqgb9Uy
 ZG37xN1c0yScQ==
Received: from [192.168.64.27] (localhost [127.0.0.1])
 by mail.taktcycles.com (Postfix) with ESMTP id BA77E27B15;
 Thu,  3 Dec 2026 08:30:02 +0000 (UTC)
From: Dmitry R <rdmitry@taktcycles.com>
To: =?utf-8?q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>
Cc: qemu-devel@nongnu.org, Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: Re: [PATCH v6 00/17] vhost-user-gpu fixes
Date: Thu, 03 Dec 2026 08:29:56 -0000
Message-ID: <179628659626.3451862.12346586402381028082@taktcycles.com>
In-Reply-To: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
References: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=136.243.71.244;
 envelope-from=rdmitry@taktcycles.com; helo=mail.taktcycles.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marc-André,

I tested v6 on its stated base, 3c061218fcf3, on x86_64/KVM. The
setup was the same as for v4: vhost-user-vga with the contrib backend
(--virgl), a D-Bus display with a listener, and a Debian 13 guest.

- #4848: I injected a fence while GET_EDID was waiting for its reply.
  The injection was observed, and the backend and QEMU stayed alive.
- #4847: QEMU stayed alive without any "failed to read msg header"
  lines in 90 seconds; it used 8 seconds of CPU time.
- #4849: after stop/cont, guest reset, and another stop/cont, the
  backend stayed alive without sock_fd or wait_in assertions. The
  guest driver came back after reset, without DRM errors in this test.
- I ran 60 cycles of SetUIInfo followed 0-4 ms later by QMP stop/cont.
  QEMU and the backend stayed alive, with no QMP or D-Bus errors,
  backend assertions, or hung guest tasks. The display continued to
  update afterwards. The guest reported ERR_UNSPEC for two
  RESOURCE_FLUSH commands and one SET_SCANOUT command. No
  GET_DISPLAY_INFO or GET_EDID command reported ERR_UNSPEC, so this
  run did not establish that a stop caught either command while it
  was waiting for a reply. That particular window remains untested.

The tests above cover the reported paths; they do not cover every
change in the 17-patch series.

Dmitry


