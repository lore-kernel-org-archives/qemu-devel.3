Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CBD606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W05A1dRo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kZ9vsQGQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd4H4-0004F2-Iw; Mon, 14 Dec 2026 06:31:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd4G8-00043H-78
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:30:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd4G5-00061w-Hs
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:30:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797247821;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nH7e108fC/ZAxA6KR0trq7aWjvxOxoh2fzrwNdmqL+s=;
 b=W05A1dRoBfKs/dV/+BUn0ffFBHTyXtjMKcH7Q3858Ma5SIki/79scYMUw+GYdO3g/rNaMi
 FWGeG1TmakO65zPYH8wdH9oGO6P33OPasaAl3IlLg2QtY3Zo5CYOVURXyqcj/IV825r1Do
 SIkqc1LevyS3zCLA6g/B9N1THfiqfmc=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-125-n0wHHp77PsSRmN3te0OkkQ-1; Mon, 14 Dec 2026 11:30:17 +0000
X-MC-Unique: n0wHHp77PsSRmN3te0OkkQ-1
X-Mimecast-MFC-AGG-ID: n0wHHp77PsSRmN3te0OkkQ_1797247817
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc3915415dso12278615e9.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797247816; x=1797852616; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nH7e108fC/ZAxA6KR0trq7aWjvxOxoh2fzrwNdmqL+s=;
 b=kZ9vsQGQtkl20YcjQH31PIfAhVPXW57CzTZT+vs7J0s/VIFC44eMgqzu9yGfH1Cg7q
 361MQaAXMkB4EjwmOkQS5fDkEfBbEgdU0fPhFkqRZXNTYgan0pA2olPLNpetwlRfpvjb
 eQ9MCI1MrHyF/eGtaLPF8ofsiI97Ghy4os5mg/KZEAys7bF4lgUjXOFSn0DHmiI+/xta
 SkK/MzJ4ncTWmUN7NiMQYycfnYyQYkDRQs2IU4aLMpuCeTawXqIVYM6H6fR854PJMg8T
 8dPXPa1dfPUcnnTU2UkX9ZmJBrSRmg1ptNcEdaXu/4wtgmxbcwXogtwu30XE5YZjKu5H
 UYjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247816; x=1797852616;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nH7e108fC/ZAxA6KR0trq7aWjvxOxoh2fzrwNdmqL+s=;
 b=PfsJLjIdIbR75JRcvDZfKmj1UG0hHLjjkGFXLnKLDs5a3unTlNwijNRxkVd5Q6jPtq
 7fBoJtlDL9PtoaR42s6Q7rCkbc1zkcHzP8noF19u81gqnPZuj/SOLW3rb5Lcqsi1viG4
 SKNscJ1WWj9QJ0CRxfwwINNck2ifZEPbqb+M4445lBlGy0cy80Y8Opxmr89zgkwLfcWE
 +O9TdHwzrzHTcCmmV275xSMPV1Wkz7iPLsqBY3SthLp26de+QcskpWCKPM0E8eiDdq/7
 5bZxIeh7UvsSde/usBGtvELQMkhrc6EvJN6Mf+HoXgjBHvRslOuebmsi8PjSC9WBqrqA
 c4kA==
X-Forwarded-Encrypted: i=1;
 AL+hErExdEH73GLk9tv9dCb9XtuhlN7m5+Clb9QaK0qaqQOdq+Qp9bss09Xc64ckmckTEhTVlxCrd0aD2fuD@nongnu.org
X-Gm-Message-State: APuU4Z/ELN4JueuJYqDavJ59yGElr9Ur2UVFkiF+8vcwkMY5GGLDPk6b
 Giwh4dPhYIsQdAX/oGXTSRY/n/NpuaDXeL/0WqibAC86lbkhAmjvBsIuuOFZp+FBgXW9X+UvYMK
 GDWz2UAF9nZvkS+p6b++Qn+kSRMIsGyqrElYznjRP6tAzFD7kEQimxrWo
X-Gm-Gg: AZFdTZeMtPyt6bj4HqcMaUIPgwk82ITK0TUNQU+DoaOtPyOlx7fcrvaklULSLqnoF3G
 XXtO1fNDfgAMFpFHSVnyK5TTh8CS1J+8rgEzgWyNt6X93xG5CCiI2B6r/OsUjqbrd6CA9lLkBDC
 I45Ih8uyrgxxN8bY2fMN7SRFPz5Av7y34fEKJGbFaneZvDku833eGvHPOJy8x3lMjqfURFAxPfV
 Z15h0WgVgxYuKuBGs9Ceq0kHftL6E3gAFFliauG9B5ACYsF0/3zYSPSRntB2fG371r3rJoXtBB1
 1S8LwY4yVoB8oL5jsvq7hoARWN1yGIklKIpX1gLF0jM2Lh0xvb7AqpAslXmPuTteAN1fsCHndlC
 BoKZCNev5WytxTAkzsujCZAyQWaM=
X-Received: by 2002:a05:600c:6287:b0:4bb:e25c:e9f6 with SMTP id
 5b1f17b1804b1-4bc368be6cfmr110645575e9.30.1797247816234; 
 Mon, 14 Dec 2026 03:30:16 -0800 (PST)
X-Received: by 2002:a05:600c:6287:b0:4bb:e25c:e9f6 with SMTP id
 5b1f17b1804b1-4bc368be6cfmr110644395e9.30.1797247815484; 
 Mon, 14 Dec 2026 03:30:15 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aebf83sm244467585e9.4.2026.12.14.03.30.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:30:14 -0800 (PST)
Date: Mon, 14 Dec 2026 06:30:11 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alex Fishman <afishman@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v2] virtio-pci: add a PCIe Device Serial Number (DSN)
Message-ID: <20261214063004-mutt-send-email-mst@kernel.org>
References: <20261214105030.94251-1-afishman@redhat.com>
 <20261214055418-mutt-send-email-mst@kernel.org>
 <CAFEAcA_MeOUcB3D5y7CijsZx=sAjE74=XZ5ZMDxAOGJityg8vg@mail.gmail.com>
 <20261214061309-mutt-send-email-mst@kernel.org>
 <CAGqnWRabd1icGHdQ1R2YUhpwSZ4t-nhPgbYo+=6WB0YDxJJBOA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGqnWRabd1icGHdQ1R2YUhpwSZ4t-nhPgbYo+=6WB0YDxJJBOA@mail.gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:18:49PM +0200, Alex Fishman wrote:
> I'll change it back to 0. I think it's clearer that way because it's an u64
> number.
> What do you think?

Right.

> On Mon, Dec 14, 2026 at 1:14 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> 
>     On Mon, Dec 14, 2026 at 11:06:03AM +0000, Peter Maydell wrote:
>     > On Mon, 14 Dec 2026 at 11:00, Michael S. Tsirkin <mst@redhat.com> wrote:
>     > >
>     > > On Mon, Dec 14, 2026 at 12:49:26PM +0200, Alex Fishman wrote:
>     > > >
>     > > > +#define UI64_NULL (~0ULL)
>     >
>     > > I thought we have this in the common header. I checked and we don't.
>     > > Either move this to a common header or just stick to 0.
>     > > Either fine by me.
>     >
>     > Is the name a standard one for PCI or something? It seems
>     > very misleading to me, given that it isn't actually the
>     > integer version of a NULL pointer value (which would be zero).
>     >
>     > -- PMM
> 
>     CXL uses it for some reason. But I agree, it was a bad idea
>     there, too.
> 
>     --
>     MST
> 
> 

