Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CE7606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K3NHCepJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sc+vWTxe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVSS-00034V-TM; Fri, 04 Dec 2026 10:44:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xZVSQ-00033S-BV
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:44:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xZVSO-0005ke-Nw
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:44:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796399058;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Hue5yiCHQWyT+3rEAv79oJW0cQWfMjE3uHS3MaOl+G0=;
 b=K3NHCepJmNX0/1dIz6aL0knAlcuCttODZtfs22JMEmUTtYMUGTXfA9QjkZL6Lp0TXl6LS5
 ewbUUCtDsvBFePk75tB3mEinJsd3SU6MoLdv9SEUUESTGmtTXsqNFfEQ87hCjcpjGlMKHQ
 L647gLi+NeIJkDBxVmTGWHD90BldQvA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-1-YT9T4FNHNYeg2TNfeE59Cg-1; Fri, 4 Dec 2026 15:44:16 +0000
X-MC-Unique: YT9T4FNHNYeg2TNfeE59Cg-1
X-Mimecast-MFC-AGG-ID: YT9T4FNHNYeg2TNfeE59Cg_1796399055
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4ba078abd78so7392195e9.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796399055; x=1797003855; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Hue5yiCHQWyT+3rEAv79oJW0cQWfMjE3uHS3MaOl+G0=;
 b=sc+vWTxezXJVEat0kEPG/kdkifAlF249Z9hrqucZ8U12y2V5jPq5I4MqZLEBXQJS8q
 XtFtF/q9RCESCZ5trJRzf26fAaf05MzMOMWbdSX1wIASvkrh/n/JpS+Rr3zM6QylLpnY
 oCSY5AbHES+naPWjUSnwRewjd03hx5YTldrV0a2ik1NfetKbwMtT4SoaBII4xerWhyRa
 Gj4Pf6bYC7g1h3lehOwM8fgUYsP3mpflY0DWovvE9q+v+JV31k+boWO3vAexj2O9acml
 rZiBbukbmO4yJmz11GH/HiKVKkNBTYVgxG+3wmR9HsZwPTFkSf/6vGdM0kwGfmSyo+DM
 JJ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796399055; x=1797003855;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hue5yiCHQWyT+3rEAv79oJW0cQWfMjE3uHS3MaOl+G0=;
 b=uc8aRjGZ8h4jpy2cdJRXuEM5qVUmYlDUaktRNC+KTaMG9TpAmsc82TX2LymKudTVb6
 TMTZUngaLaD/vZvNI3LalKIcAOGYQs7eu/nEuhDBmjheYoGyiS+eXmLRLRCIm0+5DQr+
 RghSQNVmpay8MV0xKa1DzlfI8VmcYuJ6YS7TqUW6UHoiV+o7xnr96PAmp99jysM8qenT
 GtwNAZyCpx8/+Fh++CUkYSj+FQ0UzlwkHQbXH7q68BUZ0Wd3PqCyfuu7c77zhs1Q2x7A
 cuJkUSZ5KaSR5DCh7JSF2ZYNsYkriiCL/ZiAF82mi45rkD0ng7K1/shXOKDkOrIDnKLv
 0POA==
X-Gm-Message-State: APuU4Z/J/OfzoOIo9qbYhGAexlINlGZ7pvo8Ii3AQp7LZWyBDJo5ZYhj
 BOxNzQyBnhHTW8kkqBuvACIU1/UV/UmqoRkWMH9QLUpfRvT57RyFuLFOkOwFE+dFA/3pBE743U/
 tjO9SlHUNBojYuNc9SlCcSoz2FcdSisvGb/M9bmJv9UwkLiO9iYS72Ayo
X-Gm-Gg: AZFdTZeGxly9tDfoUhcbcO4A0KrWr+gcPuoqBmhHRKT8bwiDeCqCwoyuv3/PHH/yd46
 Qr9lmwWap9pXzYvj29n9xhfX6/iRn+ki7TM/bx5AThpzY+FiT1N5bGouMIIGLgtrLJtQmo3EG4p
 B0yt/cWjMJmopXD3zoPq75kBJMqZBaEwykK19FnAbbROVHjhQld55IHr0INVfyuCi+XFcr4qa7A
 WUp5sWsIB2VVN/igmChN14+OAkI5aNppG61GX1MaN22BBkfQlxItJ51aMJ/Ot46IjMlhk927wuX
 meWdib2gj4bcr5ogbqDCm/ZyUh5gEYjurzjHb9zBGzl4wQDl/bXURPDntLuObdk/GLQix8nVO8I
 Ov/NvimYEf3jngSFgTnBORnCUUwWI3+F6h27qTNM4Og==
X-Received: by 2002:a05:600d:12:b0:4a1:f720:74cd with SMTP id
 5b1f17b1804b1-4bbeb8dd849mr36635335e9.24.1796399055146; 
 Fri, 04 Dec 2026 07:44:15 -0800 (PST)
X-Received: by 2002:a05:600d:12:b0:4a1:f720:74cd with SMTP id
 5b1f17b1804b1-4bbeb8dd849mr36635055e9.24.1796399054653; 
 Fri, 04 Dec 2026 07:44:14 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a2f98sm175803585e9.9.2026.12.04.07.44.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 07:44:13 -0800 (PST)
Date: Fri, 4 Dec 2026 10:44:11 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, "Gonglei (Arei)" <arei.gonglei@huawei.com>,
 zhenwei pi <zhenwei.pi@linux.dev>
Subject: Re: [PATCH 0/2] virtio-crypto: two easy fixes
Message-ID: <20261204104327-mutt-send-email-mst@kernel.org>
References: <20261204113924.2038677-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204113924.2038677-1-peter.maydell@linaro.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:39:22AM +0000, Peter Maydell wrote:
> We've decided to mark virtio-crypto as outside the security support
> umbrella, but before I realized that I did two fixes for easy issues
> that have been in the bug tracking system for several months,
> so I figured I might as well send them. These are both "virtio-crypto
> doesn't sanity check arguments from the guest and so a bogus value
> can make it crash or assert".
> 
> thanks
> -- PMM

Reviewed-by: Michael S. Tsirkin <mst@redhat.com>


do you want to merge them now? or after release through
my tree? I didn't plan another pull.

> Peter Maydell (2):
>   hw/virtio/virtio-crypto: Validate control request queue ID
>   backends/cryptodev-lkcf: Return error for close of invalid session
> 
>  backends/cryptodev-lkcf.c |  5 ++++-
>  hw/virtio/virtio-crypto.c | 16 ++++++++++++++++
>  2 files changed, 20 insertions(+), 1 deletion(-)
> 
> -- 
> 2.43.0
> 

