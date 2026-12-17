Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391E5606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=gU3DOG5H;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=osdev.it header.i=@osdev.it header.a=rsa-sha256 header.s=purelymail3 header.b=jddL/UXO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=b7PnEJwx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:In-Reply-To:MIME-Version:References:Subject:To:
	Date; bh=rs/yg+TObbvlDDs/hbAnkUez7kl8ZUQ5HlpxMRuDNM0=; b=gU3DOG5H2HUhRPGtYeWs
	6Lpy+94IaSM+jIQzsoyyTqtxsra2ux+YQFkYA/b1wUY0ngzZOJfG8lqwzVTlsY455vaGl9SXN7Yvs
	jS72onEFa97CtTz9qBot/Avv/kD4x5EkM54hyKRSdns7W4BXW24hsExcVDurZwikJLe/SEkW2KLlc
	K6fsiWXumZB7CXGeNutoktGfoDnUQ7OhjWdvRpfjLxCbFX/uqkDJIwPqDQXKFabbp53mqHs+ExZqW
	siHA3A8Fo+9IZW9rnMyiih4hlMUy24iw5cUSMPwIdUfDoAQ8E7NGrhXmyBCVdZ5lydb/ZZHxbAUG3
	hKtPiKFCXp29eg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIW3-0003bV-5C; Thu, 17 Dec 2026 15:56:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xeDv6-0003t5-My
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:01:30 -0500
Received: from sendmail.purelymail.com ([34.202.193.197])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sgarzare@osdev.it>) id 1xeDuh-0005TM-JT
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:01:19 -0500
DKIM-Signature: a=rsa-sha256;
 b=jddL/UXOkkqq0BqRS60RDMH9fsmfbW8xnp3ae1O8YzriBJrHwZAwyzlh6qje1RMeByqsBL1hgeKOPWufmmQHzAGFxEswRXGpZomEzo5acOB3Jp1AnurDAEHY9Ns1fX2kGc5mig/8cZZ4wEUKFGDwuEtkXUccLOfu9XFXWozcSgQmJMLVzlawABzY/5Iw0xGYHLbaUj+O0ugJ86hM611P11ELV4/fOdxW3pnZ8rnW0eJZPBICR0bB23g1O4V/1QxEUkMOCexhJKRoApta1UNS9fY028U/8USc7NnLCGOcQLJa7ZEp2GLrWzJkA2/aanCJj75YUw4NjMVumxtNpKh/Kg==;
 s=purelymail3; d=osdev.it; v=1;
 bh=aJCWLUdJyEtIARPeKpFsMZK1EW1GinJScCXbyP8gAYI=;
 h=Received:Date:From:To:Subject:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=b7PnEJwxG2IFJndjLF4/22AmM8knrL39eHp1Bhz5pgC1+RhT3Gao2nvIjo5i9wVRXLOQQUKqqUQQ/6leJY0YQI6Ao2RqXuZ3lSe9wzM05fVBhHUcFYmltiWcdPHCLL0QFbpIGuf2kcR6GqxwLjyiwkxaoGNGjJnzUulJJiJEf1AgI7WyQ63LhcYEPeNX+RjNOC+WE1pnSyvWYtijQe6Q1As385yo3otpiTX0o0jfN/nP+94qmORL1dFHBfCpHzle1HH1CLv+T/kWS2tbuFSez2/vM+jZF0qD2QKFjBucihPgyaO2lBTPLoxdhhB+zvopGaauTt5yhHKYzJhpQ/6KrA==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=aJCWLUdJyEtIARPeKpFsMZK1EW1GinJScCXbyP8gAYI=;
 h=Feedback-ID:Received:Date:From:To:Subject:Message-ID; 
