Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E055606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CD/1maS5;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FS97Ow0l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeK6Y-0005QQ-I1; Thu, 17 Dec 2026 17:37:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xeErW-0005DB-Sk
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:02:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xeErH-0007uM-Jl
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:01:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797526855;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Jo2klYFmE9SoEzcwzMvN6/UACdLveQ3Fds2nmiZ2mt0=;
 b=CD/1maS5FlVyF2Env3zq2jM4zh/ySGBe0vsMdOpyqwXE6y4b1gNQxToXy36mMQ+n8Snvho
 2kzfifn9ACrZvOdPid+z6wiMDxsOrYN81Ojc6RpHre0AycFi7UmB8H9RpVd3sEPSDT/4Jv
 WIu0uXKUg1Jx5Zc7yv+YsIedsrGc+L8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-426-t-NbkU_HPuqh-5NiWfXzIw-1; Thu, 17 Dec 2026 17:00:53 +0000
X-MC-Unique: t-NbkU_HPuqh-5NiWfXzIw-1
X-Mimecast-MFC-AGG-ID: t-NbkU_HPuqh-5NiWfXzIw_1797526852
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4a68703d177so570063f8f.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 09:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797526852; x=1798131652; darn=nongnu.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Jo2klYFmE9SoEzcwzMvN6/UACdLveQ3Fds2nmiZ2mt0=;
 b=FS97Ow0lYENC7nw9yqCjIaBeLN1gb5PfmJBj0IdWexFOaioMSQpDOHFA1gChmug+zX
 D0i2zDUjhL6c24PM5x4kUsHUt2OEH4M8KBe+qHx61UGDK1RoH8BLV6quDn1j2wNNBYqd
 CfHjkbOuPJYfsUGrM4kyY9ROrTvtHaWH9axfNv3LThlNBvV5euBO2M62PoSIr4wcBPKz
 hPsNpFoTTjxOybtCOj3GVQmH1qmU80dZxuYChB4m7hAng1no/1YPVWoW7qdWXJ+Oo6qi
 oo3AiAUI7VfKkDBax2hxKHmu+25WZA6TFu0O2jBGeSJ0HCiVcxFJiwLrP1niUYQ3sSuH
 V9Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797526852; x=1798131652;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jo2klYFmE9SoEzcwzMvN6/UACdLveQ3Fds2nmiZ2mt0=;
 b=e0vd589Gy4HTWZOKI3czNf43f+2KpunYKGuUqJ4heBxx2WAcUaiI+wjcUDyWSY9+iW
 munwUnMQCAScHZq7PHldeb1PVbRQDbLyb2vaMQLpoBG17K4nUUeSoEzjFxSsWbhslJan
 WbtLhcWVOt3Td8coGiUqfEZJG6AMUKxT7MyGckLBKMWwvqv1UmOgMnHLoHqwJD89+iB1
 uLUC799Fu1C+2qmUgIrXCgrtqhgKTavVECnBAobhWNW/6jIskFj+Q0ESQWI5DdHZ/6Ek
 Qf86U02Y1A8pJl1ltxuonVflS254ILBlMbJcyKZ3yyOX8PDIlQJ4Lns2FZdpSCQ0HCLl
 Al9A==
X-Forwarded-Encrypted: i=1;
 AL+hErGI04uapBGx4AEqYYkpC/XtWL/xck4Fa4K0IYxdit5sW5bBrdrmGfJaoOLQ1s21IRYwiIYZYoJ6wdsf@nongnu.org
X-Gm-Message-State: AB4q+uG+n40H69PMKgPFXcduKXHeivqkmGibdOy2m9CsrXaUDJzcj8LV
 cHDWZJkOx+E+9zIhNMqqkrDlZlmj0cu1x28N7jL710CWLn9RbcphpZVRKRv8qafxEm5E9hiRibP
 W2cDzBka75WwaJzbgQTK08QY8qVRoTntqN9MT5a5sZ0teS5PZ39ruz1oK
