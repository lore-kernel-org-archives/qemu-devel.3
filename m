Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449CD606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OqNjg7BJ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UU9OAU2T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIcV-0006oO-Rp; Thu, 17 Dec 2026 16:02:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xeE8L-0003hI-Qw
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:15:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xeE88-0001DU-46
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:14:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797524019;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=N2YzF2mLTOp206a26hGPTqtwU8NMTaWayEwXcL1CnnM=;
 b=OqNjg7BJqn37J7GDDDQdVf7sXBhJmzxEy6Nehrd+ko1cZ10O1TO4b9UhMcmt4LrG3gbX2X
 vGIHzCjJe3EcxhM0JOTD8pT97nlWUZWwgjRRaPfKWhESMoQchgVkngQY/FFmu0J0PWAhRY
 CvLQyAF5s9j1oiIyX3RQFwB7UAmcxpA=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-wohSVx4oPGSfuLgIoKSaOA-1; Thu, 17 Dec 2026 16:13:36 +0000
X-MC-Unique: wohSVx4oPGSfuLgIoKSaOA-1
X-Mimecast-MFC-AGG-ID: wohSVx4oPGSfuLgIoKSaOA_1797524014
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f0578f1d51so14142925ad.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797524014; x=1798128814; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=N2YzF2mLTOp206a26hGPTqtwU8NMTaWayEwXcL1CnnM=;
 b=UU9OAU2TgePaHYdR5T0CwlAITnW43ci8+PjyTWdH13fSMcrbjNg8qQH1BeGXVy5OJE
 7A9pYbN8PIKu30FTjMIS0P9/VKgECh/a2BuTrppycilVc2TIUp/k1B154tPgFRf5GZq0
 c8bic6tDWQV57QgMnWJKuFtr7b9THhnNMIaaUSVQz4DDe4BFFkoSDAD6CrwcN2UUBzUH
 SkagSxZUWQeE+CIPSIopAnxt5D7OKK3xKi7mKFMvKnpDcLWA2pixLkzHuvEN4OuhjECm
 z3MxzgecWuM/45SiIm3xSCLjcfULD2w8+9o4nSQL9dRceL2c9QDYXxx8J1CzTBpAwWXk
 w1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797524014; x=1798128814;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N2YzF2mLTOp206a26hGPTqtwU8NMTaWayEwXcL1CnnM=;
 b=njRSmEF2c/V8hynwaZbyo9iVXoD76pHDEZAsurV5PEgcsaAnThjkin0WWYjSDEMDiX
 mbeJz9d4S+CAmcOPL28iSKceMIs9vyznsi4p7knd8HpiwNdmPT0lw3xAgwsudDUWqtr6
 NfxlaO9Z6apodgpZrQnHn8kyhYA7GRIc7RbBSupzKyiMS9ni3V/3SJMvUXHRYBTwGBZo
 9jmTYCoF62JMax99MUtPfz7wsznbcEC24ZvUTYdS597KRbVX7JOfFoIuP+7taB7YqwEk
 U5+yVpBbDZX4o2yHe+l6jdg8T17J5kGPIN1PsYs/LlMfjp7DulEgn/T4pDszKZ8wgIy7
 Z9Xw==
X-Gm-Message-State: AB4q+uExocD+8gSnu9cnAcos19TLjsOYRizmRAA7MKc0P9ZbHWSZ3Tr2
 ELLZdN8Yx2BlD5ySEe+O8eG4dokF9mVjWtLYZlM+vN+3k5CPmJyD5ebcgYb7XULtELkm6ZBuIMR
 NDvYmL4cA0Nj7gDOlGfm/QBOPyuEsm2ndSEOla8HLTh+yrAX8KEBWJuac
X-Gm-Gg: AZFdTZfk4jSj8G6WxPAWpVLlLhQklen2ikRTj6ttLGX4rKo8cNp7BzYNU6ks3WuRi/s
 yxz6Z4Tqiu9husmiFllw//wtKXJzYeLfd7QYJN2Gy9vrDCifr/sODLZG6OQvH7f6aHtprdMe8vd
 4228wF1JzHSxCrq3grlElj1QH+p0YkB6+dJ+Qidi3TGf8J48Ci8dkn+nhuxK8Qi+DhFi1km9zbO
 B68R6h15GInlUmxAYYB0CFv0AuHA+xUy8V2DmYITjLxcUkexVIJtLPaUtfV0qcNMprNWretUjFv
 zWyI64NHoDHuHMJxfzEhlvE5btppE9qti2c8Bueb0NU26QQj6UN6hMY2+XixYOlDIl+eY+H91qA
 Ff/8hPY/c38HBQ6evqrr6nXKa2UCJ96tvjYCIRev178CpxdQ6B2tyr/KE+fhE2ftc3v6Me4XAsK
 Pvb2oiDes5IZxxaBZ6Qwm8hzvD+JmMDYG+Xuc+