Feedback-ID: 1915243:72369:null:purelymail
X-Pm-Original-To: qemu-devel@nongnu.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1139004148; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 15:46:16 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:46:13 +0100
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: qemu-devel@nongnu.org, Stefan Hajnoczi <stefanha@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>, "Michael S . Tsirkin" <mst@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH] MAINTAINERS: Update Stefano Garzarella's email address
Message-ID: <ayQDb-yw3L3QOhHO@sgarzare-osdev>
References: <20261217152801.745877-1-sgarzare@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261217152801.745877-1-sgarzare@redhat.com>
Received-SPF: pass client-ip=34.202.193.197; envelope-from=sgarzare@osdev.it;
 helo=sendmail.purelymail.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:30:57 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Stefano Garzarella <sgarzare@osdev.it>
From:  Stefano Garzarella via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:28:01PM +0100, Stefano Garzarella wrote:
>From: Stefano Garzarella <sgarzare@redhat.com>
>
>Switch to a personal email account.
>
>Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
>---
> MAINTAINERS | 8 ++++----
> .mailmap    | 1 +
> 2 files changed, 5 insertions(+), 4 deletions(-)
>
>diff --git a/MAINTAINERS b/MAINTAINERS
>index e35c8d865a..85d6e0c9d6 100644
>--- a/MAINTAINERS
>+++ b/MAINTAINERS
>@@ -2547,7 +2547,7 @@ F: docs/specs/iommu-testdev.rst
>
> vhost
> M: Michael S. Tsirkin <mst@redhat.com>
>-R: Stefano Garzarella <sgarzare@redhat.com>
>+R: Stefano Garzarella <sgarzare@osdev.it>
> S: Supported
> F: hw/*/*vhost*
> F: docs/system/devices/virtio/vhost-user*
>@@ -2563,7 +2563,7 @@ F: tests/functional/x86_64/test_vhost_user_bridge.py
>
> vhost-user protocol
> M: Michael S. Tsirkin <mst@redhat.com>
>-R: Stefano Garzarella <sgarzare@redhat.com>
>+R: Stefano Garzarella <sgarzare@osdev.it>
> L: vhost-user@lists.linux.dev
> S: Supported
> F: docs/interop/vhost-user*
>@@ -4209,7 +4209,7 @@ F: tests/uefi-test-tools/
>
> IGVM Firmware
> M: Gerd Hoffmann <kraxel@redhat.com>
>-M: Stefano Garzarella <sgarzare@redhat.com>
>+M: Stefano Garzarella <sgarzare@osdev.it>
> M: Ani Sinha <anisinha@redhat.com>
> S: Maintained
> F: backends/igvm*.c
>@@ -4527,7 +4527,7 @@ F: block/win32-aio.c
>
> Linux io_uring
> M: Stefan Hajnoczi <stefanha@redhat.com>
>-R: Stefano Garzarella <sgarzare@redhat.com>
>+R: Stefano Garzarella <sgarzare@osdev.it>
> L: qemu-block@nongnu.org
> S: Maintained
> F: block/io_uring.c
>diff --git a/.mailmap b/.mailmap
>index c44990fd3d..960bb9f62b 100644
>--- a/.mailmap
>+++ b/.mailmap
>@@ -124,6 +124,7 @@ Roman Bolshakov <rbolshakov@ddn.com> <r.bolshakov@yadro.com>
> Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> <sriram.yagnaraman@est.tech>
> Stefan Brankovic <stefan.brankovic@syrmia.com> <stefan.brankovic@rt-rk.com.com>
> Stefan Weil <sw@weilnetz.de> Stefan Weil <stefan@weilnetz.de>
>+Stefano Garzarella <sgarzare@osdev.it> Stefano Garzarella <sgarzare@redhat.com>

I just figured out I could used the short form without repeating my 
name. I was confused by the line just above.

It should work, but let me know if you prefer a v2.

Thanks,
Stefano

> Song Gao <17746591750@163.com> <gaosong@loongson.cn>
> Taylor Simpson <ltaylorsimpson@gmail.com> <tsimpson@quicinc.com>
> Yongbok Kim <yongbok.kim@mips.com> <yongbok.kim@imgtec.com>
>-- 
>2.56.1
>
>