X-Gm-Gg: AZFdTZdz2UrbPopSG8Zn8ZZNr44WDZoMQLb1jm0w5QhuQAaiNwtBn8cQhMu7pSN5vtL
 1QaHvWkBwVn1lTl0CU6cx7TvnnPP7NVTol/RKf+xiSHjrywcAvvQsLS+3cIdCrKQbHz7npITFuV
 hzEGp0Ttu1c6qU5QwOzRlDHH/9fkFynUTwCBvX4EM62M07l9XPKJ6RYyIOjJM96pQfzlArraGs2
 q7cW5e+Gd3pe2qrLW8hBaetFBbbgCP22PCJGAh6nhmYfHzLrT1KeHaZCVwCR1aou791Wo5XQLac
 1sc4we3nYUJiUI8euUCm+e4ddvRkf72pehDUqejtkwYI80jUGH5OSqmAaFSI2xeKKN6nS6MzU/W
 QArIMSQ0e23yIUncmIr3qKBWB8Xp9untSi+4Mnt++S6J+DA==
X-Received: by 2002:a5d:5e8b:0:b0:4e4:c9e4:a45d with SMTP id
 ffacd0b85a97d-4ec1d0dcc05mr4824296f8f.30.1797526851552; 
 Thu, 17 Dec 2026 09:00:51 -0800 (PST)
X-Received: by 2002:a5d:5e8b:0:b0:4e4:c9e4:a45d with SMTP id
 ffacd0b85a97d-4ec1d0dcc05mr4824220f8f.30.1797526851120; 
 Thu, 17 Dec 2026 09:00:51 -0800 (PST)
Received: from localhost ([213.175.46.86]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89efe9sm13218130f8f.20.2026.12.17.09.00.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 09:00:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 18:00:49 +0100
Message-Id: <DNN636WAWDQ6.1RI42FYV2M6EY@redhat.com>
Cc: "Laurent Vivier" <lvivier@redhat.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Fabiano Rosas" <farosas@suse.de>,
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, "Peter
 Maydell" <peter.maydell@linaro.org>, "Bin Guo" <guobin@linux.alibaba.com>
Subject: Re: [PATCH 0/2] hw/usb/dev-storage: fix hang with CSW queued behind
 the data TD
From: "Tommaso Califano" <tcalifano@redhat.com>
To: "Tommaso Califano" <tcalifano@redhat.com>, <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261030165807.79423-1-tcalifano@redhat.com>
In-Reply-To: <20261030165807.79423-1-tcalifano@redhat.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=tcalifano@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Oct 30, 2026 at 5:58 PM CET, Tommaso Califano wrote:
> This series fixes a hang in the usb-storage device that triggers when the=
 data
> phase of a READ command fits into a single bulk-IN transfer and the CSW i=
s
> queued behind the data packet before the disk read completes.
>
> In that scenario the SCSI request completes synchronously from inside
> usb_msd_copy_data(), so usb_packet_complete() processes the CSW packet qu=
eued
> behind the data transfer while usb_msd_command_complete() is still runnin=
g,
> before it clears s->req. The device takes the "still in flight" branch, p=
arks
> the CSW again with USB_RET_ASYNC, and nothing ever completes it: the devi=
ce
> deadlocks.
>
> The fix moves the s->req release to the top of usb_msd_command_complete()=
.
>
> Patch 2, from Junjie Cao, adds an xHCI qtest that reproduces the same
> scheduling (data TD + CSW TD on the bulk IN ring, single doorbell, read h=
eld in
> flight with a blkdebug breakpoint) and reproduces the hang without the fi=
x.
>
> Fixes: db4be873d312 ("usb: maintain async packet list per endpoint")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4658
> Signed-off-by: Tommaso Califano <tcalifano@redhat.com>

Hi,

Gentle reminder on this series.

Many thanks,
Tommaso

>
> Junjie Cao (1):
>   tests/qtest/usb-hcd-xhci: test a CSW TD queued behind the data TD
>
> Tommaso Califano (1):
>   hw/usb/dev-storage: fix hang with CSW queued behind the data TD
>
>  hw/usb/dev-storage.c            | 10 +++-
>  tests/qtest/usb-hcd-xhci-test.c | 89 +++++++++++++++++++++++++++++++++
>  2 files changed, 97 insertions(+), 2 deletions(-)