X-Received: by 2002:a17:902:d591:b0:2f5:492b:fc05 with SMTP id
 d9443c01a7336-2f5492bfd0dmr22889305ad.13.1797524014308; 
 Thu, 17 Dec 2026 08:13:34 -0800 (PST)
X-Received: by 2002:a17:902:d591:b0:2f5:492b:fc05 with SMTP id
 d9443c01a7336-2f5492bfd0dmr22889025ad.13.1797524013727; 
 Thu, 17 Dec 2026 08:13:33 -0800 (PST)
Received: from smtpclient.apple ([106.219.132.68])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc439bsm80670025ad.57.2026.12.17.08.13.30
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 17 Dec 2026 08:13:32 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH] MAINTAINERS: Update Stefano Garzarella's email address
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <20261217152801.745877-1-sgarzare@redhat.com>
Date: Thu, 17 Dec 2026 21:43:18 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>, Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@osdev.it>,
 "Michael S . Tsirkin" <mst@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <CB087BCB-44B5-420E-B17F-FB14AF997343@redhat.com>
References: <20261217152801.745877-1-sgarzare@redhat.com>
To: Stefano Garzarella <sgarzare@redhat.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 17 Dec 2026, at 8:58=E2=80=AFPM, Stefano Garzarella =
<sgarzare@redhat.com> wrote:
>=20
> From: Stefano Garzarella <sgarzare@redhat.com>
>=20
> Switch to a personal email account.
>=20
> Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>

Reviewed-by: Ani Sinha <anisinha@redhat.com>=20

> ---
> MAINTAINERS | 8 ++++----
> .mailmap    | 1 +
> 2 files changed, 5 insertions(+), 4 deletions(-)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e35c8d865a..85d6e0c9d6 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2547,7 +2547,7 @@ F: docs/specs/iommu-testdev.rst
>=20
> vhost
> M: Michael S. Tsirkin <mst@redhat.com>
> -R: Stefano Garzarella <sgarzare@redhat.com>
> +R: Stefano Garzarella <sgarzare@osdev.it>
> S: Supported
> F: hw/*/*vhost*
> F: docs/system/devices/virtio/vhost-user*
> @@ -2563,7 +2563,7 @@ F: =
tests/functional/x86_64/test_vhost_user_bridge.py
>=20
> vhost-user protocol
> M: Michael S. Tsirkin <mst@redhat.com>
> -R: Stefano Garzarella <sgarzare@redhat.com>
> +R: Stefano Garzarella <sgarzare@osdev.it>
> L: vhost-user@lists.linux.dev
> S: Supported
> F: docs/interop/vhost-user*
> @@ -4209,7 +4209,7 @@ F: tests/uefi-test-tools/
>=20
> IGVM Firmware
> M: Gerd Hoffmann <kraxel@redhat.com>
> -M: Stefano Garzarella <sgarzare@redhat.com>
> +M: Stefano Garzarella <sgarzare@osdev.it>
> M: Ani Sinha <anisinha@redhat.com>
> S: Maintained
> F: backends/igvm*.c
> @@ -4527,7 +4527,7 @@ F: block/win32-aio.c
>=20
> Linux io_uring
> M: Stefan Hajnoczi <stefanha@redhat.com>
> -R: Stefano Garzarella <sgarzare@redhat.com>
> +R: Stefano Garzarella <sgarzare@osdev.it>
> L: qemu-block@nongnu.org
> S: Maintained
> F: block/io_uring.c


Not sure if its worth updating these as well

backends/hostmem-shm.c: *   Stefano Garzarella <sgarzare@redhat.com>
pc-bios/optionrom/optrom.h: *     Stefano Garzarella =
<sgarzare@redhat.com>
pc-bios/optionrom/optrom_fw_cfg.h: *     Stefano Garzarella =
<sgarzare@redhat.com>
pc-bios/optionrom/pvh.S: *   Authors: Stefano Garzarella =
<sgarzare@redhat.com>
pc-bios/optionrom/pvh_main.c: *     Stefano Garzarella =
<sgarzare@redhat.com>

> diff --git a/.mailmap b/.mailmap
> index c44990fd3d..960bb9f62b 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -124,6 +124,7 @@ Roman Bolshakov <rbolshakov@ddn.com> =
<r.bolshakov@yadro.com>
> Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> =
<sriram.yagnaraman@est.tech>
> Stefan Brankovic <stefan.brankovic@syrmia.com> =
<stefan.brankovic@rt-rk.com.com>
> Stefan Weil <sw@weilnetz.de> Stefan Weil <stefan@weilnetz.de>
> +Stefano Garzarella <sgarzare@osdev.it> Stefano Garzarella =
<sgarzare@redhat.com>
> Song Gao <17746591750@163.com> <gaosong@loongson.cn>
> Taylor Simpson <ltaylorsimpson@gmail.com> <tsimpson@quicinc.com>
> Yongbok Kim <yongbok.kim@mips.com> <yongbok.kim@imgtec.com>
> --=20
> 2.56.1
>=20
>=20


