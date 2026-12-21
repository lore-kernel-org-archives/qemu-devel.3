Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239C1606A336
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5uiETu4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ydds7z+O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfn5J-000588-VV; Mon, 21 Dec 2026 18:46:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xfn5E-00054l-BE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:46:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xfn5C-0002CH-OG
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:46:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797896780;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=yoKF8zd/u45N1MciZQ3odSooEUn4S0HdSbLz84cDAMo=;
 b=c5uiETu4asIybQV7bI2Id2wMLdCd9rvVk4rmRdR09mRBTBMrhXkgXXflfbcYuJDqDW9xt7
 BcYBeKH84116mzLvzzreNU4ecCLpY5DEU8O7PvthMfP3K3y+gC51QTSrH7/TrmDDIIjFig
 Miihfvi480unHM93Yvn6f4bSUd7uq6c=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-62-1FHawrdgNIyegXqj6HFE3w-1; Mon, 21 Dec 2026 23:46:18 +0000
X-MC-Unique: 1FHawrdgNIyegXqj6HFE3w-1
X-Mimecast-MFC-AGG-ID: 1FHawrdgNIyegXqj6HFE3w_1797896777
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4eff4679169so73854f8f.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797896777; x=1798501577; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yoKF8zd/u45N1MciZQ3odSooEUn4S0HdSbLz84cDAMo=;
 b=Ydds7z+O2rw8e8pRL5ZEwTxa/v8F0r6es/1E3XqHE2a7fuq+iN8GHLf3fuHUJkt8DT
 NlA1Gs7TLIDGxsjyKFuVNErXjjkmCU11Y53W5mRrSMhzjjL2By0PER3Be0kUAuOeI9ZZ
 +YZzOWeWg/C8Zzvd0gjr1Pquuh0ULUmnQm7/bwDyrspeYoFA+V3FUcUSHogFv7OSgPrS
 4X5Gq2dXUSPM8ZlLpOSE0ir3jISLGEPZEyCX/5qOke0KpwSLHlchi1JE9OFRvozfH8s9
 PcHSfttPsvR2CNMwKlR77Py9FWLjP4BM6Xas1bhwL+aI/1tkvWKpWZZlD0ggo/Dfmv1m
 xhBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797896777; x=1798501577;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yoKF8zd/u45N1MciZQ3odSooEUn4S0HdSbLz84cDAMo=;
 b=dlHk9brWhNf6mpX4hkA7fqHlADSLlyH87gu3dbgyZbmR28BDZhxyi0v8StCe8h9reK
 pq0WinkjwSlH1cOVrI6lJaEWVDvQdiNHZrVq6zPK462dAaz5H2dGI/12LXQTfy7DXFJY
 /cMvyVi85w9HqH0EkzN61Ms9on2/vbJFiWkESN6ILiPmAx7JHKpqllahfD5MYfWaQStp
 yXd7BlUllk8p2GI7d32wK84rPbikyTPpQE1AfIYxjaLw7HZyp4GHlsVJ8YwJXt9ZMfn0
 GTsHqU/n0LRBSJVmPTRvceGwrt2jbbu53HJYT24ahnUek680mh0C+2ZeeSbaMqWM7f2K
 14iw==
X-Forwarded-Encrypted: i=1;
 AL+hErE/LCkzDdQ35TuHTMvD2pyXAadMMGCBf/t8JvBPt8jiFentN/bwnGLrrQWnTIOxcKp0z+9bkvU8vQbD@nongnu.org
X-Gm-Message-State: AB4q+uGh/4uBuiS8+xxshhy3rkTI+fMHRqvEIGRXG72BJsVo6U0/yZ/4
 InbH2raWHhQcCJQVeL4BUTPjwPOj6Dne63WydFLtbr0sfwXAv7LKedUg590Kh6UQUxOdsq3u1wi
 nEnLPlAXUk5djC4D4mw1h6y61s+C2bM0F3DzKRtqKrInsjVSyjaQqnTqi
X-Gm-Gg: AZFdTZcT34jwcNc7bSlnpW5kv1MDI/rRZufzqNg2hfzd1Dw4qd6wB3Iq00v1aujmRoy
 Wc5/l+IpPd5KNnYIBaVeSpx2YirFlKmyJaakJlICZi0WFamGmes+sxaOUsU+r5xrSP+JB/wgrM3
 4DN4dHrRcBSk3rfUCGVQnXELwyd40muwg09X1ax2f3vQYOIp2K5F0HwGIhPNTp9fmJhnNBanR5G
 ANG/lX1gHLVEXwjsA++sGREjWLdXYLabCc4pEGx/22eT+uf9A1oNIl7yj5Lf1EkFegWEAP7AS9f
 8JTroUv53m8H5oDHm6wA0kf+5SnoSY226TG+h/Ts8ewqKBNAwH5W6dDWRJCgzwkaRfheeNS1vO+
 0SCsVRfhW9BwFL4hBPPvE6ehJKumVAV8KNbIcJCCt5SVz8m5F5g+qng==
X-Received: by 2002:a05:6000:41c4:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4effb77152bmr442860f8f.2.1797896776777; 
 Mon, 21 Dec 2026 15:46:16 -0800 (PST)
X-Received: by 2002:a05:6000:41c4:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4effb77152bmr442831f8f.2.1797896776255; 
 Mon, 21 Dec 2026 15:46:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d53sm21445383f8f.56.2026.12.21.15.46.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:46:14 -0800 (PST)
Date: Mon, 21 Dec 2026 18:46:11 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stefano Garzarella <sgarzare@osdev.it>
Cc: Gerd Hoffmann <kraxel@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, qemu-devel@nongnu.org,
 Stefano Garzarella <sgarzare@redhat.com>, Ani Sinha <anisinha@redhat.com>
Subject: Re: [PATCH] MAINTAINERS: Update Stefano Garzarella's email address
Message-ID: <20261221184607-mutt-send-email-mst@kernel.org>
References: <20261217152801.745877-1-sgarzare@redhat.com>
 <aympbW9k5VlfbNCX@sgarzare-osdev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aympbW9k5VlfbNCX@sgarzare-osdev>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 11:36:26PM +0100, Stefano Garzarella wrote:
> On Thu, Dec 17, 2026 at 04:28:01PM +0100, Stefano Garzarella wrote:
> > From: Stefano Garzarella <sgarzare@redhat.com>
> > 
> > Switch to a personal email account.
> > 
> > Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
> > ---
> > MAINTAINERS | 8 ++++----
> > .mailmap    | 1 +
> > 2 files changed, 5 insertions(+), 4 deletions(-)
> 
> Gerd, Michael, Stefan, can one of you queue this?
> 
> Thanks,
> Stefano

will do.

